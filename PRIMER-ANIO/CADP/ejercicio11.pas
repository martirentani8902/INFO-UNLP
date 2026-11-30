program ejercicio11;
const
    DF = 20;
type
    producto = record
        codigo: integer;
        precio: real;
        stock: integer;
    end;

    vectorProductos = array[1..DF] of producto;

procedure CargarInventario(var v: vectorProductos; var dl: integer);
var
    codigo: integer;
begin
    dl:= 0;
    write('Ingrese el codigo del producto ', dl + 1,': ');
    readln(codigo);
    while (codigo <> 0) and (dl < DF) do begin
        dl:= dl + 1;
        v[dl].codigo:= codigo;
        write('Ingrese el precio del producto ', dl ,': ');
        readln(v[dl].precio);
        write('Ingrese el stock del producto ', dl,': ');
        readln(v[dl].stock);
        if (dl < DF) then begin
            write('Ingrese el codigo del producto ', dl + 1,': ');
            readln(codigo);
        end;
    end;
end;


function PosicionMayorPrecio(v: vectorProductos; dl: integer): integer;
var
    i, posMayor: integer;
begin
    posMayor:= 1;
    for i:= 2 to dl do begin
        if (v[i].precio > v[posMayor].precio) then
            posMayor:= i;
    end;
    PosicionMayorPrecio:= posMayor;
end;


function BuscarPosicionProducto(const v: vectorProductos; dl, codigoBuscado: integer): integer;
var
    pos: integer;
    encontre: boolean;
begin
    pos:= 1;
    encontre:= false;
    while (pos <= dl) and (not encontre) do begin
        encontre:= v[pos].codigo = codigoBuscado;
        if (not encontre) then
            pos:= pos + 1;
    end;
    if encontre then
        BuscarPosicionProducto:= pos
    else
        BuscarPosicionProducto:= 0;
end;


procedure OrdenarProductos(var v: vectorProductos; dl: integer);
var
    i, j, posMin: integer;
    aux: producto;
begin
    for i:= 1 to dl - 1 do begin
        posMin:= i;
        for j:= i to dl do begin
            if (v[j].codigo < v[posMin].codigo) then
                posMin:= j;
        end;
        if (posMin <> i) then begin
            aux:= v[i];
            v[i]:= v[posMin];
            v[posMin]:= aux;
        end;
    end;
end;

procedure ImprimirInventario(v: vectorProductos; dl: integer);
var
    i: integer;
begin
    writeln('Inventario:');
    for i:= 1 to dl do begin
        writeln('Producto ', i,':');
        writeln('Codigo :',v[i].codigo);
        writeln('Precio :',v[i].precio:0:2);
        writeln('Stock :',v[i].stock);
    end;
end;


var
    inventario: vectorProductos;
    posMasCaro, dl, codigo, posBuscado: integer;
begin
    CargarInventario(inventario, dl);
    if (dl > 0) then begin
        posMasCaro:= PosicionMayorPrecio(inventario, dl);
        writeln('Datos del producto mas caro:');
        writeln('Codigo: ',inventario[posMasCaro].codigo);
        writeln('Precio: ',inventario[posMasCaro].precio:0:2);
        writeln('Stock: ',inventario[posMasCaro].stock);
        writeln();
        write('Ingrese el codigo del producto a buscar: ');
        readln(codigo);
        posBuscado:= BuscarPosicionProducto(inventario, dl, codigo);
        if posBuscado <> 0 then
            inventario[posBuscado].stock:= inventario[posBuscado].stock + 10
        else
            writeln('No se encontro el producto con codigo ', codigo);
        OrdenarProductos(inventario, dl);
        ImprimirInventario(inventario, dl);
    end
    else
        writeln('No se cargaron productos');
end.