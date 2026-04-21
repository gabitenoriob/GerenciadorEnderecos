CREATE DATABASE GerenciadorEnderecos;
GO

USE GerenciadorEnderecos;
GO

CREATE TABLE Usuarios (
    Id       INT IDENTITY(1,1) PRIMARY KEY,
    Nome     NVARCHAR(100)  NOT NULL,
    Usuario  NVARCHAR(50)   NOT NULL UNIQUE,
    Senha    NVARCHAR(256)  NOT NULL  -- armazenar hash (SHA256 ou bcrypt)
);
GO

CREATE TABLE Enderecos (
    Id          INT IDENTITY(1,1) PRIMARY KEY,
    Cep         NVARCHAR(9)    NOT NULL,
    Logradouro  NVARCHAR(200)  NOT NULL,
    Complemento NVARCHAR(100)  NULL,
    Bairro      NVARCHAR(100)  NOT NULL,
    Cidade      NVARCHAR(100)  NOT NULL,
    Uf          NVARCHAR(2)    NOT NULL,
    Numero      NVARCHAR(20)   NOT NULL,
    UsuarioId   INT            NOT NULL,
    CONSTRAINT FK_Enderecos_Usuarios FOREIGN KEY (UsuarioId)
        REFERENCES Usuarios(Id) ON DELETE CASCADE
);
GO

CREATE INDEX IX_Enderecos_UsuarioId ON Enderecos(UsuarioId);
GO

=INSERT INTO Usuarios (Nome, Usuario, Senha)
VALUES (
    'Admin',
    'admin',
    '8d969eef6ecad3c29a3a629280e686cf0c3f5d5a86aff3ca12020c923adc6c92'
);
GO