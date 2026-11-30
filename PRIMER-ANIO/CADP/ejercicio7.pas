program ejercicio7;
const
<<<<<<< HEAD:PRIMER-ANIO/CADP/Unidad-01/ejercicio7.pas
    DF = 20;
type
    TVector = array[1..DF] of integer;

procedure CargarVector(var v: TVector; var dl: integer);
=======
    DF = 10;
type
    vector = array[1..DF] of integer;

procedure CargarVector(var v:vector; var dl: integer);
>>>>>>> 6082f3e7236436419ee131d23d018f9ff56b5a20:PRIMER-ANIO/CADP/ejercicio7.pas
var
    num: integer;
begin
    dl:= 0;
    write('Ingrese un numero: ');
    readln(num);
<<<<<<< HEAD:PRIMER-ANIO/CADP/Unidad-01/ejercicio7.pas
    while (num <> 0) and (dl < DF) do begin
=======
    while (dl < DF) and (num <> 0) do begin
>>>>>>> 6082f3e7236436419ee131d23d018f9ff56b5a20:PRIMER-ANIO/CADP/ejercicio7.pas
        dl:= dl + 1;
        v[dl]:= num;
        if (dl < DF) then begin
            write('Ingrese un numero: ');
            readln(num);
<<<<<<< HEAD:PRIMER-ANIO/CADP/Unidad-01/ejercicio7.pas
        end
    end;
end;

procedure MostrarVector(const v: TVector; const dl: integer);
=======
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
>>>>>>> 6082f3e7236436419ee131d23d018f9ff56b5a20:PRIMER-ANIO/CADP/ejercicio7.pas
var
    i: integer;
begin
    for i:= 1 to dl do
<<<<<<< HEAD:PRIMER-ANIO/CADP/Unidad-01/ejercicio7.pas
        writeln('Numero en la posicion: ',i,': ',v[i]);
end;

function ObtenerMaximo(const v:TVector; const dl: integer): integer;
var
    max_actual, i: integer;
begin
{Como la precondicion es que dl > 0 podemos establecer el maximo como el primer elemento del vector}
    max_actual:= v[1];
    {Recorremos a partir de la segunda posicion, si el vector tiene un solo elemento no se ejecuta el for}
    for i:= 2 to dl do begin
        if (v[i] > max_actual) then
            max_actual:= v[i];
    end;
    {Devolvemos el maximo obtenido}
    ObtenerMaximo:= max_actual;
end;

procedure AgregarElemento(var v: TVector;
                            var dl: integer; 
                            const num: integer; 
                            var exito: boolean);
begin
    if (dl < DF) then begin
        dl:= dl + 1;
        v[dl]:= num;
        exito:= true;
    end
    else
        exito:= false;
end;

procedure InsertarElemento(var v:TVector; 
                            var dl: integer; 
                            const num: integer; 
                            const pos: integer; 
                            var exito: boolean);
var
    i: integer;
begin
    if (dl < DF) and (pos >= 1) and (pos <= dl + 1) then begin
        for i:= dl downto (pos) do
            v[i+1]:= v[i];
        v[pos]:= num;
        dl:= dl + 1;
        exito:= true;
    end
    else
        exito:= false;
end;

procedure EliminarElemento(var v:TVector; 
                            var dl: integer; 
                            const pos: integer; 
                            var exito: boolean);
var
    i: integer;
begin
    if (pos >= 1) and (pos <= dl) then begin
        for i:= pos to (dl-1) do
            v[i]:= v[i+1]; 
        dl:= dl - 1;
        exito:= true;
    end
    else
        exito:= false;
end;

function BuscarElemento(const v:TVector; 
                        const dl: integer; 
                        const num: integer): integer;
var
    encontre: boolean;
    pos: integer;
begin
    encontre:= false;
    pos:= 1;
    while (pos <= dl) and (not encontre) do begin
        encontre:= v[pos] = num;
        if not encontre then
            pos:= pos + 1;
    end;
    if encontre then
        BuscarElemento:= pos
    else
        BuscarElemento:= 0;
end;

procedure EliminarPorValor(var v:TVector; 
                            var dl:integer; 
                            const num: integer; 
                            var exito: boolean);
                            
=======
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
>>>>>>> 6082f3e7236436419ee131d23d018f9ff56b5a20:PRIMER-ANIO/CADP/ejercicio7.pas
