unit utipo;

{$mode ObjFPC}{$H+}

interface

uses
  Classes, SysUtils, Dialogs;

type
  TPersona = Record
    ci:integer;
    nom:string[30];
    apm:string[60];
    sex:char;
  end;

  { FTipo }

  FTipo = Class
    private
      nom:string;
      f:File of TPersona;
      estado:integer;//0=Cerrado,1=Abierto
    public
      constructor inicializar();
      procedure setNom(nomb:string);
      function getNom():string;
      procedure crear();
      procedure abrir();
      procedure leer(var reg:TPersona);
      procedure escribir(reg:TPersona);
      function esFin():boolean;
      procedure cerrar();              //CTRL+SHIFT+C
      procedure posicionar(pos:integer); //Fija la posicion del puntero del archivo
      function posicion():integer;       //Indica la posicion del puntero del archivo
      function cantidad():integer;       //Indica la Cantidad de Registro del archivo
  end;

implementation

{ FTipo }

constructor FTipo.inicializar();
begin
  nom:='persona.dat';
  estado:=0;//Cerrado
end;

procedure FTipo.setNom(nomb: string);
begin
   nom:=nomb;
end;

function FTipo.getNom(): string;
begin
   result:=nom;
end;

procedure FTipo.crear();
begin
   if(estado=0)then //Cerrado
   begin
       assign(f,nom);
       {$I-}
       rewrite(f);  //CREAR
       {$I+}
       if(IOResult<>0)then
       begin
          showMessage('Error al CREAR archivo con TIPO...');
          exit;
       end;
       estado:=1;//Abierto
   end
   else
      showMessage('El Archivo con TIPO se encuentra ABIERTO...');
end;

procedure FTipo.abrir();
begin
   if(estado=0)then //Cerrado
   begin
       assign(f,nom);
       {$I-}
       reset(f);  //ABRIR
       {$I+}
       if(IOResult<>0)then
       begin
          showMessage('Error al ABRIR archivo con TIPO...');
          exit;
       end;
       estado:=1;//Abierto
   end
   else
      showMessage('El Archivo con TIPO se encuentra ABIERTO...');
end;

procedure FTipo.leer(var reg: TPersona);
begin
   if(estado=1)then//Abierto
          read(f, reg)
   else
      showMessage('El Archivo esta CERRADO...');
end;

procedure FTipo.escribir(reg: TPersona);
begin
   if(estado=1)then//Abierto
      write(f, reg)
   else
      showMessage('El Archivo esta CERRADO...');
end;

function FTipo.esFin(): boolean;
begin
    result:= eof(f);
end;

procedure FTipo.cerrar();
begin
   if(estado=1)then //Abierto
   begin
      close(f);
      estado:=0;//Cerrado
   end
   else
      showMessage('El Archivo se encuentra CERRADO...');
end;

procedure FTipo.posicionar(pos: integer);
begin
   if(estado=1)then //Abierto
     seek(f, pos)
   else
     showMessage('El Archivo se encuentra CERRADO...');
end;

function FTipo.posicion(): integer;
begin
   if(estado=1)then //Abierto
     result := filepos(f)
   else
     result := -1;
end;

function FTipo.cantidad(): integer;
begin
   if(estado=1)then //Abierto
      result := filesize(f)
   else
      result := -1;
end;

end.

