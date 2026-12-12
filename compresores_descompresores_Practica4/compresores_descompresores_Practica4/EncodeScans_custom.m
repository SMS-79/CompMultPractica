function [CodedY, CodedCb, CodedCr, BITS_Y_DC, HUFFVAL_Y_DC, BITS_Y_AC, HUFFVAL_Y_AC, BITS_C_DC, HUFFVAL_C_DC, BITS_C_AC, HUFFVAL_C_AC] = EncodeScans_custom(XScan);


disptext=1; % Flag de verbosidad
if disptext
    disp('--------------------------------------------------');
    disp('Funcion EncodeScans_custom:');
end

tc=cputime;
YScan=XScan(:,:,1);
CbScan=XScan(:,:,2);
CrScan=XScan(:,:,3);


[Y_DC_CP, Y_AC_ZCP]=CollectScan(YScan);
[Cb_DC_CP, Cb_AC_ZCP]=CollectScan(CbScan);
[Cr_DC_CP, Cr_AC_ZCP]=CollectScan(CrScan);

% Tablas de luminancia
% Tabla Y_DC
[ehuf_Y_DC, BITS_Y_DC, HUFFVAL_Y_DC] = HufCodTables_custom(Y_DC_CP(:,1));
% Tabla Y_AC
[ehuf_Y_AC, BITS_Y_AC, HUFFVAL_Y_AC] = HufCodTables_custom(Y_AC_ZCP(:,1));
% Tablas de crominancia
% Tabla C_DC
[ehuf_C_DC, BITS_C_DC, HUFFVAL_C_DC] = HufCodTables_custom([Cb_DC_CP(:,1); Cr_DC_CP(:,1)]);
% Tabla C_AC
[ehuf_C_AC, BITS_C_AC, HUFFVAL_C_AC] = HufCodTables_custom([Cb_AC_ZCP(:,1); Cr_AC_ZCP(:,1)]);

CodedY=EncodeSingleScan(YScan, Y_DC_CP, Y_AC_ZCP, ehuf_Y_DC, ehuf_Y_AC);
CodedCb=EncodeSingleScan(CbScan, Cb_DC_CP, Cb_AC_ZCP, ehuf_C_DC, ehuf_C_AC);
CodedCr=EncodeSingleScan(CrScan, Cr_DC_CP, Cr_AC_ZCP, ehuf_C_DC, ehuf_C_AC);

e=cputime-tc;

if disptext
    disp('Componentes codificadas en binario');
    disp(sprintf('%s %1.6f', 'Tiempo de CPU:', e));
    disp('Terminado EncodeScans_custom');
end