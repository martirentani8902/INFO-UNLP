program ejercicio13;
type
    Pnodo = ^nodo;
    nodo = record
        dato: integer;
        sig: Pnodo;
    end;

procedure AgregarAdelante(var lista: Pnodo; dato: integer);
var
    nuevo: Pnodo;
begin
    new(nuevo);
    nuevo^.dato:= dato;
    nuevo^.sig:= lista;
    lista:= nuevo;
end;


procedure RecorrerLista(lista: Pnodo);
var
    pos: integer;
    contador: integer;
begin
    contador:= 0;
    pos:= 0;
    while (lista <> nil) do begin
        pos:= pos + 1;
        writeln('Numero ', pos,': ', lista^.dato);
        if (lista^.dato > 15) then
            contador:= contador + 1;
        lista:= lista^.sig;
    end;
    writeln('La cantidad de numeros mayores que 15 es: ',contador);
end;

procedure EliminarPrimero(var lista: Pnodo);
var
    aux: Pnodo;
begin
    if (lista <> nil) then begin
        aux:= lista^.sig;
        dispose(lista);
        lista:= aux;
    end;
end;

procedure AgregarAlFinal(var lista: Pnodo; numero: integer);
var
    nuevo, aux: Pnodo;
begin
    new(nuevo);
    nuevo^.dato:= numero;
    nuevo^.sig:= nil;
    if (lista = nil) then
        lista:= nuevo
    else begin
        aux:= lista;
        while (aux^.sig <> nil) do
            aux:= aux^.sig;
        aux^.sig:= nuevo;
    end;
end;

procedure EliminarValor(var lista: PNodo; numero: LongInt);
var
  anterior, actual: PNodo;
  encontrado: Boolean;
begin
  anterior := nil;
  actual := lista;
  encontrado := False;

  while (actual <> nil) and (not encontrado) do
  begin
    if actual^.dato = numero then
      encontrado := True
    else
    begin
      anterior := actual;
      actual := actual^.sig;
    end;
  end;

  if encontrado then
  begin
    if anterior = nil then
      EliminarPrimero(lista)
    else
    begin
      anterior^.sig := actual^.sig;
      dispose(actual);
    end;
  end;
end;


procedure EliminarOcurrencias(var lista: Pnodo; numero: integer);
var
    anterior, actual: Pnodo;
    encontre: boolean;
begin
    anterior:= nil;
    actual:= lista;
    while (actual <> nil) do begin
        encontre:= false;
        while (actual <> nil) and (not encontre) do begin
            encontre:= actual^.dato = numero;
            if not encontre then begin
                anterior:= actual;
                actual:= actual^.sig;
            end;
        end;
        if encontre then begin
            if (anterior = nil) then
                EliminarPrimero(lista)
            else begin
                anterior^.sig:= actual^.sig;
                dispose(actual);
                actual:= anterior^.sig;
            end;
        end;
    end;
end;

procedure InsertarOrdenado(var lista: Pnodo; numero: integer);
var
    anterior, actual, nuevo: Pnodo;
    encontre: boolean;
begin
    if (lista = nil) then
        AgregarAdelante(lista, numero)
    else begin
        encontre:= false;
        anterior:= nil;
        actual:= lista;
        while (actual <> nil) and (not encontre) do begin
            encontre:= numero <= actual^.dato;
            if not encontre then begin
                anterior:= actual;
                actual:= actual^.sig;
            end;
        end;
        if (anterior = nil) then
            AgregarAdelante(lista, numero)
        else begin
            new(nuevo);
            nuevo^.dato:= numero;
            anterior^.sig:= nuevo;
            nuevo^.sig:= actual;
        end;
    end;
end;


procedure LiberarLista(var lista: Pnodo);
begin
    while (lista <> nil) do
        EliminarPrimero(lista);
end;

procedure ImprimirLista(lista: Pnodo);
begin
    while (lista <> nil) do begin
        writeln('Codigo: ',lista^.dato);
        lista:= lista^.sig;
    end;
end;

var
    codigo, codigoEliminar: integer;
    lista: pNodo;
begin
    lista:= nil;
    write('Ingrese el codigo del producto: ');
    readln(codigo);
    while (codigo <> 0) do begin
        InsertarOrdenado(lista, codigo);
        write('Ingrese el codigo del producto: ');
        readln(codigo);
    end;
    write('Ingrese el codigo del producto a eliminar de la lista: ');
    readln(codigoEliminar);
    EliminarOcurrencias(lista, codigoEliminar);
    ImprimirLista(lista);
    LiberarLista(lista);
end.