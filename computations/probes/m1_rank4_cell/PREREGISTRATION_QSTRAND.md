# M1: q-strand average of the ⁴He bond routing (preregistration)

Committed **before the full run**. Date 2026-12-11. Carl's suggestion (18:31Z): "or do q-strand average?". Scope (a).
Nothing is wired, the energy reading is unchanged, and AME2020 is a comparison only.

**Disclosure:** before writing this file, I ran an exploratory spot-check of three random planar relabellings, to
see whether relabelling changes the trace at all. It does: B = 15.35, 15.38 and 14.73 MeV, against 15.77 MeV for the
PR 13472 route. Those three numbers are not part of the test below.

## Object
⁴He on the P1 route family of PR 13472: 12 strands, nucleon cells P_(2,1), six cup–cap bonds (over), one bond per
quark strand. A routing assigns each nucleon's three bonds to its three strands, a bijection π_i ∈ S₃ for each nucleon
i, giving 6⁴ = 1296 routings. Each routing ρ is the PR 13472 route with endpoints relabelled by (π_i). It is inserted
after the later endpoint's nucleon cell, exactly as in `spin_half_cells.py`.

Two observations hold before any run:
- Conjugating by the nucleon's own H₃ leaves τ unchanged, because P_(2,1) is central. So only the planar relabelling
  is a real average, and that is what is run.
- The free trace (cells only) does not depend on ρ. So for any positive weights w_ρ the averaged binding
  B̄ = −E₀ ln(Σ w_ρ τ_ρ / (Σ w_ρ · τ_free)) lies in [min_ρ B_ρ, max_ρ B_ρ]. The range alone therefore bounds every
  positive-weight strand average, not only the q-weighted one.

## Reported
- B_ρ for all 1296 routings: min, max and a histogram.
- The q-weighted average with weight q^{2 Σ_i inv(π_i)} normalised by ([3]_{q²}!)⁴, the Hecke divided-power
  (Poincaré) normalisation. The uniform average is reported alongside.
- Under the over/under equality seen in PR 13472 for P_(2,1) cells, only "over" is run.

## Bar
If max_ρ B_ρ is below the comparison value 28.30 MeV, no positive strand average of this route family reaches it.
That is a no-go for strand averaging, and nothing is chosen.
