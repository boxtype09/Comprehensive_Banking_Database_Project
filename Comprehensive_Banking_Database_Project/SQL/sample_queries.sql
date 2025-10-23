-- Total customers
SELECT COUNT(*) AS total_customers FROM comprehensive_banking_data;

-- Total account balance by account type
SELECT account_type, SUM(account_balance) AS total_balance
FROM comprehensive_banking_data
GROUP BY account_type;

-- Average loan amount by loan type
SELECT loan_type, AVG(loan_amount) AS avg_loan
FROM comprehensive_banking_data
GROUP BY loan_type;

-- Customers with overdue credit card payments
SELECT first_name, last_name, credit_card_balance, payment_due_date
FROM comprehensive_banking_data
WHERE payment_due_date < SYSDATE AND credit_card_balance > 0;