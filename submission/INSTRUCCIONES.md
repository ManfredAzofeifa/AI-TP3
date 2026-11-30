# Trabajo Práctico 3: Redes neuronales

Alejandro Quesada, Jose Herrera y Manfred Azofeifa. Instituto Tecnológico de Costa Rica, Escuela de
Computación.

## Contenido

```text
TP3_redes_neuronales/
├── INSTRUCCIONES.md                      # Este archivo
├── requirements.txt                      # Versiones exactas del entorno (Python 3.15.0)
├── notebooks/
│   └── tp3_redes_neuronales.ipynb        # Solución completa, con las salidas de la ejecución final
├── informe/
│   ├── main.pdf                          # Informe compilado
│   ├── main.tex, latexmkrc, referencias.bib
│   └── sections/                         # Una sección del informe por archivo
├── results/
│   └── figures/                          # Las 12 figuras del informe, exportadas del notebook
├── docs/
│   └── assignment/
│       └── EstimacionIncertidumbre.pdf   # Material de apoyo que cita el notebook
└── data/
    └── raw/
        └── unsw_nb15/                    # Vacía: aquí van los dos CSV de UNSW-NB15
```

El notebook ya contiene las salidas de su ejecución final, así que puede leerse sin ejecutarlo. Todo el
código, las pruebas unitarias, los experimentos y el análisis están en él. El informe es un documento
aparte, escrito a partir de esa ejecución.

## Datos

Los CSV de UNSW-NB15 no se incluyen. Para ejecutar §4 del notebook, copiar sin modificar los dos archivos
particionados oficiales en `data/raw/unsw_nb15/`:

| Archivo | Filas de datos | SHA-256 |
| --- | --- | --- |
| `UNSW_NB15_training-set.csv` | 175 341 | `bec7dd5ec88dc2a0ccc7a07879d338395ed7421750f675fd0339e07dfe0648fa` |
| `UNSW_NB15_testing-set.csv` | 82 332 | `734fe6642edf758f7c94d7d9149426b49d202fe8e7bf0bef47392489c3c0a559` |

El notebook comprueba estas sumas y los conteos antes de usar los archivos y se detiene si no coinciden.
Las sumas corresponden a los archivos originales, con fines de línea CRLF. Las secciones 1 a 3 no usan
estos datos.

## Ejecutar el notebook

Con Python 3.15.0, desde esta carpeta:

```sh
python3.15 -m venv .venv
.venv/bin/python -m pip install -r requirements.txt
.venv/bin/python -m jupyter lab notebooks/tp3_redes_neuronales.ipynb
```

En Windows, usar `.venv\Scripts\python` en lugar de `.venv/bin/python`. En JupyterLab, reiniciar el
kernel y ejecutar todas las celdas (*Run → Restart Kernel and Run All Cells*). El notebook localiza esta
carpeta buscando `requirements.txt` y `notebooks/`, así que funciona si el kernel arranca aquí o en
`notebooks/`. Sin interfaz gráfica:

```sh
.venv/bin/python -m jupyter nbconvert --to notebook --execute notebooks/tp3_redes_neuronales.ipynb \
  --ExecutePreprocessor.timeout=7200 --output tp3_ejecutado.ipynb
```

La ejecución completa tardó unos 19 minutos en macOS arm64 (Apple M2 Pro). Los tiempos medidos cambian con
la máquina; los demás resultados se obtienen con semillas fijas. No debe definirse la variable de entorno
`TP3_QUICK`, que reduce épocas y repeticiones solo para el desarrollo.

## Compilar el informe

Con TeX Live (pdfLaTeX y biber), desde `informe/`:

```sh
latexmk
```

Genera `main.pdf`. Las figuras se leen de `../results/figures/`, así que `informe/` y `results/` deben
conservar sus posiciones relativas.
