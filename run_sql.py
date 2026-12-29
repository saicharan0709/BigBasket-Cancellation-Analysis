
import sqlite3

# Available SQL analysis files
sql_files = {
    "1": "01_periods.sql",
    "2": "02_by_store.sql",
    "3": "03_by_channel.sql",
    "4": "04_store_type_channel.sql",
    "5": "05_vs_company.sql",
    "6": "06_never_ordered.sql",
    "7": "07_high_spenders.sql",
    "8": "08_extra_facts.sql"
}

print("\n===== BigBasket SQL Analysis =====")

for number, filename in sql_files.items():
    print(f"{number}. {filename}")

choice = input("\nEnter the SQL file number (1-8): ").strip()

if choice not in sql_files:
    print("Invalid choice. Please enter a number between 1 and 8.")
else:
    filename = sql_files[choice]

    try:
        conn = sqlite3.connect("ops.db")
        cursor = conn.cursor()

        with open(f"sql/{filename}", "r", encoding="utf-8") as file:
            query = file.read()

        print(f"\nRunning: {filename}\n")

        statements = [
            statement.strip()
            for statement in query.split(";")
            if statement.strip()
        ]

        for i, statement in enumerate(statements, start=1):
            cursor.execute(statement)

            if cursor.description:
                columns = [column[0] for column in cursor.description]

                print(f"Query {i} Results:")
                print(columns)

                for row in cursor.fetchall():
                    print(row)

                print()
            else:
                print(f"Query {i} executed successfully.\n")

        conn.commit()
        print("Analysis completed successfully!")

    except Exception as error:
        print("Error:", error)

    finally:
        if "conn" in locals():
            conn.close()
