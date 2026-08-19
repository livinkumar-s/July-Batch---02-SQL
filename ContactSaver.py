import mysql.connector

connection1=mysql.connector.connect(
    host="localhost",
    user="root",
    password="12345",
    database="julybatch2"
)

cursor=connection1.cursor()

while 1:
    inp=int(input("0--> Exit\n1--> See All Contact\n2--> Add Contact\n3--> Update a Contact\n4--> Delete Contact\nChoose an Option: "))

    if inp==0:
        break
    elif inp==1:
        pass
    elif inp==2:
        pass
    elif inp==3:
        searchterm=input("Search the contact here: ") ##hen
        pattern=f"%{searchterm}%" #%hen%
        cursor.execute("SELECT * from contacts WHERE name LIKE %s OR phone LIKE %s",[pattern,pattern])
        matchingResult=cursor.fetchall()
        for a,b,c in matchingResult:
            print(f"ID:{a} Name:{b} Phone:{c}")
        choosenId=int(input("Select a Contact ID to update: "))
        cursor.execute("SELECT name,phone FROM contacts WHERE id=%s",[choosenId])
        choosenContact=cursor.fetchone()
        name= input(f"Enter the Name({choosenContact[0]}): ") #""
        phone=input(f"Enter the Phone({choosenContact[1]}): ")
        cursor.execute("UPDATE contacts SET name=%s, phone=%s WHERE id=%s",[choosenContact[0] if name=="" else name, choosenContact[1] if phone=="" else phone,choosenId])
        connection1.commit()
        print()

    elif inp==4:
        pass