CREATE TABLE u6 (id INT, name VARCHAR(50));
CREATE TABLE t6 (id INT, user_id INT, amount INT);

INSERT INTO u6 VALUES (1,'Ali'),(2,'Vali');
INSERT INTO t6 VALUES (1,1,400),(2,1,200),(3,2,100);

SELECT u.name, AVG(t.amount)
FROM u6 u
JOIN t6 t ON u.id = t.user_id
GROUP BY u.name
HAVING AVG(t.amount) > 300;
