# CHECKAMIC ATTR-CM Risk Calculator

[![DOI](https://zenodo.org/badge/DOI/10.5281/zenodo.25528980.svg)](https://doi.org/10.5281/zenodo.25528980)

Web calculator that estimates, **for academic and research purposes**, the probability of transthyretin amyloid cardiomyopathy (ATTR-CM) in older patients with heart failure, using the published CHECKAMIC prediction model.

- **Online:** https://checkamic.github.io/
- **Version:** 1.0.1 · 2026-12-22
- **Developed by** the [Group of Multisystemic Diseases, IRYCIS](https://www.irycis.org/en/research/research-groups/43/multisystemic-diseases) — Heart Failure Unit (UICA), Internal Medicine, Hospital Universitario Ramón y Cajal, Madrid.

> **Not a medical device.** The calculator is not CE-marked and is not intended for diagnosis, treatment or any clinical decision-making. See the Terms & Conditions on the page.

## Model

Logistic regression recalibrated by uniform shrinkage (s = 0.759) with re-estimated intercept:

```
LP = -18.3148 + 0.1282·Age(years) + 0.3475·IVSd(mm) + 1.0621·Normotension
     + 1.217·Bilateral CTS + 1.6474·Low QRS voltage
p  = 1 / (1 + exp(−LP))
```

Binary predictors coded 1 = yes, 0 = no. ATTR-CM prevalence in the development cohort: 21.6 %. Parameters are in [`modelo.json`](modelo.json).

## Privacy and architecture

A single static page (`index.html`) with no external requests (fonts and images embedded), no cookies, no forms, no accounts and no analytics. Computations run entirely in the browser. Only three local preferences are kept in the browser's `localStorage` (layout, theme, acceptance of the terms). A Content-Security-Policy (`default-src 'none'`) restricts the page to its own inline code.

## Verification

**Model fingerprint** — SHA-256 of `modelo.json`:

```
2bc8ff4266b28468309fcb440173640204f4687e72bd826d040da28a6fd8a5d4
```

The same value is shown in the page footer. To check it:

```
sha256sum modelo.json                       # Linux / macOS (shasum -a 256)
certutil -hashfile modelo.json SHA256       # Windows
```

`SHA256SUMS.txt` lists the hashes of all distributed files (`sha256sum -c SHA256SUMS.txt`).

**Test cases** — `verificacion/casos_prueba.csv` contains 12 reference profiles; `verificacion/casos_prueba.R` recomputes them from `modelo.json` (requires `jsonlite`):

```
Rscript verificacion/casos_prueba.R --comprobar
```

| # | Age | IVSd (mm) | Normotension | Bilateral CTS | Low QRS voltage | Probability |
|---|-----|-----------|--------------|---------------|-----------------|-------------|
| 1 | 86 | 14.1 | 0 | 0 | 0 | 8.4 % |
| 2 | 75 | 12 | 0 | 0 | 0 | 1.1 % |
| 3 | 80 | 13 | 1 | 0 | 0 | 7.7 % |
| 4 | 84 | 15 | 0 | 0 | 1 | 33.5 % |
| 5 | 88 | 16 | 1 | 1 | 0 | 69.1 % |
| 6 | 90 | 18 | 1 | 1 | 1 | 96.8 % |

Entering these values in the calculator must reproduce the probabilities (rounded to whole %).

## How to cite

- **Article:** Pérez-Nieva A, Fabregate M, Salamanca-Bautista P, et al. Development and validation of a prediction model for transthyretin cardiac amyloidosis diagnosis in older patients with heart failure: the CHECKAMIC model. 2026. *(journal and DOI pending)*
- **Software:** Llàcer P, Pérez-Nieva A, Fabregate M. CHECKAMIC ATTR-CM Risk Calculator, version 1.0.1. FIBioHRC – IRYCIS; 2026. Safe Creative registration 2612177969615. https://doi.org/10.5281/zenodo.25528980

Machine-readable metadata: [`CITATION.cff`](CITATION.cff) and [`.zenodo.json`](.zenodo.json).

## Funding

Pfizer research grants 712789949 and 545277739. The funder had no role in the design of the tool.

## License

© 2026 Fundación para la Investigación Biomédica del Hospital Universitario Ramón y Cajal (FIBioHRC) – IRYCIS.

Registered in the Safe Creative Intellectual Property Registry: work code [2612177969615](https://www.safecreative.org/work/2612177969615-checkamic-calculadora-web-para-la-estimacion-de-la-probabilidad-de-amiloidosis-cardiaca-por-transtiretina-attr-cm-en-pacientes-de-edad-avanzada-con-insuficiencia-cardiaca) (17 December 2026). The registered deposit corresponds to version 1.0.0 (SHA-256 of its `index.html`: `7843f279f2023d07c82b4d9b1d0419dd394f46465a99a09c61f651059ca00872`); version 1.0.1 only updates the registration and license notices.

Licensed under [Creative Commons Attribution-NonCommercial-NoDerivatives 4.0 International (CC BY-NC-ND 4.0)](LICENSE). The calculator may be used, copied and redistributed in unmodified form for non-commercial purposes, with attribution. Distribution of modified or adapted versions and any commercial use require prior written authorization from FIBioHRC – IRYCIS.

## Contact

Pau Llàcer, MD PhD — Head of Heart Failure Unit (UICA), Hospital Universitario Ramón y Cajal · paullacer@hotmail.com
