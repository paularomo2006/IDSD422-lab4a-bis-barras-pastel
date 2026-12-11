# practica_barras_pastel.R — Práctica guiada 4a-bis (R)
# Completa los pasos marcados con TODO. Ejecuta desde la raíz del repositorio:
#   Rscript scripts/practica_barras_pastel.R
#
# Requiere: ggplot2, dplyr, scales.
#
# Reglas del buen gráfico que debes aplicar:
#   - título que diga qué se muestra
#   - ejes con unidades ("Días registrados", "Ventas (USD)")
#   - escala desde cero en las barras
#   - barras ordenadas por magnitud y horizontales para etiquetas largas
#   - pastel solo con 2–4 categorías y mensaje de proporción
#   - gráficos guardados como archivo en figuras/

library(ggplot2)
library(dplyr)
library(scales)

AZUL <- "#205080"; ORO <- "#8a6d1f"
dir.create("figuras", showWarnings = FALSE)


guardar <- function(p, nombre, width = 7, height = 4) {
  ggsave(file.path("figuras", paste0(nombre, ".png")),
         p, width = width, height = height, dpi = 150, bg = "white")
}


# ---------------------------------------------------------------------------
# TODO 1: carga data/ventas_diarias.csv en `ventas`
#         Pista: read.csv("data/ventas_diarias.csv")
# ---------------------------------------------------------------------------

ventas <- read.csv("data/ventas_diarias.csv")

# ---------------------------------------------------------------------------
# TODO 2: tablas de frecuencia (absoluta y relativa) por región y sucursal
#         Pista: count(region) |> mutate(prop = n / sum(n))
#         Verifica que las absolutas suman 280 y las relativas 1.0.
# ---------------------------------------------------------------------------
dias_region <- ventas |>
  count(region) |>
  mutate(prop = n / sum(n)) |>
  arrange(desc(n))

dias_sucursal <- ventas |>
  count(sucursal) |>
  mutate(prop = n / sum(n)) |>
  arrange(desc(n))

cat("\n-- DÍAS POR REGIÓN --\n")
print(dias_region)
cat("Total días:", sum(dias_region$n), "\n")
cat("Total proporción:", sum(dias_region$prop), "\n")

cat("\n-- DÍAS POR SUCURSAL --\n")
print(dias_sucursal)
cat("Total días:", sum(dias_sucursal$n), "\n")
cat("Total proporción:", sum(dias_sucursal$prop), "\n")

# Verificación de las frecuencias

stopifnot(
  sum(dias_region$n) == 280,
  sum(dias_sucursal$n) == 280,
  near(sum(dias_region$prop), 1.0),
  near(sum(dias_sucursal$prop), 1.0)
)

cat("Verificación de frecuencias: correcta.\n")

# ---------------------------------------------------------------------------
# TODO 3: barras de días por región
#         - geom_col() con reorder(region, -n)
#         - labs(title, x = "Región", y = "Días registrados")
#         - escala desde cero: scale_y_continuous(limits = c(0, 200))
#         - guardar con guardar(p, "barras_dias_region")
# ---------------------------------------------------------------------------

p <- ggplot(dias_region, aes(x = reorder(region, -n), y = n)) +
  geom_col(fill = "#DEA3E3", color = "purple") +
  labs(
    title = "Días de venta por región",
    x = "Región",
    y = "Días registrados"
  ) +
  scale_y_continuous(
    limits = c(0, 200),
    expand = expansion(mult = c(0, 0))
  ) +
  theme_minimal()

guardar(p, "barras_dias_region_R", width = 6, height = 3.8)

# ---------------------------------------------------------------------------
# TODO 4: barras de días por sucursal
#         - horizontales: aes(x = n, y = reorder(sucursal, n)) + geom_col()
#         - x = "Días registrados", y = NULL
#         - scale_x_continuous(limits = c(0, 60))
#         - guardar "barras_dias_sucursal"
# ---------------------------------------------------------------------------

p <- ggplot(dias_sucursal, aes(x = n, y = reorder(sucursal, n))) +
  geom_col(fill = "#98DDED", color = "skyblue") +
  labs(
    title = "Días de venta por sucursal",
    x = "Días registrados",
    y = NULL
  ) +
  scale_x_continuous(
    limits = c(0, 60),
    expand = expansion(mult = c(0, 0))
  ) +
  theme_minimal()

guardar(p, "barras_dias_sucursal_R", width = 6, height = 3.8)

# ---------------------------------------------------------------------------
# TODO 5: volumen por región y por sucursal
#         Pista: group_by(region) |> summarise(ventas = sum(ventas))
#                group_by(sucursal) |> summarise(ventas = sum(ventas))
#         Calcula también la venta media por día (volumen / días).
# ---------------------------------------------------------------------------

volumen_region <- ventas |>
  group_by(region) |>
  summarise(
    total = sum(ventas),
    dias = n(),
    media = total / dias,
    .groups = "drop"
  ) |>
  arrange(desc(total))

volumen_sucursal <- ventas |>
  group_by(sucursal) |>
  summarise(
    total = sum(ventas),
    dias = n(),
    media = total / dias,
    .groups = "drop"
  ) |>
  arrange(desc(total))

cat("\n-- VOLUMEN POR REGIÓN (USD) --\n")
print(
  as.data.frame(
    volumen_region |>
      select(region, total) |>
      mutate(total = round(total, 2))
  )
)

cat("\n-- VOLUMEN POR SUCURSAL (USD) --\n")
print(
  as.data.frame(
    volumen_sucursal |>
      select(sucursal, total) |>
      mutate(total = round(total, 2))
  )
)

cat("\n-- VENTA MEDIA POR DÍA Y REGIÓN (USD) --\n")
print(
  as.data.frame(
    volumen_region |>
      select(region, media) |>
      mutate(media = round(media, 2))
  )
)

cat("\n-- VENTA MEDIA POR DÍA Y SUCURSAL (USD) --\n")
print(
  as.data.frame(
    volumen_sucursal |>
      select(sucursal, media) |>
      mutate(media = round(media, 2))
  )
)


# ---------------------------------------------------------------------------
# TODO 6: barras de volumen
#         - por región: geom_col(), eje Y "Ventas (USD)",
#           escala desde cero y labels = label_comma().
#         - por sucursal: horizontales y ordenadas por magnitud,
#           eje X "Ventas (USD)".
#         - guardar "barras_volumen_region" y "barras_volumen_sucursal".
# ---------------------------------------------------------------------------

# Barras de volumen por región

p <- ggplot(
  volumen_region,
  aes(x = reorder(region, -total), y = total)
) +
  geom_col(fill = "#DEA3E3", color = "purple") +
  labs(
    title = "Volumen de ventas por región",
    x = "Región",
    y = "Ventas (USD)"
  ) +
  scale_y_continuous(
    limits = c(0, NA),
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.05))
  ) +
  theme_minimal()

guardar(p, "barras_volumen_region_R", width = 6, height = 3.8)


# Barras de volumen por sucursal

p <- ggplot(
  volumen_sucursal,
  aes(x = total, y = reorder(sucursal, total))
) +
  geom_col(fill = "#98DDED", color = "skyblue") +
  labs(
    title = "Volumen de ventas por sucursal",
    x = "Ventas (USD)",
    y = "Sucursal"
  ) +
  scale_x_continuous(
    limits = c(0, NA),
    labels = label_comma(),
    expand = expansion(mult = c(0, 0.05))
  ) +
  theme_minimal()

guardar(p, "barras_volumen_sucursal_R", width = 6, height = 3.8)

# ---------------------------------------------------------------------------
# TODO 7: pastel de región (2 categorías)
#         - geom_col(width = 1) + coord_polar("y") + theme_void()
#         - etiquetas con percent(prop, accuracy = 0.1) y geom_text()
#         - guardar "pastel_dias_region"
#         - En el informe: ¿aporta algo frente a las barras?
# ---------------------------------------------------------------------------

dias_region_pie <- dias_region |>
  mutate(etiqueta = percent(prop, accuracy = 0.1))

p <- ggplot(dias_region_pie, aes(x = "", y = n, fill = region)) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  geom_text(
    aes(label = etiqueta),
    position = position_stack(vjust = 0.5)
  ) +
  labs(
    title = "Proporción de días por región",
    fill = "Región"
  ) +
  scale_fill_manual(
    values = c(
      Sierra = "#98D6AF",
      Costa = "#EAED91"
    )
  ) +
  theme_void()

guardar(p, "pastel_dias_region_R", width = 5, height = 4)


# ---------------------------------------------------------------------------
# TODO 8: pastel de sucursal (5 categorías)
#         - mismo esquema, con la participación por volumen
#         - guardar "pastel_volumen_sucursal"
#         - En el informe: ¿se distingue la porción mayor de la segunda?
# ---------------------------------------------------------------------------

volumen_sucursal_pie <- volumen_sucursal |>
  mutate(
    prop = total / sum(total),
    etiqueta = percent(prop, accuracy = 0.1)
  )

colores_sucursal <- setNames(
  c("#DEA3E3", "#98DDED", "#98D6AF", "#EAED91", "#F2B6A0"),
  volumen_sucursal$sucursal
)

p <- ggplot(
  volumen_sucursal_pie,
  aes(x = "", y = total, fill = sucursal)
) +
  geom_col(width = 1, color = "white") +
  coord_polar("y", start = 0) +
  geom_text(
    aes(label = etiqueta),
    position = position_stack(vjust = 0.5)
  ) +
  labs(
    title = "Participación en ventas por sucursal",
    fill = "Sucursal"
  ) +
  scale_fill_manual(values = colores_sucursal) +
  theme_void()

guardar(p, "pastel_volumen_sucursal_R", width = 7, height = 4.5)

# ---------------------------------------------------------------------------
# TODO 9: imprime las tablas de referencia y confirma los 6 gráficos
#         Pista: print(...) y cat("Listo: revisa los gráficos en figuras/\n")
# ---------------------------------------------------------------------------

comparacion <- volumen_region |>
  mutate(
    porcentaje_dias = dias / sum(dias) * 100,
    porcentaje_volumen = total / sum(total) * 100
  ) |>
  select(
    region,
    dias,
    porcentaje_dias,
    total,
    porcentaje_volumen,
    media
  ) |>
  mutate(
    across(
      c(porcentaje_dias, total, porcentaje_volumen, media),
      ~ round(.x, 2)
    )
  )

cat("\n-- TABLA COMPARATIVA: DÍAS VS VOLUMEN --\n")
print(as.data.frame(comparacion))

tabla_volumen_sucursal <- volumen_sucursal |>
  mutate(
    porcentaje_volumen = total / sum(total) * 100
  ) |>
  select(
    sucursal,
    dias,
    total,
    porcentaje_volumen,
    media
  ) |>
  mutate(
    across(
      c(total, porcentaje_volumen, media),
      ~ round(.x, 2)
    )
  )

cat("\n-- TABLA DE VOLUMEN POR SUCURSAL --\n")
print(as.data.frame(tabla_volumen_sucursal))

cat("\n-- COMPARACIÓN DE REGIONES --\n")

cat(
  "Región con más días:",
  dias_region$region[which.max(dias_region$n)],
  "\n"
)

cat(
  "Región con mayor volumen:",
  volumen_region$region[which.max(volumen_region$total)],
  "\n"
)

cat(
  "Región con mayor venta media por día:",
  volumen_region$region[which.max(volumen_region$media)],
  "\n"
)

nombres_figuras <- c(
  "barras_dias_region_R",
  "barras_dias_sucursal_R",
  "barras_volumen_region_R",
  "barras_volumen_sucursal_R",
  "pastel_dias_region_R",
  "pastel_volumen_sucursal_R"
)

cat("\n-- VERIFICACIÓN DE GRÁFICOS --\n")

for (nombre in nombres_figuras) {
  ruta <- file.path("figuras", paste0(nombre, ".png"))
  stopifnot(file.exists(ruta))
  cat(nombre, ".png: generado correctamente\n", sep = "")
}

cat("\nSe generaron los 6 gráficos solicitados.\n")

cat("Listo: revisa los gráficos en figuras/\n")

