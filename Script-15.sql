CREATE SCHEMA IF NOT EXISTS SALAM;

CREATE TABLE IF NOT EXISTS SALAM.mahasiswas (
    id SERIAL PRIMARY KEY,
    nim VARCHAR(10) UNIQUE NOT NULL,
    nama VARCHAR(50) NOT NULL,
    umur INT CHECK (umur BETWEEN 18 AND 25)
);

INSERT INTO SALAM.mahasiswas (nim, nama, umur)
VALUES 
    ('1247050088', 'Erlita', 20),
    ('1232050169', 'Amelia', 25)
ON CONFLICT (nim) DO NOTHING;

SELECT * FROM SALAM.mahasiswas;
