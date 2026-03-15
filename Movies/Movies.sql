CREATE TABLE usuario (
    apelido_usuario VARCHAR(50) PRIMARY KEY,
    nome_usuario VARCHAR(100),
    email_usuario VARCHAR(100),
    cpf_usuario VARCHAR(14),
    data_nascimento_usuario DATE,
    senha_usuario VARCHAR(255)
);

CREATE TABLE tipo_filme (
    id_tipo_filme INT IDENTITY(1,1) PRIMARY KEY,
    nome_tipo_filme VARCHAR(50)
);

CREATE TABLE filme (
    id_filme INT IDENTITY(1,1) PRIMARY KEY,
    nome_filme VARCHAR(100),
    descricao_filme TEXT,
    diretor_filme VARCHAR(100),
    ano_lancamento_filme INT,
    duracao_filme INT,
    id_tipo_filme INT,
    FOREIGN KEY (id_tipo_filme) REFERENCES tipo_filme(id_tipo_filme)
);

CREATE TABLE preferencia_usuario (
    id_preferencia INT IDENTITY(1,1) PRIMARY KEY,
    apelido_usuario VARCHAR(50),
    id_tipo_filme INT,
    FOREIGN KEY (apelido_usuario) REFERENCES usuario(apelido_usuario),
    FOREIGN KEY (id_tipo_filme) REFERENCES tipo_filme(id_tipo_filme)
);

CREATE TABLE notificacao_email (
    id_notificacao INT IDENTITY(1,1) PRIMARY KEY,
    apelido_usuario VARCHAR(50),
    id_filme INT,
    data_notificacao DATETIME,
    FOREIGN KEY (apelido_usuario) REFERENCES usuario(apelido_usuario),
    FOREIGN KEY (id_filme) REFERENCES filme(id_filme)
);