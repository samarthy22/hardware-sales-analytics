import pandas as pd
import mysql.connector

def run_etl():
    # Load sample data
    df = pd.read_csv('../data/sample_sales_data.csv')

    # Connect to MySQL
    conn = mysql.connector.connect(
        host='localhost',
        user='root',
        password='yourpassword',
        database='hardware_sales'
    )
    cursor = conn.cursor()

    # Insert data into staging table
    for _, row in df.iterrows():
        cursor.execute('''INSERT INTO staging_sales (order_id, product, category, region, sales, revenue, date)
                          VALUES (%s, %s, %s, %s, %s, %s, %s)''',
                       tuple(row))
    conn.commit()
    conn.close()

if __name__ == "__main__":
    run_etl()
