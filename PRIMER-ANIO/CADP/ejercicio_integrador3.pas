program integrado3;
type

    rango_severidad = 1..5;

    incidente = record
        id: integer;
        cod_servidor: integer;
        descripcion: string[100];
        severidad: rango_severidad;
        duracion: integer;
        resuelto: boolean;
    end;

    PNodo = ^nodo;

    nodo = record
        dato: incidente;
        sig: PNodo;
    end;

procedure InsertarOrdenado(var L: PNodo; constref i: incidente);
var
    nuevo, actual, anterior: PNodo;
    encontre, duplicado: boolean;
begin
    encontre:= false;
    duplicado:= false;
    actual:= L;
    anterior:= nil;
    while (actual <> nil) and (not encontre) and (not duplicado) do begin
        if (i.id < actual^.dato.id) then
            encontre:= true
        else
            if(i.id = actual^.dato.id) then
                duplicado:= true;
        if (not encontre) and (not duplicado) then begin
            anterior:= actual;
            actual:= actual^.sig;
        end;
    end;
    if (not duplicado) then begin
        new(nuevo);
        nuevo^.dato:= i;
        nuevo^.sig:= actual;
        if (anterior = nil) then
            L:= nuevo
        else
            anterior^.sig:= nuevo;
    end
    else
        writeln('El incidente ya esta en la lista');
end;
