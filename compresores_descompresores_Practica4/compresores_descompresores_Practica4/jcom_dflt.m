function RC = jcom_dflt(fname, caliQ)

    disptext=1; % Flag de verbosidad

    if disptext

        disp('--------------------------------------------------');

        disp('Funcion jcom_dflt:');

    end

% Instante inicial

    tc=cputime;

% Lee archivo de imagen

% Convierte a espacio de color YCbCr

% Amplia dimensiones a multiplos de 8

% X: Matriz original de la imagen en espacio RGB

% Xamp: Matriz ampliada de la imagen en espacio YCbCr

    [X, Xamp, tipo, m, n, mamp, namp, TO]=imlee(fname);

% Calcula DCT bidimensional en bloques de 8 x 8 pixeles

    Xtrans = imdct(Xamp);

% Cuantizacion de coeficientes

    Xlab=quantmat(Xtrans, caliQ);

% Genera un scan por cada componente de color

% Cada scan es una matriz mamp x namp

% Cada bloque se reordena en zigzag

    XScan=scan(Xlab);

% Codifica los tres scans, usando Huffman por defecto

    [CodedY,CodedCb,CodedCr]=EncodeScans_dflt(XScan);
    [~, nombre, ~] = fileparts(fname);
    fout = strcat(nombre, '.hud');
    e = cputime - tc;
% --- Escribir el archivo ---

    fid = fopen(fout, 'w');
    fwrite(fid, [m n caliQ], 'uint16');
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
    disp('Terminado jcom_dftl');
    disp('--------------------------------------------------');

end
