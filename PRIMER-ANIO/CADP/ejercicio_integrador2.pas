program integrador2;
type

    rango_severidad = 1..5;

var
    codigo_servidor, cod_actual, id_incidente, duracion_incidente: integer;
    cant_incidentes, duracion_acumulada, cant_criticos: integer;
    total_afectados, total_incidentes, cod_mayor, duracion_max, total_criticos: integer;
    severidad: rango_severidad;
    primero: boolean;
begin
    primero:= true;
    total_afectados:= 0;
    total_incidentes:= 0;
    total_criticos:= 0;
    writeln('PROCESAMIENTO DE INCIDENTES POR SERVIDOR');
    writeln();
    write('Ingrese el codigo del servidor: ');
    readln(codigo_servidor);
    while (codigo_servidor <> 0) do begin
        cod_actual:= codigo_servidor;
        cant_incidentes:= 0;
        duracion_acumulada:= 0;
        cant_criticos:= 0;
        while (cod_actual = codigo_servidor) do begin
            write('Ingrese el ID del incidente: ');
            readln(id_incidente);
            write('Ingrese la severidad del incidente: ');
            readln(severidad);
            write('Ingrese la duracion del incidente en minutos: ');
            readln(duracion_incidente);
            cant_incidentes:= cant_incidentes + 1;
            duracion_acumulada:= duracion_acumulada + duracion_incidente;
            if (severidad = 5) then
                cant_criticos:= cant_criticos + 1;
            write('Ingrese el codigo del servidor: ');
            readln(codigo_servidor);
        end;
        total_incidentes:= total_incidentes + cant_incidentes;
        total_afectados:= total_afectados + 1;
        total_criticos:= total_criticos + cant_criticos;
        if primero then begin
            primero:= false;
            cod_mayor:= cod_actual;
            duracion_max:= duracion_acumulada;
        end
        else
            if (duracion_acumulada > duracion_max) then begin
                cod_mayor:= cod_actual;
                duracion_max:= duracion_acumulada;
            end;
        writeln('Fin del procesamiento del servidor con codigo: ',cod_actual);
        writeln();
        writeln('Codigo del servidor: ',cod_actual);
        writeln('Cantidad total de incidentes: ', cant_incidentes);
        writeln('Duracion acumulada de incidentes: ', duracion_acumulada,' minutos');
        writeln('Cantidad de incidentes criticos: ', cant_criticos);
        writeln();
    end;
    if (total_incidentes > 0) then begin
        writeln('Cantidad de servidores afectados: ', total_afectados);
        writeln('Cantidad total de incidentes: ', total_incidentes);
        writeln('Codigo del servidor con mayor duracion de incidentes: ',cod_mayor);
        writeln('Porcentaje de incidentes criticos respecto del total: ', (total_criticos/total_incidentes*100):0:2,'%');
    end
    else
        writeln('No se procesaron incidentes');
end.