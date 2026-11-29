<h1 align="center">
  Lucas Flores resume
</h1>

<p align="center">
  :brazil: Esse é meu currículo feito com LaTex, você pode baixa-lo <a href="https://github.com/LafaDev/Lafa-CV/raw/master/lafadev/resume.pdf">aqui</a>.
  <br>
  :us: This is my resume made with LaTex, you can download it <a href="https://github.com/LafaDev/Lafa-CV/raw/master/lafadev/resume-en.pdf">here</a>.
</p>

<div align="center">
  <a href="https://github.com/lafadev">
    <img alt="" src="https://img.shields.io/github/followers/lafadev?style=for-the-badge" />
  </a>
  <a href="https://github.com/LafaDev/Lafa-CV/raw/master/lafadev/resume.pdf">
    <img alt="" src="https://img.shields.io/badge/resume-pdf-green.svg?style=for-the-badge" />
  </a>
   <a href="https://www.linkedin.com/in/lafadev/">
    <img alt="" src="https://img.shields.io/badge/LinkedIn-0077B5?style=for-the-badge&logo=linkedin&logoColor=white" />
  </a>
   <a href="mailto:lafa.dev@protonmail.com">
      <img src="https://img.shields.io/badge/ProtonMail-8B89CC?style=for-the-badge&logo=protonmail&logoColor=white" />
   </a>
</div>

<br />

## Preview

| :brazil: Portuguese | :us: English  |
|:---:|:---:|
|[![Résumé](https://github.com/LafaDev/Lafa-CV/blob/master/resume-pt.png)](https://github.com/LafaDev/Lafa-CV/blob/master/lafadev/resume.pdf)|[![Résumé](https://github.com/LafaDev/Lafa-CV/blob/master/resume-en.png)](https://github.com/LafaDev/Lafa-CV/blob/master/lafadev/resume-en.pdf)|


## Build the CVs on Arch Linux

### Install the dependencies

Run this once in your terminal. Pacman updates the system and installs GNU Make, XeLaTeX, the LaTeX packages used by the template, and the fonts.

```sh
sudo pacman -Syu --needed make texlive-xetex texlive-latexextra texlive-fontsrecommended texlive-fontsextra
xelatex --version
```

### Edit the CVs

| What to edit | Portuguese | English |
| --- | --- | --- |
| Name, contact details, header, and section order | [resume.tex](lafadev/resume.tex) | [resume-en.tex](lafadev/resume-en.tex) |
| Summary, technical skills, certifications, and education | [lafadev/resume/](lafadev/resume/) | [lafadev/en/](lafadev/en/) |

Edit both languages when a change applies to both. To enable a commented-out section, remove the leading `%` from its `\input{...}` line in the main file. Use `\&`, `\%`, and `\_` for literal ampersands, percent signs, and underscores in ordinary text.

### Generate the PDFs

From the repository root, run `make` after saving your changes. It compiles both CVs with XeLaTeX and creates [the Portuguese PDF](lafadev/resume.pdf) and [the English PDF](lafadev/resume-en.pdf). To rebuild just one language, run `make resume.pdf` or `make resume-en.pdf`.

The build links the TeX Live fonts into `lafadev/fonts/` automatically. To include the optional certification seal in the Portuguese CV, place the image at `lafadev/seloCPA.jpg` before building. The QR image is stored at `lafadev/QRcode4.jpg`.

If XeLaTeX reports an error, check `lafadev/resume.log` or `lafadev/resume-en.log` for the first error and its source line. Run `make clean` to remove build logs and auxiliary files while keeping the PDFs.

See the [Arch Linux TeX Live guide](https://wiki.archlinux.org/title/TeX_Live) for package details.

## Credits

[posquit0](https://github.com/posquit0) and [OJFord](https://github.com/OJFord) are the maintainers of the Awesome CV original [repository](https://github.com/posquit0/Awesome-CV)

[**LaTeX**](https://www.latex-project.org) is a fantastic typesetting program that a lot of people use these days, especially the math and computer science people in academia.

[**LaTeX FontAwesome**](https://github.com/furl/latex-fontawesome) is bindings for FontAwesome icons to be used in XeLaTeX.

[**Roboto**](https://github.com/google/roboto) is the default font on Android and ChromeOS, and the recommended font for Google’s visual language, Material Design.

[**Source Sans Pro**](https://github.com/adobe-fonts/source-sans-pro) is a set of OpenType fonts that have been designed to work well in user interface (UI) environments.
