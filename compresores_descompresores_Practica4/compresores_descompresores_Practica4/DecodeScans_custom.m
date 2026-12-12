function XScanrec = DecodeScans_custom(CodedY, CodedCb, CodedCr, tam, BITS_Y_DC, huffval_Y_DC, BITS_Y_AC, huffval_Y_AC, BITS_C_DC, huffval_C_DC, BITS_C_AC, huffval_C_AC)
disptext=1; % Flag de verbosidad
if disptext
    disp('--------------------------------------------------');
    disp('Funcion DecodeScans_custom:');
end

tc=cputime;

[~, HUFFCODE] = HCodeTables(BITS_Y_DC, huffval_Y_DC);
[mincode_Y_DC, maxcode_Y_DC, valptr_Y_DC] = HDecodingTables(BITS_Y_DC, HUFFCODE);

[~, HUFFCODE] = HCodeTables(BITS_Y_AC, huffval_Y_AC);
[mincode_Y_AC, maxcode_Y_AC, valptr_Y_AC] = HDecodingTables(BITS_Y_AC, HUFFCODE);

[~, HUFFCODE] = HCodeTables(BITS_C_DC, huffval_C_DC);
[mincode_C_DC, maxcode_C_DC, valptr_C_DC] = HDecodingTables(BITS_C_DC, HUFFCODE);

[~, HUFFCODE] = HCodeTables(BITS_C_AC, huffval_C_AC);
[mincode_C_AC, maxcode_C_AC, valptr_C_AC] = HDecodingTables(BITS_C_AC, HUFFCODE);

YScanrec=DecodeSingleScan(CodedY,mincode_Y_DC,maxcode_Y_DC,valptr_Y_DC,huffval_Y_DC,mincode_Y_AC,maxcode_Y_AC,valptr_Y_AC,huffval_Y_AC,tam);
CbScanrec=DecodeSingleScan(CodedCb,mincode_C_DC,maxcode_C_DC,valptr_C_DC,huffval_C_DC,mincode_C_AC,maxcode_C_AC,valptr_C_AC,huffval_C_AC,tam);
CrScanrec=DecodeSingleScan(CodedCr,mincode_C_DC,maxcode_C_DC,valptr_C_DC,huffval_C_DC,mincode_C_AC,maxcode_C_AC,valptr_C_AC,huffval_C_AC,tam);


XScanrec=cat(3,YScanrec,CbScanrec,CrScanrec);


e=cputime-tc;

if disptext
    disp('Scans decodificados');
    disp(sprintf('%s %1.6f', 'Tiempo de CPU:', e));
    disp('Terminado DecodeScans_custom');
end