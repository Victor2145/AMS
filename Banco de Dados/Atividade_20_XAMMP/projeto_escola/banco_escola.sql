CREATE DATABASE IF NOT EXISTS escola
CHARACTER SET utf8mb4
COLLATE utf8mb4_unicode_ci;

USE escola;

CREATE TABLE IF NOT EXISTS cursos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE IF NOT EXISTS alunos (
    id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL,
    curso_id INT NOT NULL,
    CONSTRAINT fk_alunos_cursos
        FOREIGN KEY (curso_id) REFERENCES cursos(id)
);

INSERT INTO cursos (nome)
SELECT 'Informática'
WHERE NOT EXISTS (SELECT 1 FROM cursos WHERE nome = 'Informática');

INSERT INTO cursos (nome)
SELECT 'Desenvolvimento Web'
WHERE NOT EXISTS (SELECT 1 FROM cursos WHERE nome = 'Desenvolvimento Web');

INSERT INTO cursos (nome)
SELECT 'Administração'
WHERE NOT EXISTS (SELECT 1 FROM cursos WHERE nome = 'Administração');

INSERT INTO alunos (nome, email, curso_id)
SELECT 'João', 'joao@gmail.com', cursos.id
FROM cursos
WHERE cursos.nome = 'Informática'
AND NOT EXISTS (SELECT 1 FROM alunos WHERE email = 'joao@gmail.com');

INSERT INTO alunos (nome, email, curso_id)
SELECT 'Pedro', 'pedro@gmail.com', cursos.id
FROM cursos
WHERE cursos.nome = 'Desenvolvimento Web'
AND NOT EXISTS (SELECT 1 FROM alunos WHERE email = 'pedro@gmail.com');

INSERT INTO alunos (nome, email, curso_id)
SELECT 'Lucas', 'lucas@gmail.com', cursos.id
FROM cursos
WHERE cursos.nome = 'Administração'
AND NOT EXISTS (SELECT 1 FROM alunos WHERE email = 'lucas@gmail.com');
