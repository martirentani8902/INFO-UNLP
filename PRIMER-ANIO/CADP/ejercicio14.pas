program ejercicio13;
type
    Pnodo = ^nodo;
    nodo = record
        dato: integer;
        sig: Pnodo;
    end;

function ContarNodos(lista: Pnodo): integer;
begin
    if lista = nil then
        ContarNodos:= 0
    else
        ContarNodos:= ContarNodos(lista^.sig) + 1;
end;