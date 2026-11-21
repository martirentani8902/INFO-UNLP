program ejercicio7;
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

procedure CalcularMaximo(v: vector; dl: integer; var max: integer);
var
    i:integer;
begin
    max:= v[1];
    for i:= 2 to dl do begin
        if (v[i] > max) then
            max:= v[i];
    end;
end;

procedure ImprimirVector(v: vector; dl: integer);
var
    i: integer;
begin
    for i:= 1 to dl do
        writeln('Numero en la posicion ',i,': ',v[i]);
end;

var
    dl, max: integer;
    numeros: vector;
begin
    CargarVector(numeros, dl);
    if (dl > 0) then begin
        CalcularMaximo(numeros, dl, max);
        writeln('El mayor numero introducido es: ', max);
    end
    else
        writeln('No se puede calcular maximo por que no se introdujeron numeros');
    ImprimirVector(numeros,dl);
end.