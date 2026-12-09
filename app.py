from flask import Flask, jsonify, request
import mysql.connector
from werkzeug.security import generate_password_hash, check_password_hash
from getpass import getpass

app = Flask(__name__)

clave = getpass("Contraseña de MySQL: ")

def conectar():
    return mysql.connector.connect(
        host="127.0.0.1",
        port=3307,
        user="elias",
        password=clave,
        database="firma_abogados"
    )

@app.route("/expedientes", methods=["GET"])
def consultar_expedientes():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    cursor.execute("SELECT * FROM expedientes")
    datos = cursor.fetchall()

    cursor.close()
    conexion.close()

    return jsonify(datos)

@app.route("/expedientes", methods=["POST"])
def crear_expediente():
    datos = request.get_json()

    conexion = conectar()
    cursor = conexion.cursor()

    cursor.execute("""
        INSERT INTO expedientes
        (conductor, numero_caso, id_aseguradora,
        id_tipo_caso, id_abogado, id_juzgado,
        fecha_inicio, fecha_finalizacion, formato, estado)
        VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s)
    """, (
        datos["conductor"],
        datos["numero_caso"],
        datos["id_aseguradora"],
        datos["id_tipo_caso"],
        datos["id_abogado"],
        datos["id_juzgado"],
        datos["fecha_inicio"],
        datos.get("fecha_finalizacion"),
        datos.get("formato"),
        datos["estado"]
    ))

    conexion.commit()
    cursor.close()
    conexion.close()

    return jsonify({"mensaje": "Expediente creado correctamente"}), 201


@app.route("/aseguradoras", methods=["GET", "POST"])
def aseguradoras():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    if request.method == "GET":
        cursor.execute("SELECT * FROM aseguradoras")
        datos = cursor.fetchall()
        cursor.close()
        conexion.close()
        return jsonify(datos)

    datos = request.get_json()
    cursor.execute("INSERT INTO aseguradoras (nombre) VALUES (%s)",
                   (datos["nombre"],))
    conexion.commit()
    cursor.close()
    conexion.close()
    return jsonify({"mensaje": "Aseguradora creada"}), 201


@app.route("/tipos_casos", methods=["GET", "POST"])
def tipos_casos():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    if request.method == "GET":
        cursor.execute("SELECT * FROM tipos_casos")
        datos = cursor.fetchall()
        cursor.close()
        conexion.close()
        return jsonify(datos)

    datos = request.get_json()
    cursor.execute("INSERT INTO tipos_casos (nombre) VALUES (%s)",
                   (datos["nombre"],))
    conexion.commit()
    cursor.close()
    conexion.close()
    return jsonify({"mensaje": "Tipo de caso creado"}), 201


@app.route("/abogados", methods=["GET", "POST"])
def abogados():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    if request.method == "GET":
        cursor.execute("SELECT * FROM abogados")
        datos = cursor.fetchall()
        cursor.close()
        conexion.close()
        return jsonify(datos)

    datos = request.get_json()
    cursor.execute("INSERT INTO abogados (nombre) VALUES (%s)",
                   (datos["nombre"],))
    conexion.commit()
    cursor.close()
    conexion.close()
    return jsonify({"mensaje": "Abogado creado"}), 201


@app.route("/juzgados", methods=["GET", "POST"])
def juzgados():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    if request.method == "GET":
        cursor.execute("SELECT * FROM juzgados")
        datos = cursor.fetchall()
        cursor.close()
        conexion.close()
        return jsonify(datos)

    datos = request.get_json()
    cursor.execute("INSERT INTO juzgados (nombre) VALUES (%s)",
                   (datos["nombre"],))
    conexion.commit()
    cursor.close()
    conexion.close()
    return jsonify({"mensaje": "Juzgado creado"}), 201

@app.route("/usuarios", methods=["GET"])
def consultar_usuarios():
    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    cursor.execute("SELECT id_usuario, nombre, usuario FROM usuarios")
    datos = cursor.fetchall()

    cursor.close()
    conexion.close()

    return jsonify(datos)

@app.route("/usuarios", methods=["POST"])
def crear_usuario():
    datos = request.get_json()
    contrasena = generate_password_hash(datos["contrasena"])

    conexion = conectar()
    cursor = conexion.cursor()

    cursor.execute(
        "INSERT INTO usuarios (nombre, usuario, contrasena) VALUES (%s, %s, %s)",
        (datos["nombre"], datos["usuario"], contrasena)
    )

    conexion.commit()
    cursor.close()
    conexion.close()

    return jsonify({"mensaje": "Usuario creado"}), 201

@app.route("/login", methods=["POST"])
def login():
    datos = request.get_json()

    conexion = conectar()
    cursor = conexion.cursor(dictionary=True)

    cursor.execute(
        "SELECT * FROM usuarios WHERE usuario = %s",
        (datos["usuario"],)
    )

    usuario = cursor.fetchone()

    cursor.close()
    conexion.close()

    if usuario and check_password_hash(usuario["contrasena"], datos["contrasena"]):
        return jsonify({"mensaje": "Inicio de sesion correcto"})

    return jsonify({"mensaje": "Usuario o contrasena incorrectos"}), 401

app.run()
