# Informe — Barras y pastel: reporte para gerencia (Práctica 4a-bis)

**Para:** Gerencia de RetailAndina S.A. · **De:** Equipo de Business Intelligence · **Fecha:** 10/12/2026 · **Elaborado por:** Paula Romo

## Resumen ejecutivo

Se analizaron 280 registros de ventas correspondientes a cinco sucursales de RetailAndina S.A., comparando la frecuencia de días registrados con el volumen de ventas. Se identificó que la Sierra cuenta con más registros y mayores ventas acumuladas, mientras que la Costa presenta una mayor venta media por día. Estos resultados permiten evaluar el rendimiento comercial de cada región considerando su cobertura.

## 1. Tablas de frecuencia

### Por región

| Región | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Sierra | 168 | 0.60 |
| Costa | 112 | 0.40 |
| **Total** | **280** | **1.00** |


### Por sucursal

| Sucursal | Frecuencia absoluta | Frecuencia relativa |
|---|---:|---:|
| Quito Norte | 56 | 0.20 |
| Quito Sur | 56 | 0.20 |
| Guayaquil Centro | 56 | 0.20 |
| Guayaquil Norte | 56 | 0.20 |
| Cuenca | 56 | 0.20 |
| **Total** | **280** | **1.00** |

Se verificó que las frecuencias absolutas suman 280 y las relativas 1.0. La frecuencia mide la cantidad de días registrados por sucursal o región, pero no representa el dinero obtenido mediante las ventas.


## 2. Barras de días

![Barras de días por región](figuras/barras_dias_region.png)

*Figura 1. Distribución de días registrados por región.*

La Sierra concentra 168 registros (60 %) y la Costa 112 (40 %). Esta diferencia se debe a que la Sierra cuenta con tres sucursales y la Costa con dos. El gráfico presenta un título descriptivo, unidades y una escala desde cero.

![Barras de días por sucursal](figuras/barras_dias_sucursal.png)

*Figura 2. Distribución de días registrados por sucursal.*

Cada sucursal cuenta con 56 días registrados, correspondientes al 20 % del total. Las barras horizontales facilitan la lectura de los nombres y permiten observar que todas las sucursales tienen la misma cobertura temporal.


## 3. Días vs. volumen


| Región | Días | % días | Ventas (USD) | % volumen | Venta media por día (USD) |
|---|---:|---:|---:|---:|---:|
| Sierra | 168 | 60 % | 266792 | 51.85 % | 1588.05 |
| Costa | 112 | 40 % | 247784 | 48.15 % | 2212.36 |
| **Total** | **280** | **100 %** | **514576** | **100 %** | **1837.77** |

La Sierra presenta más días registrados y un mayor volumen acumulado de ventas. Sin embargo, la Costa obtiene una venta media de 2212.36 USD por día registrado, frente a los 1588.05 USD de la Sierra. Esta diferencia demuestra que una mayor frecuencia de registros no implica necesariamente un mejor rendimiento promedio.


## 4. Barras de volumen

![Barras de volumen por región](figuras/barras_volumen_region.png)

*Figura 3. Volumen total de ventas por región expresado en dólares.*

La Sierra alcanza ventas de 266792 USD, mientras que la Costa registra 247784 USD. Aunque la Sierra tiene un mayor volumen acumulado, la diferencia es relativamente pequeña considerando que posee una sucursal adicional.

![Barras de volumen por sucursal](figuras/barras_volumen_sucursal.png)

*Figura 4. Volumen total de ventas por sucursal expresado en dólares.*

Guayaquil Centro presenta el mayor volumen, con 130917 USD, mientras que Cuenca registra el menor, con 72471 USD. Las barras horizontales ordenadas por magnitud y con separador de miles permiten comparar las sucursales con mayor facilidad.

## 5. Pasteles

- **Pastel por región:** 

![Pastel de días por región](figuras/pastel_dias_region.png)

*Figura 5. Distribución porcentual de días registrados por región.*

La Sierra representa el 60 % de los días registrados y la Costa el 40 %. El pastel facilita la visualización de las proporciones respecto al total, pero no aporta información nueva frente al gráfico de barras porque ambos utilizan la misma base de días.

- **Pastel por sucursal:**

![Pastel de volumen por sucursal](figuras/pastel_volumen_sucursal.png)

*Figura 6. Participación porcentual de las sucursales en el volumen total de ventas.*

Guayaquil Centro representa el 25.44 % de las ventas, seguido de Guayaquil Norte con el 22.71 %. Al existir cinco categorías y porcentajes cercanos, resulta difícil comparar visualmente las porciones. Es preferible utilizar barras horizontales ordenadas por volumen.


## 6. Interpretación para gerencia

La Costa presenta el mejor rendimiento promedio, con 2212.36 USD por día registrado, a pesar de contar con menos registros que la Sierra. Por esta razón, gerencia no debería evaluar el rendimiento únicamente mediante las ventas acumuladas o la frecuencia de días. Se recomienda analizar las estrategias comerciales de las sucursales de la Costa y considerar su posible aplicación en las sucursales de menor rendimiento.


## Implementación y reproducibilidad

La práctica se desarrolló en Python mediante pandas y matplotlib, y en R mediante dplyr, ggplot2 y scales. Ambos scripts incluyen las tablas de frecuencia, los cálculos de volumen, la comparación regional y la generación de los seis gráficos.

Los programas se encuentran en la carpeta `scripts/` y las doce imágenes generadas en ambos lenguajes se almacenan en `figuras/`.

Repositorio: https://github.com/paularomo2006/IDSD422-lab4a-bis-barras-pastel


## Checklist antes de entregar

- [x] Las tablas cierran en 280 y 1.0.
- [x] Los títulos dicen qué se muestra.
- [x] Los ejes tienen unidades.
- [x] Las barras arrancan en cero.
- [x] Las barras de sucursal están ordenadas y son horizontales.
- [x] El pastel de región tiene una frase de evaluación.
- [x] El pastel de sucursal tiene un diagnóstico.
- [x] Cada gráfico tiene 2–3 líneas de interpretación con cifras.
- [x] El código corre desde la raíz del repositorio.
- [x] Los gráficos están guardados en `figuras/`.
