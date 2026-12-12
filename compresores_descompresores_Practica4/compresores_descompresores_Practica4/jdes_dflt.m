function [MSE,RC] = jdes_dflt(fname)
   
    disptext=1; % Flag de verbosidad

    if disptext

        disp('--------------------------------------------------');

        disp('Funcion jdes_dflt:');

    end
    
    tc = cputime;

    [fid, errmsg] = fopen(fname, 'r');
    disp(fid);
    disp(errmsg);
    m = fread(fid, 1, 'uint16');
    n = fread(fid, 1, 'uint16');
    caliQ = fread(fid, 1, 'uint16');

    lenY = fread(fid, 1, 'uint32');
    lenCb = fread(fid, 1, 'uint32');
    lenCr = fread(fid, 1, 'uint32');

    bytesY = fread(fid, ceil(lenY/8), 'uint8');
    bytesCb = fread(fid, ceil(lenCb/8), 'uint8');
    bytesCr = fread(fid, ceil(lenCr/8), 'uint8');
    fclose(fid);

    CodedY = bytes2bits(bytesY, rem(lenY,8));
    CodedCb = bytes2bits(bytesCb, rem(lenCb,8));
    CodedCr = bytes2bits(bytesCr, rem(lenCr,8));

    mamp = 8 * ceil(m/8);
    namp = 8 * ceil(n/8);
    
    
% Decodifica los tres Scans a partir de strings binarios
    XScanrec=DecodeScans_dflt(CodedY,CodedCb,CodedCr,[mamp namp]);

% Recupera matrices de etiquetas en orden natural
%  a partir de orden zigzag
    Xlabrec=invscan(XScanrec);

% Descuantizacion de etiquetas
    Xtransrec=desquantmat(Xlabrec, caliQ);

% Calcula iDCT bidimensional en bloques de 8 x 8 pixeles
% Como resultado, reconstruye una imagen YCbCr con tamaño ampliado
    Xamprec = imidct(Xtransrec,m, n);

% Convierte a espacio de color RGB
% Para ycbcr2rgb: % Intervalo [0,255]->[0,1]->[0,255]
    Xrecrd=round(ycbcr2rgb(Xamprec/255)*255);
    Xrec=uint8(Xrecrd);

% Repone el tamaño original
    Xrec=Xrec(1:m,1:n, 1:3);
    
    [~, nombre, ~] = fileparts(fname);
    original = strcat(nombre, '.bmp');
    X = imlee(original);

    imwrite(Xrec, strcat(nombre, '_des_def.bmp'));

    MSE = sum(sum(sum((double(Xrec) - double(X)).^2))) / (m*n*3);
    tamOrig = dir(original).bytes;
    tamComp = dir(fname).bytes;
    RC = 100 * (tamOrig-tamComp) / tamOrig;

% Tiempo de ejecucion
    e=cputime-tc;

% Test visual
    if disptext
        [m,n,p] = size(X);
        figure('Units','pixels','Position',[100 100 n m]);
        set(gca,'Position',[0 0 1 1]);
        image(X); 
        set(gcf,'Name','Imagen original X');
        figure('Units','pixels','Position',[100 100 n m]);
        set(gca,'Position',[0 0 1 1]);
        image(Xrec);
        set(gcf,'Name','Imagen reconstruida Xrec');
    end


if disptext
disp('Descompresion terminada');
disp(sprintf('%s %1.6f', 'Tiempo total de CPU:', e));
disp('Terminado jdes_dftl');
disp('--------------------------------------------------');
 end
