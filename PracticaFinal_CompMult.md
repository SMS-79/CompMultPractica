# Práctica Final | Compresión de imágenes basada en DCT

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
4. [Resultados experimentales](#4-resultados-experimentales)
   - [Resultados por imagen](#41-Imágenes)
   - [Comparación entre imágenes](#42-comparación-entre-imágenes)
5. [Conclusiones](#5-conclusiones)
6. [Bibliografía](#6-bibliografía)

## 1. Resumen

En el siguiente estudio se analizaron procesos de compresión y descompresión por Huffman basados en DCT. Se realizó un análisis sobre 6 imágenes distintas utilizando 6 factores de calidad distintos para la compresión, y se utilizó 2 modelos de compresión distintos, uno con tablas de Huffman por defecto, y otro con tablas de Huffman a medida. Se realizó con el objetivo de observar como distintos factores y propiedades de las imágenes afectan a los algoritmos de compresión y a su capacidad de comprimir la información reduciendo los errores.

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

**jdes_dflt/jdes_custom(Img)**. Funciones que se encargan de la descompresión por defecto y a medida respectivamente. Reciben como parámetro el nombre de la imagen comprimida. Devuelven la tasa de compresión obtenida y el MSE calculado.

El proceso que realizan ambas variantes de forma común es la transformación de cada imagen a YCbCr, y la aplicación de DCT con bloques de tamaño 8x8. Si las dimensiones requieren ampliar la imagen, se replican los píxeles del borde y se recupera el tamaño original tras la reconstrucción. Esto no será necesario ya que las resoluciones de todas las imágenes utilizadas son múltiplos de 8.

En cuanto a cada variante por separado, la compresión por defecto utiliza tablas Huffman fijas, mientras que la variante a medida calcula y guarda cuatro tablas a partir de las frecuencias de los símbolos de los coeficientes cuantizados, las cuales dos se encargan de codificar los simbolos de luminancia DC y AC, mientras que las otras dos se encargan de los de crominancia. 

Para una misma imagen se espera obtener el mismo error cuadrático, ya que se obtendrán los mismos pixeles reconstruidos, independientemente de la variante utilizada; sin embargo, las tasas de compresión pueden variar debido al tamaño de las tablas guardadas y los códigos utilizados.

**Pasos para recoger los datos del análisis:**

1. Por cada una de las imágenes, comprimir y descomprimir 6 veces utilizando los 6 factores de calidad por cada una de las dos variantes (dflt -> por defecto, custom -> a medida).
2. Obtener el RC y el MSE de cada compresión/descompresión utilizando las funciones jcom_dflt y jdes_dflt para la compresión y descompresión por defecto respectivamente, y las funciones jcom_custom y jdes_custom para la compresión y descompresión a medida respectivamente.
3. Comprobar que, por cada compresión/descompresión, la compresión por jcom devuelve el mismo valor de RC que la descompresión por jdes para el mismo modelo, la misma imagen y el mismo factor de calidad, y para cada modelo (dflt y custom), sus funciones jdes respectivas devuelven el mismo MSE para la misma imagen y mismo factor de calidad.
4. Organizar los valores en una tabla, generar un gráfico con semilogy con escala logaritmica para representar la relación entre el RC y el MSE para los distintos factores de calidad y ambos modelos. 
5. Mostrar al final una comparación demostrativa de una imagen que ha pasado por el proceso de compresión/decompresión con caliQ = 200 con la imagen original.

Para la primera imagen, se ha documentado más detalladamente, con imagenes y explicaciones, el proceso de recolección de datos y análisis para demostrar los pasos a seguir y la interpretación de los datos obtenidos con más precisión. 

# 4. Resultados experimentales

### 4.1. Imágenes

## Img01 · Bicicleta frente a pared

Se ha elegido la imagen *Img01.bmp* ya que es una imagen en la que se muestra una pared blanca simple de fondo, mientras que de frente se muestra una bicicleta más detallada. Queremos ver como la compresión afecta a los detalles de la bicicleta mientras vemos también si produce algun efecto en la pared. También es una imagen *.bmp* con un tamaño no muy alto, para una asequible compresión/descompresión.

<a name="Datos_Img01"></a>
<p align="center">
  <img src="Images/Img01.bmp" heigh="400">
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

En la imagen podemos apreciar cierto grado de pérdida de detalles, sobre todo en las ruedas de la bicicleta y en ciertas partes del suelo. En la pared blanca no se aprecia mucha diferencia al ser un elemento muy simple.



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

Podemos observar que la Img01.bmp es una imagen muy comprimible, ya que desde un principio nos comienza dando una tasa de compresión bastante buena y un error bastante bajo. De `caliQ=30` a `caliQ=200`, el RC por defecto subió del 94.0882% al 98.2610%, mientras que el MSE pasó de 13.6110 a 55.3873. Entre 150 y 200 tan solo se ganó 0.3010% de RC, mientras que el MSE aumentó bastante, con un aumento de 9.2587. Con la compresión a medida, se obtiene un aumento del 0.2%-0.4% de RC conforme va aumentando el caliQ respecto a la compresión por defecto. Esta alta tasa de compresión se debe al fondo blanco simple que cubre la gran parte de la imagen, mientras que, el error obtenido se puede atribuir mayormente a los detalles y contornos precisos de la bicicleta y la rejilla de la pared, los cuales, con valores altos de caliQ, comienzan a verse poco distinguibles y nitidos, y muy borrosos.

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

Esta imagen, al tener más contrastes, una mayor cantidad de contornos, más complejidad, es más dificil de comprimir por la gran cantidad de información que debe agrupar. Con `caliQ=200`, esta imagen alcanzó un 96.4331% de tasa de compresión en la compresión por defecto, y un MSE de 132.2446. Si comparamos estos valores con la Img01, podemos observar que se ha obtenido menor compresión y un error mucho más alto. Podemos ver este comportamiento para el resto de factores de calidad, donde se obtiene una tasa de compresión ligeramente menor, y un error mucho más alto que en la imagen anterior. La gran variedad de contrastes de colores y los contornos por toda la imagen son la causa principal de dichos resultados, ya que son elementos con mucha información que son difíciles de comprimir minimizando errores.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img06"></a>
<p align="center">
  <img src="Images/Img06_Caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 32. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img09 · Losas

Se ha elegido la imagen *Img09.bmp* ya que es una imagen de un tamaño muy pequeño que muestra unas losas las cuales todas tienen el mismo color y hay pocos matices, además de que la imagen tiene una baja resolución y se pueden distinguir los píxeles a simple vista. Por otro lado, hay muchos contornos, grietas y ligeros detalles que pueden llegar a complicar la compresión.

<a name="Datos_Img09"></a>
<p align="center">
  <img src="Images/Img09.bmp" heigth="400">
</p>

<p align="center"><em>Figura 33. Img09.bmp</em></p>


<a name="Datos_Img09"></a>
<p align="center">
  <img src="Images/Datos_Img09.png" heigth="400">
</p>

<p align="center"><em>Figura 34. Datos Img09.bmp</em></p>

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

<p align="center"><em>Figura 35. MSE frente a RC para Img09 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img09"></a>
<p align="center">
  <img src="Images/Img09_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 36. Relación RC MSE de Img09.bmp</em></p>

Esta imagen, a pesar de parecer simple y tener un tamaño muy pequeño, al comprimirla, obtuvo el error más alto de todas las imágenes, con valores de MSE entre 42.5397 y 151.1946. Igualmente, se alcanzó una alta tasa de compresión utilizando la compresión por defecto, llegando a valer dicha tasa 97.4538% con `caliQ=200`. Esta alta compresión se produce a causa de todos los pequeños detalles y contornos que posee, y el alto error es por la ausencia de dichos detalles y contornos al realizar la compresión. Con la compresión a medida se obtuvieron mejoras en la tasa de compresión similares a las obtenidas con la Img01, con unos aumentos en la tasa de compresión de 0.1%-0.35%.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img09"></a>
<p align="center">
  <img src="Images/Img09_Caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 37. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img11 · Barco en la arena

Se ha elegido la imagen *Img11.bmp* ya que es una imagen sobre un barco en la arena de la cual existen otras versiones con distintas propiedades, así que la utilizaremos para estudiar la compresión/descompresión dependiendo de estas diferencias en las imágenes. Adicionalmente, es una imagen con multiples tipos de elementos, desde un cielo simple que debería ser fácil comprimir, hasta elementos con texturas como la arena o elementos con detalles y contornos como el barco.

<a name="Datos_Img11"></a>
<p align="center">
  <img src="Images/Img11.bmp" heigth="400">
</p>

<p align="center"><em>Figura 38. Img11.bmp</em></p>


<a name="Datos_Img11"></a>
<p align="center">
  <img src="Images/Datos_Img11.png" heigth="400">
</p>

<p align="center"><em>Figura 39. Datos Img11.bmp</em></p>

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

<p align="center"><em>Figura 40. MSE frente a RC para Img11 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img11"></a>
<p align="center">
  <img src="Images/Img11_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 41. Relación RC MSE de Img11.bmp</em></p>

En esta imagen, el cielo tiene zonas suaves, mientras que la arena y detalles del entorno y del barco son elementos que requieren de más información. El bitmap original de 8 bits ocupa un espacio relativamente pequeño desde un inicio, es por esto que esta imagen tiene las tasas de compresión más bajas de todas las 6 imágenes analizadas. Con la compresión a medida se obtienen ligeras mejoras conforme va aumentando el factor de calidad.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img11"></a>
<p align="center">
  <img src="Images/Img11_Caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 42. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img15 · Barco en la arena blanco y negro

Se ha elegido la imagen *Img15.bmp* ya que es una imagen ya analizada salvo que está en blanco y negro, por lo que veremos como una crominancia constante afecta a la compresión.

<a name="Datos_Img15"></a>
<p align="center">
  <img src="Images/Img15.bmp" heigth="400">
</p>

<p align="center"><em>Figura 43. Img15.bmp</em></p>


<a name="Datos_Img15"></a>
<p align="center">
  <img src="Images/Datos_Img15.png" heigth="400">
</p>

<p align="center"><em>Figura 44. Datos Img15.bmp</em></p>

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

<p align="center"><em>Figura 45. MSE frente a RC para Img15 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img15"></a>
<p align="center">
  <img src="Images/Img15_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 46. Relación RC MSE de Img15.bmp</em></p>

Esta versión de la imagen del barco conserva las formas y texturas de los elementos de la imagen original, pero al estar en blanco y negro, sus variaciones son principalmente respecto al brillo. Esto hace que haya menos información que guardar, resultando en unas mayores tasas de compresión y menores errores que la imagen anterior. El incremento de la compresión por la compresión a medida también se ve mejorado por la falta de color.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img15"></a>
<p align="center">
  <img src="Images/Img15_Caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 47. Comparación imagen original/descomprimida con caliQ = 200</em></p>

## Img21 · Barco en la arena con mayor bitmap
Se ha elegido la imagen *Img21.bmp* ya que es, una vez más, una imagen ya analizada anteriormente, salvo que aquí tiene un bitmap mucho más grande. Observaremos como afecta esto a la compresión.

<a name="Datos_Img21"></a>
<p align="center">
  <img src="Images/Img21.bmp" heigth="400">
</p>

<p align="center"><em>Figura 48. Img21.bmp</em></p>


<a name="Datos_Img21"></a>
<p align="center">
  <img src="Images/Datos_Img21.png" heigth="400">
</p>

<p align="center"><em>Figura 49. Datos Img21.bmp</em></p>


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

<p align="center"><em>Figura 50. MSE frente a RC para Img21 con tablas Huffman por defecto y a medida.</em></p>

<a name="Gráfico_Img21"></a>
<p align="center">
  <img src="Images/Img21_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 51. Relación RC MSE de Img21.bmp</em></p>

Esta imagen, a pesar de ser igual a la Img11 a primera vista, su bitmap es de 24 bits, en lugar de ser de 8 bits como Img11. Esto hace que el tamaño de la imagen sea el triple que el tamaño de la Img11, pero la imagen en sí es la misma, por lo que puede comprimir mucho más la imagen, obteniendo así tasas de compresión mayores.

Añadiremos una comparación de las imagen original y comprimida con el orden de calidad mayor para apreciar el ruido.

<a name="Comparación_Img21"></a>
<p align="center">
  <img src="Images/Img21_Caliq200_dflt.png" heigth="400">
</p>

<p align="center"><em>Figura 52. Comparación imagen original/descomprimida con caliQ = 200</em></p>

### 4.2. Comparación entre imágenes

Si observamos todas las imágenes de forma global, podemos destacar a las imágenes `Img01.bmp`, `Img15.bmp`, `Img11.bmp` e `Img09.bmp`. Las imágenes 1 y 15 son destacables por tener la mayor tasa de compresión y el menor error cuadrático medio de todas las imágenes respectivamente, mientas que las imágenes 11 y 9 destacan por las razones opuestan, poseen respectivamente las tasas de compresión más pequeñas y los errores cuadráticos más grandes de todas las imágenes. 

Estos datos son razonables después de observar las imágenes en sí.

Para las imágenes 1 y 15, vemos que son imágenes que podrían considerarse "fáciles de comprimir". La gran parte de la imagen 1 está compuesta por una gran pared blanca sin matices ni contornos, lo que permite comprimir esa imagen mucho más que las demás, aunque obtiene unos errores más altos debido a los detalles de la bicicleta y la rejilla. Por otro lado, la imagen 15 no tiene ningún color y está representada en su totalidad en blanco y negro, lo que permite obtener unos valores de MSE muy bajos a pesar de no poder alcanzar unas tasas de compresión tan altas debido a los contornos y detalles en las formas de los objetos de la imagen. 
Podemos sacar que ambas imágenes tienen en común que poseen factores que son fácilmente agrupables, están muy presentes en la imagen y no proporcionan mucha información, ya sea la gran pared blanca en la imagen 1 o la ausencia de color en la imagen 15.

Por otro lado, con las imágenes 11 y 9 ocurre todo lo contrario. La imagen 11 posee las tasas de compresión más bajas de todas las imágenes, principalmente debido a la gran cantidad de detalles que hay presentes en la imagen, junto con que esta imagen sí posee colores más allá del blanco y negro. También cabe destacar su bitmap representado en 8 bit, lo que dificulta la compresión de la imagen. Por otro lado, la imagen 9 no es muy grande ni contiene muchos matices de colores distintos (a diferencia de la 11), pero si se aprecian muchos contornos y formas específicas. Esto hace que se obtengan unos errores muy altos. Algo similar a la imagen 9 ocurre con la imagen 6, ya que, al ser esta imagen 6 una imagen con muchos contornos, formas distintas, matices de colores distintos, y muchos detalles y altos contrastes, se obtienen unos errores cuadráticos medios muy altos.
De todo esto, podemos determinar que estás imágenes 11, 9 y 6 son imágenes que poseen factores difíciles de comprimir, ya sean muchos detalles, altos contrastes de colores y formas, muchas formas distintas y muchos bordes y elementos distintos.

Destacamos la `Img21.bmp`, que ha conseguido unas tasas de compresión bastante altas mientras mantiene unos errores relativamente bajos. La imagen 21 a primera vista es básicamente la imagen 11, sin embargo, la imagen 21 posee un bitmap mucho mayor, ya que es de 24 bits en lugar de 8 bits que posee el bitmap de la imagen 11. Al utilizar un bitmap mucho mayor para representar la misma imágen, es mucho más facil de comprimir, por lo que se alcanzan tasas de compresión mucho más altas y se obtienen compresiones de tamaños similares a las obtenidas al comprimir la imagen 11, puesto que buscan representar practicamente la misma información de la forma más comprimida posible.

De todo este análisis, podemos determinar lo siguiente:

- **Factores que facilitan la compresión de las imágenes:** Elementos con pocos detalles y poca variedad que predominan en la imagen, poco contraste de color, pocas formas poco variadas, pocos contornos, bitmaps grandes, etc... Estos factores facilitan la compresión ya que no proporcionan mucha información, por lo que no se requiere tanta información y se pueden comprimir más.

- **Factores que dificultan la compresión de las imágenes:** Elementos con muchos detalles muy definidos, gran variedad de formas e irregularidades, gran variedad de colores y tonalidades, muchos contornos que separan formas y elementos muy distintos, bitmaps pequeños, etc... A diferencia de los factores anteriores, estos proporcionan más información necesaria para la representación de la imagen, por lo que su compresión resulta más compleja y, si se comprime demasiado, el error puede aumentar mucho.

Compararemos más las `Img11.bmp`, `Img15.bmp` e `Img21.bmp`. Como podemos ver, estas tres imágenes representan el mismo escenario de un barco en la arena, pero la imagen 11 posee un bitmap de 8 bits, la imagen 15 está representada en su totalidad en blanco y negro, y la imagen 21 posee un bitmap de 24 bits. Esto da lugar a diferencias en el proceso de compresión/descompresión de estas imágenes. Respecto a la imagen 11 y la 15, la imagen 15 obtiene mejores resultados en general, consiguiendo reducir considerablemente el error cuadrático medio y aumentar la tasa de compresión. Respecto a la imagen 11 y 21, la imagen 21 obtiene mejores resultados, obteniendo una mejora en el error cuadrático medio similar a la obtenida respecto a la imágen 15, pero obteniendo una mejora substancial en la tasa de compresión. Respecto a la imagen 15 y 21, no puede determinarse a una de estas imágenes como "la mejor", ya que la imagen 15 obtiene el menor error cuadrático, mientras que la imagen 21 obtiene las mejores tasas de compresión.

<a name="Gráfico_Img21"></a>
<p align="center">
  <img src="Images/Img11-15-21_graph.png" heigth="400">
</p>

<p align="center"><em>Figura 51. Relación RC MSE de Img21.bmp</em></p>

Puesto que la imagen 11 obtiene los peores resultados, la tomaremos como referencia para ver que han mejorado las otras dos imágenes.

La imagen 15 obtiene mejores tasas de compresión, pero principalmente cabe destacar su reducción en el error medio cuadrático, cuyos valores son los más pequeños de todos los análisis realizados en la investigación. Al comprimir esta imagen, se pueden perder detalles, lo que sería el causante de los errores obtenidos, sin embargo, el color permanece constante. Por otro lado, al comprimir la imagen 11, se pueden perder tanto detalles de los objetos, como variaciones de colores, haciendo que se obtenga un error bastante mayor.

La imagen 21 obtiene tanto errores muy bajos como tasas de compresión muy altas. En este caso, parece ser todo a causa del bitmap, el cual es un bitmap de 24 bits, en lugar del bitmap de 8 bits de la imagen 11. Al utilizarse una estructura de mayor tamaño para representar la misma información, se puede comprimir mucho más, lo que da lugar a tasas de compresión más altas. Por otro lado, la imagen 21, al tener un bitmap más grande, se conservan graduaciones de color más suaves, las cuales sufren menos al cuantizar que los cambios más bruscos de la imagen 11, lo que hace que la imagen 21 tenga un menor error cuadrático.


Finalmente, podemos observar que en todos los análisis realizados, la compresión a medida da mejores tasas de compresión para un mismo MSE que la compresión por defecto.

## 5. Conclusiones

Se han analizado las 6 imágenes `Img01`, `Img06`, `Img09`, `Img11`, `Img15`y `Img21`, con los factores de calidad 30, 50, 80, 100, 150 y 200. 

Se han recopilado las tasas de compresión y los errores cuadráticos medios obtenidos a través de los procesos de compresión/descompresión de cada una de las imágenes y cada uno de los factores de calidad, utilizando ambos modelos de compresión (por defecto y a medida).

Gracias ha estos resultados, se ha podido estudiar el funcionamiento de los compresores y su comportamiento ante distintas imágenes con distintos elementos y propiedades, así como ante distintos factores de calidad. Se han podido estudiar que propiedades y factores de las imágenes afectan a la compresión, como lo hace cada uno, en que medida y a que parámetros afectan. Las imágenes seleccionadas han permitido el estudio de muchos factores, ya sean la complejidad de los elementos de la imagen, la variedad de colores y tonalidades, la cantidad de formas en la imagen, y el tamaño de la representación de su información, entre otros.

En resumen, gracias a los elementos y métodos utilizados, los resultados obtenidos y los análisis realizados sobre dichos resultados, se ha podido alcanzar un mejor entendimiento acerca de los métodos de compresión de imágenes y los distintos factores que pueden influir en dichos métodos de compresión.

## 6. Bibliografía

- Wikipedia, Transformadad de coseno discreta. [Definición y propiedades de DCT](https://es.wikipedia.org/wiki/Transformada_de_coseno_discreta)
- Universidad de Murcia, Compresión Multimedia. *Compresión de imágenes basada en DCT: estudio experimental. Guion del proyecto final*. Material de la asignatura.
- Universidad de Murcia, Compresión Multimedia. *Compresión de imágenes basada en DCT: estudio experimental. Presentación del proyecto final*. Material de la asignatura.
- ImageMagick. Documentación de las opciones de codificación JPEG. [Referencia de línea de comandos](https://imagemagick.org/command-line-options/#quality)
- MathWorks. Medición de la similitud estructural. [Documentación de SSIM](https://www.mathworks.com/help/images/ref/ssim.html)

