# Result: Hueckel lambda_max ratios of conjugated chains (bean qou-zf1h)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/hueckel_zf1h.py`,
witness `computations/benchmarks/hueckel-zf1h.witness.json`. Route Selected (uniform Hueckel chain).
**Sign test passes (3/3); magnitude fails (0/3), both as preregistered.**

| Observable | QOU (uniform P_N) | Target (nm ratio) | Relative residual | Sign pred > obs |
|---|---|---|---|---|
| O1 hexatriene / butadiene | 1.38871 | 258/217 = 1.18894 | +16.8 % | yes |
| O2 octatetraene / butadiene | 1.77956 | 290/217 = 1.33641 | +33.2 % | yes |
| O3 beta-carotene / butadiene | 4.52822 | 455/217 = 2.09677 | +116 % | yes |

## Reading

- The miss has the preregistered sign and grows with chain length, as a uniform chain predicts: with no bond
  alternation the HOMO-LUMO gap closes like 1/N, while real polyenes keep a finite gap. This is the known failure of
  the uniform Hueckel model, not a result about QOU.
- The sign verdict holds across the whole range of reported maxima for each molecule (hexatriene 251-268 nm,
  octatetraene 290-304 nm, beta-carotene 449-455 nm), so it does not depend on which literature value is used.

Targets: J. McMurry, *Organic Chemistry* (OpenStax, 2023, CC BY-NC-SA 4.0), sec. 14.8 (Table 14.2 and text:
butadiene 217, hexatriene 258, octatetraene 290 nm) and sec. 14.9 (beta-carotene 455 nm), no solvent stated.
https://openstax.org/books/organic-chemistry/pages/14-8-interpreting-ultraviolet-spectra-the-effect-of-conjugation and
https://openstax.org/books/organic-chemistry/pages/14-9-conjugation-color-and-the-chemistry-of-vision , accessed 2026-12-19.

## Deviations from the preregistration

1. Targets. The preregistration named the NIST WebBook UV/Vis first. The WebBook has no UV/Vis spectrum for hexatriene
   (C2235123), octatetraene or beta-carotene (C7235407). For butadiene (C106990) its one spectrum is of the allylic
   cation in acid (Rosenbaum and Symons 1961), which peaks at its own 200 nm edge, so it gives no lambda_max for this
   observable. Per the preregistration's fallback, the targets are the first cited literature source found that lists
   all four: the OpenStax textbook above, used as found. A first run of this script used transcribed values with
   beta-carotene at 450 nm; replacing them with the cited source moved only O3 (+118 % to +116 %). No verdict changed.
2. The source states no solvent, so the preregistration's "solvent/phase recorded" item is recorded as not stated.
