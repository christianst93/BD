CREATE DATABASE academia;

CREATE TABLE cliente (
     id SERIAL PRIMARY KEY,
     nome VARCHAR(150) NOT NULL,
     email VARCHAR(150) UNIQUE,
     data_cadastro DATE DEFAULT CURRENT_DATE
    );

    INSERT INTO cliente (nome, email, data_cadastro)
    VALUES
    ('Christian Torres', 'christian.ds.torres@gmail.com', '2024-07-12'),
    ('Vitoria Kickhofel', 'vitória.kickhofel@gmail.com', '2025-03-17'),
    ('Marcio Torres', 'marcio.torres@gmail.com', '2025-02-23');

    CREATE TABLE plano (
     id SERIAL PRIMARY KEY,
     nome text NOT NULL,
     valor_mensal MONEY check (valor_mensal > '0'::MONEY)
    );

    INSERT INTO plano (nome, valor_mensal) 
    VALUES
    ('Plano Ouro', '120.00'),
    ('Plano Diamante', '179.90'),
    ('Plano Premium', '219.90');

    CREATE TABLE cliente_plano (
      cliente_id INT REFERENCES cliente (id),
      plano_id INT REFERENCES plano (id),
      data_hora_inscricao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
      data_hora_fim TIMESTAMP,
      PRIMARY key (cliente_id, plano_id, data_hora_inscricao)
    );    

    INSERT INTO cliente_plano(cliente_id, plano_id,data_hora_inscricao)
    VALUES
    (1, 3, '2025-03-10 15:24:06'),
    (2, 1, '2025-04-14 19:21:43'),
    (3, 2, '2025-05-24 07:34:32');

    CREATE TABLE instrutor (
        id SERIAL PRIMARY KEY,
        nome VARCHAR(200) NOT NULL,
        data_admissao date DEFAULT CURRENT_DATE
    );

    INSERT INTO instrutor (nome, data_admissao) 
    VALUES
    ('Renato Cariani', '2024-05-21'),
    ('Ramon Dino', '2025-06-13');

    CREATE TABLE aula (
      id SERIAL PRIMARY KEY,
      horario TIME,
      nome VARCHAR(200) NOT NULL,
      instrutor_id INT REFERENCES instrutor (id)
    );
     
    INSERT INTO aula (nome, horario, instrutor_id)
    VALUES
    ('Musculação', '19:00:00', 2),
    ('Boxe', '09:30:00', 1),
    ('Calestenia' , '14:00:00', 2),
    ('MMA', '21:30:00', 1);

    CREATE TABLE cliente_aula (
       cliente_id INT REFERENCES cliente (id),
       aula_id INT REFERENCES aula (id),
       data_hora TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
       presente boolean DEFAULT FALSE,
       PRIMARY key (cliente_id, aula_id,data_hora)
    );
    
    INSERT INTO cliente_aula(cliente_id, aula_id, data_hora, presente)
    VALUES
    (1, 4, '2025-10-23 21:30:00', true),
    (1, 1, '2025-10-17 19:00:00', true),
    (2, 2, '2025-10-24 09:30:00', true),
    (3, 3, '2025-10-15 14:00:00', false);

    
