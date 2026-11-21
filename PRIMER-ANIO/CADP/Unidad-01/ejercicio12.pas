program ejercicio12;
const
    FILAS = 3;
    COLUMNAS = 4;

type
    matriz = array[1..FILAS,1..COLUMNAS] of integer;

procedure SumarColumnas(m: matriz);
var
    suma, i, j: integer;
begin
    for j:= 1 to COLUMNAS do begin
        suma:= 0;
        for i:= 1 to FILAS do
            suma:= suma + m[i][j];
        writeln('La suma de la columna ',j,' es: ',suma);
    end;
end;

procedure BuscarPosicionMaximo(const m: matriz; var filaMax, columnaMax: integer);
var
    numMax, i, j: integer;
begin
    for i:= 1 to FILAS do begin
        if (i = 1) then begin
            numMax:= m[i][1];
            filaMax:= i;
            columnaMax:= 1;
            for j:= 2 to COLUMNAS do begin
                if (m[i][j] > numMax) then begin
                    numMax:= m[i][j];
                    filaMax:= i;
                    columnaMax:= j;
                end;    
            end;
        end
        else begin
            for j:= 1 to COLUMNAS do begin
                if (m[i][j] > numMax) then begin
                    numMax:= m[i][j];
                    filaMax:= i;
                    columnaMax:= j;
                end;    
            end;
        end;
    end;
end;