# LaTeX Article Template

This repository serves as a template for generating LaTeX articles. It is structured to keep the project organized and easy to maintain.

## Structure

- `main.tex`: The main LaTeX file that ties everything together.
- `preamble.tex`: Contains package imports and custom command definitions.
- `sections/`: Contains the content of the paper, divided into sections.
  - `abstract.tex`
  - `introduction.tex`
  - `methodology.tex`
  - `results.tex`
  - `discussion.tex`
  - `conclusions.tex`
- `figures/`: Place your figure images here.
- `tables/`: Place your table files here (optional, if you prefer separate files for tables).
- `references.bib`: The BibTeX file for references.

## Usage

1. **Clone or Copy**: Clone this repository or copy the files to your new project folder.
2. **Edit `main.tex`**: Update the title, authors, affiliations, and date.
3. **Write Content**: Edit the files in the `sections/` directory to add your content.
4. **Add References**: Add your BibTeX entries to `references.bib`.
5. **Add Figures**: Place your images in the `figures/` directory and reference them in your LaTeX code.

## Building

You can build the project using your preferred LaTeX editor or command-line tool.

If you are using VS Code with the LaTeX Workshop extension, it should automatically detect `main.tex` as the root file.

To build from the command line using `latexmk`:

```bash
latexmk -pdf main.tex
```

## Customization

- **Packages**: Add or remove packages in `preamble.tex`.
- **Styles**: Modify the document class or add style files as needed.
