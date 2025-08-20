CREATE TABLE Atores(
id INT PRIMARY KEY,
PrimeiroNome VARCHAR(20) NULL,
UltimoNome VARCHAR(20) NULL ,
Genero VARCHAR(1) NULL
);
INSERT INTO Atores (id, PrimeiroNome, UltimoNome, Genero) VALUES
(1, 'Carlos', 'Silva', 'M'),
(2, 'Ana', 'Souza', 'F'),
(3, 'Pedro', 'Almeida', 'M'),
(4, 'Juliana', 'Costa', 'F'),
(5, 'Lucas', 'Pereira', 'M');

CREATE TABLE ElencoFilme(
id INT PRIMARY KEY,
idAtor INT,
idFilme INT,
Papel VARCHAR(30)
);
INSERT INTO ElencoFilme (id, idAtor, idFilme, Papel) VALUES
(1, 1, 101, 'Protagonista'),
(2, 2, 101, 'Co-Protagonista'),
(3, 3, 102, 'Antagonista'),
(4, 4, 103, 'Coadjuvante'),
(5, 5, 104, 'Figurante');


CREATE TABLE Filmes(
id INT PRIMARY KEY,
Nome VARCHAR(50),
Ano INT,
Duracao INT
);
INSERT INTO Filmes (id, Nome, Ano, Duracao) VALUES
(101, 'De Volta para o Futuro', 1985, 116),
(102, 'Titanic', 1997, 195),
(103, 'Matrix', 1999, 136),
(104, 'Clube da Luta', 1999, 139),
(105, 'O Senhor dos Anéis', 2001, 178);

CREATE TABLE FilmesGenero(
id INT PRIMARY KEY,
idGenero INT,
idFilme INT
);
INSERT INTO FilmesGenero (id, idGenero, idFilme) VALUES
(1, 1, 101),  -- Ex: 1 = Ficção Científica, filme 101
(2, 2, 102),  -- Ex: 2 = Romance, filme 102
(3, 3, 103),  -- Ex: 3 = Ação, filme 103
(4, 4, 104),  -- Ex: 4 = Drama, filme 104
(5, 1, 105);  -- Ex

CREATE TABLE Generos(
id INT PRIMARY KEY,
Genero VARCHAR(20)
);
INSERT INTO Generos (id, Genero) VALUES
(1, 'Ficção Científica'),
(2, 'Romance'),
(3, 'Ação'),
(4, 'Drama'),
(5, 'Mistério');

SELECT nome, ano FROM FILME;

SELECT nome, ano FROM FILME ORDER BY ano ASC;

SELECT nome, ano, duracao 
FROM FILME 
WHERE nome = 'De Volta para o Futuro';

SELECT nome, ano 
FROM FILME 
WHERE ano = 1997;


SELECT nome, ano 
FROM FILME 
WHERE ano > 2000;


SELECT nome, duracao 
FROM FILME 
WHERE duracao > 100 AND duracao < 150 
ORDER BY duracao ASC;


SELECT ano, COUNT(*) AS quantidade_filmes 
FROM FILME 
GROUP BY ano 
ORDER BY quantidade_filmes DESC;


SELECT PrimeiroNome, UltimoNome 
FROM ATOR 
WHERE genero = 'Masculino';


SELECT PrimeiroNome, UltimoNome 
FROM ATOR 
WHERE genero = 'Feminino' 
ORDER BY PrimeiroNome ASC;


SELECT f.nome AS Filme, g.nome AS Genero 
FROM FILME f
JOIN FILMESGENERO fg ON f.id = fg.filme_id
JOIN GENERO g ON fg.genero_id = g.id;


SELECT f.nome AS Filme, g.nome AS Genero 
FROM FILME f
JOIN FILMESGENERO fg ON f.id = fg.filme_id
JOIN GENERO g ON fg.genero_id = g.id
WHERE g.nome = 'Mistério';


SELECT f.nome AS Filme, a.PrimeiroNome, a.UltimoNome, e.papel
FROM FILME f
JOIN ELENCO e ON f.id = e.filme_id
JOIN ATOR a ON e.ator_id = a.id;




