import mysql.connector
from mysql.connector import Error

def get_db_connection():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="Sherlin@123",
            database="tech_therthal"
        )
        return connection
    except Error as e:
        print("Database connection failed:", e)
        return None
