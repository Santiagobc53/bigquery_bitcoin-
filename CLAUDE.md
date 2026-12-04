# CLAUDE.md

## Descripción general del proyecto

Proyecto de análisis de datos de la red Bitcoin mediante GoogleSQL y Google BigQuery, utilizando el conjunto de datos público:

`bigquery-public-data.crypto_bitcoin.transactions`

El proyecto está orientado al desarrollo de competencias en análisis de datos, transformación de variables, interpretación de resultados y optimización de consultas.

## Estructura del proyecto

- `actividad_diaria.sql`: análisis estadístico de la actividad diaria durante los últimos 30 días.
- `transacciones_grandes.sql`: análisis histórico de las transacciones de mayor tamaño.
- `README.md`: documentación técnica, objetivos, metodología, resultados y conclusiones.
- `CLAUDE.md`: contexto del proyecto y convenciones de desarrollo.

## Ejecución de consultas

Las consultas se ejecutan directamente desde la [consola de Google BigQuery](https://console.cloud.google.com/bigquery).

También pueden ejecutarse mediante la interfaz de línea de comandos de BigQuery (`bq`).

Antes de ejecutar una consulta, verificar la estimación de datos procesados.

## Convenciones SQL

- Utilizar GoogleSQL, evitando SQL heredado.
- Mantener una sangría de dos espacios.
- Utilizar nombres de columnas y alias descriptivos.
- Conservar los nombres originales de las variables cuando corresponda.
- Utilizar referencias explícitas en GROUP BY y ORDER BY.
- Finalizar las consultas con punto y coma.
- Mantener los filtros de valores nulos cuando sean pertinentes.
- Redondear a dos decimales el tamaño promedio en bytes y el tamaño expresado en MB.
- Conservar las columnas originales al incorporar nuevas variables calculadas.

## Unidades de medida

- 1 MB = 1.000.000 bytes.
- 1 MiB = 1.048.576 bytes.
- 1 BTC = 100.000.000 satoshis.

El análisis de transacciones grandes utiliza MiB como criterio de filtrado y MB como unidad de presentación.

## Optimización en BigQuery

- Seleccionar únicamente las columnas necesarias.
- Utilizar filtros temporales cuando sean coherentes con el objetivo del análisis.
- Favorecer la eliminación de particiones mediante filtros sobre block_timestamp.
- Verificar los bytes estimados antes de ejecutar las consultas.
- Considerar que LIMIT no garantiza una reducción de los datos procesados.
- Mantener el histórico completo en transacciones_grandes.sql, de acuerdo con su objetivo analítico.

## Esquema del conjunto de datos

| Columna | Tipo | Descripción |
|---|---|---|
| block_timestamp | TIMESTAMP | Fecha y hora del bloque. |
| hash | STRING | Identificador de la transacción. |
| size | INT64 | Tamaño de la transacción en bytes. |
| input_count | INT64 | Número de entradas. |
| output_count | INT64 | Número de salidas. |
| output_value | NUMERIC | Valor total de las salidas en satoshis. |

## Buenas prácticas de desarrollo

- Validar las consultas en BigQuery antes de publicarlas.
- Mantener la documentación sincronizada con el código SQL.
- Verificar los tipos de datos y las unidades antes de realizar transformaciones.
- Priorizar la claridad, reproducibilidad e interpretación de los resultados.
- Evitar modificaciones innecesarias que alteren el propósito de los análisis existentes.
