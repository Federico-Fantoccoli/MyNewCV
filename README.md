# Federico Fantoccoli: Curriculum Vitae

LaTeX source of my CV, typeset with the [Awesome CV](https://github.com/posquit0/Awesome-CV) class.

**📄 [Read the CV (PDF)](cv.pdf)**

## Build

Requirements: a TeX Live (or MacTeX) installation with `lualatex` and `latexmk`.
The Roboto and Source Sans 3 fonts ship with TeX Live.

Run from the repository root:

```sh
latexmk          # builds cv.pdf         (same as: make)
latexmk -pvc     # rebuilds automatically every time you save (same as: make watch)
latexmk -c       # removes auxiliary files, keeps the PDF (same as: make clean)
```

The PDF is written to `cv.pdf`, next to `cv.tex`, and is committed to the repository so
it can be read on GitHub. Logs and temporary files go to `build/`, which git ignores.
After editing, rebuild before committing so the uploaded `cv.pdf` is up to date:

```sh
latexmk
git add -A
git commit -m "Update CV"
git push
```

**VS Code:** install the recommended *LaTeX Workshop* extension, open `cv.tex` and save.
The PDF rebuilds on save; open it with *View LaTeX PDF* (it updates live).

**GitHub:** every push runs `.github/workflows/main.yml`, which builds the CV in Docker
and attaches `cv.pdf` to the run (*Actions* tab → latest run → *Artifacts*).

## Files

| File | What it contains |
| --- | --- |
| `cv.tex` | Layout, accent colour, header (name, contacts, photo) and the order of the sections |
| `sections/summary.tex` | About me |
| `sections/education.tex` | Degrees |
| `sections/research.tex` | Research projects (PhD, master's thesis, internship, …) |
| `sections/publications.tex` | Papers (from INSPIRE-HEP) |
| `sections/talks.tex` | Conferences and talks |
| `sections/teaching.tex` | Teaching |
| `sections/experience.tex` | Non-academic work |
| `sections/skills.tex` | Skills and languages |
| `sections/interests.tex` | Hobbies |
| `photo.png` | Profile photo |
| `awesome-cv.cls` | The class (style definitions). No need to edit it |

## Editing by hand

### Add an entry (education, research, talks, teaching, work)

Copy an existing `\cventry` block in the relevant `sections/*.tex` file and change the
five fields, always in this order:

```latex
  \cventry
    {Postdoctoral Researcher}         % 1. role / degree: small caps, 2nd line, left
    {Some Institute}                  % 2. title / institution: bold, 1st line, left
    {City, Country}                   % 3. location: accent colour, 1st line, right
    {Oct. 2028 -- Present}            % 4. dates: 2nd line, right
    {
      \begin{cvitems}                 % 5. bullet points (or just {} for none)
        \item {First bullet.}
        \item {Second bullet.}
      \end{cvitems}
    }
```

Entries appear in the order they are written, so put the newest first.

### Add a publication

The list mirrors [my INSPIRE-HEP profile](https://inspirehep.net/authors/2842365).
In `sections/publications.tex`, copy a block to the top of the list and adapt it.
Wrap your own name in `\textbf{...}`. `\weblink{<url>}{<title>}` makes the title
clickable and adds the small ↗ icon:

```latex
  \cventry
    {A.~Author, \textbf{F.~Fantoccoli}, B.~Author}                % authors
    {\weblink{https://arxiv.org/abs/XXXX.XXXXX}{Title of the paper}}
    {arXiv:XXXX.XXXXX}                     % preprint; once published: {Phys. Rev. D 115, 012345}
    {2027}                                                        % year
    {}
```

### Add a talk or poster

In `sections/talks.tex`, copy the template from the comment at the top of the file
into the right group, newest first: research talks above the `\cvdivider{Outreach}`
line, outreach below it. `\cvdivider{<label>}` draws a thin labelled line and works in
any section; `\cvdivider{}` draws a plain line.

```latex
  \cventry
    {Talk{\enskip\cdotp\enskip}Title of my talk}   % or Poster, Invited talk, ...
    {Name of the Conference 2027}
    {City, Country}
    {Jun. 2027}
    {}
```

### Add a skill or interest row

```latex
  \cvskill{Category}{Item one, item two, item three}
```

### Reorder, hide or add sections

At the bottom of `cv.tex`:

- Move `\input{sections/...}` lines to reorder sections.
- Put `%` in front of a line to hide that section.
- To add a section, copy a file in `sections/` (for example `teaching.tex` →
  `awards.tex`), change `\cvsection{Teaching}` to the new title, edit the entries and
  add `\input{sections/awards.tex}`.
- If a section starts at the very bottom of a page, put `\needspace{7cm}` on the line
  before its `\input` (as done for Publications). It then moves to the next page
  whenever less than 7 cm is left.

### Header

All in `cv.tex`, under *PERSONAL INFORMATION*:

- Comment a line out with `%` to remove it, for example the date of birth or the photo.
- Switch to the home address or the personal email by swapping which `\address` /
  `\email` line is commented out.
- Ready to uncomment: `\orcid{...}`, `\googlescholar{...}{}`, `\github{...}`,
  `\linkedin{...}`.
- Photo: replace `photo.png` (square image). Options in `\photo[...]`:
  `circle`/`rectangle`, `edge`/`noedge`, `left`/`right`.
- `\makecvheader[L]` aligns the header text left. Use `C` or `R` for centre/right.

### Colour

The accent is dark green. Change `\definecolor{awesome}{HTML}{1B5E20}` in `cv.tex`
to any hex colour (for example `0B4F82` for the Europass blue), or use a
built-in one: `\colorlet{awesome}{awesome-skyblue}` (also `awesome-emerald`,
`awesome-red`, `awesome-pink`, `awesome-orange`, `awesome-nephritis`,
`awesome-concrete`, `awesome-darknight`).

### LaTeX gotchas

| To get | Write |
| --- | --- |
| `&`, `%`, `_`, `#`, `$` | `\&`, `\%`, `\_`, `\#`, `\$` |
| date range dash (2024–2025) | `2024 -- 2025` |
| *italic*, **bold** | `\textit{...}`, `\textbf{...}` |
| link | `\href{https://...}{text}` |
| non-breaking space (e.g. `F.~Fantoccoli`) | `~` |
| accents (ü, é, à) | type them directly |

A `%` starts a comment: everything after it on that line is ignored.
If the build fails, the error and its line number are near the end of `build/cv.log`
(search for lines starting with `!`).

## Credits and licence

The Awesome CV class (`awesome-cv.cls`) is by [Claud D. Park](https://github.com/posquit0)
and contributors, distributed under the LaTeX Project Public License v1.3c (see
[LICENCE](LICENCE)). Fonts: [Roboto](https://github.com/googlefonts/roboto),
[Source Sans 3](https://github.com/adobe-fonts/source-sans) and
[Font Awesome 6](https://fontawesome.com) via the `fontawesome6` package.
