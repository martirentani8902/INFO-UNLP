program ejercicio7;
const
    DF = 20;
type
    TVector = array[1..DF] of integer;

procedure CargarVector(var v: TVector; var dl: integer);
var
    num: integer;
begin
    dl:= 0;
    write('Ingrese un numero: ');
    readln(num);
    while (num <> 0) and (dl < DF) do begin
        dl:= dl + 1;
        v[dl]:= num;
        if (dl < DF) then begin
            write('Ingrese un numero: ');
            readln(num);
        end
    end;
end;

procedure MostrarVector(const v: TVector; const dl: integer);
var
    i: integer;
begin
    for i:= 1 to dl do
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

procedure EliminarPorValor(var v: TVector;
                           var dl: integer;
                           const num: integer;
                           var exito: boolean);
var
    posicion_buscado: integer;
begin
    posicion_buscado := BuscarElemento(v, dl, num);
    EliminarElemento(v, dl, posicion_buscado, exito);
end;


function BuscarElementoBinario(const v: TVector;
                               const dl, num: integer): integer;
var
    pri, ult, medio: integer;
    encontre: boolean;
begin
    encontre := false;
    pri := 1;
    ult := dl;

    while (pri <= ult) and (not encontre) do begin
        medio := pri + (ult - pri) div 2;

        if (num > v[medio]) then
            pri := medio + 1
        else
            if (num < v[medio]) then
                ult := medio - 1
            else
                encontre := true;
    end;

    if encontre then
        BuscarElementoBinario := medio
    else
        BuscarElementoBinario := 0;
end;




function BuscarPosicionInsercion(const v: TVector;
                                const dl, num: integer): integer;
var
    pos: integer;
    parar: boolean;
begin
    parar := false;
    pos := 1;

    while (pos <= dl) and (not parar) do begin
        if num > v[pos] then
            pos := pos + 1
        else
            parar := true;
    end;

    BuscarPosicionInsercion := pos;
end;       


function BuscarPosicionInsercionBinaria(const v: TVector;
                                       const dl, num: integer): integer;
var
    pri, ult, medio: integer;
begin
    pri := 1;
    ult := dl;

    while (pri <= ult) do begin
        medio := pri + (ult - pri) div 2;

        if num > v[medio] then
            pri := medio + 1
        else
            ult := medio - 1;
    end;

    BuscarPosicionInsercionBinaria := pri;
end;



procedure InsertarOrdenado(
    var v:TVector; 
    var dl: integer; 
    const num: integer; 
    var exito: boolean);
var
    pos_buscado: integer;
begin
    pos_buscado:= BuscarPosicionInsercionBinaria(v, dl, num);
    InsertarElemento(v, dl, num, pos_buscado, exito);
end;


procedure Intercambiar(var a, b: integer);
var
    aux: integer;
begin
    aux:= a;
    a:= b;
    b:= aux;
end;

function BuscarPosicionMinimo(const v: TVector; const pri, ult: integer): integer;
var
    pos_min, i: integer;
begin
    pos_min:= pri;
    for i:= pri + 1 to ult do begin
        if v[i] < v[pos_min] then
            pos_min:= i;
    end;
    BuscarPosicionMinimo:= pos_min;
end;

procedure OrdenarPorSeleccion(var v:TVector; const dl: integer);
var
    i, pos_min: integer;
begin
    for i:= 1 to (dl - 1) do begin
        pos_min:= BuscarPosicionMinimo(v, i, dl);
        if (pos_min <> i) then
            Intercambiar(v[i], v[pos_min]);
    end;
end;

procedure OrdenarPorInsercion(var v:TVector; const dl: integer);
var
    aux, i, j, pos: integer;
    parar: boolean;
begin
    for i:= 2 to dl do begin
        aux:= v[i];
        j:= i - 1;
        while (j >= 1) and (v[j] > aux) do begin
            v[j+1]:= v[j];
            j:= j - 1;
        end;
        v[j+1]:= aux;
    end;
end;
