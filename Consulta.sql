/*criar tabela*/

CREATE TABLE cliente (
idCliente INT PRIMARY KEY AUTO_INCREMENT, 
nomeCliente VARCHAR(50) NOT NULL,
cpf CHAR (11) NOT NULL UNIQUE,
celular CHAR(11) NOT NULL,
email VARCHAR(50) NOT NULL,
cidade VARCHAR(50) NOT NULL,
estado CHAR(2) NOT NULL,
cep CHAR (8),
tipoLogradouro VARCHAR (15) NOT NULL,
nomeLogradouro VARCHAR (60) NOT NULL,
numero VARCHAR (6) NOT NULL,
complemento VARCHAR (30)
)


/*exclui a tabela e os respectivos dados*/
DROP TABLE cliente

/*criando tabela sem fk */

CREATE TABLE contatoTelefonico (
idContatoTelefonico INT PRIMARY KEY,
idCliente INT NOT NULL, /* deveria ser uma fk*/
ddi VARCHAR(5) NOT NULL,
ddd VARCHAR (5) NOT NULL,
numero CHAR(9) NOT NULL

)

/*Alterando a tabela anterior adicionando a fk*/

ALTER TABLE contatotelefonico
ADD CONSTRAINT fk_contatoTelefonico_Cliente
FOREIGN KEY (idCliente) REFERENCES cliente(idCliente)

/*criando tabela com fk*/

CREATE TABLE Animal (
idAnimal INT PRIMARY KEY AUTO_INCREMENT,
idCliente INT NOT NULL,
nomeAnimal VARCHAR(50) NOT NULL,
especie VARCHAR(50) NOT NULL,
raca VARCHAR(50) NOT NULL, 
peso DECIMAL(5,2),
porte CHAR(1),
sexo CHAR(1),
anoNascimento INT NOT NULL,
CONSTRAINT ck_sexoAnimal CHECK (sexo = 'M' OR sexo ='F'),
CONSTRAINT ck_porteAnimal CHECK (porte IN ('P', 'M', 'G')), 
CONSTRAINT fk_Animal_Cliente FOREIGN KEY (idCliente) REFERENCES cliente(idCliente)
)

CREATE TABLE TipoServico(
idTipoServico INT PRIMARY KEY AUTO_INCREMENT,
nomeServico VARCHAR(50),
valor DECIMAL (10,2)
)

CREATE TABLE Veterinario(
idVeterinario INT PRIMARY KEY AUTO_INCREMENT,
nomeVeterinario VARCHAR(50) NOT null,
crmv VARCHAR(20) NOT NULL UNIQUE,
celular CHAR(11) NOT null,
especialidade VARCHAR(50)
)

CREATE TABLE Consulta(
idConsulta INT PRIMARY KEY AUTO_INCREMENT,
idAnimal INT NOT null,
idVeterinario INT NOT NULL,
dataHora DATETIME NOT null,
pago BIT NOT NULL,
formaPagto VARCHAR(50) NOT null,
qtdVezes TINYINT,
valorTotal DECIMAL (10,2) NOT NULL,
valorPago DECIMAL (10,2),
CONSTRAINT fk_consultaAnimal FOREIGN KEY (idAnimal) REFERENCES Animal(idAnimal),
CONSTRAINT fk_ConsultaVeterinario FOREIGN KEY (idVeterinario) REFERENCES veterinario (idVeterinario)
)

CREATE TABLE ConsultaTiposervico(
idConsultaTipoServico INT PRIMARY KEY auto_increment,
idConsulta INT NOT NULL,
idTipoServico INT NOT NULL,
valorServico DECIMAL (10,2) NOT NULL,
CONSTRAINT fk_idConsultaTipoServicoConsulta FOREIGN KEY (idConsulta) REFERENCES Consulta(idConsulta),
CONSTRAINT fk_idConsultaTipoServicoTipoServico FOREIGN KEY(idTipoServico) REFERENCES TipoServico(idTipoServico)
)

ALTER TABLE contatoTelefonico
MODIFY idContatoTelefonico INT NOT NULL AUTO_INCREMENT;

INSERT INTO contatotelefonico (idCliente, ddi, ddd, numero)
VALUES 
(1, '55', '13', '997045577'),
(2, '55', '13', '997045588'),
(3, '55', '13', '997045599');

INSERT INTO animal (idCliente, nomeAnimal, especie, raca, peso, porte, sexo, anoNascimento)
VALUES
(1, 'Bidu', 'Cachoro', 'Beagle', 12, 'M', 'M', 2020),
(2, 'Penelope', 'Gato', 'Frajola', 8.82, 'M', 'F', 2021),
(2, 'Fran', 'Cachorro', 'Chihuahua', 6, 'P', 'F', 2006),
(3, 'Tom', 'Gato', 'Vira-lata', 9.5, 'M', 'M', 2019);


INSERT INTO veterinario
(nomeVeterinario, crmv, celular, especialidade)
VALUES
('Gabriel da Silva', '13076/SP', '13996676512', 'Patologia Veterinaria'),
('Pamela Silveira', '32013/SP', '11991376982', 'Cirugia Veterinaria'),
('Bruna Gomes', '60491/BA', '85996676512', 'Dermatologia Veterinaria');

INSERT INTO veterinario
(nomeVeterinario, crmv, celular, especialidade)
VALUES 
('Hugo Costa', '12345SP','13988745265','Cirurgia Veterinaria'),
('Cristina Mendes','54321RJ', '219854615322', 'Ortopedia Veterinaria'),
('José Manuel Lopez Mendonza', '54874SP', '1398565412', 'Cardiologia Veterinaria');


INSERT INTO tiposervico (nomeServico, valor)
VALUES 
('Banho/Tosa', 90.00),
('Castração', 500.00),
('Vacina', 150.00),
('MicroChipagem', 300.00),
('Ultrasom', 350.00);

INSERT INTO consulta
(idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
VALUES
(
(SELECT idAnimal FROM animal WHERE nomeAnimal = 'Bidu'),
1,
NOW(),
1,
'Cartão',
1,
150.00,
150.00
);
INSERT INTO consulta
(idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
VALUES
(
(SELECT idAnimal FROM animal WHERE nomeAnimal = 'Bidu'),
1,
NOW(),
1,
'Pix',
1,
90.00,
90.00
);

INSERT INTO consultatiposervico 
(idconsulta, idTipoServico, valorServico)
VALUES
(1,3,150.00),
(2,1,90.00);

INSERT INTO consulta (idanimal, idVeterinario, datahora, pago, formapagto, qtdvezes, valortotal, valorpago)
VALUES
(1, 5, '2026-03-10 14:30:00', 0, 'Dinheiro', '0', 90.00, NULL),
(2, 5, '2026-01-25 09:00:00', 1, 'Pix', '0', 150.00, 150.00), 
(3, 5, '2026-03-29 18:00:00', 0, 'Crédito', '2', 300.00, NULL);
INSERT INTO consultatiposervico (idconsulta,idtiposervico, valorservico)
VALUES
(3, 1, 90.00), 
(4, 3, 150.00), 
(5, 4, 300.00)


INSERT INTO consulta (idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
VALUES
(2, 6, '2026-03-03 10:00', 1, 'PIX', 1, 350.00, 350.00),
(3, 6, '2026-03-04 12:00', 1, 'Credito', 2, 150.00, 150.00)

INSERT INTO consultatiposervico(idConsulta, idTipoServico, valorServico)
VALUES
(6, 5, 350.00),
(7, 3, 150.00)

insert into consulta(idAnimal, idVeterinario, dataHora, pago, formaPagto, qtdVezes, valorTotal, valorPago)
values
(1, 4, '2026-03-14 13:00:00', 'S', 'dinheiro', 1,'300.00', '300.00'),
(2, 6, '2026-03-14 16:30:00', 'S', 'credito', 3,'300.00', '300.00'),
(4, 6, '2026-03-17 08:10:00', 'S', 'pix', 1, '150.00', '150.00');

insert into consultatiposervico(idConsulta, valorServico, idTipoServico)
values
(8,'300.00',4),
(9,'300.00',4),
(10,'150.00',3);

/*Join*/

SELECT * FROM veterinario;
SELECT * FROM animal;
SELECT * from consultatiposervico;
SELECT * from tiposervico ;
SELECT * FROM consulta;

SELECT nomeCliente, ddi, ddd, contatoTelefonico.numero 
FROM cliente
INNER JOIN contatotelefonico ON cliente.idCliente = contatoTelefonico.idCliente


/*Listar
Data Consulta,
Nome Animal,
Nome Cliente,
Nome do Veterinário de todas as consultas realizadas*/

SELECT consulta.dataHora, 
		 a.nomeAnimal,
		 c.nomeCliente,
		 veterinario.nomeVeterinario
FROM cliente c
INNER JOIN animal a
ON c.idCliente = a.idCliente
INNER JOIN consulta
ON a.idAnimal = consulta.idAnimal
INNER JOIN veterinario
ON consulta.idVeterinario = veterinario.idVeterinario









