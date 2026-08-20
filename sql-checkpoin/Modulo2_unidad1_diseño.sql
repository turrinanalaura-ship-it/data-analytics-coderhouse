--MODULO2_UNIDAD1_DISEÑO.SQL--
--CREATE TABLE CLIENTES--
ID Clientes: 
  --INT: Numerico entero estandar
--IDENTITY: Autoincremental para unicidad automatica
--PRIMARY KEY: Identificador unico y not null
Nombre:
  --VARCHAR (100) Longitud adecuada para nombre de personas
--NOT NULL: No se permite Cliente sin nombre
  Perfil_bio:
  --TEXT: Texto mas largos 
  --NOT NULL: Por necesidades del negocio se requiere esta informacion
  Fecha_registro:
  --DATE: Almacena solo la fecha
  --NOT NULL: Todo registro debe tener fecha cierta
  
CREATE TABLE Clientes(
Id_Cliente INT not null IDENTITY PRIMARY KEY,
Nombre VARCHAR(100) NOT NULL,
Perfil_bio TEXT NOT NULL,
Fecha_registro DATE NOT NULL
)
--CREATE TABLE PRODUCTOS--
  Id_Producto: 
  --INT:clave primaria entera
  --PRIMARY KEY: Identificador unico. No requiere autoincremental
  --NOT NULL: No se permite producto sin identificacion
  Descripcion:
  -- TEXT: Descripciones largas
  --NOT NULL: se requiere esta informacion
  Precio::
  --DECIMAL: Precision exacta de hasta 10 digitos y 2 decimales
  --NOT NULL: Ningun producto tiene que carecer de precio
  Activo:
  --VARCHAR(10): Almacena descripciones cortas
  --NOT NULL: Informacion requerida necesariamente para el negocio
  ID_Cliente:
  --INT:Coincide con el tipo de dato de la clave primaria
  --FOREIGN KEY:vincula al producto con el cliente
  --NOT NULL: Todo producto debe estar asociado al cliente
  
CREATE TABLE Productos(
Id_Producto INT NOT NULL PRIMARY KEY,
Descripcion TEXT NOT NULL,
Precio DECIMAL (10,2) NOT NULL,
Activo VARCHAR (10) NOT NULL, 
Id_Cliente INT not null FOREIGN KEY REFERENCES Clientes (Id_Cliente)
)
