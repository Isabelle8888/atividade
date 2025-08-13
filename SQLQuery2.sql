CREATE TABLE Escolas(
	IdAluno INT PRIMARY KEY,
	Nome NVARCHAR(100) NOT NULL,
	DataDeNascimento DATETIME,
);

CREATE TABLE Notas(
	IdNota INT PRIMARY KEY,
	IdAluno INT,
	FOREIGN KEY (IdALuno) REFERENCES Escolas(IdAluno),
	Disciplina NVARCHAR(255) NOT NULL,
	Nota DECIMAL,
);

INSERT INTO Escolas (IdAluno, Nome, DataDeNascimento) VALUES (1,'Isabelle', 26/06)
INSERT INTO Escolas (IdAluno, Nome, DataDeNascimento) VALUES (2,'João', 13/02)

INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (1, 1, 'Biologia', 8)
INSERT INTO Notas (IdNota, IdAluno, Disciplina, Nota) VALUES (2, 2, 'Educação Física', 8)

SELECT * FROM Notas WHERE Nota >= 7
SELECT AVG (Nota) Media FROM Notas
WHERE IdAluno NOT IN (SELECT IdAluno FROM Notas);

SELECT * FROM Escolas
SELECT * FROM Notas