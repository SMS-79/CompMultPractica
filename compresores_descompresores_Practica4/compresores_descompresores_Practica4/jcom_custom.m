function RC = jcom_custom(fname, caliQ)

 

    disptext=1; % Flag de verbosidad

    if disptext

        disp('--------------------------------------------------');

        disp('Funcion jcom_custom:');

    end

    tc=cputime;

    [X, Xamp, tipo, m, n, mamp, namp, TO]=imlee(fname);
    Xtrans = imdct(Xamp);
    Xlab=quantmat(Xtrans, caliQ);
    XScan=scan(Xlab);
    [CodedY, CodedCb, CodedCr, BITS_Y_DC, HUFFVAL_Y_DC, BITS_Y_AC, HUFFVAL_Y_AC, BITS_C_DC, HUFFVAL_C_DC, BITS_C_AC, HUFFVAL_C_AC] = EncodeScans_custom(XScan);
    e = cputime - tc;
    [~, nombre, ~] = fileparts(fname);
    fout = strcat(nombre, '.hud');

    fid = fopen(fout, 'w');
    fwrite(fid, [m n caliQ], 'uint16');
    fwrite(fid, length(BITS_Y_DC), 'uint8');
    fwrite(fid, BITS_Y_DC, 'uint8');
    fwrite(fid, length(HUFFVAL_Y_DC), 'uint8');
    fwrite(fid, HUFFVAL_Y_DC, 'uint8');

    
    fwrite(fid, length(BITS_Y_AC), 'uint8');
    fwrite(fid, BITS_Y_AC, 'uint8');
    fwrite(fid, length(HUFFVAL_Y_AC), 'uint8');
    fwrite(fid, HUFFVAL_Y_AC, 'uint8');

    fwrite(fid, length(BITS_C_DC), 'uint8');
    fwrite(fid, BITS_C_DC, 'uint8');
    fwrite(fid, length(HUFFVAL_C_DC), 'uint8');
    fwrite(fid, HUFFVAL_C_DC, 'uint8');

    fwrite(fid, length(BITS_C_AC), 'uint8');
    fwrite(fid, BITS_C_AC, 'uint8');
    fwrite(fid, length(HUFFVAL_C_AC), 'uint8');
    fwrite(fid, HUFFVAL_C_AC, 'uint8');
    fwrite(fid, [length(CodedY) length(CodedCb) length(CodedCr)], 'uint32');
    fwrite(fid, bits2bytes(CodedY), 'uint8');
    fwrite(fid, bits2bytes(CodedCb), 'uint8');
    fwrite(fid, bits2bytes(CodedCr), 'uint8');
    fclose(fid);

% --- Relación de compresión ---

    tamOrig = dir(fname).bytes;
    tamComp = dir(fout).bytes;
    RC = 100 * (tamOrig-tamComp) / tamOrig;
    fprintf("%f",RC);
    
    if disptext
    disp('Compresion terminada');
    disp(sprintf('%s %1.6f', 'Tiempo total de CPU:', e));
    disp('Terminado jcom_custom');
    disp('--------------------------------------------------');
end
