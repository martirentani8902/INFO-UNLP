program ejercicio13;
const
    DF = 20;
type
    Pnodo = ^nodo;
    nodo = record
        dato: integer;
        sig: Pnodo;
    end;

    TVector = array[1..DF] of integer;

function ContarNodos(lista: Pnodo): integer;
begin
    if lista = nil then
        ContarNodos:= 0
    else
        ContarNodos:= ContarNodos(lista^.sig) + 1;
end;

function ContarPositivos(const v: TVector; dl: integer): integer;
begin
    if dl = 0 then
        ContarPositivos:= 0
    else begin
        if v[dl] > 0 then
            ContarPositivos:= ContarPositivos(v, dl-1) + 1
        else
            ContarPositivos:= ContarPositivos(v, dl-1);
    end;    
end;

procedure ImprimirAlReves(lista: PNodo);
begin
    if lista <> nil then begin
        ImprimirAlReves(lista^.sig);
        writeln(lista^.dato);
    end;
end;