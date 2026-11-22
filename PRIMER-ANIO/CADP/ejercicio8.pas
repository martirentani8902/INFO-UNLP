program ejercicio8;
const
    DF = 10;
type
    vector = array[1..DF] of integer;

procedure CargarVector(var v:vector; var dl: integer);
var
    num: integer;
begin
    dl:= 0;
    write('Ingrese un numero: ');
    readln(num);
    while (dl < DF) and (num <> 0) do begin
        dl:= dl + 1;
        v[dl]:= num;
        if (dl < DF) then begin
            write('Ingrese un numero: ');
            readln(num);
        end;
    end;
end;


function BuscarPosicion(v: vector; dl, buscado: integer): integer;
var
    encontre: boolean;
    pos: integer;
begin
    pos:= 1;
    encontre:= false;
    while (pos <= dl) and (not encontre) do begin
        encontre:= v[pos] = buscado;
        if (not encontre) then
            pos:= pos + 1;
    end;
    if encontre then
        BuscarPosicion:= pos
    else
        BuscarPosicion:= 0;
end;

var
    numeros: vector;
    dl, numBuscado, posicionBuscado: integer;
begin
    CargarVector(numeros,dl);
    write('Ingrese un numero a buscar: ');
    readln(numBuscado);
    posicionBuscado:= BuscarPosicion(numeros, dl, numBuscado);
    if (posicionBuscado <> 0) then
        writeln('El numero buscado esta en la posicion ', posicionBuscado)
    else
        writeln('El numero buscado no esta en el vector');
end.