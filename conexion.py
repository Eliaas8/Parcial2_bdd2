import mysql.connector
from getpass import getpass

conexion = mysql.connector.connect(
    host="127.0.0.1",
    port=3307,
    user="elias",
    password=getpass("Contraseña de MySQL: "),
    database="firma_abogados"
)

print("Conexion exitosa")

cursor = conexion.cursor()

cursor.execute("SELECT * FROM aseguradoras")

for fila in cursor.fetchall():
    print(fila)

cursor.close()
conexion.close()