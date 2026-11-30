program ejercicio15;
type
    libro = record
        codigo: integer;
        titulo: string;
        stock: integer;
    end;

    pArbol = ^arbol;
    arbol = record
        dato: libro;
        HI: pArbol;
        HD: pArbol;
    end;

procedure CargarLibro(var l: libro; codigo: integer);
begin
    l.codigo:= codigo;
    write('Ingrese el titulo del libro: ');
    readln(l.titulo);
    write('Ingrese el stock del libro: ');
    readln(l.stock);
end;

procedure CargarArbol(var a: pArbol; l: libro);
begin
    if (a = nil) then begin
        new(a);
        a^.dato:= l;
        a^.HI:= nil;
        a^.HD:= nil;
    end
    else begin
        if (l.codigo < a^.dato.codigo) then
            CargarArbol(a^.HI, l)
        else
            CargarArbol(a^.HD, l);
    end;
end;

procedure BuscarCodigo(const a: pArbol; codBuscado: integer; var encontre: boolean);
begin
    if (a <> nil) and (not encontre) then begin
        if (codBuscado = a^.dato.codigo) then begin
            encontre:= true;
            writeln('Datos del libro con codigo: ', codBuscado);
            writeln('Titulo: ',a^.dato.titulo);
            writeln('Stock: ',a^.dato.stock);
        end
        else begin
            if (codBuscado < a^.dato.codigo) then
                BuscarCodigo(a^.HI, codBuscado, encontre)
            else
                BuscarCodigo(a^.HD, codBuscado, encontre);
        end;
    end;
end;

procedure ImprimirLibroSinStock(const a: pArbol);
begin
    if (a <> nil) then begin
        ImprimirLibroSinStock(a^.HI);
        if (a^.dato.stock = 0) then begin
            writeln('Codigo del libro: ', a^.dato.codigo);
            writeln('Titulo del libro: ', a^.dato.titulo);
        end;
        ImprimirLibroSinStock(a^.HD);
    end;
end;

function ContarMenorQue(a: pArbol; const codigo: integer): integer;
begin
    if (a <> nil) then begin
        if (a^.dato.codigo < codigo) then
            ContarMenorQue:= ContarMenorQue(a^.HI, codigo) + ContarMenorQue(a^.HD, codigo) + 1
        else
            ContarMenorQue:= ContarMenorQue(a^.HI, codigo);
    end
    else
        ContarMenorQue:= 0;
end;

var
    a: pArbol;
    l: libro;
    codigo, indice, codBuscado, codMenor, cantMenor: integer;
    encontre: boolean;
begin
    indice:= 1;
    a:= nil;
    writeln('Carga de libros');
    writeln('-----------------------');
    writeln();
    write('Ingrese el codigo para el libro N° ',indice,': ');
    readln(codigo);
    while (codigo <> 0) do begin
        CargarLibro(l,codigo);
        CargarArbol(a, l);
        indice:= indice + 1;
        write('Ingrese el codigo para el libro N° ',indice,': ');
        readln(codigo);
    end;
    writeln();
    write('Ingrese el codigo del libro a buscar: ');
    readln(codBuscado);
    encontre:= false;
    BuscarCodigo(a, codBuscado, encontre);
    if not encontre then
        writeln('No se encontre el libro con el codigo ',codBuscado);
    writeln();
    writeln('-------------------------------');
    writeln();
    writeln('DATOS DE LIBROS SIN STOCK');
    writeln();
    ImprimirLibroSinStock(a);
    writeln();
    writeln();
    write('Ingrese un codigo:');
    readln(codMenor);
    cantMenor:= ContarMenorQue(a, codMenor);
    writeln('La cantidad de libros con codigo menor a ',codMenor,' es: ',cantMenor);
end.