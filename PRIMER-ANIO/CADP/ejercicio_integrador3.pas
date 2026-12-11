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

procedure CargarIncidente(var i: incidente; const id: integer);
var
    num: integer;
begin
    i.id:= id;
    write('Codigo del servidor afectado: ');
    readln(i.cod_servidor);
    write('Descripcion: ');
    readln(i.descripcion);
    write('Severidad (1 a 5): ');
    readln(i.severidad);
    write('Duracion (minutos): ');
    readln(i.duracion);
    write('Resuelto? 1) Si 2) No: ');
    readln(num);
    i.resuelto:= num = 1;
end;


procedure CargarIncidentes(var L: PNodo);
var
    i: incidente;
    id: integer;
begin
    writeln('------CARGA DE INCIDENTES------');
    writeln();
    writeln('INGRESE LOS DATOS DEL INCIDENTE:');
    write('ID: ');
    readln(id);
    while (id <> 0) do begin
        CargarIncidente(i, id);
        InsertarOrdenado(L, i);
        writeln();
        writeln('INGRESE LOS DATOS DEL INCIDENTE:');
        write('ID: ');
        readln(id);
    end;
end;



procedure ProcesarIncidentes(L: PNodo);
var
    cant_pendientes, duracion_criticos, id_max, max_duracion: integer;
    i: incidente;
begin
    if (L <> nil) then begin
        i:= L^.dato;
        if (not i.resuelto) then
            cant_pendientes:= 1
        else
            cant_pendientes:= 0;
        if (i.severidad = 5) then
            duracion_criticos:= i.duracion
        else
            duracion_criticos:= 0;
        id_max:= i.id;
        max_duracion:= i.duracion;
        L:= L^.sig;
        while (L <> nil) do begin
            i:= L^.dato;
            if (not i.resuelto) then
                cant_pendientes:= cant_pendientes + 1;
            if (i.severidad = 5) then
                duracion_criticos:= duracion_criticos + i.duracion;
            if (i.duracion > max_duracion) then begin
                id_max:= i.id;
                max_duracion:= i.duracion;
            end;
            L:= L^.sig;
        end;
        writeln('FIN DEL PROCESAMIENTO');
        writeln();
        writeln('Cantidad de incidentes pendientes de resolucion: ', cant_pendientes);
        writeln('Duracion acumulada de incidentes criticos: ', duracion_criticos);
        writeln('ID del incidente de mayor duracion: ', id_max);
    end
    else
        writeln('No hay incidentes para procesar');
end;



procedure ModificarIncidente(L: PNodo);
var
    id_buscado: integer;
    encontre: boolean;
begin
    encontre:= false;
    write('Ingrese el ID del incidente a resolver: ');
    readln(id_buscado);
    while (L <> nil) and (not encontre) do begin
        encontre:= L^.dato.id = id_buscado;
        if encontre then
            L^.dato.resuelto:= true
        else
            L:= L^.sig;
    end;
    if not encontre then
        writeln('No se encontro el incidente');
end;


procedure EliminarIncidente(var L: PNodo);
var
    actual, anterior: PNodo;
    id_buscado: integer;
    es_mayor, encontre: boolean;
begin
    es_mayor:= false;
    encontre:= false;
    write('Ingrese el ID del incidente a eliminar: ');
    readln(id_buscado);
    actual:= L;
    anterior:= nil;
    while (actual <> nil) and (not encontre) and (not es_mayor) do begin
        encontre:= actual^.dato.id = id_buscado; 
        if not encontre then begin
            es_mayor:= actual^.dato.id > id_buscado;
            if not es_mayor then begin
                anterior:= actual;
                actual:= actual^.sig;
            end;
        end;
    end;
    if encontre then begin
        if (anterior <> nil) then
            anterior^.sig:= actual^.sig
        else
            L:= L^.sig;
        dispose(actual);
        writeln('Se elimino el incidente con ID ',id_buscado);
    end
    else
        writeln('No se encontro el incidente');
end;


procedure AgregarAlFinal(var L: PNodo, const i: incidente);
var
    actual, nuevo: PNodo;
begin
    new(nuevo);
    nuevo^.dato:= i;
    nuevo^.sig:= nil;
    if (L = nil) then
        L:= nuevo
    else begin
        actual:= L;
        while (actual^.sig <> nil) do
            actual:= actual^.sig;
        actual^.sig:= nuevo;
    end;
end;


procedure GenerarNuevaLista(L: PNodo; var L2: PNodo);
begin
    while (L <> nil) do begin
        if (L^.dato.severidad = 5) and (not L^.dato.resuelto) then
            AgregarAlFinal(L2, L^.dato);
        L:= L^.sig;
    end;
end;

procedure ImprimirIncidente(const i: incidente);
begin
    writeln('ID: ', i.id);
    writeln('Codigo servidor: ',i.cod_servidor);
    writeln('Descripcion: ', i.descripcion);
    writeln('Severidad: ', i.severidad);
    writeln('Duracion (minutos): ', i.duracion);
    if i.resuelto then
        writeln('Resuelto: SI')
    else
        writeln('Resuelto: NO')
end;

procedure ImprimirLista(L: PNodo);
begin
    writeln('----LISTA DE INCIDENTES----');
    writeln();
    while (L <> nil) do begin
        ImprimirIncidente(L^.dato);
        L:= L^.sig;
        writeln();
    end;
end;


procedure LiberarLista(var L: PNodo);
var
    actual: PNodo;
begin
    while (L <> nil) do begin
        actual:= L;
        L:= L^.sig;
        dispose(actual);
    end;
end;

var
    L, L2: PNodo;
begin
    L:= nil;
    CargarIncidentes(L);
    ProcesarIncidentes(L);
    ModificarIncidente(L);
    EliminarIncidente(L);
    L2:= nil;
    GenerarNuevaLista(L, L2);
    ImprimirLista(L);
    ImprimirLista(L2);
    LiberarLista(L);
    LiberarLista(L2);
end.