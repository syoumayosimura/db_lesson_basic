Q1

CREATE TABLE departments (
    department_id INT UNSIGNED primary key auto_increment not null COMMENT '部署ID',
    name varchar(20) not null COMMENT '部署名',
    created_at timestamp default current_timestamp COMMENT '作成日時',
    updated_at timestamp default current_timestamp on update current_timestamp COMMENT '更新日時'
);
int
Q2

ALTER TABLE people ADD department_id INT UNSIGNED COMMENT '部署ID' AFTER email;

Q3

INSERT INTO departments (name)
VALUES
('営業'),
('開発'),
('経理'),
('人事'),
('情報システム');

INSERT INTO people (name, email, department_id, age, gender)
VALUES
('佐藤太郎', 'satou@beyond-works.co.jp', 1, 28, '1'),
('鈴木花子', 'suzuki@beyond-works.co.jp', 2, 32, '2'),
('高橋一郎', 'takahashi@beyond-works.co.jp', 2, 45, '1'),
('田中美咲', 'tanaka_2@beyond-works.co.jp', 2, 29, '2'),
('伊藤健', 'itou@beyond-works.co.jp', 1, 35, '1'),
('渡辺彩', 'watanabe@beyond-works.co.jp', 1, 31, '2'),
('山本翔太', 'yamamoto@beyond-works.co.jp', 2, 27, '1'),
('中村真由美', 'nakamura@beyond-works.co.jp', 3, 38, '2'),
('小林誠', 'kobayashi@beyond-works.co.jp', 4, 41, '1'),
('加藤奈々', 'katou@beyond-works.co.jp', 5, 30, '2');

INSERT INTO reports (person_id, content)
VALUES
(27, '佐藤太郎さんの日報11'),
(36, '加藤奈々さんの日報12'),
(27, '佐藤太郎さんの日報13'),
(27, '佐藤太郎さんの日報14'),
(33, '山本翔太さんの日報15'),
(34, '中村真由美さんの日報16'),
(29, '高橋一郎さんの日報17'),
(30, '田中美咲さんの日報18'),
(30, '田中美咲さんの日報19'),
(28, '鈴木花子さんの日報20');

Q4

UPDATE people SET department_id = 1 WHERE department_id IS NULL;

Q5

SELECT name, age FROM people ORDER BY age DESC;

Q6

SELECT `name`, `email`, `age` FROM `people` WHERE `department_id` = 1 ORDER BY `created_at`;
 ”SQL文説明：peopleテーブル内のdepartment_idカラムが１の値であるレコードをcreated_atカラムの昇順でname、email、ageのみを表示する”

Q7

SELECT name FROM people WHERE age BETWEEN 20 AND 29 AND gender = '2' OR age BETWEEN 40 AND 49 AND gender = '1';

Q8

SELECT * FROM people WHERE department_id = 1 ORDER BY age;

Q9

SELECT AVG(age) as average_age FROM people WHERE department_id = 2 AND gender = '2'; 

Q10

SELECT p.name, d.name, r.content FROM people as p JOIN departments as d on p.department_id = d.department_id RIGHT OUTER JOIN reports as r ON p.person_id = r.person_id;

Q11

SELECT p.name FROM people as p LEFT OUTER JOIN reports as r ON p.person_id = r.person_id where r.report_id IS NULL;
