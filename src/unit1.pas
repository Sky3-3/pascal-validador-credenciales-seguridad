unit Unit1;

{$mode objfpc}{$H+}

interface

uses
  Classes, SysUtils, Forms, Controls, Graphics, Dialogs, StdCtrls;

type

  { TForm1 }

  TForm1 = class(TForm)
    btn_verificar: TButton;
    edt_contrasena: TEdit;
    edt_user: TEdit;
    lblpass: TLabel;
    lblusuario: TLabel;
    procedure btn_verificarClick(Sender: TObject);
  private

  public

  end;

var
  Form1: TForm1;
  carac: string;

implementation

{$R *.lfm}

{ TForm1 }

procedure TForm1.btn_verificarClick(Sender: TObject);
var
   i, cant_digit, cant_mayus, cant_minus: integer;
   cumple1, cumple2: boolean;
   res1, res2: string;
begin
     carac:=edt_contrasena.Text;

     if length(carac)<=8 then
     begin
          cant_digit:= 0;
          cant_mayus:= 0;
          cant_minus:= 0;

          for i:=1 to 8 do
          begin
              if (carac[i]>='A') and (carac[i]<='Z') then cant_mayus:= cant_mayus+1;
              if (carac[i]>='a') and (carac[i]<='z') then cant_minus:= cant_minus+1;
              if (carac[i]>='0') and (carac[i]<='9') then cant_digit:= cant_digit+1;
          end;

          if (cant_minus + cant_digit = 8) then
             cumple1:=true
          else
              cumple1:=false;
          if (cant_mayus >= 3) and (cant_digit=1) then
             cumple2:=true
          else
              cumple2:=false;

          res1 := 'NO CUMPLE';
          res2 := 'NO CUMPLE';

          if cumple1 then res1 := 'CUMPLE';
          if cumple2 then res2 := 'CUMPLE';

          showmessage('Resultados para: ' + carac + #13#10 +
                'Versión 1: ' + res1 + #13#10 +
                'Versión 2: ' + res2);
     end
     else
         showmessage('Error: La contraseña debe tener exactamente 8 caracteres.');
end;

end.

