library UdfSade;

{ Important note about DLL memory management: ShareMem must be the
  first unit in your library's USES clause AND your project's (select
  Project-View Source) USES clause if your DLL exports any procedures or
  functions that pass strings as parameters or function results. This
  applies to all strings passed to and from your DLL--even those that
  are nested in records and classes. ShareMem is the interface unit to
  the BORLNDMM.DLL shared memory manager, which must be deployed along
  with your DLL. To avoid using BORLNDMM.DLL, pass string information
  using PChar or ShortString parameters. }

uses
  SysUtils,
  Classes,
  MatFuncoes in 'MatFuncoes.pas',
  StrFuncoes in 'StrFuncoes.pas';

exports
  // Funções Matematicas
  Modulo,
  CalcInterDiv,
  fDayYear,
  fGerSeqHis,
  fObsFatura,
  fRound,
  fHorasValor,
  MonthOfYear,
  YearOfDate,
  fStrZeros,
  fSomaHoras,
  fDiferHoras,
  fConverTime,
  fConverHora,
  fConverMinutos,
  fDiferTime,
  fCreateReg,
  fCheckReg,
  fPasswReg,
  fEncArquivo,
  fEncDirectory,
  fBackup,
  fRestore,
  fLengthStr,
  fTransDocr,
  fTransDocl,
  fCheckFiles,
  fFloatToStr,
  fIntToStr,
  fDateToStr,
  // Funções String
  fSeqRandom,
  fEndereco,
  Substring,
  fTextoOcor,
  fTextOcorL,
  ExtrTime,
  fExtrDay,
  lTrim,
  rTrim,
  fIntStrZeros,
  fFloatStrZeros,
  fFormatCgcCpf,
  fLeftChar,
  fTruncarValor,
  fIntCalc;

{$R *.RES}

begin

end.
