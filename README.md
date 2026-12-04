# 📊 Análisis de transacciones de Bitcoin con SQL y Google BigQuery

Proyecto de análisis de datos orientado a explorar el comportamiento de la red Bitcoin mediante consultas SQL sobre grandes volúmenes de datos públicos en Google BigQuery.

El proyecto aborda dos perspectivas complementarias: el análisis estadístico de la actividad diaria de la red y la identificación de las transacciones de mayor tamaño dentro del histórico disponible.

## 🎯 Objetivos del proyecto

- Explorar y analizar datos reales de transacciones de Bitcoin.
- Evaluar la actividad diaria de la red mediante indicadores cuantitativos y estadísticos.
- Identificar transacciones de gran tamaño y analizar sus características.
- Transformar unidades de medida para facilitar la interpretación de los resultados.
- Comprender la diferencia entre el tamaño de una transacción y su valor monetario.
- Implementar consultas reproducibles mediante ventanas temporales dinámicas.
- Aplicar estrategias de optimización y control del procesamiento de datos en BigQuery.
- Validar e interpretar los resultados obtenidos para generar conclusiones a partir de los datos.

## 🛠️ Tecnologías utilizadas

- **Google Cloud Platform (GCP):** infraestructura de análisis en la nube.
- **Google BigQuery:** plataforma de almacenamiento y procesamiento analítico de datos.
- **GoogleSQL:** lenguaje utilizado para consultar, transformar y analizar los datos.
- **GitHub:** documentación y control de versiones del proyecto.

## 📂 Fuente de datos

Conjunto de datos público de Google BigQuery correspondiente a las transacciones de la red Bitcoin.

**Tabla:**

`bigquery-public-data.crypto_bitcoin.transactions`

El conjunto de datos contiene información histórica sobre transacciones, fechas de bloques, tamaños, identificadores, entradas, salidas y valores asociados.

## 📁 Estructura del proyecto

| Archivo | Descripción |
|---|---|
| `actividad_diaria.sql` | Análisis estadístico de la actividad diaria de Bitcoin. |
| `transacciones_grandes.sql` | Identificación y análisis de las transacciones de mayor tamaño. |
| `README.md` | Documentación técnica, metodología y resultados del proyecto. |

## 📈 Análisis 1: Actividad diaria de Bitcoin

**Archivo:** `actividad_diaria.sql`

Esta consulta analiza la actividad de la red durante los últimos 30 días mediante una ventana temporal dinámica, calculando indicadores diarios que permiten estudiar el comportamiento y la distribución del tamaño de las transacciones.

### Indicadores calculados

| Indicador | Descripción |
|---|---|
| `fecha` | Fecha del bloque. |
| `num_transacciones` | Número total de transacciones diarias. |
| `total_bytes` | Tamaño acumulado de las transacciones en bytes. |
| `promedio_bytes` | Tamaño promedio de las transacciones. |
| `minimo_bytes` | Tamaño de la transacción más pequeña. |
| `maximo_bytes` | Tamaño de la transacción más grande. |

### Metodología

- Conversión de marcas temporales a fechas mediante `DATE`.
- Filtrado dinámico utilizando `CURRENT_TIMESTAMP` y `TIMESTAMP_SUB`.
- Exclusión explícita de marcas temporales nulas.
- Cálculo de métricas mediante `COUNT`, `SUM`, `AVG`, `MIN` y `MAX`.
- Redondeo del promedio a dos decimales mediante `ROUND`.
- Agrupación diaria mediante `GROUP BY`.
- Ordenamiento cronológico ascendente mediante `ORDER BY` y `ASC`.

### Ejemplo de validación histórica

Durante el desarrollo se realizó una consulta de validación correspondiente a enero de 2024.

| Indicador | Resultado |
|---|---:|
| Total de transacciones | 14.743.013 |
| Tamaño acumulado en bytes | 7.736.928.635 |
| Tamaño promedio en bytes | 524,79 |
| Tamaño mínimo en bytes | 90 |
| Tamaño máximo en bytes | 398.854 |

Estos resultados corresponden a una prueba histórica realizada durante el desarrollo. La consulta definitiva utiliza una ventana dinámica de 30 días, por lo que sus resultados se actualizan con cada ejecución.

La ventana temporal puede abarcar 31 fechas calendario, incluyendo días parciales en sus extremos.

## 🔍 Análisis 2: Transacciones de mayor tamaño

**Archivo:** `transacciones_grandes.sql`

Esta consulta identifica hasta 20 transacciones cuyo tamaño supera 1.048.576 bytes (1 MiB), considerando todo el histórico disponible en el conjunto de datos.

Su objetivo es analizar las características estructurales de las transacciones de gran tamaño y comparar su tamaño en bytes con el valor total de sus salidas.

### Variables analizadas

| Variable | Descripción |
|---|---|
| `block_timestamp` | Fecha y hora del bloque. |
| `hash` | Identificador de la transacción. |
| `size` | Tamaño de la transacción en bytes. |
| `size_mb` | Tamaño de la transacción en megabytes. |
| `input_count` | Número de entradas. |
| `output_count` | Número de salidas. |
| `output_value` | Valor total de las salidas en satoshis. |
| `output_value_btc` | Valor total de las salidas en BTC. |

### Metodología

- Selección de variables relevantes mediante `SELECT`.
- Filtrado mediante `WHERE`, `AND` y operadores de comparación.
- Exclusión de marcas temporales nulas mediante `IS NOT NULL`.
- Conversión de bytes a megabytes mediante operaciones aritméticas.
- Conversión de satoshis a BTC.
- Redondeo del tamaño en MB a dos decimales mediante `ROUND`.
- Creación de columnas calculadas mediante alias (`AS`).
- Ordenamiento descendente mediante `ORDER BY` y `DESC`.
- Limitación de resultados mediante `LIMIT`.

### Transformación de unidades

| Conversión | Equivalencia |
|---|---|
| Bytes a MB | 1 MB = 1.000.000 bytes |
| Bytes a MiB | 1 MiB = 1.048.576 bytes |
| Satoshis a BTC | 1 BTC = 100.000.000 satoshis |

Se conserva el umbral de filtrado en MiB y se utiliza MB como unidad de presentación para facilitar la lectura de los resultados.

### Ejemplo de resultado obtenido

| Indicador | Resultado |
|---|---:|
| Fecha | 2024-04-18 |
| Tamaño en bytes | 3.992.821 |
| Tamaño en MB | 3,99 |
| Número de entradas | 2 |
| Número de salidas | 2 |
| Valor total de las salidas en satoshis | 20.000 |
| Valor total de las salidas en BTC | 0,0002 |

### Interpretación

El resultado demuestra que una transacción de gran tamaño en bytes no necesariamente contiene un valor monetario elevado.

El tamaño de una transacción y el valor de sus salidas son variables diferentes que deben analizarse de manera independiente.

## ⚡ Optimización y procesamiento de datos

Durante el desarrollo se aplicaron estrategias orientadas a controlar el volumen de datos procesados:

- Selección exclusiva de las columnas necesarias.
- Filtrado temporal para favorecer la eliminación de particiones en el análisis diario.
- Utilización de ventanas temporales dinámicas.
- Verificación de los bytes estimados antes de ejecutar las consultas.
- Evaluación del alcance temporal según el objetivo de cada análisis.
- Consulta de metadatos mediante `INFORMATION_SCHEMA`.

Se decidió conservar el histórico completo en el análisis de transacciones grandes para no limitar la identificación de las transacciones de mayor tamaño a un periodo reciente.

Asimismo, se reconoce que `LIMIT` restringe la cantidad de resultados devueltos, pero no necesariamente reduce el volumen de datos procesados por BigQuery.

## 🧠 Conocimientos y competencias aplicadas

| Competencia | Funciones y conceptos |
|---|---|
| Extracción de datos | `SELECT`, `FROM` |
| Filtrado de datos | `WHERE`, `AND`, operadores de comparación |
| Manejo de valores nulos | `IS NOT NULL` |
| Agregación estadística | `COUNT`, `SUM`, `AVG`, `MIN`, `MAX` |
| Agrupación de datos | `GROUP BY` |
| Ordenamiento | `ORDER BY`, `ASC`, `DESC` |
| Limitación de resultados | `LIMIT` |
| Alias y columnas calculadas | `AS` |
| Manejo de fechas | `DATE`, `TIMESTAMP` |
| Ventanas temporales | `CURRENT_TIMESTAMP`, `TIMESTAMP_SUB`, `INTERVAL` |
| Transformación numérica | Operaciones aritméticas y `ROUND` |
| Conversión de unidades | Bytes, MB, MiB, satoshis y BTC |
| Exploración de metadatos | `INFORMATION_SCHEMA` |
| Optimización | Filtrado temporal y estimación de datos procesados |
| Análisis de datos | Interpretación, comparación y validación de resultados |
| Control de versiones | GitHub y documentación técnica |

## ▶️ Ejecución del proyecto

1. Acceder a la [consola de Google BigQuery](https://console.cloud.google.com/bigquery).
2. Abrir uno de los archivos SQL del repositorio.
3. Copiar la consulta en el editor de BigQuery.
4. Verificar la estimación de datos procesados.
5. Ejecutar la consulta.
6. Analizar e interpretar los resultados.

Ambas consultas fueron ejecutadas y validadas utilizando datos públicos reales de Bitcoin.

## 📌 Conclusiones

El proyecto permite analizar la actividad de la red Bitcoin desde una perspectiva estadística y transaccional.

La combinación de funciones de agregación, filtros temporales, transformaciones numéricas y análisis de resultados permite convertir datos originales en información más comprensible.

Además, demuestra la importancia de definir el objetivo de cada consulta antes de seleccionar las variables, los filtros y las estrategias de optimización.

---

Proyecto práctico de portafolio orientado al análisis de datos con SQL, Google BigQuery y Google Cloud.

Ambas consultas fueron ejecutadas y validadas utilizando datos públicos reales de Bitcoin.

---

Proyecto práctico de formación en análisis de datos con SQL y Google Cloud.
