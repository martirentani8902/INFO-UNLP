program integrador1;

const
    CANT_SERVIDORES = 500;
type
    servidor = record
        codigo: integer;
        nombre: string[30];
        cpu: integer;
        memoria: integer;
        disco: integer;
        estado: boolean;
    end;

    vServidores = array[1..CANT_SERVIDORES] of servidor;

procedure LeerServidor (var s: servidor; var codigo: integer);
var
    estado: integer;
begin
    writeln('Ingrese los datos del servidor:');
    write('Ingrese el codigo: ');
    readln(codigo);
    if (codigo <> 0) then begin
        S.codigo:= codigo;
        write('Ingrese el nombre: ');
        readln(s.nombre);
        write('Ingrese la cantidad de CPU: ');
        readln(s.cpu);
        write('Ingrese la cantidad de memoria RAM (GB): ');
        readln(s.memoria);
        write('Ingrese el espacio de almacenamiento (GB): ');
        readln(s.disco);
        write('Ingrese el estado del servidor 1) Activo 2) Inactivo: ');
        readln(estado);
        s.estado:= estado = 1;
    end;
end;

procedure CargarServidores(var v: vServidores; var dl: integer);
var
    esta: boolean;
    s: servidor;
    codigo, pos: integer;
begin
    dl:= 0;
    LeerServidor(s, codigo);
    while ((codigo <> 0) and (dl < CANT_SERVIDORES)) do begin
        pos:= 1;
        esta:= false;
        while (not esta) and (pos <= dl) do begin 
            esta:= codigo = v[pos].codigo;
            if (not esta) then
                pos:= pos + 1;
        end;
        if not esta then begin
            dl:= dl + 1;
            v[dl]:= s;
        end
        else
            writeln('El servidor ya esta en la lista');
        if (dl < CANT_SERVIDORES) then
            LeerServidor(s, codigo)
        else
            writeln('Lista llena');
    end; 
end;

procedure ProcesarServidores(const v: vServidores; const dl: integer);
var
    cant_activos, ram_activos, mayor_ram, i: integer;
    nombre_activo_ram: string;
    primer_activo: boolean;
begin
    if (dl > 0) then begin
        primer_activo:= false;
        cant_activos:= 0;
        ram_activos:= 0;
        for i:= 1 to dl do begin
            if (v[i].estado = true) then begin
                if (not primer_activo) then begin
                    primer_activo:= true;
                    nombre_activo_ram:= v[i].nombre;
                    mayor_ram:= v[i].memoria;
                end
                else
                    if (v[i].memoria > mayor_ram) then begin
                        mayor_ram:= v[i].memoria;
                        nombre_activo_ram:= v[i].nombre;
                    end;
                cant_activos:= cant_activos + 1;
                ram_activos:= ram_activos + v[i].memoria;
            end;
        end;
        if (primer_activo) then begin
            writeln('La cantidad de servidores activos es: ', cant_activos);
            writeln('La cantidad de RAM total de servidores activos es: ',ram_activos);
            writeln('El nombre del servidor activo con mayor RAM es: ', nombre_activo_ram);
        end
        else
            writeln('No hay servidores activos en el inventario.');
    end
    else
        writeln('No hay datos para procesar')
end;


procedure OrdenarServidores(var v: vServidores; const dl: integer);
var
    i, pos: integer;
    aux: servidor;
    encontre_lugar: boolean;
begin
    for i:= 2 to dl do begin
        pos:= i;
        encontre_lugar:= false;
        aux:= v[pos];
        while (not encontre_lugar) and (pos > 1) do begin
            if (aux.codigo < v[pos-1].codigo) then begin
                v[pos]:= v[pos-1];
                pos:= pos - 1;
            end
            else
                encontre_lugar:= true;
        end;
        if (pos <> i) then
            v[pos]:= aux;
    end;
end;


function BuscarServidor(const v: vServidores; const dl: integer; const codigo_buscado: integer): integer;
var
    pri, medio, ult: integer;
    encontre: boolean;
begin
    pri:= 1;
    ult:= dl;
    medio:= pri + (ult - pri) div 2;
    encontre:= false;
    while (not encontre) and (pri <= ult) do begin
        encontre:= v[medio].codigo = codigo_buscado;
        if (not encontre) then begin
            if (codigo_buscado > v[medio].codigo) then
                pri:= medio + 1
            else
                ult:= medio - 1;
            medio:= pri + (ult - pri) div 2;
        end;
    end;
    if (encontre) then
        BuscarServidor:= medio
    else
        BuscarServidor:= 0;
end;


procedure EliminarServidor(var v: vServidores; var dl: integer; const codigo_buscado: integer);
var
    pos, i: integer;
begin
    pos:= BuscarServidor(v, dl, codigo_buscado);
    if (pos <> 0) then begin
        for i:= pos to (dl - 1) do
            v[i]:= v[i+1];
        dl:= dl - 1;
    end
    else
        writeln('No se encontro el servidor con codigo ', codigo_buscado);
end;

procedure ImprimirServidor(const s: servidor);
begin
    writeln('Codigo: ',s.codigo);
    writeln('Nombre: ',s.nombre);
    writeln('CPU: ',s.cpu);
    writeln('Memoria: ',s.memoria,' GB');
    writeln('Disco: ',s.disco,' GB');
    if (s.estado) then
        writeln('Estado: Activo')
    else
        writeln('Estado: Inactivo');
end;

procedure ImprimirServidores(const v: vServidores; const dl: integer);
var
    i: integer;
begin
    for i:= 1 to dl do begin
        writeln('Servidor ',i,':');
        ImprimirServidor(v[i]);
        writeln();
    end;
end;


var
    v: vServidores;
    dl, codigo_buscado, pos_buscado: integer;
begin
    CargarServidores(v, dl);
    ProcesarServidores(v, dl);
    OrdenarServidores(v, dl);
    ImprimirServidores(v, dl);
    writeln();
    write('Ingrese el codigo del servidor a buscar: ');
    readln(codigo_buscado);
    pos_buscado:= BuscarServidor(v, dl, codigo_buscado);
    if (pos_buscado <> 0) then
        ImprimirServidor(v[pos_buscado])
    else
        writeln('No existe un servidor con codigo ', codigo_buscado);
    writeln();
    write('Ingrese el codigo de un servidor para eliminar: ');
    readln(codigo_buscado);
    EliminarServidor(v, dl, codigo_buscado);
    ImprimirServidores(v, dl);
    writeln();
end.