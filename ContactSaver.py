import mysql.connector

connection1=mysql.connector.connect(
    host="localhost",
    user="root",
    password="12345",
    database="julybatch2"
)

cursor=connection1.cursor()

# cursor.execute("CREATE TABLE contacts (id int primary key auto_increment, name VARCHAR(50) NOT NULL, phone CHAR(10) NOT NULL UNIQUE)")

# cursor.execute("INSERT INTO contacts (name,phone) VALUES (%s,%s)",["Ben","7686878699"])
# connection1.commit()

# cursor.execute("SELECT * FROM contacts")
# print(cursor.fetchall())

# cursor.execute("UPDATE contacts SET name=%s where id=%s",["Benjamin",5])
# connection1.commit()

# cursor.execute()

# print("Data Created")

connection1.start_transaction()
try:
    cursor.execute("UPDATE bank set balance=balance-%s where bankId=%s",[500,1])
    cursor.execute("UPDATE bank set balance=balance+%s where id=%s",[500,2])
except Exception:
    print("Transaction Failed")
    connection1.rollback()
connection1.commit()
