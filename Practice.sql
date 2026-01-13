START TRANSACTION;

DROP TABLE IF EXISTS posts, comments, users;

CREATE TABLE users (
 id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
 username VARCHAR(50) NOT NULL,
 email VARCHAR(100) NULL DEFAULT 'N/A',
 password VARCHAR(255) NOT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE posts (
 id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
 user_id INT NOT NULL REFERENCES users(id),
 title VARCHAR(100) NOT NULL,
 content TEXT NOT NULL,
 created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE comments (
id INT NOT NULL PRIMARY KEY AUTO_INCREMENT,
user_id INT NOT NULL REFERENCES users(id),
content TEXT NOT NULL,
created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, password) VALUES ('alice', 'alice@test.com', 'password123'),
('bob', 'bob@test.com', 'password456'),
('charlie', 'charlie@test.com', 'password789');

INSERT INTO posts (user_id, title, content) VALUES (1, 'First Post', 'This is the content of the first post'),
(2, 'Second Post', 'This is the content of the second post'),
(3, 'Third Post', 'This is the content of the third post'),
(1, 'Fourth Post', 'This is the content of the fourth post'),
(2, 'Fifth Post', 'This is the content of the fifth post');

INSERT INTO comments (user_id, content) VALUES (1, 'This is my comment'),
(2, 'I can comment too'),
(1, 'I CAN COMMENT LOUDER');

COMMIT;
select * from comments;
select * from users;
select comments.id, users.username, comments.content
from comments
inner join users on comments.user_id = users.id;