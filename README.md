# Empresa — web del libro

Web estática (Quarto, formato *book*) de los apuntes de «Empresa y diseño de
modelos de negocio — 2.º Bachillerato». Se publica en GitHub Pages.

## Editar

- **Solo se editan las fuentes**: los `.qmd`, `_quarto.yml` y `styles.css`.
  El HTML nunca se versiona (está en `.gitignore`).
- La estructura del libro vive en `_quarto.yml` (`book.chapters` y
  `book.appendices`): para añadir un capítulo hay que listarlo ahí.
- Los estilos propios van en `styles.css` (referenciado desde
  `format.html.css`), no incrustados en los `.qmd`.

## Render local

Requisitos:

- [Quarto 1.9.36](https://quarto.org/docs/getting-started/installation.html)
- Python 3.13 con las dependencias fijadas en `requirements.txt`
  (hacen falta para el chunk ejecutable de `inversiones_1_no_ph.qmd`):

```bash
pip install -r requirements.txt
./render.sh   # genera el sitio completo en _site/
```

La única página fuera del libro es `estructura-tema-1.html`, una redirección
heredada al tema 1: es un HTML estático declarado en `project.resources` de
`_quarto.yml`, y Quarto lo copia tal cual a `_site/`.

## Publicación

Automática en CI (`.github/workflows/quarto-pages.yml`): al fusionar en
`main`, GitHub Actions renderiza con las versiones fijadas y despliega
`_site/` en GitHub Pages. En las pull requests el workflow solo comprueba
que el proyecto renderiza; no publica.

La publicación requiere que el origen de Pages del repo sea *GitHub Actions*
(`Settings → Pages → Build and deployment → Source`), no la rama `main`.
