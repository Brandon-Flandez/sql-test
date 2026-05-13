import pyodbc
import pandas as pd

# conexión SQL Server
conn = pyodbc.connect(
    'DRIVER={SQL Server};'
    'SERVER=localhost\\SQLEXPRESS;'
    'DATABASE=DevOpsDataProject;'
    'Trusted_Connection=yes;'
)

# query
query = "SELECT * FROM ventas_clean"

# leer datos
df = pd.read_sql(query, conn)

# mostrar datos
print(df)

# limpiar nombres
df['cliente'] = df['cliente'].str.strip().str.upper()

# mostrar resultados limpios
print(df)

ventas_altas = df[df['precio'] > 500]

print(ventas_altas)

totales = df.groupby('cliente')['precio'].sum()

print(totales)

df = df.dropna()

totales.to_csv('reporte_totales.csv')

