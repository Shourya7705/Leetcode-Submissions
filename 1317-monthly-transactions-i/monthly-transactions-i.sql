# Write your MySQL query statement below
select DATE_FORMAT(trans_date, '%Y-%m') as month,country,count( trans_date) as trans_count,count(CASE WHEN state = 'approved' THEN 1 END) as approved_count,sum(amount) as trans_total_amount,sum(CASE WHEN state = 'approved' THEN amount WHEN state = 'declined' then 0 END) as approved_total_amount
from Transactions
GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country