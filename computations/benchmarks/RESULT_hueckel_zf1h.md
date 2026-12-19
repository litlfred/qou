# Result: Hueckel lambda_max ratios of conjugated chains (bean qou-zf1h)

Run 2026-12-19 after the preregistration commit 5789165b6. Script `computations/benchmarks/hueckel_zf1h.py`,
witness `computations/benchmarks/hueckel-zf1h.witness.json`. Route Selected (uniform Hueckel chain).
**Sign test passes (3/3); magnitude fails (0/3), both as preregistered.** Targets are provisional, see below.

| Observable | QOU (uniform P_N) | Target (nm ratio) | Relative residual | Sign pred > obs |
|---|---|---|---|---|
| O1 hexatriene / butadiene | 1.38871 | 258/217 = 1.18894 | +16.8 % | yes |
| O2 octatetraene / butadiene | 1.77956 | 290/217 = 1.33641 | +33.2 % | yes |
| O3 beta-carotene / butadiene | 4.52822 | 450/217 = 2.07373 | +118 % | yes |

## Reading

- The miss has the preregistered sign and grows with chain length, as a uniform chain predicts: with no bond
  alternation the HOMO-LUMO gap closes like 1/N, while real polyenes keep a finite gap. This is the known failure of
  the uniform Hueckel model, not a result about QOU.
- The sign verdict holds across the whole range of reported maxima for each molecule (hexatriene 251-268 nm,
  octatetraene 290-304 nm, beta-carotene 449-452 nm), so it does not depend on which literature value is used.

## Deviations from the preregistration

1. Targets. The preregistration named the NIST WebBook UV/Vis first. The WebBook has no UV/Vis spectrum for hexatriene
   (C2235123), octatetraene or beta-carotene (C7235407). For butadiene (C106990) its one spectrum is of the allylic
   cation in acid (Rosenbaum and Symons 1961), which peaks at its own 200 nm edge, so it gives no lambda_max for this
   observable. The script uses literature values from standard tables (hydrocarbon solvent): 217, 258, 290 and
   450 nm. **These were transcribed, not fetched from a cited source in this session.** The bean stays open until a
   citable source replaces them; the sign verdict is robust to the reported ranges, the magnitudes are not needed.
