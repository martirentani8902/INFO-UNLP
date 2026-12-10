program ejercicio8;
const
    DF = 100;
type
    THardware = record
        cpu: integer;
        ram: integer;
        disco: integer;
    end;

    TMonitoreo = record
        temperatura: real;
        usoCpu: real;
        usoRam: real;
    end;

    TServidor = record
        codigo: integer;
        nombre: string[30];
        activo: boolean;
        hardware: THardware;
        monitoreo: TMonitoreo;
    end;

    TVector = array[1..DF] of TServidor;

procedure LeerServidor(var s: TServidor; const codigo: integer);
var
    num: integer;
begin
    s.codigo:= codigo;
    write('Ingrese el nombre del servidor: ');
    readln(s.nombre);
    write('Ingrese el estado del servidor (activo = 1, inactivo = 2): ');
    readln(num);
    if (num = 1) then
        s.activo := true;
    else
        s.activo := false;
    write('Ingrese la cantidad de CPU del servidor: ');
    readln(s.hardware.cpu);
    write('Ingrese la cantidad de RAM (GB) del servidor: ');
    readln(s.hardware.ram);
    write('Ingrese la cantidad de espacio de disco (GB) del servidor: ');
    readln(s.hardware.disco);
    write('Ingrese la temperatura del servidor: ');
    readln(s.monitoreo.temperatura);
    write('Ingrese el uso de CPU del servidor: ');
    readln(s.monitoreo.usoCpu);
    write('Ingrese el uso de RAM del servidor: ');
    readln(s.monitoreo.usoRam);
end;


procedure MostrarServidor(const s: TServidor);
begin
    writeln('Codigo: ', s.codigo);
    writeln('Nombre: ', s.nombre);
    writeln('Estado (true: activo, false: inactivo): ',s.activo);
    writeln('Cantidad de CPU: ', s.hardware.cpu);
    writeln('Cantidad de RAM: ', s.hardware.ram);
    writeln('Cantidad de espacio de disco: ', s.hardware.disco);
    writeln('Temperatura: ', s.monitoreo.temperatura:0:2);
    writeln('Uso de CPU: ',s.monitoreo.usoCpu:0:2);
    writeln('Uso de RAM: ',s.monitoreo.usoRam:0:2);
end;


function BuscarServidor(
    const v: TVector; 
    const dl, codigo: integer
    ): integer;
var
    encontre: boolean;
    pos: integer;
begin
    pos:= 1;
    encontre:= false;
    while (pos <= dl) and (not encontre) do begin
        encontre:= v[pos].codigo = codigo;
        if not encontre then
            pos:= pos + 1;
    end;
    if encontre then
        BuscarServidor:= pos
    else
        BuscarServidor:= 0;
end;


procedure AgregarServidor(
    var v:TVector; 
    var dl: integer; 
    const s:TServidor; 
    var exito: boolean
    );
var
    pos: integer;
begin
    if (dl < DF) then begin
        pos:= BuscarServidor(v, dl, s.codigo);
        if (pos = 0) then begin
            dl:= dl + 1;
            v[dl]:= s;
            exito:= true;
        end
        else
            exito:= false;
    end
    else
        exito:= false;
end;

procedure CargarInventario(var v:TVector; var dl: integer);
var
    s: TServidor;
    codigo: integer;
    exito: boolean;
begin
    dl:= 0;
    write('Ingrese el codigo del servidor: ');
    readln(codigo);
    while (codigo <> 0) and (dl < DF) do begin
        LeerServidor(s, codigo);
        AgregarServidor(v, dl, s, exito);
        if not exito then
            writeln('Fallo la carga del servidor por codigo duplicado');
        if (dl < DF) then begin
            write('Ingrese el codigo del servidor: ');
            readln(codigo);
        end;
    end;
end;

function ObtenerRamDisponible(const s: TServidor): real;
begin
    ObtenerRamDisponible:= s.hardware.ram * (1 - s.monitoreo.usoRam / 100);
end;

procedure ActualizarMonitoreo(var s: TServidor; const m: TMonitoreo);
begin
    s.monitoreo:= m;
end;