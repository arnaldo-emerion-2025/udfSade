unit StrFuncoes;

interface

uses
  SysUtils,
  Libc;

function fDSemana(PData: TDateTime): PChar; cdecl; export;
function lTrim(sz: PChar): PChar; cdecl; export;
function rTrim(sz: PChar): PChar; cdecl; export;
function FTrim(sz: PChar): PChar; cdecl; export;
function SubString(Texto: PChar; var Pos1,Pos2 : integer): PChar; cdecl; export;
function ExtrTime(Texto : PChar): PChar; cdecl; export;
function fEncArquivo(pSequenc : PChar): PChar; cdecl; export;
function fCreateReg(pSequenc1,pSequenc2,pSequenc3,pSequenc4,pSequenc5,pCurrent,pRegister: PChar): PChar; cdecl; export;
function fObsFatura(pSequenc1,pSequenc2,pSequenc3: PChar; var Tipo: integer): PChar; cdecl; export;
function fCheckReg(pSequenc1,pSequenc2: PChar): PChar; cdecl; export;
function fPasswReg(Criptxt: PChar): PChar;
function fEncDirectory(pSequenc : PChar): PChar; cdecl; export;
function fBackup(pSequenc1,pSequenc2,pSequenc3,pArquivo: PChar): PChar; cdecl; export;
function fRestore(pSequenc1,pSequenc2,pSequenc3,pBanco: PChar): PChar; cdecl; export;
function fTextoOcor(pTexto1,pTexto2,pTexto3,pTexto4,pTexto5,pTexto6,pTexto7: PChar): PChar; cdecl; export;
function fTextOcorL(pTexto01,pTexto02,pTexto03,pTexto04,pTexto05,pTexto06,pTexto07,pTexto08,pTexto09,pTexto10: PChar): PChar; cdecl; export;
function fLengthStr(pTexto : PChar): integer; cdecl; export;
function fTransDocr(Texto: PChar; var NumDoc : integer): PChar; cdecl; export;
function fTransDocl(Texto: PChar; var NumSeq,NumDoc : integer): PChar; cdecl; export;
function fCheckFiles(pDate,pTime,pLocal,pArquivo: PChar): PChar; cdecl; export;
function fFormatCgcCpf(Texto : PChar): PChar; cdecl; export;
function fLeftChar(Texto : PChar): PChar; cdecl; export;
function fDateToStr(pData : PChar): PChar; cdecl; export;
function fExtrDay(pData : TDateTime): integer; cdecl; export;
function fEndereco(pTen,pEnd,pNum,pRef,pBai,pCid,pUfe: PChar): PChar; cdecl; export;
function fSeqRandom(pSeq: PChar; var pNum : integer): PChar; cdecl; export;

implementation

function fSeqRandom(pSeq: PChar; var pNum : integer): PChar; cdecl; export;
var
Texto : string;
SeqRandom : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fSeqRandom() - Enter');
  {$endif}

  Texto := IntToStr(pNum);

  SeqRandom := copy(pSeq,1,(22 - Length(Texto))) + Trim( Texto );

  Result := pChar(SeqRandom);

  {$ifdef FULDebug}
  WriteDebug('fSeqRandom() - Exit');
  {$endif}

end;

function fEndereco(pTen,pEnd,pNum,pRef,pBai,pCid,pUfe: PChar): PChar;
var
Endereco : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fEndereco() - Enter');
  {$endif}

  if Trim( pTen ) <> '' then Endereco := pTen;

  if Trim( pEnd ) <> '' then Endereco := Trim( Endereco ) + ' ' + Trim( pEnd );

  if Trim( pNum ) <> '' then Endereco := Endereco + ', '  + Trim( pNum );

  if Trim( pRef ) <> '' then Endereco := Endereco + ' '   + Trim( pRef );

  if Trim( pBai ) <> '' then Endereco := Endereco + ' '   + Trim( pBai );

  if Trim( pCid ) <> '' then Endereco := Endereco + ' '   + Trim( pCid );

  if Trim( pUfe ) <> '' then Endereco := Endereco + ' - ' + pUfe;
  
  Result := pChar(Endereco);

  {$ifdef FULDebug}
  WriteDebug('fEndereco() - Exit');
  {$endif}

end;

function fExtrDay(pData : TDateTime): integer;
var
cDate : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fExtrDay() - Enter');
  {$endif}

  cDate := FormatDateTime('dd/mm/yyyy',pData);

  if Trim( cDate ) <> '' then
     Result := StrToInt(copy(cDate,1,2))
  else
     Result := 0;

  {$ifdef FULDebug}
  WriteDebug('fExtrDay() - Exit');
  {$endif}

end;

function fDateToStr(pData : PChar): PChar;
var
Mes : string;
Ano : string;
Dia : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fDateToStr() - Enter');
  {$endif}

  if Trim(pData) <> '' then begin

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

     if Length(Dia) = 1 then Dia := '0' + Dia;
     
     Result := PChar( Dia + '/' + Mes + '/' + Ano );

     end
  else
     Result := ' ';

  {$ifdef FULDebug}
  WriteDebug('fDateToStr() - Exit');
  {$endif}

end;

function fLeftChar(Texto: PChar): PChar;
var
   cResult : string;
begin

   {$ifdef FULDebug}
   WriteDebug('fLeftChar() - Enter');
   {$endif}

   cResult := Trim( Texto );

   if Length( cResult ) > 0 then
      cResult := Copy( cResult, 1, 40 )
   else
      cResult := '                                        ';

   Result := PChar( cResult );

   {$ifdef FULDebug}
   WriteDebug('fLeftChar() - Exit');
   {$endif}

end;

function fObsFatura(pSequenc1,pSequenc2,pSequenc3: PChar; var Tipo: integer): PChar;
var
sText : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fObsFatura() - Enter');
  {$endif}

  if Trim( pSequenc1 ) <> '' then sText := 'SUFRAMA No. '+ Trim(pSequenc1) + '.';

  sText := Trim(sText) + ' ' + Trim( pSequenc2 );

  if Trim( pSequenc3 ) <> '' then sText := Trim(sText) + ', ' + Trim( pSequenc3 );

  if Tipo = 2 then sText := sText + ' MERC 2 ESC';

  Result := PChar(copy(Trim(sText),1,240));

  {$ifdef FULDebug}
  WriteDebug('fObsFatura() - Exit');
  {$endif}

end;

function fFormatCgcCpf(Texto: PChar): PChar;
var
CgcCpf : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fFormatCgcCpf() - Enter');
  {$endif}

  CgcCpf := Trim( Texto );

  if Length( CgcCpf ) >= 11 then begin

     if Length( CgcCpf ) = 11 then
        CgcCpf := copy(CgcCpf,1,3) + '.' + copy(CgcCpf,4,3) + '.' + copy(CgcCpf,7,3) + '-' + copy(CgcCpf,10,2)
     else
        CgcCpf := copy(CgcCpf,1,2) + '.' + copy(CgcCpf,3,3) + '.' + copy(CgcCpf,6,3) + '/' + copy(CgcCpf,09,4) + '-' + copy(CgcCpf,13,2);

  end;

  Result := PChar(CgcCpf);

  {$ifdef FULDebug}
  WriteDebug('fFormatCgcCpf() - Exit');
  {$endif}

end;

function fCheckFiles(pDate,pTime,pLocal,pArquivo: PChar): PChar;
var
nHnd: Integer;
cDate,cTime,cArquivo,ret : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fCheckFiles() - Enter');
  {$endif}

  ret := 'Sim';

  if pos('/',pLocal) > 0 then
     cArquivo := LowerCase( Trim( pLocal ) ) + '/' + pArquivo
  else
     cArquivo := LowerCase( Trim( pLocal ) ) + '\' + pArquivo;

  nHnd := FileOpen( cArquivo, fmOpenRead ) ;

  if nHnd >= 0 then begin

     cDate := copy(FormatDateTime('dd/mm/yyyy HH:mm:ss',FileDateToDateTime(FileGetDate(nHnd))),01,10);
     cTime := copy(FormatDateTime('dd/mm/yyyy HH:mm:ss',FileDateToDateTime(FileGetDate(nHnd))),12,08);

     FileClose( nHnd ) ;

     if (cDate <> pDate) or (cTime <> pTime) then ret := 'Nao';

     end
  else
     ret := 'Nao';

  Result := PChar(ret);

  {$ifdef FULDebug}
  WriteDebug('fCheckFiles() - Exit');
  {$endif}

end;

function fTransDocl(Texto: PChar; var NumSeq,NumDoc : integer): PChar;
var
i : integer;
TextDoc,SeqLib : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fTransDocl() - Enter');
  {$endif}

  if Length(TrimLeft(TrimRight(IntToStr(NumSeq)))) > 1 then
     SeqLib := '1'
  else
     SeqLib := TrimLeft(TrimRight(IntToStr(NumSeq)));

  TextDoc := TrimLeft(TrimRight(IntToStr(NumDoc)));

  for i := 1 to (6 - Length(TrimLeft(TrimRight(TextDoc)))) do
      TextDoc := '0' + TrimLeft(TrimRight(TextDoc));

  Result := PChar(Texto + SeqLib + TextDoc);

  {$ifdef FULDebug}
  WriteDebug('fTransDocl() - Exit');
  {$endif}

end;

function fTransDocr(Texto: PChar; var NumDoc : integer): PChar;
var
i : integer;
TextDoc : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fTransDocr() - Enter');
  {$endif}

  TextDoc := TrimLeft(TrimRight(IntToStr(NumDoc)));

  for i := 1 to (7 - Length(TrimLeft(TrimRight(TextDoc)))) do
      TextDoc := '0' + TrimLeft(TrimRight(TextDoc));

  Result := PChar(Texto + TextDoc);

  {$ifdef FULDebug}
  WriteDebug('fTransDocr() - Exit');
  {$endif}

end;

function fLengthStr(pTexto: PChar): integer;
begin

  {$ifdef FULDebug}
  WriteDebug('fLengthStr() - Enter');
  {$endif}

  Result := Length(TrimLeft(TrimRight(PTexto)));

  {$ifdef FULDebug}
  WriteDebug('fLengthStr() - Exit');
  {$endif}

end;

function fTextoOcor(pTexto1,pTexto2,pTexto3,pTexto4,pTexto5,pTexto6,pTexto7: PChar): PChar;
var
rTexto,rTexto1,rTexto2,rTexto3,rTexto4,rTexto5,rTexto6,rTexto7 : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fTextoOcor() - Enter');
  {$endif}

{  rTexto1 := UpperCase(TrimLeft(TrimRight(pTexto1)));
  rTexto2 := UpperCase(TrimLeft(TrimRight(pTexto2)));
  rTexto3 := UpperCase(TrimLeft(TrimRight(pTexto3)));
  rTexto4 := UpperCase(TrimLeft(TrimRight(pTexto4)));
  rTexto5 := UpperCase(TrimLeft(TrimRight(pTexto5)));
  rTexto6 := UpperCase(TrimLeft(TrimRight(pTexto6)));
  rTexto7 := UpperCase(TrimLeft(TrimRight(pTexto7)));

  rTexto := '';

  if TrimLeft(TrimRight(rTexto1)) <> '' then rTexto := rTexto + TrimLeft(TrimRight(rTexto1));

  if TrimLeft(TrimRight(rTexto2)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto2));

  if TrimLeft(TrimRight(rTexto3)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto3));

  if TrimLeft(TrimRight(rTexto4)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto4));

  if TrimLeft(TrimRight(rTexto5)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto5));

  if TrimLeft(TrimRight(rTexto6)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto6));

  if TrimLeft(TrimRight(rTexto7)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto7));

  Result := PChar(copy(rTexto,1,100));
 }
 rtexto := (trim(ptexto1)+trim(ptexto2)+trim(ptexto3)+trim(ptexto4)+trim(ptexto5)+trim(ptexto6)+trim(ptexto7));
 Result := PChar(copy(rTexto,1,99));

  {$ifdef FULDebug}
  WriteDebug('fTextoOcor() - Exit');
  {$endif}

end;

function fTextOcorL(pTexto01,pTexto02,pTexto03,pTexto04,pTexto05,pTexto06,pTexto07,pTexto08,pTexto09,pTexto10: PChar): PChar;
var
rTexto,rTexto01,rTexto02,rTexto03,rTexto04,rTexto05,rTexto06,rTexto07,rTexto08,rTexto09,rTexto10 : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fTextOcorL() - Enter');
  {$endif}

  rTexto01 := UpperCase(TrimLeft(TrimRight(pTexto01)));
  rTexto02 := UpperCase(TrimLeft(TrimRight(pTexto02)));
  rTexto03 := UpperCase(TrimLeft(TrimRight(pTexto03)));
  rTexto04 := UpperCase(TrimLeft(TrimRight(pTexto04)));
  rTexto05 := UpperCase(TrimLeft(TrimRight(pTexto05)));
  rTexto06 := UpperCase(TrimLeft(TrimRight(pTexto06)));
  rTexto07 := UpperCase(TrimLeft(TrimRight(pTexto07)));
  rTexto08 := UpperCase(TrimLeft(TrimRight(pTexto08)));
  rTexto09 := UpperCase(TrimLeft(TrimRight(pTexto09)));
  rTexto10 := UpperCase(TrimLeft(TrimRight(pTexto10)));

  rTexto := '';

  if TrimLeft(TrimRight(rTexto01)) <> '' then rTexto := TrimLeft(TrimRight(rTexto01));

  if TrimLeft(TrimRight(rTexto02)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto02));
  if TrimLeft(TrimRight(rTexto03)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto03));
  if TrimLeft(TrimRight(rTexto04)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto04));
  if TrimLeft(TrimRight(rTexto05)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto05));
  if TrimLeft(TrimRight(rTexto06)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto06));
  if TrimLeft(TrimRight(rTexto07)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto07));
  if TrimLeft(TrimRight(rTexto08)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto08));
  if TrimLeft(TrimRight(rTexto09)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto09));
  if TrimLeft(TrimRight(rTexto10)) <> '' then rTexto := rTexto + ' ' + TrimLeft(TrimRight(rTexto10));

  Result := PChar(copy(rTexto,1,100));

  {$ifdef FULDebug}
  WriteDebug('fTextOcorL() - Exit');
  {$endif}

end;

function fBackup(pSequenc1,pSequenc2,pSequenc3,pArquivo: PChar): PChar;
var
s,arq,Linha,rSequenc1,rSequenc2,rSequenc3,rArquivo : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fBackup() - Enter');
  {$endif}

  rArquivo := LowerCase(TrimLeft(TrimRight(pArquivo)));

  rSequenc1 := LowerCase(TrimLeft(TrimRight(pSequenc1))); {Banco de Dados}
  rSequenc2 := LowerCase(TrimLeft(TrimRight(pSequenc2))); {pasta de Backup}
  rSequenc3 := LowerCase(TrimLeft(TrimRight(pSequenc3))); {Ferramenta de Backup}

  s := 'Nao';

  if Length(rSequenc1) > 0 then begin

     arq := rSequenc1 + '/' + rArquivo + '.gdb';

     if FileExists(arq) then begin

        s := '002';

        arq := rSequenc3 + '/gbak';

        if FileExists(arq) then begin

           s := '003';

           if DirectoryExists(rSequenc2) then begin

              Linha := rSequenc3 + '/gbak -V -IGNORE -USER SYSDBA -PASS ibsade20 ' + rsequenc1 + '/' + rArquivo + '.gdb' + ' ' + rSequenc2 + '/' + rArquivo + '.gbk';

              Libc.system(PChar(Linha));

              s := 'Sim';

           end;
        end;
     end;
  end;

  Result := PChar(s);

  {$ifdef FULDebug}
  WriteDebug('fBackup() - Exit');
  {$endif}
end;

function fRestore(pSequenc1,pSequenc2,pSequenc3,pBanco: PChar): PChar;
var
s,arq,Linha,rSequenc1,rSequenc2,rSequenc3,rBanco : string;
begin

  {$ifdef FULDebug}
  WriteDebug('fRestore() - Enter');
  {$endif}

  rBanco := LowerCase(TrimLeft(TrimRight(pBanco)));

  rSequenc1 := LowerCase(TrimLeft(TrimRight(pSequenc1))); {Banco de Dados}
  rSequenc2 := LowerCase(TrimLeft(TrimRight(pSequenc2))); {pasta de Restore}
  rSequenc3 := LowerCase(TrimLeft(TrimRight(pSequenc3))); {Ferramenta de Backup}

  s := 'Nao';

  if Length(rSequenc1) > 0 then begin

     arq := rSequenc1 + '/' + rBanco + '.gbk';

     if FileExists(arq) then begin

        arq := rSequenc3 + '/gbak';

        if FileExists(arq) then begin

           if DirectoryExists(rSequenc2) then begin

              Linha := rSequenc3 + '/gbak -CREATE -V -R -USER SYSDBA -PASS ibsade20 ' + rSequenc1 + '/' + rBanco + '.gbk' + ' ' + rSequenc2 + '/' + rBanco + '.gdb';

              Libc.system(PChar(Linha));

              s := 'Sim';

           end;
        end;
     end;
  end;

  Result := PChar(s);

  {$ifdef FULDebug}
  WriteDebug('fRestore() - Exit');
  {$endif}
  
end;

function fEncDirectory(pSequenc: PChar): PChar;
var
s,rSequenc : string;
begin

  {$ifdef FULDebug}
  WriteDebug('EncDirectory() - Enter');
  {$endif}

  rSequenc := TrimLeft(TrimRight(pSequenc));

  if Length(rSequenc) > 0 then begin

     if DirectoryExists(LowerCase(rSequenc)) then
        s := 'SIM'
     else
        s := 'NAO';

     end
  else
     s := 'NAO';

  Result := PChar(s);

  {$ifdef FULDebug}
  WriteDebug('EncDirectory() - Exit');
  {$endif}

end;

function fEncArquivo(pSequenc: PChar): PChar;
var
i,j : integer;
pTexto,pasta : string;
a,b,fa,fb,rSequenc1,rSequenc2,rCurrent : string;
begin

  {$ifdef FULDebug}
  WriteDebug('EncArquivo() - Enter');
  {$endif}

  rSequenc1 := TrimLeft(TrimRight(pSequenc));

  a := '/\:ABCDEFGHIJLMNOPQRSTUVXZWYK0123456789«¡¿¬ƒ… ÀÃÕŒœ“”‘Ÿ€‹ ';
  b := 'S07GKVYQ1TL8XAD9JEZ5I2P3RB46NOCMUHFatrkulwzqmibvdjnvxcgehy';

  fa := '/\:ABCDEFGHIJLMNOPQRSTUVXZWYK0123456789«¡¿¬ƒ… ÀÃÕŒœ“”‘Ÿ€‹ ';
  fb := 'S07GKVYQ1TL8XAD9JEZ5I2P3RB46NOCMUHFatrkulwzqmibvdjnvxcgehy';

  j := Length(rSequenc1);

  rSequenc2 := '';

  for i := 1 to j do
      rSequenc2 := TrimLeft(TrimRight(rSequenc2)) + copy(a,pos(copy(rSequenc1,i,1),b),1);

  rCurrent := copy(rSequenc2,03,02) + copy(rSequenc2,14,02) +
              copy(rSequenc2,25,02) + copy(rSequenc2,36,02) +
              copy(rSequenc2,45,02) + copy(rSequenc2,51,02) +
              copy(rSequenc2,43,02) + copy(rSequenc2,40,02) +
              copy(rSequenc2,34,02) + copy(rSequenc2,31,02) +
              copy(rSequenc2,23,02) + copy(rSequenc2,20,02) +
              copy(rSequenc2,12,02) + copy(rSequenc2,09,02) + copy(rSequenc2,01,02);

  if Length(TrimLeft(TrimRight(rCurrent))) = 30 then begin

     pTexto := '';

     for i := 1 to Length(rCurrent) do begin

         if pos('0',rCurrent) > 0 then begin

            pTexto := TrimLeft(TrimRight(pTexto)) + copy(rCurrent,1,pos('0',rCurrent));

            rCurrent := copy(rCurrent,pos('0',rCurrent) + 1,(Length(TrimLeft(TrimRight(rCurrent))) - pos('0',rCurrent)));

         end;
     end;

     pasta := '';

     i := Length(pTexto);

     for j := 1 to i do
         pasta := pasta + copy(fa,pos(copy(pTexto,j,1),fb),1);

     pasta := LowerCase(copy(pasta,1,pos('\\\',pasta)-1));

     if DirectoryExists(LowerCase(pasta)) then begin

        if pos('/',pasta) > 0 then
           pasta := pasta + '/landrive'
        else
           pasta := pasta + '\landrive';

        if FileExists(pasta) then
           result := 'Sim'
        else
           result := 'Nao';

        end
     else
        Result := 'Nao';

     end
  else
     Result := 'Nao';

  {$ifdef FULDebug}
  WriteDebug('EncArquivo() - Exit');
  {$endif}

end;

{*************************************************************************
* Rotina: Criptografar Arquivos
*************************************************************************}
function fPasswReg(Criptxt: PChar): PChar;
var
i,j : integer;
a,b,s,rCriptxt : string;
begin

  {$ifdef FULDebug}
  WriteDebug('PasswReg() - Enter');
  {$endif}

  a := 'ABCDEFGHIJLMNOPQRSTUVXZWYK0123456789\/:«¡¿¬ƒ… ÀÃÕŒœ“”‘Ÿ€‹';
  b := '#ÀÒjÆ<Á´ﬁ∂•±Ω&?mßÉá§Ê£˙isø¨ùﬂ¢µ©ªCWQ6å◊K@+—)$ÿº∫ú^([]}{73';

  rCriptxt := UpperCase(TrimLeft(TrimRight(Criptxt)));

  j := Length(rCriptxt);

  s := '';

  i := 0;

  for i := 1 to j do
      s := TrimLeft(TrimRight(s)) + copy(b,pos(copy(rCriptxt,i,1),a),1);

  Result := PChar(s);

  {$ifdef FULDebug}
  WriteDebug('PasswReg() - Exit');
  {$endif}

end;

{*************************************************************************
* Rotina: Verificar a sequencia informada para validaÁıes de Software
*************************************************************************}
function fCheckReg(pSequenc1,pSequenc2: PChar): PChar;
var
ArqText : TextFile;
x,i,reg,fAno,fMes,fDia : integer;
a,b,pTexto,rCurrent,rsequenc1,rsequenc2 : string;
s,Hor,rDataHora,Hora,pasta,ano,mes,dia,pOcor,rRegister : string;
begin

  {$ifdef FULDebug}
  WriteDebug('CheckReg() - Enter');
  {$endif}

  { Erros que Podem Ocorrer

    . Chave de IdentificaÁ„o Informada Esta Incompleta                  - 'ER1'
    . Existem Caracteres Invalidos na Chave de IdentificaÁ„o Informada  - 'ER2'
    . Serial Informado Invalido. Consulte o Administrador do Software   - 'ER3'
    . Serial n„o Identificado. Consulte o Administrador do Software     - 'ER4' }

  a := '/\:ABCDEFGHIJLMNOPQRSTUVXZWYK0123456789«¡¿¬ƒ… ÀÃÕŒœ“”‘Ÿ€‹ ';
  b := 'S07GKVYQ1TL8XAD9JEZ5I2P3RB46NOCMUHFatrkulwzqmibvdjnvxcgehy';

  rSequenc1 := TrimLeft(TrimRight(pSequenc1));
  rSequenc2 := TrimLeft(TrimRight(pSequenc2));

  pOCor := 'ABCDEFGHIJLMNOPQRSTUVXZWYK';

  if Length(TrimLeft(TrimRight(rSequenc1))) = 30 then begin

     ano := copy(rSequenc1,23,02) + copy(rSequenc1,10,02);
     mes := copy(rSequenc1,26,02);
     dia := copy(rSequenc1,21,02);
     Hor := copy(rSequenc1,12,01) + copy(rSequenc1,20,01) + copy(rSequenc1,29,02) + copy(rSequenc1,08,02);

     rRegister := copy(rSequenc2,11,01)+copy(rSequenc2,22,01)+copy(rSequenc2,33,01)+copy(rSequenc2,53,01);

     reg := 0;

     for i := 1 to Length(rRegister) do begin

         if (pos(copy(rRegister,i,1),pOcor) > 0) and (reg = 0) then reg := 1;

     end;

     if reg = 0 then begin

        rCurrent := copy(rSequenc2,03,02) + copy(rSequenc2,14,02) +
                    copy(rSequenc2,25,02) + copy(rSequenc2,36,02) +
                    copy(rSequenc2,45,02) + copy(rSequenc2,51,02) +
                    copy(rSequenc2,43,02) + copy(rSequenc2,40,02) +
                    copy(rSequenc2,34,02) + copy(rSequenc2,31,02) +
                    copy(rSequenc2,23,02) + copy(rSequenc2,20,02) +
                    copy(rSequenc2,12,02) + copy(rSequenc2,09,02) + copy(rSequenc2,01,02);

        rDataHora := copy(rSequenc2,27,02) + copy(rSequenc2,07,02) +
                     copy(rSequenc2,29,02) + copy(rSequenc2,18,02) +
                     copy(rSequenc2,38,02) + copy(rSequenc2,16,02) + copy(rSequenc2,05,02);

        pTexto := ano + mes + dia + Hor;

        reg := 0;

        for i := 1 to Length(pTexto) do begin

            if (pos(copy(pTexto,i,1),pOcor) > 0) and (reg = 0) then reg := 1;

        end;

        if reg = 0 then begin

           if Ano <> '0000' then begin

              fAno := (StrToInt(Ano) * 3) - 178;

              if fAno > 0 then begin

                 ano := '';

                 for x := 1 to (4 - Length(TrimLeft(TrimRight(IntToStr(fAno))))) do
                     ano := TrimLeft(TrimRight(ano))+'0';

                 ano := ano + TrimLeft(TrimRight(IntToStr(fAno)));

                 if Mes <> '00' then begin

                    if (StrToInt(Mes) >= 1) and (StrToInt(Mes) <= 12) then begin

                       fMes := StrToInt(Mes) * 3;

                       mes := '';

                       for x := 1 to (2 - Length(TrimLeft(TrimRight(IntToStr(fMes))))) do
                           mes := TrimLeft(TrimRight(mes))+'0';

                       mes := mes + TrimLeft(TrimRight(IntToStr(fMes)));

                       if dia <> '00' then begin

                          if (StrToInt(dia) >= 1) and (StrToInt(dia) <= 31) then begin

                             fDia := StrToInt(dia) * 3;

                             dia := '';

                             for x := 1 to (2 - Length(TrimLeft(TrimRight(IntToStr(fDia))))) do
                                 dia := TrimLeft(TrimRight(dia))+'0';

                             dia := dia + TrimLeft(TrimRight(IntToStr(fDia)))

                             end
                          else
                             s := 'ER2';

                          end
                       else
                          s := 'ER2';

                       end
                    else
                       s := 'ER2';

                    end
                 else
                    s := 'ER2';

                 end
              else
                 s := 'ER2';

              end
           else
              s := 'ER2';

           end
        else
           s := 'ER2';

        end
     else
        s := 'ER2';

     end
  else
     s := 'ER1';

  if TrimLeft(TrimRight(s)) = '' then begin

     Hora := copy(Hor,05,02)+copy(Hor,01,02)+copy(Hor,03,02);

     Hora := ano + mes + dia + Hora;

     pTexto := '';

     for x := 1 to Length(rCurrent) do begin

         if pos('0',rCurrent) > 0 then begin

            pTexto := TrimLeft(TrimRight(pTexto)) + copy(rCurrent,1,pos('0',rCurrent));

            rCurrent := copy(rCurrent,pos('0',rCurrent) + 1,(Length(TrimLeft(TrimRight(rCurrent))) - pos('0',rCurrent)));

         end;
     end;

     pasta := '';

     i := Length(pTexto);

     for x := 1 to i do
         pasta := pasta + copy(a,pos(copy(pTexto,x,1),b),1);

     pasta := copy(pasta,1,pos('\\\',pasta)-1);

     if Hora = rDataHora then begin

        if DirectoryExists(LowerCase(pasta)) then begin

           if pos('/',pasta) > 0 then
              pasta := pasta + '/landrive'
           else
              pasta := pasta + '\landrive';

           AssignFile(ArqText,LowerCase(pasta));
           Rewrite(ArqText);
           Writeln(ArqText, '$@ù@%∂•±ùùùΩ&?mßùùÉá&#ùù');
           CloseFile(ArqText);

           s := 'FLC';

           end
        else
           s := 'ER4';

        end
     else
        s := 'ER3';
  end;

  Result := PChar(s);

  {$ifdef FULDebug}
  WriteDebug('CheckReg() - Exit');
  {$endif}

end;

{*************************************************************************
* Rotina: Gerar Sequencia para ValidaÁ„o de Software
*************************************************************************}
function fCreateReg(pSequenc1,pSequenc2,pSequenc3,pSequenc4,pSequenc5,pCurrent,pRegister: PChar): PChar;
var
x,e,r,j : integer;
fano,fmes,fdia : integer;
rsequenc,rCurrent,rRegister : string;
a,b,pasta,Alfa,Hora,pOcor,pTexto,s,ano,mes,dia : string;
begin

  {$ifdef FULDebug}
  WriteDebug('CreateReg() - Enter');
  {$endif}

  Alfa := 'N0U1V2M3P4R5G6H7I8J9LDAOEQFSTBCXZWYK';

  a := '/\:ABCDEFGHIJLMNOPQRSTUVXZWYK0123456789«¡¿¬ƒ… ÀÃÕŒœ“”‘Ÿ€‹ ';
  b := 'S07GKVYQ1TL8XAD9JEZ5I2P3RB46NOCMUHFatrkulwzqmibvdjnvxcgehy';

  pOCor := 'ABCDEFGHIJLMNOPQRSTUVXZWYK';

  { Erros que Podem Ocorrer

    . IdentificaÁ„o Informada Esta Incompleta        - 'ER001'
    . IdentificaÁ„o Informada Invalida               - 'ER002'
    . Numero de IdentificaÁ„o com Caractere Invalido - 'ER003'               }

  rSequenc  := TrimLeft(TrimRight(pSequenc1))+TrimLeft(TrimRight(pSequenc2)) +
               TrimLeft(TrimRight(pSequenc3))+TrimLeft(TrimRight(pSequenc4)) +
               TrimLeft(TrimRight(pSequenc5));
  rCurrent  := TrimLeft(TrimRight(pCurrent));
  rRegister := TrimLeft(TrimRight(pRegister));

  pTexto := '';

  for x := 1 to (5 - Length(TrimLeft(TrimRight(IntToStr(StrToInt(rRegister)))))) do
      pTexto := TrimLeft(TrimRight(pTexto))+'0';

  rRegister := pTexto + TrimLeft(TrimRight(IntToStr(StrToInt(rRegister))));

  s := '';

  if Length(rSequenc) >= 30 then begin

     ano := copy(rSequenc,23,02)+copy(rSequenc,10,02);
     mes := copy(rSequenc,26,02);
     dia := copy(rSequenc,21,02);

     Hora := copy(rSequenc,12,01)+copy(rSequenc,20,01)+copy(rSequenc,29,02)+copy(rSequenc,08,02);

     pTexto := ano + mes + dia + Hora;

     e := 0;

     x := 1;

     while x <= Length(pTexto) do begin

           if pos(copy(pTexto,x,1),pOcor) > 0 then begin

              e := 1;
              x := Length(pTexto) + 1;

           end;

           x := x + 1;

     end;

     if e = 0 then begin

        if Ano <> '0000' then begin

           fAno := (StrToInt(Ano) * 3) - 178;

           if fAno > 0 then begin

              ano := '';

              for x := 1 to (4 - Length(TrimLeft(TrimRight(IntToStr(fAno))))) do
                  ano := TrimLeft(TrimRight(ano))+'0';

              ano := ano + TrimLeft(TrimRight(IntToStr(fAno)));

              if Mes <> '00' then begin

                 if (StrToInt(Mes) >= 1) and (StrToInt(Mes) <= 12) then begin

                    fMes := StrToInt(Mes) * 3;

                    mes := '';

                    for x := 1 to (2 - Length(TrimLeft(TrimRight(IntToStr(fMes))))) do
                        mes := TrimLeft(TrimRight(mes))+'0';

                    mes := mes + TrimLeft(TrimRight(IntToStr(fMes)));

                    if dia <> '00' then begin

                       if (StrToInt(dia) >= 1) and (StrToInt(dia) <= 31) then begin

                          fDia := StrToInt(dia) * 3;

                          dia := '';

                          for x := 1 to (2 - Length(TrimLeft(TrimRight(IntToStr(fDia))))) do
                              dia := TrimLeft(TrimRight(dia))+'0';

                          dia := dia + TrimLeft(TrimRight(IntToStr(fDia)))

                          end
                       else
                          s := 'ERR003';

                       end
                    else
                       s := 'ERR003';

                    end
                 else
                    s := 'ERR003';

                 end
              else
                 s := 'ERR003';

              end
           else
              s := 'ERR003';

           end
        else
           s := 'ERR003';

        end
     else
        s := 'ERR003';

     end
  else
     s := 'ERR001';

  if TrimLeft(TrimRight(s)) = '' then begin

     Hora := copy(Hora,05,02)+copy(Hora,01,02)+copy(Hora,03,02);

     if TrimLeft(TrimRight(rCurrent)) <> '' then begin

        rCurrent := rCurrent + '\\\';

        pasta := '';

        for x := 1 to Length(rCurrent) do
            pasta := pasta + copy(b,pos(copy(rCurrent,x,1),a),1);

        x := 30 - Length(TrimLeft(TrimRight(pasta)));

        e := 0;

        pTexto := '';

        Randomize;

        for e := 1 to x do begin

            pOcor := TrimLeft(TrimRight(IntToStr(Random(50000))));

            r := 0;

            for j := Length(pOcor) downto 1 do begin

                if (copy(pOCor,j,1) <> '0') and (r = 0) then r := StrToInt(copy(pOCor,j,1));

            end;

            pTexto := pTexto + copy(alfa,r,1);

        end;

        pTexto := ano + mes + dia + Hora + rRegister + pasta + pTexto;

        pasta := TrimLeft(TrimRight(IntToStr(Random(50000))));

        if Length(TrimLeft(TrimRight(IntToStr(StrToInt(pasta))))) > 4 then pasta := copy(pasta,1,4);

        for x := 1 to (4 - Length(TrimLeft(TrimRight(IntToStr(StrToInt(pasta)))))) do
            pasta := '0' + TrimLeft(TrimRight(pasta));

        s := copy(pTexto,48,02)+copy(pTexto,20,02)+copy(pTexto,13,02)+copy(pTexto,03,02)+
             copy(pTexto,46,02)+copy(pTexto,15,01)+copy(pTexto,44,02)+copy(pTexto,22,02)+
             copy(pTexto,11,02)+copy(pTexto,07,02)+copy(pTexto,42,02)+copy(pTexto,16,01)+
             copy(pTexto,40,02)+copy(pTexto,24,02)+copy(pTexto,01,02)+copy(pTexto,05,02)+
             copy(pTexto,38,02)+copy(pTexto,17,01)+copy(pTexto,36,02)+copy(pTexto,26,02)+
             copy(pTexto,09,02)+copy(pTexto,34,02)+copy(pTexto,18,01)+copy(pTexto,32,02)+
             copy(pTexto,28,02)+pasta+copy(pTexto,30,02)+copy(pTexto,19,01);

        end
     else
        s := 'ERR001';
  end;

  Result := PChar(s);

  {$ifdef FULDebug}
  WriteDebug('CreateReg() - Exit');
  {$endif}

end;

function fDSemana(PData: TDateTime): PChar;
var
days: array[1..7] of string;
begin
  days[1] := 'Domingo';
  days[2] := 'Segunda Feira';
  days[3] := 'TerÁa Feira';
  days[4] := 'Quarta Feira';
  days[5] := 'Quinta Feira';
  days[6] := 'Sexta Feira';
  days[7] := 'Sabado';
  result := PChar(days[DayOfWeek(PData)]);
end;

function lTrim(sz: PChar): PChar;
begin
  {$ifdef FULDebug}
  WriteDebug('lTrim() - Enter');
  {$endif}
  result := PChar(TrimLeft(String(sz)));
  {$ifdef FULDebug}
  WriteDebug('lTrim() - Exit');
  {$endif}
end;

function FTrim(sz: PChar): PChar;
begin
  {$ifdef FULDebug}
  WriteDebug('lTrim() - Enter');
  {$endif}
  result := PChar(Trim((sz)));
  {$ifdef FULDebug}
  WriteDebug('lTrim() - Exit');
  {$endif}
end;

function rTrim(sz: PChar): PChar;
begin
  {$ifdef FULDebug}
  WriteDebug('rTrim() - Enter');
  {$endif}
  result := PChar(TrimRight(String(sz)));
  {$ifdef FULDebug}
  WriteDebug('rTrim() - Exit');
  {$endif}
end;

function ExtrTime(Texto : PChar): PChar;
var
x : integer;
sTimer : string;
begin

  {$ifdef FULDebug}
  WriteDebug('ExtrTime() - Enter');
  {$endif}

  x := pos(':',Texto);

  sTimer := copy(Texto,(x-2),2);
  sTimer := sTimer + copy(Texto,x,6);

  if Length(TrimLeft(TrimRight(sTimer))) = 7 then
     sTimer := '0'+TrimLeft(TrimRight(sTimer));

  Result := PChar(sTimer);

  {$ifdef FULDebug}
  WriteDebug('ExtrTime() - Exit');
  {$endif}

end;

function Substring(Texto: PChar; var Pos1,Pos2 : integer): PChar;
begin

  {$ifdef FULDebug}
  WriteDebug('Substring() - Enter');
  {$endif}

  Result := PChar(copy(Texto,Pos1,Pos2));

  {$ifdef FULDebug}
  WriteDebug('Substring() - Exit');
  {$endif}

end;

end.

