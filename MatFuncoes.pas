unit MatFuncoes;

interface

uses
   SysUtils, Math;

function fDayYear(PData: PChar): integer; cdecl; export;
function fIntCalc(var Numerator: Double): Double; cdecl; export;
function Modulo(var Numerator, Denominator: Integer): Integer; cdecl; export;
function fRound(var PNumero: Double; var PDecimais: Integer): Double; cdecl; export;
function MonthOfYear(PData: PChar): PChar; cdecl; export;
function YearOfDate(PData: PChar): integer; cdecl; export;
function fStrZeros(ZEROS : PChar; Quant : integer): PChar; cdecl; export;
function fConverTime(PHoraInf : PChar): Double; cdecl; export;
function fConverHora(PHoraInf : PChar): Integer; cdecl; export;
function fConverMinutos(PHoraInf : PChar): Integer; cdecl; export;
function fDiferTime(var PHor1,PMin1,PHor2,PMin2,Qtdias : integer): PChar; cdecl; export;
function fDiferHoras(PHoraIni,PHoraFin : PChar): PChar; cdecl; export;
function fSomaHoras(PHoraIni,PHoraFin : PChar): PChar; cdecl; export;
function fHorasValor(PHoraInf : PChar): Double; cdecl; export;
function fFloatToStr(var PNumero: Double; var PDecimais: Integer): PChar; cdecl; export;
function fIntStrZeros(var Numerator: integer; var Qtd: Integer): PChar; cdecl; export;
function fFloatStrZeros(var Numerator: Double): PChar; cdecl; export;
function CalcInterDiv(var Numerator,Denominator,Somar : integer): integer; cdecl; export;
function fGerSeqHis(PDia,PData,PSeq: PChar): PChar; cdecl; export;
function fIntToStr(var Numerator: integer): PChar; cdecl; export;
function fTruncarValor(var PNumero: Double; var PDecimais: Integer): Double; cdecl; export;

implementation

function fIntToStr(var Numerator: Integer): PChar;
begin

  {$ifdef FULDebug}
  WriteDebug('fIntToStr() - Enter');
  {$endif}

  if Numerator > 0 then
     Result := PChar(IntToStr(Numerator))
  else
     Result := '0';

  {$ifdef FULDebug}
  WriteDebug('fIntToStr() - Exit');
  {$endif}

end;

function fGerSeqHis(PDia,PData,PSeq: PChar): PChar;
var
Dia,Mes,Ano,sTexto : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fGerSeqHis() - Enter');
  {$endif}

  Dia := copy(pData,1,2);
  Mes := copy(pData,4,2);
  Ano := copy(pData,7,4);

  sTexto := Ano + Mes + Dia + Trim( Pdia ) + Trim( PSeq );

  Result := PChar(sTexto);

  {$ifdef FULDebug}
  WriteDebug('fGerSeqHis() - Exit');
  {$endif}

end;

{*******************************************************************************
* Rotina: Dia Juniano do Ano Informado
*******************************************************************************}
function fDayYear(pData: PChar): integer;
var
Dia,Mes,Ano : string;
QtdDia,MesAtu : integer;
begin

  {$ifdef FULDebug}
  WriteDebug('fDayYear() - Enter');
  {$endif}

  if Length(Trim(pData)) < 11 then pData := PChar('0' + pData);

  Dia := copy(pData,1,2);
  Mes := copy(pData,4,3);
  Ano := copy(pData,8,4);

  if Mes = 'JAN' then Mes := '01';
  if Mes = 'FEB' then Mes := '02';
  if Mes = 'MAR' then Mes := '03';
  if Mes = 'APR' then Mes := '04';
  if Mes = 'MAY' then Mes := '05';
  if Mes = 'JUN' then Mes := '06';
  if Mes = 'JUL' then Mes := '07';
  if Mes = 'AUG' then Mes := '08';
  if Mes = 'SEP' then Mes := '09';
  if Mes = 'OCT' then Mes := '10';
  if Mes = 'NOV' then Mes := '11';
  if Mes = 'DEC' then Mes := '12';

  MesAtu := StrToInt(Mes);

  MesAtu := MesAtu - 1;

  if MesAtu > 0 then
     QtdDia := (MesAtu * 31) + StrToInt(Dia)
  else
     QtdDia := StrToInt(Dia);

  Result := QtdDia;

  {$ifdef FULDebug}
  WriteDebug('fDayYear() - Exit');
  {$endif}

end;

function fFloatStrZeros(var Numerator: Double): PChar;
begin

  {$ifdef FULDebug}
  WriteDebug('fFloatStrZeros() - Enter');
  {$endif}

  Result := PChar(FloatToStr(Numerator));

  {$ifdef FULDebug}
  WriteDebug('fFloatStrZeros() - Exit');
  {$endif}

end;

function fIntCalc(var Numerator: Double): Double;
begin

  {$ifdef FULDebug}
  WriteDebug('IntCalc() - Enter');
  {$endif}

  if Numerator > 0 then
     result := Int(Numerator)
  else
    result := 0;

  {$ifdef FULDebug}
  WriteDebug('IntCalc() - Exit');
  {$endif}

end;

function fIntStrZeros(var Numerator: integer; var Qtd: Integer): PChar;
var
i : integer;
Zeros : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fIntStrZeros() - Enter');
  {$endif}

  Zeros := '';

  if Numerator > 0 then begin

     Qtd := Qtd - Length(TrimLeft(TrimRight(IntToStr(Numerator))));

     if Qtd > 0 then begin

        for i := 1 to Qtd do
            Zeros := PChar(Zeros + '0');

     end;

     Zeros := Zeros + TrimLeft(TrimRight(IntToStr(Numerator)));

  end;
     
  Result := PChar(Zeros);

  {$ifdef FULDebug}
  WriteDebug('fIntStrZeros() - Exit');
  {$endif}

end;

function fFloatToStr(var PNumero: Double; var PDecimais: Integer): PChar;
var
i : integer;
Zeros : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fFloatToStr() - Enter');
  {$endif}

  Zeros := '';

  if PDecimais > 2 then begin

     for i := 1 to (PDecimais - 2) do
         Zeros := PChar(Zeros + '0');

  end;

  Result := PChar(FormatFloat('########0.00',pNumero) + Zeros);

  {$ifdef FULDebug}
  WriteDebug('fFloatToStr() - Exit');
  {$endif}

end;

function fHorasValor(PHoraInf : PChar): Double;
var
cHoraInf : real;
Ultnum,x : integer;
valor,carac : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fHorasValor() - Enter');
  {$endif}

  cHoraInf := StrToFloat(copy(pHoraInf,1,2)) + (StrToFloat(copy(pHoraInf,3,2)) / 60);

  if CHoraInf > 0 then begin

     valor := FormatFloat('########0.000000',cHoraInf);

     x := pos(decimalSeparator,valor);

     if x = 0 then x := pos(decimalSeparator,valor);

     valor := copy(valor,1,x-1)+copy(valor,x,4);

     carac := copy(valor,Length(TrimLeft(TrimRight(valor))),1);

     if carac <> '0' then begin

        Ultnum := StrToInt(copy(valor,Length(TrimLeft(TrimRight(valor))),1));

        if UltNum > 5 then begin

           valor := FloatToStr(StrToFloat(copy(valor,1,x-1)+copy(valor,x,3)) + StrToFloat('0'+decimalSeparator+'01'));

        end;
     end;

     valor := FormatFloat('########0.0000',StrToFloat(valor));

     x := pos(decimalSeparator,valor);

     if x = 0 then x := pos(decimalSeparator,valor);

     Result := StrToFloat(copy(valor,1,x-1)+copy(valor,x,3));

     end
  else
     Result := 0;

  {$ifdef FULDebug}
  WriteDebug('fHorasValor() - Exit');
  {$endif}

end;

function fSomaHoras(PHoraIni,PHoraFin : PChar): PChar;
var
DiferHoras,DiferMinutos : string;
pHor1,pHor2,pMin1,pMin2 : integer;
begin

  {$ifdef FULDebug}
  WriteDebug('fSomaHoras() - Enter');
  {$endif}

  pHor1 := StrToInt(copy(pHoraIni,1,2));
  pHor2 := StrToInt(copy(pHoraFin,1,2));
  pMin1 := StrToInt(copy(pHoraIni,3,2));
  pMin2 := StrToInt(copy(pHoraFin,3,2));

  DiferHoras := IntToStr(pHor1 + pHor2);

  if (pMin1 + pMin2) < 60 then
     DiferMinutos := IntToStr(pMin1 + pMin2)
  else
     begin

     DiferHoras := IntToStr(StrToInt(DiferHoras) + 1);

     DiferMinutos := IntToStr((pMin1 + pMin2) - 60);

  end;

  if Length(TrimLeft(TrimRight(DiferHoras))) = 1 then DiferHoras := '0'+DiferHoras;
  if Length(TrimLeft(TrimRight(DiferMinutos))) = 1 then DiferMinutos := '0'+DiferMinutos;

  Result := PChar(DiferHoras + DiferMinutos);

  {$ifdef FULDebug}
  WriteDebug('fSomaHoras() - Exit');
  {$endif}

end;

function fDiferHoras(PHoraIni,PHoraFin : PChar): PChar;
var
DiferHoras,DiferMinutos : string;
pHor1,pHor2,pMin1,pMin2 : integer;
begin

  {$ifdef FULDebug}
  WriteDebug('fDiferHoras() - Enter');
  {$endif}

  pHor1 := StrToInt(copy(pHoraIni,1,2));
  pHor2 := StrToInt(copy(pHoraFin,1,2));
  pMin1 := StrToInt(copy(pHoraIni,3,2));
  pMin2 := StrToInt(copy(pHoraFin,3,2));

  if pHor2 <= pHor1 then begin

     DiferHoras := IntToStr(pHor1 - pHor2);

     if pMin1 >= pMin2 then
        DiferMinutos := IntToStr(pMin1 - pMin2)
     else
        begin

        DiferMinutos := IntToStr(60 - (pMin2 - pMin1));

        DiferHoras := IntToStr(StrToInt(DiferHoras)-1);

     end;

     if Length(TrimLeft(TrimRight(DiferHoras))) = 1 then DiferHoras := '0'+DiferHoras;
     if Length(TrimLeft(TrimRight(DiferMinutos))) = 1 then DiferMinutos := '0'+DiferMinutos;

     Result := PChar(DiferHoras + DiferMinutos);

     end
  else
     Result := '0000';

  {$ifdef FULDebug}
  WriteDebug('fDiferHoras() - Exit');
  {$endif}

end;

function fDiferTime(var PHor1,PMin1,PHor2,PMin2,Qtdias : integer): PChar;
var
DiferHoras,DiferMinutos : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fDiferTime() - Enter');
  {$endif}

  Qtdias := Qtdias * 24;

  PHor2 := PHor2 + Qtdias;

  if PHor2 > PHor1 then begin

     DiferHoras := IntToStr(PHor2 - (PHor1 + 1));

     DiferMinutos := IntToStr((60 - PMin1) + PMin2);

     end
  else
     begin

     DiferHoras := '00';

     DiferMinutos := IntToStr(PMin2 - PMin1);

  end;

  if DiferMinutos = '60' then begin

     DiferMinutos := '00';

     DiferHoras := IntToStr(StrToInt(DiferHoras)+1);

  end;

  if Length(TrimLeft(TrimRight(DiferHoras))) = 1 then DiferHoras := '0'+TrimLeft(TrimRight(DiferHoras));
  if Length(TrimLeft(TrimRight(DiferMinutos))) = 1 then DiferMinutos := '0'+TrimLeft(TrimRight(DiferMinutos));

  Result := PChar(DiferHoras+DiferMinutos);

  {$ifdef FULDebug}
  WriteDebug('fDiferTime() - Exit');
  {$endif}

end;

function fConverHora(PHoraInf : PChar): Integer;
var
Valor : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fConverHora() - Enter');
  {$endif}

  if TrimLeft(TrimRight(PHoraInf)) <> '' then begin

     Valor := copy(PHoraInf,1,2);

     Result := StrToInt(Valor);

     end
  else
     Result := 0;

  {$ifdef FULDebug}
  WriteDebug('fConverHora() - Exit');
  {$endif}

end;

function fConverMinutos(PHoraInf : PChar): Integer;
var
Valor : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fConverMinutos() - Enter');
  {$endif}

  if TrimLeft(TrimRight(PHoraInf)) <> '' then begin

     Valor := copy(PHoraInf,3,2);

     Result := StrToInt(Valor);

     end
  else
     Result := 0;

  {$ifdef FULDebug}
  WriteDebug('fConverMinutos() - Exit');
  {$endif}

end;

function fConverTime(PHoraInf : PChar): Double;
var
Valor : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fConverTime() - Enter');
  {$endif}

  if TrimLeft(TrimRight(PHoraInf)) <> '' then begin

     Valor := copy(PHoraInf,1,2)+decimalSeparator+copy(PHoraInf,3,2);

     if Valor <> decimalSeparator then
        Result := StrToFloat(Valor)
     else
        Result := 0;

     end
  else
     Result := 0;

  {$ifdef FULDebug}
  WriteDebug('fConverTime() - Exit');
  {$endif}

end;

function fStrZeros(ZEROS: PChar; Quant: integer): PChar;
var
aux : string;
i,tamanho : integer;
begin

  {$ifdef FULDebug}
  WriteDebug('fStrZeros() - Enter');
  {$endif}

  aux := ZEROS;

  Tamanho := Length(TrimLeft(TrimRight(aux)));

  ZEROS := '';

  for i := 1 to quant - tamanho do
      ZEROS := PChar(ZEROS + '0');

  aux := ZEROS + aux;

  Result := PChar(aux);

  {$ifdef FULDebug}
  WriteDebug('fStrZeros() - Exit');
  {$endif}

end;

function MonthOfYear(PData: PChar): PChar;
var
DesMes : string;
begin

  {$ifdef FULDebug}
  WriteDebug('MonthOfYear() - Enter');
  {$endif}

  DesMes := copy(PData,pos('-',PData)+1,3);

  Result := PChar(DesMes);

  {$ifdef FULDebug}
  WriteDebug('MonthOfYear() - Exit');
  {$endif}

end;

function YearOfDate(PData: PChar): integer;
begin

  {$ifdef FULDebug}
  WriteDebug('YearOfDate() - Enter');
  {$endif}

  Result := StrToInt(copy(PData,pos('-',PData)+5,4));

  {$ifdef FULDebug}
  WriteDebug('YearOfDate() - Exit');
  {$endif}

end;

function Modulo(var Numerator, Denominator: Integer): Integer;
begin
  {$ifdef FULDebug}
  WriteDebug('Modulo() - Enter');
  {$endif}
  if (Denominator = 0) then
    result := 0
  else
    result := Numerator mod Denominator;
  {$ifdef FULDebug}
  WriteDebug('Modulo() - Exit');
  {$endif}
end;

function fTruncarValor(var PNumero: Double; var PDecimais: Integer): Double;
var
x : integer;
valor,carac : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fTruncarValor() - Enter');
  {$endif}

  if (PNumero > 0) or (PNumero < 0) then begin

     valor := FormatFloat('########0.00000000',PNumero);

     x := pos(decimalSeparator,valor);

     if x = 0 then x := pos(decimalSeparator,valor);

     if PDecimais = 6 then valor := copy(valor,1,x-1)+copy(valor,x,8);
          
     if PDecimais = 4 then valor := copy(valor,1,x-1)+copy(valor,x,6);

     if PDecimais = 3 then valor := copy(valor,1,x-1)+copy(valor,x,5);

     if PDecimais = 2 then valor := copy(valor,1,x-1)+copy(valor,x,4);

     carac := copy(valor,Length(Trim( valor )),1);

     if PDecimais = 6 then valor := FormatFloat('########0.00000000',StrToFloat(valor));

     if PDecimais = 4 then valor := FormatFloat('########0.000000',StrToFloat(valor));

     if PDecimais = 3 then valor := FormatFloat('########0.00000',StrToFloat(valor));

     if PDecimais = 2 then valor := FormatFloat('########0.0000',StrToFloat(valor));

     x := pos(decimalSeparator,valor);

     if x = 0 then x := pos(decimalSeparator,valor);

     if PDecimais = 6 then Result := StrToFloat(copy(valor,1,x-1)+copy(valor,x,7));

     if PDecimais = 4 then Result := StrToFloat(copy(valor,1,x-1)+copy(valor,x,5));

     if PDecimais = 3 then Result := StrToFloat(copy(valor,1,x-1)+copy(valor,x,4));

     if PDecimais = 2 then Result := StrToFloat(copy(valor,1,x-1)+copy(valor,x,3));

     end
  else
     Result := 0;

  {$ifdef FULDebug}
  WriteDebug('fTruncarValor() - Exit');
  {$endif}

end;

function fRound(var PNumero: Double;var PDecimais: Integer): Double;
var
  Factor, Fraction: Extended;
begin

  {$ifdef FULDebug}
  WriteDebug('fRound() - Enter');
  {$endif}

  Factor := IntPower(10, PDecimais);

  { A conversão para string e depois para float evita
    erros de arredondamentos indesejáveis. }
    
  PNumero := StrToFloat(FloatToStr(PNumero * Factor));

  Result := Int(PNumero);
  
  Fraction := Frac(PNumero);

  if Fraction >= 0.5 then
     Result := Result + 1
  else
     begin

     if Fraction <= -0.5 then Result := Result - 1;

  end;

  Result := Result / Factor;

  {$ifdef FULDebug}
  WriteDebug('fRound() - Exit');
  {$endif}

end;

function CalcInterDiv(var Numerator,Denominator,Somar : integer): integer;
begin

  {$ifdef FULDebug}
  WriteDebug('CalcInterDiv() - Enter');
  {$endif}

  if (Denominator = 0) then
     result := 0
  else
     begin

     result := Numerator div Denominator;

     if Numerator mod Denominator > 0 then result := result + somar;

  end;

  {$ifdef FULDebug}
  WriteDebug('CalcInterDiv() - Exit');
  {$endif}

end;

end.
