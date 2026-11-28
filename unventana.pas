unit unventana;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls, ExtCtrls, utipo;

type

  { TForm1 }

  TForm1 = class(TForm)
    babrir: TButton;
    bcerrar: TButton;
    bprimer: TButton;
    bsiguiente: TButton;
    banterior: TButton;
    bultimo: TButton;
    bactualizar: TButton;
    badicionar: TButton;
    bbuscar: TButton;
    bbusnombre: TButton;
    Button1: TButton;
    Button2: TButton;
    CI: TEdit;
    NOM: TEdit;
    APM: TEdit;
    SEX: TEdit;
    Label1: TLabel;
    Label2: TLabel;
    Label3: TLabel;
    Label4: TLabel;
    Label5: TLabel;
    Panel1: TPanel;
    procedure bactualizarClick(Sender: TObject);
    procedure babrirClick(Sender: TObject);
    procedure badicionarClick(Sender: TObject);
    procedure banteriorClick(Sender: TObject);
    procedure bbuscarClick(Sender: TObject);
    procedure bbusnombreClick(Sender: TObject);
    procedure bcerrarClick(Sender: TObject);
    procedure bprimerClick(Sender: TObject);
    procedure bsiguienteClick(Sender: TObject);
    procedure bultimoClick(Sender: TObject);
    procedure Button1Click(Sender: TObject);
    procedure Button2Click(Sender: TObject);
    procedure FormCreate(Sender: TObject);
    procedure Panel1Click(Sender: TObject);
  private
    F:FTipo;
    reg:TPersona;
  public

  end;

var
  Form1: TForm1;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.babrirClick(Sender: TObject);
begin                                //BOTON ABRIR

  F.abrir();
  //Carga el 1er Registro
  F.leer(reg);
  CI.Text:=IntToStr(reg.ci);
  NOM.Text:=reg.nom;
  APM.Text:=reg.apm;
  SEX.Text:=reg.sex;
  //HABILITAR BOTONES
  babrir.Enabled:=false;
  bcerrar.Enabled:=true;
  bprimer.Enabled:=true;
  bsiguiente.Enabled:=true;
  banterior.Enabled:=true;
  bultimo.Enabled:=true;
  bactualizar.Enabled:=true;
end;

procedure TForm1.badicionarClick(Sender: TObject);
begin
  //CARGAR LA INFORMACION
  reg.ci:=StrToInt(CI.Text);
  reg.nom:=Nom.Text;
  reg.apm:=APM.Text;
  reg.sex:=SEX.Text[1];
  //ABRIR Y GUARDAR ARCHIVO EN LA ULTIMA POSICION
  F.abrir();
  F.posicionar(F.cantidad());
  F.escribir(reg);
  F.cerrar();
  //LIMPIAR EDITS
  CI.Text:='';
  NOM.Text:='';
  APM.Text:='';
  SEX.Text:='';
  showMessage('Se ADICIONo el registro');
end;

procedure TForm1.bactualizarClick(Sender: TObject);
begin                              //BOTON bactualizar
  reg.ci:=StrToInt(CI.Text);
  reg.nom:=Nom.Text;
  reg.apm:=APM.Text;
  reg.sex:=SEX.Text[1];
  F.posicionar(F.posicion()-1);
  F.escribir(reg);
  showMessage('REGISTRO ACTUALIZADO...');
end;

procedure TForm1.banteriorClick(Sender: TObject);
begin                             //BOTON ANTERIOR
   if(F.posicion()>1)then
   begin
      F.posicionar(F.posicion()-2);
      F.leer(reg);
      CI.Text:=IntToStr(reg.ci);
      NOM.Text:=reg.nom;
      APM.Text:=reg.apm;
      SEX.Text:=reg.sex;
   end
   else
      showMessage('Estas en el PRIMER Registro...');
end;

procedure TForm1.bbuscarClick(Sender: TObject);
var
  cadci:string;
  sw:boolean;
begin
  sw:=false;
  cadci:=InputBox('BUSCAR POR CI','CI','000');
  F.abrir();
  while(NOT F.esFin())AND(NOT sw)DO
  begin
    F.leer(reg);
    //if(StrToInt(cadci)=reg.ci)then  coindicencia completa
    if(pos(cadci,IntToStr(reg.ci))>0)then  //por patron
      sw:= true;
  end;
  F.cerrar();
  if (sw=true)then
  begin
      CI.Text:=IntToStr(reg.ci);
      NOM.Text:=reg.nom;
      APM.Text:=reg.apm;
      SEX.Text:=reg.sex;
   end
  else
      showMessage('Registro No Encontrado');
  end;

procedure TForm1.bbusnombreClick(Sender: TObject);
var
  cadnom: string;
  sw: boolean;
begin
  sw := false;
  cadnom := InputBox('BUSCAR POR NOMBRE', 'NOMBRE', '');
  F.abrir();
  while (NOT F.esFin()) AND (NOT sw) DO
  begin
    F.leer(reg);
    // Coincidencia completa:
    // if (reg.nom = cadnom) then
    // Por patrón (substring):
    if (pos(cadnom, reg.nom) > 0) then
      sw := true;
  end;
  F.cerrar();
  if (sw = true) then
  begin
    CI.Text := IntToStr(reg.ci);
    NOM.Text := reg.nom;
    APM.Text := reg.apm;
    SEX.Text := reg.sex;
  end
  else
    showMessage('Registro No Encontrado');
end;

procedure TForm1.bcerrarClick(Sender: TObject);
begin                                 //BOTON CERRAR
  F.cerrar();
  //Limpiar los EDIT's
  CI.Text:='';
  NOM.Text:='';
  APM.Text:='';
  SEX.Text:='';
  //HABILITAR BOTONES
  babrir.Enabled:=true;
  bcerrar.Enabled:=false;
  bprimer.Enabled:=false;
  bsiguiente.Enabled:=false;
  banterior.Enabled:=false;
  bultimo.Enabled:=false;
  bactualizar.Enabled:=false;
end;

procedure TForm1.bprimerClick(Sender: TObject);
begin                            //BOTON PRIMER
  F.posicionar(0);
  F.leer(reg);
  CI.Text:=IntToStr(reg.ci);
  NOM.Text:=reg.nom;
  APM.Text:=reg.apm;
  SEX.Text:=reg.sex;
end;

procedure TForm1.bsiguienteClick(Sender: TObject);
begin                             //BOTON SIGUIENTE
   if(NOT F.esFin())then
   begin
      F.leer(reg);
      CI.Text:=IntToStr(reg.ci);
      NOM.Text:=reg.nom;
      APM.Text:=reg.apm;
      SEX.Text:=reg.sex;
   end
   else
      showMessage('Estas en el ULTIMO Registro...');
end;

procedure TForm1.bultimoClick(Sender: TObject);
begin                            //BOTON ULTIMO
  F.posicionar(F.cantidad()-1);
  F.leer(reg);
  CI.Text:=IntToStr(reg.ci);
  NOM.Text:=reg.nom;
  APM.Text:=reg.apm;
  SEX.Text:=reg.sex;
end;

procedure TForm1.Button1Click(Sender: TObject);
var       //eliminar
  cadci:string;
  ciBuscado:integer;
  ifopen:boolean;
begin
  // Solicitar el CI
  cadci:=InputBox('ELIMINAR REGISTRO','Ingrese el CI:','');
  if(cadci='')then
    exit;
  if(not TryStrToInt(cadci,ciBuscado))then
    begin
      showMessage('Ingrese un CI valido');
      exit;
    end;
  // Verificar si el archivo estaba abierto
  ifopen:=(F.posicion()>=0);
  // Eliminar registro
  F.eliminar(ciBuscado);
  // Actualizar la pantalla si estaba abierto
  if(ifopen)then
    begin
      if(F.cantidad()>0)then
        begin
          F.posicionar(0);
          F.leer(reg);
          CI.Text:=IntToStr(reg.ci);
          NOM.Text:=reg.nom;
          APM.Text:=reg.apm;
          SEX.Text:=reg.sex;
        end
      else
        begin
          CI.Text:='';
          NOM.Text:='';
          APM.Text:='';
          SEX.Text:='';
        end;
    end;
end;

procedure TForm1.Button2Click(Sender: TObject);
begin
  close();
end;

procedure TForm1.FormCreate(Sender: TObject);
begin
  F:= FTipo.inicializar();
  F.setNom('persona.dat');
end;

procedure TForm1.Panel1Click(Sender: TObject);
begin

end;

end.

