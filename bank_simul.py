import mysql.connector
from mysql.connector import Error

def create_connection():
    return mysql.connector.connect(
        host='localhost',
        database='bank_simulation',
        user='root',
        password='6524'
    )

def add_customer(cursor):
    print("Adding a Customer")
    username = input("Username: ")
    password = input("Password (hashed): ")
    aadhar_number = input("Aadhar Number: ")
    permanent_address = input("Permanent Address: ")
    state = input("State: ")
    country = input("Country: ")
    city = input("City: ")
    email = input("Email: ")
    phone_number = input("Phone Number: ")
    dob = input("DOB (YYYY-MM-DD): ")
    age = int(input("Age: "))
    gender = input("Gender (MALE/FEMALE/OTHER): ")
    father_name = input("Father's Name: ")
    mother_name = input("Mother's Name: ")
    status = 'ACTIVE'
    query = """INSERT INTO customer (username, password, aadhar_number, permanent_address, state, country,
             city, email, phone_number, dob, age, gender, father_name, mother_name, status)
             VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)"""
    cursor.execute(query, (username, password, aadhar_number, permanent_address, state, country, city, email,
                            phone_number, dob, age, gender, father_name, mother_name, status))
    print("Customer added.")

def view_customers(cursor):
    cursor.execute("SELECT customer_id, username, email, phone_number, city, status FROM customer")
    rows = cursor.fetchall()
    print("\nCustomers:")
    if rows:
        for r in rows:
            print(f"ID: {r[0]}, Username: {r[1]}, Email: {r[2]}, Phone: {r[3]}, City: {r[4]}, Status: {r[5]}")
    else:
        print("No customers found.")
    input("\nPress Enter to return to menu...")

def add_branch(cursor):
    print("Adding a Branch")
    branch_name = input("Branch Name: ")
    branch_code = input("Branch Code: ")
    bank_name = input("Bank Name: ")
    ifsc_code = input("IFSC Code: ")
    address = input("Address: ")
    city = input("City: ")
    state = input("State: ")
    country = input("Country: ")
    phone_number = input("Phone Number: ")
    email = input("Email: ")
    manager_name = input("Manager Name: ")
    query = """INSERT INTO branch (branch_name, branch_code, bank_name, ifsc_code, address, city, state,
             country, phone_number, email, manager_name)
             VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)"""
    cursor.execute(query, (branch_name, branch_code, bank_name, ifsc_code, address,
                           city, state, country, phone_number, email, manager_name))
    print("Branch added.")

def view_branches(cursor):
    cursor.execute("SELECT branch_id, branch_name, branch_code, city, manager_name FROM branch")
    rows = cursor.fetchall()
    print("\nBranches:")
    if rows:
        for r in rows:
            print(f"Branch ID: {r[0]}, Name: {r[1]}, Code: {r[2]}, City: {r[3]}, Manager: {r[4]}")
    else:
        print("No branches found.")
    input("\nPress Enter to return to menu...")

def add_account(cursor):
    print("Adding an Account")
    customer_id = int(input("Customer ID: "))
    branch_id = int(input("Branch ID: "))
    account_type = input("Account Type (SAVINGS/CURRENT): ")
    bank_name = input("Bank Name: ")
    branch_name = input("Branch Name: ")
    balance = float(input("Balance: "))
    status = 'ACTIVE'
    account_number = input("Account Number: ")
    ifsc_code = input("IFSC Code: ")
    name_on_account = input("Name on Account: ")
    linked_phone = input("Linked Phone: ")
    saving_amount = float(input("Saving Amount: "))
    query = """INSERT INTO accounts (customer_id, branch_id, account_type, bank_name, branch_name, balance,
             status, account_number, ifsc_code, name_on_account, linked_phone, saving_amount)
             VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)"""
    cursor.execute(query, (customer_id, branch_id, account_type, bank_name, branch_name,
                           balance, status, account_number, ifsc_code, name_on_account,
                           linked_phone, saving_amount))
    print("Account added.")

def view_accounts(cursor):
    cursor.execute("SELECT account_id, customer_id, branch_id, account_type, balance, status FROM accounts")
    rows = cursor.fetchall()
    print("\nAccounts:")
    if rows:
        for r in rows:
            print(f"Account ID: {r[0]}, Customer ID: {r[1]}, Branch ID: {r[2]}, Type: {r[3]}, Balance: {r[4]}, Status: {r[5]}")
    else:
        print("No accounts found.")
    input("\nPress Enter to return to menu...")

def add_transaction(cursor):
    print("Adding a Transaction")
    utr_number = input("UTR Number: ")
    transaction_date = input("Transaction Date (YYYY-MM-DD HH:MM:SS): ")
    transaction_amount = float(input("Transaction Amount: "))
    debited_date = input("Debited Date (YYYY-MM-DD HH:MM:SS or NULL): ")
    if debited_date.lower() == 'null' or debited_date == '':
        debited_date = None
    account_id = int(input("Account ID: "))
    balance_amount = float(input("Balance Amount After Transaction: "))
    description = input("Description: ")
    modified_by = input("Modified By: ")
    receiver_name = input("Receiver Name: ")
    transaction_type = input("Transaction Type (DEPOSIT/WITHDRAWAL): ")
    mode_of_transaction = input("Mode (CREDIT/DEBIT/UPI/QR_CODE): ")
    query = """INSERT INTO transactions (utr_number, transaction_date, transaction_amount, debited_date, account_id,
             balance_amount, description, modified_by, receiver_name, transaction_type, mode_of_transaction)
             VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s, %s, %s)"""
    cursor.execute(query, (utr_number, transaction_date, transaction_amount, debited_date, account_id,
                           balance_amount, description, modified_by, receiver_name, transaction_type,
                           mode_of_transaction))
    print("Transaction added.")

def view_transactions(cursor):
    cursor.execute("SELECT transaction_id, utr_number, transaction_amount, transaction_date, account_id FROM transactions")
    rows = cursor.fetchall()
    print("\nTransactions:")
    if rows:
        for r in rows:
            print(f"Transaction ID: {r[0]}, UTR: {r[1]}, Amount: {r[2]}, Date: {r[3]}, Account ID: {r[4]}")
    else:
        print("No transactions found.")
    input("\nPress Enter to return to menu...")

def add_loan(cursor):
    print("Adding a Loan")
    branch_id = int(input("Branch ID: "))
    customer_id = int(input("Customer ID: "))
    loan_type = input("Loan Type (PERSONAL/HOME/CAR/EDUCATION/BUSINESS): ")
    loan_amount = float(input("Loan Amount: "))
    interest_rate = float(input("Interest Rate: "))
    start_date = input("Start Date (YYYY-MM-DD): ")
    end_date = input("End Date (YYYY-MM-DD or NULL): ")
    if end_date.lower() == 'null' or end_date == '':
        end_date = None
    status = input("Status (APPROVED/PENDING/REJECTED/CLOSED): ")
    emi_amount = float(input("EMI Amount: "))
    query = """INSERT INTO loan (branch_id, customer_id, loan_type, loan_amount, interest_rate, start_date,
             end_date, status, emi_amount) VALUES (%s, %s, %s, %s, %s, %s, %s, %s, %s)"""
    cursor.execute(query, (branch_id, customer_id, loan_type, loan_amount, interest_rate,
                           start_date, end_date, status, emi_amount))
    print("Loan added.")

def view_loans(cursor):
    cursor.execute("SELECT loan_id, customer_id, loan_type, loan_amount, status FROM loan")
    rows = cursor.fetchall()
    print("\nLoans:")
    if rows:
        for r in rows:
            print(f"Loan ID: {r[0]}, Customer ID: {r[1]}, Type: {r[2]}, Amount: {r[3]}, Status: {r[4]}")
    else:
        print("No loans found.")
    input("\nPress Enter to return to menu...")

def add_borrower(cursor):
    print("Adding a Borrower")
    customer_id = int(input("Customer ID: "))
    loan_id = int(input("Loan ID: "))
    borrowed_on = input("Borrowed On Date (YYYY-MM-DD): ")
    query = "INSERT INTO borrower (customer_id, loan_id, borrowed_on) VALUES (%s, %s, %s)"
    cursor.execute(query, (customer_id, loan_id, borrowed_on))
    print("Borrower added.")

def view_borrowers(cursor):
    cursor.execute("SELECT borrower_id, customer_id, loan_id, borrowed_on FROM borrower")
    rows = cursor.fetchall()
    print("\nBorrowers:")
    if rows:
        for r in rows:
            print(f"Borrower ID: {r[0]}, Customer ID: {r[1]}, Loan ID: {r[2]}, Borrowed On: {r[3]}")
    else:
        print("No borrowers found.")
    input("\nPress Enter to return to menu...")

def add_depositor(cursor):
    print("Adding a Depositor")
    customer_id = int(input("Customer ID: "))
    account_id = int(input("Account ID: "))
    joined_on = input("Joined On Date (YYYY-MM-DD): ")
    query = "INSERT INTO depositor (customer_id, account_id, joined_on) VALUES (%s, %s, %s)"
    cursor.execute(query, (customer_id, account_id, joined_on))
    print("Depositor added.")

def view_depositors(cursor):
    cursor.execute("SELECT depositor_id, customer_id, account_id, joined_on FROM depositor")
    rows = cursor.fetchall()
    print("\nDepositors:")
    if rows:
        for r in rows:
            print(f"Depositor ID: {r[0]}, Customer ID: {r[1]}, Account ID: {r[2]}, Joined On: {r[3]}")
    else:
        print("No depositors found.")
    input("\nPress Enter to return to menu...")

def main():
    try:
        connection = create_connection()
        if connection.is_connected():
            cursor = connection.cursor()
            while True:
                print("""
--- Banking Management System ---

1. Add Customer
2. View Customers

3. Add Branch
4. View Branches

5. Add Account
6. View Accounts

7. Add Transaction
8. View Transactions

9. Add Loan
10. View Loans

11. Add Borrower
12. View Borrowers

13. Add Depositor
14. View Depositors

15. Exit
""")
                choice = input("Enter your choice: ")

                if choice == '1':
                    add_customer(cursor)
                elif choice == '2':
                    view_customers(cursor)
                elif choice == '3':
                    add_branch(cursor)
                elif choice == '4':
                    view_branches(cursor)
                elif choice == '5':
                    add_account(cursor)
                elif choice == '6':
                    view_accounts(cursor)
                elif choice == '7':
                    add_transaction(cursor)
                elif choice == '8':
                    view_transactions(cursor)
                elif choice == '9':
                    add_loan(cursor)
                elif choice == '10':
                    view_loans(cursor)
                elif choice == '11':
                    add_borrower(cursor)
                elif choice == '12':
                    view_borrowers(cursor)
                elif choice == '13':
                    add_depositor(cursor)
                elif choice == '14':
                    view_depositors(cursor)
                elif choice == '15':
                    print("Exiting...")
                    break
                else:
                    print("Invalid choice, please try again.")

                connection.commit()

            cursor.close()
            connection.close()

    except Error as e:
        print("Error:", e)

if __name__ == "__main__":
    main()
