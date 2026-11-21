program ejercicio10.pas;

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

procedure OrdenarSeleccion(var v: vector; dl: integer);
var
    i, j, posMin, aux: integer;
begin
    for i := 1 to dl - 1 do begin
        posMin:= i;
        for j:= i + 1 to dl do begin
            if (v[j] < v[posMin]) then begin
                posMin:= j;
            end;
        end;
        if (posMin <> i) then begin
            aux:= v[i];
            v[i]:= v[posMin];
            v[posMin]:= aux;
        end;
    end;
end;

var