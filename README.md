# 📊 Análisis de transacciones de Bitcoin con SQL y BigQuery

Proyecto de análisis de datos reales de la red Bitcoin utilizando SQL y Google BigQuery. Su propósito es explorar la actividad diaria de la red y las características de las transacciones de mayor tamaño.

## 🎯 Objetivos

- Analizar la actividad diaria de la red Bitcoin.
- Identificar las transacciones de mayor tamaño del histórico disponible.
- Calcular métricas estadísticas mediante funciones de agregación.
- Transformar unidades de medida para facilitar la interpretación de los datos.
- Aplicar buenas prácticas de consulta y optimización en BigQuery.

## 🛠️ Tecnologías utilizadas

- Google Cloud Platform (GCP).
- Google BigQuery.
- GoogleSQL (SQL estándar).
- GitHub.

## 📂 Fuente de datos

Conjunto de datos público de Google BigQuery:

`bigquery-public-data.crypto_bitcoin.transactions`

## 📈 Análisis 1: Actividad diaria de Bitcoin

**Archivo:** `actividad_diaria.sql`

Analiza la actividad de la red durante los últimos 30 días mediante una ventana temporal dinámica.

| Indicador | Descripción |
|---|---|
| fecha | Fecha del bloque |
| num_transacciones | Número de transacciones diarias |
| total_bytes | Tamaño total de las transacciones en bytes |
| promedio_bytes | Tamaño promedio de las transacciones |
| minimo_bytes | Tamaño de la transacción más pequeña |
| maximo_bytes | Tamaño de la transacción más grande |

Los resultados se agrupan por fecha y se ordenan cronológicamente.

## 🔍 Análisis 2: Transacciones de mayor tamaño

**Archivo:** `transacciones_grandes.sql`

Identifica hasta 20 transacciones cuyo tamaño supera 1.048.576 bytes (1 MiB), considerando todo el histórico disponible en el conjunto de datos.

| Indicador | Descripción |
|---|---|
| block_timestamp | Fecha y hora del bloque |
| hash | Identificador de la transacción |
| size | Tamaño en bytes |
| size_mb | Tamaño en megabytes |
| input_count | Número de entradas |
| output_count | Número de salidas |
| output_value | Valor total de las salidas en satoshis |
| output_value_btc | Valor total de las salidas en BTC |

Los resultados se ordenan de mayor a menor tamaño.

### Ejemplo de resultado obtenido

| Indicador | Resultado |
|---|---:|
| Fecha | 2024-04-18 |
| Tamaño en bytes | 3.992.821 |
| Tamaño en MB | 3,99 |
| Entradas | 2 |
| Salidas | 2 |
| Valor en satoshis | 20.000 |
| Valor en BTC | 0,0002 |

Este resultado permite observar que una transacción de gran tamaño en bytes no necesariamente representa un valor monetario elevado.

## ⚡ Optimización de consultas

- Uso de filtros temporales en el análisis de actividad diaria.
- Selección exclusiva de las columnas necesarias.
- Verificación de los bytes estimados antes de ejecutar las consultas.
- Conservación del histórico completo en el análisis de transacciones grandes, de acuerdo con su objetivo.

## 🧠 Conocimientos aplicados

- Extracción y filtrado de datos.
- Funciones de agregación: COUNT, SUM, AVG, MIN y MAX.
- Agrupación y ordenamiento de resultados.
- Manejo de fechas y ventanas temporales dinámicas.
- Operaciones aritméticas y conversión de unidades.
- Redondeo de valores numéricos.
- Interpretación y validación de resultados.

## ▶️ Ejecución

Las consultas pueden ejecutarse directamente desde la [consola de Google BigQuery](https://console.cloud.google.com/bigquery).

Ambas consultas fueron ejecutadas y validadas utilizando datos públicos reales de Bitcoin.

---

Proyecto práctico de formación en análisis de datos con SQL y Google Cloud.
