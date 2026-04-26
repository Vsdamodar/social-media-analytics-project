-- Create Tables
CREATE TABLE Users (
    user_id INT PRIMARY KEY,
    username VARCHAR(50),
    name VARCHAR(100),
    location VARCHAR(100)
);

CREATE TABLE Posts (
    post_id INT PRIMARY KEY,
    user_id INT,
    content TEXT,
    timestamp DATETIME,
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Likes (
    like_id INT PRIMARY KEY,
    post_id INT,
    user_id INT,
    timestamp DATETIME,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Comments (
    comment_id INT PRIMARY KEY,
    post_id INT,
    user_id INT,
    content TEXT,
    timestamp DATETIME,
    FOREIGN KEY (post_id) REFERENCES Posts(post_id),
    FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

-- Users
INSERT INTO Users (user_id, username, name, location)
VALUES 
    (1, 'alice123', 'Alice Smith', 'New York'),
    (2, 'bob456', 'Bob Jones', 'Los Angeles'),
    (3, 'charlie789', 'Charlie Brown', 'Chicago');

-- Posts
INSERT INTO Posts (post_id, user_id, content, timestamp)
VALUES 
    (100, 1, 'Just finished reading a great book!', '2024-05-20'),
    (101, 2, 'What are you guys up to this weekend?', '2024-05-21'),
    (102, 3, 'Happy birthday to me!', '2024-05-25');

-- Likes
INSERT INTO Likes (like_id, post_id, user_id, timestamp)
VALUES 
    (1, 100, 2, '2024-05-20'),
    (2, 100, 3, '2024-05-21'),
    (3, 101, 1, '2024-05-21'),
    (4, 102, 1, '2024-05-25');

-- Comments
INSERT INTO Comments (comment_id, post_id, user_id, content, timestamp)
VALUES 
    (1, 100, 3, 'This book sounds interesting!', '2024-05-21'),
    (2, 101, 2, 'Let''s go hiking!', '2024-05-22'),
    (3, 102, 1, 'Happy birthday!', '2024-05-25');

SELECT 
    u.user_id,
    u.name,
    u.username,
    COUNT(p.post_id) AS total_posts
FROM Users u
LEFT JOIN Posts p ON u.user_id = p.user_id
GROUP BY u.user_id, u.name, u.username
ORDER BY total_posts DESC;

SELECT 
    p.post_id,
    p.content,
    u.name AS author,
    COUNT(l.like_id) AS total_likes
FROM Posts p
JOIN Users u ON p.user_id = u.user_id
LEFT JOIN Likes l ON p.post_id = l.post_id
GROUP BY p.post_id, p.content, u.name
ORDER BY total_likes DESC;

SELECT 
    u.user_id,
    u.name,
    u.username,
    COUNT(c.comment_id) AS total_comments
FROM Users u
LEFT JOIN Comments c ON u.user_id = c.user_id
GROUP BY u.user_id, u.name, u.username
ORDER BY total_comments DESC;

SELECT 
    u.location,
    COUNT(DISTINCT p.post_id) AS total_posts,
    COUNT(DISTINCT l.like_id) AS total_likes,
    COUNT(DISTINCT c.comment_id) AS total_comments,
    COUNT(DISTINCT p.post_id) + COUNT(DISTINCT l.like_id) + COUNT(DISTINCT c.comment_id) AS total_engagement
FROM Users u
LEFT JOIN Posts p ON u.user_id = p.user_id
LEFT JOIN Likes l ON u.user_id = l.user_id
LEFT JOIN Comments c ON u.user_id = c.user_id
GROUP BY u.location
ORDER BY total_engagement DESC;

SELECT 
    ROUND(COUNT(post_id) * 1.0 / COUNT(DISTINCT DATE(timestamp)), 2) AS avg_posts_per_day
FROM Posts;

SELECT 
    DATE(timestamp) AS post_date,
    COUNT(post_id) AS posts_count
FROM Posts
GROUP BY DATE(timestamp)
ORDER BY posts_count DESC;
