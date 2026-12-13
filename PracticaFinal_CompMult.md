# Práctica Final | Comprensión de imágenes basada en DCT

- **Asignatura** Compresión Multimedia  
- **Curso:** 4.º del Grado en Ingeniería Informática - 2026/2027  
- **Estudiante:** 
    - **Nombre:** Salvador Martínez Sánchez 
    - **Grupo:** G1.1 
    - **DNI:** 49448132H 
    - **Correo UMU:** salvador.m.s@um.es  
- **Profesor:** Antonio Martínez Sánchez
<div class="page"></div>

## Índice

1. [Resumen](#1-resumen)
2. [Introducción](#2-introducción)
3. [Metodología](#3-metodología)
   - [Entorno y diseño experimental](#31-entorno-y-diseño-experimental)
   - [Selección de imágenes y factores de calidad](#32-selección-de-imágenes-y-factores-de-calidad)
   - [Procedimiento y medidas](#33-procedimiento-y-medidas)
   - [Ampliaciones del experimento](#34-ampliaciones-del-experimento)
4. [Resultados experimentales](#4-resultados-experimentales)
   - [Resultados por imagen](#41-resultados-por-imagen)
   - [Comparación entre imágenes](#42-comparación-entre-imágenes)
   - [Comparación con JPEG de ImageMagick](#43-comparación-con-jpeg-de-imagemagick)
   - [Similitud estructural](#44-similitud-estructural)
5. [Conclusiones](#5-conclusiones)
6. [Bibliografía](#6-bibliografía)
7. [Anexo opcional](#7-anexo-opcional)

## 1. Resumen

[Completar al final en un párrafo breve. Indicar el objetivo, el alcance real de las pruebas y el hallazgo principal con un dato representativo.]

## 2. Introducción

En este proyecto, realizaremos un análisis y evaluación de dos implementaciones de funciones de compresión y descompresión basadas en DCT sobre 6 imágenes.

DCT es una transformada basada en la Transformada de Fourier discreta. A la hora de comprimir, tiene una etapa de cuantización con posibles pérdidas, y una etapa de codificación Huffman sin pérdida alguna. DCT resulta bastante útil a la hora de comprimir imágenes, ya que posee una buena capacidad de compactación de la información, el proceso es rápido y produce pocos errores.

El objetivo de este análisis es el de ver como varían los tamaños de compresión y errores en la reconstrucción al utilizar DCT con distintos factores de calidad.

## 3. Metodología

### 3.1. Entorno y diseño experimental

Las pruebas se realizaron en MATLAB R2020b, en el escritorio virtual Windows de EVA de la Universidad de Murcia. Se evaluaron seis imágenes con seis factores de calidad, para un total de 36 combinaciones de imagen y factor. Cada combinación se comprimió y descomprimió con Huffman por defecto y con Huffman a medida, lo que dio 72 ciclos. En cada pareja se mantuvieron fijos el BMP de entrada y el factor de calidad.

### 3.2. Selección de imágenes y factores de calidad

La selección combina escenas con zonas suaves, bordes y texturas, además de tres representaciones de una misma escena. En las versiones del barco se mantiene la resolución, lo que permite examinar cómo influyen la representación cromática y el tamaño de partida en la interpretación de las medidas.

La siguiente tabla identifica las imágenes utilizadas y su razón de uso.

<a name="tabla-1"></a>

| ID | Dimensiones | BMP | Razón para su utilización |
| --- | --- | --- | --- |
| Img01 | 640 x 480 | RGB de 24 bits, 921654 bytes | Se combina la pared con pocos detalles y variación suave con los detalles más precisos como los radios de la bicicleta o la rejilla de la estructura de la pared. Permite buscar pérdida localizada de detalle en una imagen que se comprime bastante. |
| Img06 | 240 × 320 | RGB de 24 bits, 230454 bytes | Combina zonas saturadas, bordes de alto contraste y muchos detalles. Permite examinar una escena donde las transiciones de color y contornos ocupan gran parte de la imagen. |
| Img09| 160 x 120 | RGB de 24 bits, 57654 bytes | Las losas muestran colores muy similares, pero con bastantes detalles como grietas, juntas y grano. Permite estudiar cómo se conserva la textura en una escena de tamaño reducido y poca variedad cromática. |
| Img11 | 640 x 480 | Indexado en color de 8 bits, 308278 bytes | Es la referencia en color indexado de la imagen del barco. Contiene muchos elementos de distintos tipos como el cielo con poca variación, la textura de la arena o los detalles y contornos del barco y elementos en la imagen. |
| Img15 | 640 x 480 | Indexado en grises de 8 bits, 308278 bytes | Es la imagen del barco en una escala de grises. Comparte el mismo tamaño y dimensiones que la imagen anterior. Permite ver como la diferencia de contenido cromático afecta a la compresión |
| Img21 | 640 x 480 | RGB de 24 bits, 921654 bytes | Es la imágen del barco con el color directo. Permite compararse con las dos anteriores y esta ocupa un mucho mayor número de bytes. |


Todas las imágenes se han obtenido a partir de las imágenes incluidas en la práctica 4.

- **Factores de calidad utilizados** · 30, 50, 80, 100, 150, 200

En cada prueba, caliQ ajusta los pasos de cuantización que se aplican a los coeficientes de la DCT. Cada entrada de las matrices estándar de luminancia y crominancia se multiplica por `caliQ/100` y se redondea al entero más cercano, con un mínimo de 1. Al cuantizar, cada coeficiente se divide por su paso y el cociente se redondea, y al reconstruir, se multiplica ese valor entero por el mismo paso. Con `caliQ = 100` se cuantiza con los pasos estándar. Los valores 30, 50 y 80 aplican pasos más finos para conservar más detalle, mientras que los valores 150 y 200 aplican pasos más gruesos, que tienden a convertir más coeficientes pequeños en ceros, lo que suele reducir el tamaño del archivo comprimido y aumentar el error de reconstrucción.

### 3.3. Procedimiento y medidas

**Tasa de compresión (RC)**. Espacio reducido por la compresión. `100 × (tamaño original (bytes) − tamaño comprimido (bytes)) / tamaño original (bytes)`.

**Error cuadrático medio (MSE)**. Media de los cuadrados de las diferencias entre los valores RGB de la imagen original y los de la reconstrucción, sobre todos los píxeles y canales.

**jcom_dflt/jcom_custom(Img, caliQ)**. Funciones que se encargan de la compresión por defecto y a medida respectivamente. Reciben como parámetro el nombre de la imagen a comprimir y el factor de calidad. Devuelven la tasa de compresión obtenida.

**jdes_dflt/jdes_custom(Img)**. Funciones que se encargan de la descompresión por defecto y a medida respectivamente. Reciben como parámetro el nombre de la imagen a comprimir. Devuelven la tasa de compresión obtenida y el MSE calculado.

El proceso que realizan ambas variantes de forma común es la transformación de cada imagen a YCbCr, y la aplicación de DCT con bloques de tamaño 8x8. Si las dimensiones requieren ampliar la imagen, se replican los píxeles del borde y se recupera el tamaño original tras la reconstrucción. Esto no será necesario ya que las resoluciones de todas las imágenes utilizadas son múltiplos de 8.

En cuanto a cada variante por separado, la compresión por defecto utiliza tablas Huffman fijas, mientras que la variante a medida calcula y guarda cuatro tablas a partir de las frecuencias de los símbolos de los coeficientes cuantizados, las cuales dos se encargan de codificar los simbolos de luminancia DC y AC, mientras que las otras dos se encargan de los de crominancia. 

Para una misma imagen se espera obtener el mismo error cuadrático, ya que se obtendrán los mismos pixeles reconstruidos, independientemente de la variante utilizada; sin embargo, las tasas de compresión pueden variar debido al tamaño de las tablas guardadas y los códigos utilizados.

**Pasos para recoger los datos del análisis:**

1. Por cada una de las imágenes, comprimir y descomprimir 6 veces utilizando los 6 factores de calidad por cada una de las dos variantes (dflt -> por defecto, custom -> a medida).
2. Obtener el RC y el MSE de cada compresión/descompresión utilizando las funciones jcom_dflt y jdes_dflt para la compresión y descompresión por defecto respectivamente, y las funciones jcom_custom y jdes_custom para la compresión y descompresión a medida respectivamente.
3. Comprobar que, por cada compresión/descompresión, la compresión por jcom devuelve el mismo valor de RC que la descompresión por jdes para el mismo modelo, la misma imagen y el mismo factor de calidad, y para cada modelo (dflt y custom), sus funciones jdes respectivas devuelven el mismo MSE.
4. Organizar los valores en una tabla, generar un gráfico con semilogy con escala logaritmica para representar la relación entre el RC y el MSE para los distintos factores de calidad y ambos modelos. 
5. Mostrar al final una comparación demostrativa de una imagen que ha pasado por el proceso de compresión/decompresión con caliQ = 200 con la imagen original.

Para la primera imagen, se ha documentado más detalladamente, con imagenes y explicaciones, el proceso de recolección de datos y análisis para demostrar los pasos a seguir y la interpretación de los datos obtenidos con más precisión. 


### 3.4. Ampliaciones del experimento

- **Comparación entre grupos** · Calcular la media de RC y MSE por grupo, variante y caliQ. [Indicar cuántas imágenes entran en cada grupo y cómo se controla el efecto de las dimensiones.]
- **Comparación con ImageMagick** · Utilizar los mismos BMP originales para generar JPEG. Empezar con tres imágenes representativas y probar varios niveles de calidad para que las curvas cubran un intervalo de RC común. Calcular el RC a partir de los bytes del JPEG y el MSE respecto del BMP original. Comparar a tasas de compresión similares y documentar la versión y los ajustes de codificación.
- **Similitud estructural (SSIM)** · Calcularla sobre la luminancia del original y de las reconstrucciones. Se reutilizan las salidas de la batería principal. [Elegir ejemplos y explicar qué aporta esta medida al interpretar la pérdida de detalle junto con el MSE.]

## 4. Resultados experimentales

## 4.1. Imágenes

## Img01 · Bicicleta frente a pared

Se ha elegido la imagen *Img01.bmp* ya que es una imagen en la que se muestra una pared blanca simple de fondo, mientras que de frente se muestra una bicicleta más detallada. Queremos ver como la compresión afecta a los detalles de la bicicleta mientras vemos también si produce algun efecto en la pared. También  es una imagen *.bmp* con un tamaño no muy alto, para una asequible compresión/descompresión.

<a name="Datos_Img01"></a>
<p align="center">
  <img src="Images/Img01.bmp" heigth="400">
</p>

<a name="Datos_Img01"></a>
<p align="center">
  <img src="Images/Datos_Img01.png" heigth="400">
</p>

<p align="center"><em>Figura 1. Datos de Img01.bmp</em></p>

### Caliq = 30

- #### Compresión dflt

<a name="Datos caliq30 dflt"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_30_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 2. MSE, RC para caliQ 30 compresión dflt y comprobación RC compresión = RC descompresión</em></p>

Vemos que con la compresión por defecto utilizando un factor de calidad de 30. Obtenemos una alta tasa de compresión y que la tasa de compresión coincide tanto para la compresión como para la descompresión, por lo que la descompresión se ha realizado correctamente y sabemos que el proceso de compresión y descompresión funciona adecuadamente con el compresor por defecto.

<a name="Comparación caliq30 dflt"></a>
<p align="center">
  <img src="Images/Img01_Caliq30_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 3. Comparación imagen original/descomprimida dflt</em></p>

En la imagen podemos apreciar cierto grado de pérdida de detalles, sobretodo en las ruedas de la bicicleta y en ciertas partes del suelo. En la pared blanca no se aprecia mucha diferencia al ser un elemento muy simple.



- #### Compresión custom

<a name="Datos caliq30 custom"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_30_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 4. MSE, RC para caliQ 30 compresión custom</em></p>

Ahora, utilizando la compresión a medida, vemos que obtenemos una mayor tasa de compresión, mientras que el MSE obtenido es el mismo, esto indica que la compresión *custom* se ha realizado correctamente.

<a name="Comparación caliq30 custom"></a>
<p align="center">
  <img src="Images/Img01_Caliq30_custom.png" width="400" heigth="400">
</p>


<p align="center"><em>Figura 5. Comparación imagen original/descomprimida custom</em></p>

Seguimos apreciando cierto grado de imprefección en las imagenes, similar a la imagen con compresión por defecto.

### Caliq = 50

- #### Compresión dflt

<a name="Datos caliq50 dflt"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_50_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 6. MSE, RC para caliQ 50 compresión dflt</em></p>

Ahora, con la compresión por defecto con un factor de calidad de 50, obtenemos una tasa de compresión y MSE superiores. Es un aumento más significativo respecto al factor de calidad anterior.

<a name="Comparación caliq50 dflt"></a>
<p align="center">
  <img src="Images/Img01_Caliq50_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 7. Comparación imagen original/descomprimida dflt</em></p>

Volvemos a apreciar imperfecciones en las ruedas de la bicicleta. También se puede apreciar menor precisión en la estructura del marco de la pared, por la parte de los bordes, que se aprecian imperfecciones.


- #### Compresión custom

<a name="Datos caliq50 custom"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_50_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 8. MSE, RC para caliQ 50 compresión custom</em></p>

Se obtiene una vez más una tasa ligeramente mayor pero un MSE igual al de la compresión por defecto. 

<a name="Comparación caliq50 custom"></a>
<p align="center">
  <img src="Images/Img01_Caliq50_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 9. Comparación imagen original/descomprimida custom</em></p>

Similar resultados a la compresión por defecto.

### Caliq = 80

- #### Compresión dflt

<a name="Datos caliq80 dflt"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_80_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 10. MSE, RC para caliQ 80 compresión dflt</em></p>

La compresión con caliQ 80 obtiene mayores tasas y MSE que el factor de calidad anterior, siguiendo la progresión esperada. 

<a name="Comparación caliq80 dflt"></a>
<p align="center">
  <img src="Images/Img01_Caliq80_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 11. Comparación imagen original/descomprimida dflt</em></p>

Se aprecian cada vez más imperfecciones y cierta borrosidad en la imagen descomprimida.


- #### Compresión custom

<a name="Datos caliq80 custom"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_80_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 12. MSE, RC para caliQ 80 compresión custom</em></p>

Se obtienen resultados esperados observando el patron de ligero incremento de RC y manteniendo MSE.

<a name="Comparación caliq80 custom"></a>
<p align="center">
  <img src="Images/Img01_Caliq80_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 13. Comparación imagen original/descomprimida custom</em></p>

Similar resultados a la compresión por defecto.

### Caliq = 100

- #### Compresión dflt

<a name="Datos caliq100 dflt"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_100_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 14. MSE, RC para caliQ 100 compresión dflt</em></p>

Obtenemos un incremento esperado, aunque en menor proporción que los factores de calidad anteriores, debido a la menor diferencia entre el factor de calidad previo y este.

<a name="Comparación caliq100 dflt"></a>
<p align="center">
  <img src="Images/Img01_Caliq100_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 15. Comparación imagen original/descomprimida dflt</em></p>

Se observa mayor borrosidad en toda la imagen y muchas más imperfecciones.


- #### Compresión custom

<a name="Datos caliq100 custom"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_100_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 16. MSE, RC para caliQ 100 compresión custom</em></p>

Se obtiene un incremento de RC respecto al por defecto muy ligeramente superior a los factores de calidad previos.

<a name="Comparación caliq100 custom"></a>
<p align="center">
  <img src="Images/Img01_Caliq100_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 17. Comparación imagen original/descomprimida custom</em></p>

Similar resultados a la compresión por defecto.

### Caliq = 150


- #### Compresión dflt

<a name="Datos caliq150 dflt"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_150_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 18. MSE, RC para caliQ 150 compresión dflt</em></p>

Obtenemos un incremento, como era de esperar, tanto para MSE como para RC. El intervalo de crecimiento esta vez es mayor que los anteriores, debido a la diferencia en el factor de calidad respecto al anterior. Sin embargo, la tasa de compresión no ha aumentado tanto a pesar del incremento en el factor de calidad, llegando ya a un punto en el que cada vez es más dificil comprimir la imagen más.

<a name="Comparación caliq150 dflt"></a>
<p align="center">
  <img src="Images/Img01_Caliq150_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 19. Comparación imagen original/descomprimida dflt</em></p>

Se observa mucha borrosidad y ruido en la imagen, siendo más dificil distinguir cualquier detalle claramente más alla de las siluetas de la bicicleta y la estructura en la pared.


- #### Compresión custom

<a name="Datos caliq150 custom"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_150_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 20. MSE, RC para caliQ 150 compresión custom</em></p>

Se obtiene un incremento respecto a la opción por defecto esperado.

<a name="Comparación caliq150 custom"></a>
<p align="center">
  <img src="Images/Img01_Caliq150_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 21. Comparación imagen original/descomprimida custom</em></p>

Resultados apenas diferenciables de la compresión por defecto.

### Caliq = 200

- #### Compresión dflt

<a name="Datos caliq200 dflt"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_200_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 22. MSE, RC para caliQ 200 compresión dflt</em></p>

Volvemos a obtener un considerable incremento tanto en RC como en MSE al haber una gran diferencia en el factor de calidad.

<a name="Comparación caliq200 dflt"></a>
<p align="center">
  <img src="Images/Img01_Caliq200_dflt.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 23. Comparación imagen original/descomprimida dflt</em></p>

Se observa incluso más ruido y menor claridad en esta imagen, siendo ya casi imposible apreciar la rejilla de la estructura de la pared adecuadamente.


- #### Compresión custom

<a name="Datos caliq200 custom"></a>
<p align="center">
  <img src="Images/Img01_RC_MSE_200_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 24. MSE, RC para caliQ 200 compresión custom</em></p>

Se obtiene un incremento respecto a la opción por defecto esperado.

<a name="Comparación caliq200 custom"></a>
<p align="center">
  <img src="Images/Img01_Caliq200_custom.png" width="400" heigth="400">
</p>

<p align="center"><em>Figura 25. Comparación imagen original/descomprimida custom</em></p>

Se aprecia una imagen casi igual de borrosa que con la descompresión por defecto.

### Tabla Img01
<a name="tabla-2"></a>
<p align="center">

| caliQ | RC (dflt) (%) | MSE (dflt) | RC (custom) (%) | MSE (custom) |
| ---: | ---: | ---: | ---: | ---: |
| 30 | 94.0882 | 13.6110 | 94.2611 | 13.6110 |
| 50 | 95.9235 | 21.0788 | 96.2066 | 21.0788 |
| 80 | 96.9818 | 30.0351 | 97.3170 | 30.0351 |
| 100 | 97.3747 | 35.2360 | 97.7340 | 35.2360 |
| 150 | 97.96 | 46.1286 | 98.3581 | 46.1286 |
| 200 | 98.2610 | 55.3873 | 98.6768 | 55.3873 |
</p>

<a name="figura-2"></a>
<p align="center"><em>Figura 26. MSE frente a RC para I01 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img01"></a>
<p align="center">
  <img src="Images/Img01_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 27. Relación RC MSE de Img01.bmp</em></p>

Podemos observar que la Img01.bmp es una imagen muy comprimible, ya que desde un principio nos comienza dando una tasa de compresión bastante buena y un error bastante bajo. De `caliQ=30` a `caliQ=200`, el RC por defecto subió del 94.0882% al 98.2610%, mientras que el MSE pasó de 13.6110 a 55.3873. Entre 150 y 200 tan solo se ganó 0.3010% de RC, mientras que el MSE aumentó bastante, con un aumento de 9.2587. Con la compresión a medida, se obtiene un aumento del 0.2%-0.4% de RC conforme va aumentando el caliQ respecto a la compresión por defecto. Esta alta tasa de compresión se debe al fondo blanco simple que cubre la gran parte de la imagen, mientras que, el error obtenido se puede atribuir mayormente a los detalles y contornos precisos de la bicicleta y la rejilla de la pared, los cuales, con valores altos de caliQ, comienzan a ser poco distinguibles y muy borrosos.

## Img06 · Pintura de pianista

Se ha elegido la imagen *Img06.bmp* para ver como actua el algoritmo de cuantización y compresión ante una imagen con bastantes más matices y colores distintos, y un tamaño más reducido. La gran variedad de tonalidades hará más complicada una compresión mayor sin errores.

<a name="Datos_Img06"></a>
<p align="center">
  <img src="Images/Img06.bmp" heigth="400">
</p>

<p align="center"><em>Figura 28. Img06.bmp</em></p>


<a name="Datos_Img06"></a>
<p align="center">
  <img src="Images/Datos_Img06.png" heigth="400">
</p>

<p align="center"><em>Figura 29. Datos Img06.bmp</em></p>

<a name="tabla-2"></a>

### Tabla Img06
<p align="center">

| caliQ | RC (dflt) (%) | MSE (dflt) | RC (custom) (%) | MSE (custom) |
| ---: | ---: | ---: | ---: | ---: |
| 30 | 87.8501 | 34.3487 | 87.9894 | 34.3487 |
| 50 | 91.3427 | 54.5406 | 91.3996 | 54.5406 |
| 80 | 93.5779 | 76.4006 | 93.6300 | 76.4006 |
| 100 | 94.4405 | 87.7809 | 94.5095 | 87.7809 |
| 150 | 95.7263 | 112.1371 | 95.8447 | 112.1371 |
| 200 | 96.4331 | 132.2446 | 96.5976 | 132.2446 |
</p>

<p align="center"><em>Figura 30. MSE frente a RC para Img06 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img06"></a>
<p align="center">
  <img src="Images/Img06_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 31. Relación RC MSE de Img06.bmp</em></p>

Esta imagen, al tener más matices de colores, una mayor cantidad de contornos, más complejidad, es más dificil de comprimir por la gran cantidad de información que debe agrupar. Con `caliQ=200`, esta imagen alcanzó un 96.4331% de tasa de compresión en la compresión por defecto, y un MSE de 132.2446. Si comparamos estos valores con la Img01, podemos observar que se ha obtenido menor compresión y un error mucho más alto. Podemos ver este comportamiento para el resto de factores de calidad, donde se obtiene una tasa de compresión ligeramente menor, y un error mucho más alto que en la imagen anterior. La gran variedad de contrastes de colores y los contornos por toda la imagen son la causa principal de dichos resultados, ya que son elementos con mucha información que son difíciles de comprimir minimizando errores..

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img06"></a>
<p align="center">
  <img src="Images/Img06_caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 32. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img09 · Losas

Se ha elegido la imagen *Img09.bmp* ya que es una imagen de un tamaño muy pequeño que muestra unas losas las cuales todas tienen el mismo color y hay pocos matices, además de que la imagen se percibe como una imagen de baja resolución con poca información en la cual se pueden distinguir los píxeles a simple vista.

<a name="Datos_Img09"></a>
<p align="center">
  <img src="Images/Img09.bmp" heigth="400">
</p>

<p align="center"><em>Figura 32. Img09.bmp</em></p>


<a name="Datos_Img09"></a>
<p align="center">
  <img src="Images/Datos_Img09.png" heigth="400">
</p>

<p align="center"><em>Figura 33. Datos Img09.bmp</em></p>

<a name="tabla-2"></a>


### Tabla Img09

<p align="center">

| caliQ | RC (dflt) (%) | MSE (dflt) | RC (custom) (%) | MSE (custom) |
| ---: | ---: | ---: | ---: | ---: |
| 30 | 88.6755 | 42.5397 | 88.7935 | 42.5397 |
| 50 | 92.3839 | 71.6147 | 92.6388 | 71.6147 |
| 80 | 94.6907 | 98.0946 | 94.9683 | 98.0946 |
| 100 | 95.5302 | 110.6733 | 95.8598 | 110.6733 |
| 150 | 96.7825 | 134.2264 | 97.1156 | 134.2264 |
| 200 | 97.4538 | 151.1946 | 97.8024 | 151.1946 |
</p>

<p align="center"><em>Figura 34. MSE frente a RC para Img09 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img09"></a>
<p align="center">
  <img src="Images/Img09_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 35. Relación RC MSE de Img09.bmp</em></p>

Esta imagen, a pesar de parecer simple y tener un tamaño muy pequeño, al comprimirla, se obtiene un error muy alto. Esto puede deberse a que, a pesar de parecer una imagen simple que es muy pequeña, tiene muchos elementos distintos y mucha información que guardar, haciendo que una compresión sin errores sea dificil. Aún así, las tasas de compresión si que son más altas y crecen bastante con cada aumento del factor de calidad. Se aprecia una mayor mejora con la utilización de la compresión a medida.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img09"></a>
<p align="center">
  <img src="Images/Img09_caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 36. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img11 · Barco en la arena

Se ha elegido la imagen *Img11.bmp* ya que es una imagen sobre un barco en la arena de la cual existen otras versiones con distintas propiedades, así que la utilizaremos para estudiar la compresión/descompresión dependiendo de estas diferencias en las imágenes. Adicionalmente, es una imagen con multiples tipos de elementos, desde un cielo simple que debería ser fácil comprimir, hasta elementos con texturas como la arena o elementos con detalles y contornos como el barco.

<a name="Datos_Img11"></a>
<p align="center">
  <img src="Images/Img11.bmp" heigth="400">
</p>

<p align="center"><em>Figura 37. Img11.bmp</em></p>


<a name="Datos_Img11"></a>
<p align="center">
  <img src="Images/Datos_Img11.png" heigth="400">
</p>

<p align="center"><em>Figura 38. Datos Img11.bmp</em></p>

<a name="tabla-2"></a>


### Tabla Img11

<p align="center">

| caliQ | RC (dflt) (%) | MSE (dflt) | RC (custom) (%) | MSE (custom) |
| ---: | ---: | ---: | ---: | ---: |
| 30 | 71.9033 | 26.9941 | 72.0937 | 26.9941 |
| 50 | 80.1290 | 36.7407 | 80.3826 | 36.7407 |
| 80 | 85.2412 | 47.6646 | 85.7476 | 47.6646 |
| 100 | 87.2200 | 53.9615 | 87.8814 | 53.9615 |
| 150 | 90.1407 | 68.6840 | 91.0389 | 68.6840 |
| 200 | 91.7630 | 82.6956 | 92.8032 | 82.6956 |
</p>

<p align="center"><em>Figura 39. MSE frente a RC para Img11 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img11"></a>
<p align="center">
  <img src="Images/Img11_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 40. Relación RC MSE de Img11.bmp</em></p>

Está imagen es una imagen mucho más compleja, con muchos elementos y detalles por todas partes. Es por esto que se observa que se obtiene una menor tasa de compresión. El compresor determina mucha información importante que no puede ignorar, por lo que se le hace más dificil comprimir mucho la imagen, y se obtienen menores tasas que las anteriores imágenenes, sobretodo para factores de calidad bajos. Por otro lado, no se observan valores de MSE muy altos teniendo en cuenta la gran cantidad de detalles que se pueden perder. Esto se debe a las reducidas tasas de compresión. Al comprimir menos la imagen, se mantienen más información, lo que permite restaurar la imagen con mayor fidelidad a pesar de la complejidad de esta. En cuanto a la compresión a medida, observamos que conforme va creciendo el factor de calidad, va aumentando la diferencia con la tasa de compresión de la compresión por defecto, mostrando que la compresión a medida realiza un mucho mejor trabajo, sobretodo cuando se intentan alcanzar altas tasas de compresión.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img11"></a>
<p align="center">
  <img src="Images/Img11_caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 41. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img15 · Barco en la arena blanco y negro

Se ha elegido la imagen *Img15.bmp* ya que es una imagen ya analizada salvo que está en blanco y negro, por lo que veremos como la ausencia de crominancia afecta a la compresión y podremos compararla con la versión con crominancia.

<a name="Datos_Img15"></a>
<p align="center">
  <img src="Images/Img15.bmp" heigth="400">
</p>

<p align="center"><em>Figura 42. Img15.bmp</em></p>


<a name="Datos_Img15"></a>
<p align="center">
  <img src="Images/Datos_Img15.png" heigth="400">
</p>

<p align="center"><em>Figura 43. Datos Img15.bmp</em></p>

<a name="tabla-2"></a>


### Tabla Img15

<p align="center">

| caliQ | RC (dflt) (%) | MSE (dflt) | RC (custom) (%) | MSE (custom) |
| ---: | ---: | ---: | ---: | ---: |
| 30 | 79.3560 | 12.6783 | 80.1494 | 12.6783 |
| 50 | 84.4588 | 19.9962 | 85.2756 | 19.9962 |
| 80 | 87.8632 | 28.2090 | 88.7692 | 28.2090 |
| 100 | 89.2331 | 32.9989 | 90.2186 | 32.9989 |
| 150 | 91.3896 | 43.7379 | 92.4974 | 43.7379 |
| 200 | 92.6466 | 53.2369 | 93.8397 | 53.2369 |
</p>

<p align="center"><em>Figura 44. MSE frente a RC para Img15 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img15"></a>
<p align="center">
  <img src="Images/Img15_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 45. Relación RC MSE de Img15.bmp</em></p>

Podemos observar que se obtienen valores bastante bajos de error cuadrático y valores ligeramente superiores de la tasa de compresión. Esta imagen resulta más facil de comprimir, ya que no tiene ningún tipo de crominancia, la imagen está en blanco y negro. Podemos observar que la compresión a medida obtiene unas tasas de compresión mucho mayores que la compresión por defecto, lo que da a entender que esta compresión a medida resulta muy efectiva en la compresión de este tipo de imágenes sin crominancia.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img15"></a>
<p align="center">
  <img src="Images/Img15_caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 46. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img21 · Barco en la arena con mayor bitmap
Se ha elegido la imagen *Img21.bmp* ya que es, una vez más, una imagen ya analizada anteriormente, salvo que aquí tiene un bitmap mucho más grande. Observaremos como afecta esto a la compresión.

<a name="Datos_Img21"></a>
<p align="center">
  <img src="Images/Img21.bmp" heigth="400">
</p>

<p align="center"><em>Figura 47. Img21.bmp</em></p>


<a name="Datos_Img21"></a>
<p align="center">
  <img src="Images/Datos_Img21.png" heigth="400">
</p>

<p align="center"><em>Figura 48. Datos Img21.bmp</em></p>


### Tabla Img21

<p align="center">

| caliQ | RC (dflt) (%) | MSE (dflt) | RC (custom) (%) | MSE (custom) |
| ---: | ---: | ---: | ---: | ---: |
| 30 | 91.2690 | 15.2090 | 91.3248 | 15.2090 |
| 50 | 93.7050 | 23.7908 | 93.7930 | 23.7908 |
| 80 | 95.2324 | 33.6885 | 95.4093 | 33.6885 |
| 100 | 95.8421 | 39.6434 | 96.0677 | 39.6434 |
| 150 | 96.7568 | 53.7577 | 97.0593 | 53.7577 |
| 200 | 97.2787 | 67.0130 | 97.6282 | 67.0130 |
</p>

<p align="center"><em>Figura 49. MSE frente a RC para Img21 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img21"></a>
<p align="center">
  <img src="Images/Img21_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 50. Relación RC MSE de Img21.bmp</em></p>

Podemos observar que, a pesar de ser, a primera vista, la misma imagen que la imagen 11, se obtienen valores de MSE mucho menores y tasas de compresión mucho más altas, esto es debido al mayor tamaño del mapa de bits, que facilita la compresión de la imagen. El comportamiento de la compresión a medida en comparación a la compresión por defecto sigue siendo el mismo que el de la imagen 11.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img21"></a>
<p align="center">
  <img src="Images/Img21_caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 51. Comparación imagen original/descomprimida con caliQ = 200</em></p>

### 4.2. Comparación entre imágenes

- **Cuantización** · [Identificar las imágenes con mayor o menor cambio de MSE al variar caliQ. Relacionar los datos con el contenido visual y citar tablas o figuras concretas.]
- **Huffman** · [Comprobar si ambos métodos reconstruyen con el mismo MSE al fijar imagen y caliQ. Si hay diferencias en RC, explicar la contribución de la longitud de los códigos y del espacio ocupado por las tablas a medida.]
- **Contenido y calidad visual** · [Comparar cuantitativa y cualitativamente imágenes con texturas, contraste o dimensiones diferentes. Identificar dónde se pierde detalle o aparecen artefactos, si se observaron.]

### 4.3. Comparación con JPEG de ImageMagick

[Incluir una gráfica de tres curvas para cada imagen representativa seleccionada. Comparar el MSE en el tramo en el que las tasas de compresión se solapan y señalar el caliQ y los niveles de calidad JPEG asociados a los puntos discutidos.]

### 4.4. Similitud estructural

[Presentar valores de SSIM y MSE con las imágenes y factores de calidad correspondientes. Mostrar algún recorte comparable cuando contribuya a explicar qué estructuras o texturas conserva cada reconstrucción.]

## 5. Conclusiones

[Resumir el resultado principal sobre el compromiso entre ahorro y error y qué diferencia se observó entre los dos métodos. Referirse a resultados concretos y delimitar la conclusión al conjunto estudiado. Destacar las aportaciones originales si se realizaron.]

## 6. Bibliografía

- Wikipedia, Transformadad de coseno discreta. [Definición y propiedades de DCT](https://es.wikipedia.org/wiki/Transformada_de_coseno_discreta)
- Universidad de Murcia, Compresión Multimedia. *Compresión de imágenes basada en DCT: estudio experimental. Guion del proyecto final*. Material de la asignatura.
- Universidad de Murcia, Compresión Multimedia. *Compresión de imágenes basada en DCT: estudio experimental. Presentación del proyecto final*. Material de la asignatura.
- ImageMagick. Documentación de las opciones de codificación JPEG. [Referencia de línea de comandos](https://imagemagick.org/command-line-options/#quality)
- MathWorks. Medición de la similitud estructural. [Documentación de SSIM](https://www.mathworks.com/help/images/ref/ssim.html)


- [Añadir las referencias teóricas consultadas y las fuentes de las imágenes. Para una fuente web, incluir título, enlace clicable y fecha de la última visita.]

## 7. Anexo opcional

[Incluir únicamente si ayuda a reproducir o interpretar el trabajo. Describir brevemente el propósito y los aspectos relevantes del software usado o de una comprobación complementaria. Retirar este apartado y su entrada en el índice si queda vacío.]

<!--
Control de trabajo para uso propio

- Verificación inicial de la práctica 4. Usar Img03.bmp a caliQ = 100 en ambas variantes y contrastar con el anexo D del guion. Referencia de MSE 98,4049 en ambos casos. RC 93,6980 % por defecto y 93,8320 % a medida. El guion admite pequeñas diferencias por entorno. Al comparar los tamaños, tener en cuenta que esta implementación incluye su propia cabecera en el total.
- Durante cada prueba, mantener el BMP original en la carpeta de trabajo, con el mismo nombre base que el comprimido. Archivar las salidas que se quieran conservar antes de cambiar caliQ, porque el nombre de salida se repite al cambiar la calidad. Cerrar las figuras después de inspeccionarlas o exportarlas si se ejecuta una batería.
- Completar y revisar las tablas, las gráficas y la discusión por imagen y entre imágenes.
- Revisar que los .m funcionen y estén comentados. Es un requisito previo de evaluación. Reservar el código fuente para source.
- Entrega individual. Crear un único ZIP con carpeta Apellido-Nombre. Incluir en source los .m necesarios, los BMP originales y los comprimidos que el guion pide para tres factores de calidad por imagen. Conservar durante las pruebas las salidas de ambas variantes para esos tres factores, separadas por caliQ para evitar sobrescrituras.
- Guardar el PDF de la memoria en doc. Los fuentes editables de la memoria pueden ir en doc/source si se incluyen. Comprobar la fecha en el llamamiento oficial y entregar por Tareas del Aula Virtual.
-->
