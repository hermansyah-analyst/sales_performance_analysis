
import mysql.connector
import gspread
from google.oauth2.service_account import Credentials
from datetime import date, datetime
from decimal import Decimal
print("MySQL connector is connected")

db = mysql.connector.connect(
    host="localhost",
    port=3306,
    database="netcomm",
    user="root",
    password="PASSWORD"
)
print("MySQL is connected")

cursor = db.cursor()
print("cursor MySQL affected")

cursor.execute(
    """
        SELECT * from view_summary_poa
    """
)
print("query done")

rows = cursor.fetchall()
print("data has been sent")
print("total rows:", len(rows))

columns = cursor.description
headers = [column[0] for column in columns]
print("Column Name has been read:")
print(headers) 

credentials = Credentials.from_service_account_file(
    "service_account.json",
    scopes=[
        "https://www.googleapis.com/auth/spreadsheets",
        "https://www.googleapis.com/auth/drive"
    ]
)

gc = gspread.authorize(credentials)
print("Google authentication succeed")

sheet = gc.open("NETCOMM")
print("Spreadsheet opened")

worksheet = sheet.worksheet("ACHIEVEMENT")
print("Worksheet opened")

worksheet.update(
     range_name="A1",
     values=[["TEST PYTHON"]]
)
print("Python has written ke Google Sheets")

worksheet.update(
     range_name="A1",
     values=[[""]]
)
print("Data test has deleted Google Sheets")

data = []

for row in rows:
    new_row = []

    for value in row:
        if isinstance(value, (date, datetime)):
            new_row.append(value.isoformat())
        elif isinstance(value, Decimal):
            new_row.append(float(value))
        else:
            new_row.append(value)

    data.append(new_row)
print("Data berhasil disiapkan untuk Google Sheets")

worksheet.clear()

worksheet.update(
    range_name="A1",
    values=[headers]
)

worksheet.update(
    range_name="A2",
    values=data
)

print("Data has sent to Google Sheets")

cursor.close()
db.close()

print("MySQL connection has closed")