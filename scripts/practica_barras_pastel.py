# practica_barras_pastel.py — Práctica guiada 4a-bis (Python)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   python scripts/practica_barras_pastel.py
#
# Requiere: pandas, matplotlib.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

from pathlib import Path

import matplotlib

matplotlib.use("Agg")  # permite ejecutar sin pantalla

import matplotlib.pyplot as plt
import pandas as pd
from matplotlib.ticker import FuncFormatter

AZUL, ORO = "#205080", "#8a6d1f"
SALIDA = Path("figuras")
SALIDA.mkdir(exist_ok=True)


def guardar(fig, nombre):
    """Guarda la figura como PNG y libera la memoria."""
    fig.tight_layout()
    fig.savefig(SALIDA / f"{nombre}.png", dpi=150, bbox_inches="tight", facecolor="white")
    plt.close(fig)


def main():
    # ------------------------------------------------------------------
    # TODO 1: carga data/ventas_diarias.csv en `ventas`
    #         Pista: pd.read_csv("data/ventas_diarias.csv")
    # ------------------------------------------------------------------

    
    ventas = pd.read_csv("data/ventas_diarias.csv")

    # ------------------------------------------------------------------
    # TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
    #         Pista: value_counts() y value_counts(normalize=True)
    #         Verifica que las absolutas suman 280 y las relativas 1.0.
    # ------------------------------------------------------------------


    dias_region = ventas["region"].value_counts()
    dias_sucursal = ventas["sucursal"].value_counts()

    prop_region = ventas["region"].value_counts(normalize=True)
    prop_sucursal = ventas["sucursal"].value_counts(normalize=True)

    tabla_region = pd.DataFrame({
        "dias": dias_region,
        "proporcion": prop_region
    })

    tabla_sucursal = pd.DataFrame({
        "dias": dias_sucursal,
        "proporcion": prop_sucursal
    })

    print("\n-- DÍAS POR REGIÓN --")
    print(tabla_region.round(3))
    print("Total días:", dias_region.sum())
    print("Total proporción:", round(prop_region.sum(), 3))

    print("\n-- DÍAS POR SUCURSAL --")
    print(tabla_sucursal.round(3))
    print("Total días:", dias_sucursal.sum())
    print("Total proporción:", round(prop_sucursal.sum(), 3))

    assert dias_region.sum() == 280
    assert dias_sucursal.sum() == 280
    assert abs(prop_region.sum() - 1.0) < 0.000001
    assert abs(prop_sucursal.sum() - 1.0) < 0.000001

    print("Verificación de frecuencias: correcta.")

    # ------------------------------------------------------------------
    # TODO 3: barras de días por región
    #         - `plot(kind="bar")`
    #         - título, xlabel "Región", ylabel "Días registrados"
    #         - escala desde cero (set_ylim(0, 200))
    #         - guardar con guardar(fig, "barras_dias_region")
    # ------------------------------------------------------------------

    fig, ax = plt.subplots(figsize=(6, 3.8))

    dias_region.plot(
        kind="bar",
        color="#DEA3E3",
        edgecolor="purple",
        ax=ax
    )

    ax.set_title("Días de venta por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Días registrados")
    ax.set_ylim(0, 200)
    ax.tick_params(axis="x", rotation=0)

    guardar(fig, "barras_dias_region")
    # ------------------------------------------------------------------
    # TODO 4: barras de días por sucursal
    #         - horizontales: `plot(kind="barh")`
    #         - xlabel "Días registrados", xlim 0–60
    #         - guardar con guardar(fig, "barras_dias_sucursal")
    # ------------------------------------------------------------------
    fig, ax = plt.subplots(figsize=(6, 3.8))

    dias_sucursal.sort_values().plot(
        kind="barh",
        color="#98DDED",
        edgecolor="skyblue",
        ax=ax
    )

    ax.set_title("Días de venta por sucursal")
    ax.set_xlabel("Días registrados")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(0, 60)

    guardar(fig, "barras_dias_sucursal")

    # ------------------------------------------------------------------
    # TODO 5: volumen por región y por sucursal
    #         Pista: ventas.groupby("region")["ventas"].sum()
    #                ventas.groupby("sucursal")["ventas"].sum()
    #         Calcula también la venta media por día (volumen / días).
    # ------------------------------------------------------------------
    volumen_region = ventas.groupby("region")["ventas"].sum()
    volumen_sucursal = ventas.groupby("sucursal")["ventas"].sum()

    volumen_region = volumen_region.sort_values(ascending=False)
    volumen_sucursal = volumen_sucursal.sort_values(ascending=False)

    media_region = volumen_region / dias_region
    media_sucursal = volumen_sucursal / dias_sucursal

    print("\n-- VOLUMEN POR REGIÓN (USD) --")
    print(volumen_region.round(2))

    print("\n-- VOLUMEN POR SUCURSAL (USD) --")
    print(volumen_sucursal.round(2))

    print("\n-- VENTA MEDIA POR DÍA Y REGIÓN (USD) --")
    print(media_region.round(2))

    print("\n-- VENTA MEDIA POR DÍA Y SUCURSAL (USD) --")
    print(media_sucursal.round(2))

    # ------------------------------------------------------------------
    # TODO 6: barras de volumen
    #         - por región: barras verticales, eje Y "Ventas (USD)",
    #           escala desde cero y separador de miles.
    #         - por sucursal: barras horizontales y ordenadas por magnitud,
    #           eje X "Ventas (USD)".
    #         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
    # ------------------------------------------------------------------

    # Barras de volumen por región

    fig, ax = plt.subplots(figsize=(6, 3.8))

    volumen_region.plot(
        kind="bar",
        color="#DEA3E3",
        edgecolor="purple",
        ax=ax
    )

    ax.set_title("Volumen de ventas por región")
    ax.set_xlabel("Región")
    ax.set_ylabel("Ventas (USD)")
    ax.set_ylim(bottom=0)
    ax.tick_params(axis="x", rotation=0)

    ax.yaxis.set_major_formatter(
        FuncFormatter(lambda x, pos: f"{x:,.0f}")
    )

    guardar(fig, "barras_volumen_region")

    # Barras de volumen por sucursal

    fig, ax = plt.subplots(figsize=(6, 3.8))

    volumen_sucursal.sort_values().plot(
        kind="barh",
        color="#98DDED",
        edgecolor="skyblue",
        ax=ax
    )

    ax.set_title("Volumen de ventas por sucursal")
    ax.set_xlabel("Ventas (USD)")
    ax.set_ylabel("Sucursal")
    ax.set_xlim(left=0)

    ax.xaxis.set_major_formatter(
        FuncFormatter(lambda x, pos: f"{x:,.0f}")
    )

    guardar(fig, "barras_volumen_sucursal")

    # ------------------------------------------------------------------
    # TODO 7: pastel de región (2 categorías)
    #         - `plot(kind="pie", autopct="%.1f%%", startangle=90)`
    #         - sin ylabel; título "Proporción de días por región"
    #         - guardar "pastel_dias_region"
    #         - En el informe: ¿aporta algo frente a las barras?
    # ------------------------------------------------------------------

    fig, ax = plt.subplots(figsize=(5, 4))

    colores_region = {
        "Sierra": "#98D6AF",
        "Costa": "#EAED91"
    }

    dias_region.plot(
        kind="pie",
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        colors=[colores_region[r] for r in dias_region.index],
        ax=ax
    )

    ax.set_title("Proporción de días por región")
    ax.set_ylabel("")
    ax.set_aspect("equal")

    guardar(fig, "pastel_dias_region")

    # ------------------------------------------------------------------
    # TODO 8: pastel de sucursal (5 categorías)
    #         - mismo esquema, con la participación por volumen
    #         - guardar "pastel_volumen_sucursal"
    #         - En el informe: ¿se distingue la porción mayor de la segunda?
    # ------------------------------------------------------------------

    fig, ax = plt.subplots(figsize=(7, 4.5))

    volumen_sucursal.plot(
        kind="pie",
        autopct="%.1f%%",
        startangle=90,
        counterclock=False,
        colors=[
            "#DEA3E3",
            "#98DDED",
            "#98D6AF",
            "#EAED91",
            "#F2B6A0"
        ],
        ax=ax
    )

    ax.set_title("Participación en ventas por sucursal")
    ax.set_ylabel("")
    ax.set_aspect("equal")

    guardar(fig, "pastel_volumen_sucursal")

    # ------------------------------------------------------------------
    # TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
    #         Pista: print(pd.DataFrame({...})) y un print final.
    # ------------------------------------------------------------------
    comparacion = pd.DataFrame({
        "Días": dias_region,
        "% días": prop_region * 100,
        "Ventas (USD)": volumen_region,
        "% volumen": volumen_region / volumen_region.sum() * 100,
        "Venta media por día": media_region
    })

    print("\n-- TABLA COMPARATIVA: DÍAS VS VOLUMEN --")
    print(comparacion.round(2).to_string())

    tabla_volumen_sucursal = pd.DataFrame({
        "Días": dias_sucursal,
        "Ventas (USD)": volumen_sucursal,
        "% volumen": volumen_sucursal / volumen_sucursal.sum() * 100,
        "Venta media por día": media_sucursal
    })

    print("\n-- TABLA DE VOLUMEN POR SUCURSAL --")
    print(tabla_volumen_sucursal.round(2).to_string())

    print("\n-- COMPARACIÓN DE REGIONES --")
    print("Región con más días:", dias_region.idxmax())
    print("Región con mayor volumen:", volumen_region.idxmax())
    print("Región con mayor venta media por día:", media_region.idxmax())

    nombres_figuras = [
        "barras_dias_region",
        "barras_dias_sucursal",
        "barras_volumen_region",
        "barras_volumen_sucursal",
        "pastel_dias_region",
        "pastel_volumen_sucursal"
    ]

    print("\n-- VERIFICACIÓN DE GRÁFICOS --")

    for nombre in nombres_figuras:
        assert (SALIDA / f"{nombre}.png").is_file()
        print(f"{nombre}.png: generado correctamente")

    print("\nSe generaron los 6 gráficos solicitados.")

    print(f"Listo: revisa los gráficos en {SALIDA}/")


if __name__ == "__main__":
    main()
