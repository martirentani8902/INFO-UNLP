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


function BuscarOcurrencias(v: vector; dl, buscado: integer): integer;
var
    i, cantidad: integer;
begin
    cantidad:= 0;
    for i:= 1 to dl do begin
        if (v[i] = buscado) then
            cantidad:= cantidad + 1
    end;
    BuscarOcurrencias:= cantidad;
end;

var
    numeros: vector;
    dl, numBuscado, ocurrencias: integer;
begin
    CargarVector(numeros,dl);
    write('Ingrese un numero a buscar: ');
    readln(numBuscado);
    ocurrencias:= BuscarOcurrencias(numeros, dl, numBuscado);
    writeln('El numero buscado aparece ', ocurrencias,' veces en el arreglo.');
end.