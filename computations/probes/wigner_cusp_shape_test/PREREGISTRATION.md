# Preregistration: N = Z Wigner-cusp shape test on double binding differences (2026-12-11)

Bean `qou-8d6i`. Owner card 2026-12-11 (verbatim): *"Shape test on N=Z double differences (Recommended)"*.
Committed on its own, **before** the probe is written or run. `selected = "none"`. No coefficient is
fitted or chosen: every prediction below is a ratio in which the overall scale cancels.

## 1. Literature (read first)

- Wigner, Phys. Rev. 51 (1937) 106 (`wigner1937`): SU(4) supermultiplet energy proportional to the
  Casimir; for `(T, 0, 0)` this is `T(T+4)`.
- Van Isacker, Warner and Brenner, Phys. Rev. Lett. 74 (1995) 4607: the double difference
  `δV_np` and the enhancement at `N = Z` read as the Wigner energy of the SU(4) Casimir.
- Brenner, Isacker and Warner (and Zhang et al.) on `δV_np` systematics: the `N = Z` enhancement in
  even-even nuclei.
- Satuła, Dean, Gary, Mizutori and Nazarewicz, Phys. Lett. B 407 (1997) 103: the Wigner energy from
  mass differences, and its competition with pairing.
- Corpus: `prop:uqsu4-casimir-from-full-twist` (#13400) pins the `gl₄` Casimir to the full-twist
  eigenvalue; `jmFourRowCellSumTwo_wigner_isospin_diff` gives `T(T+4)` at `q = 1`. The production
  `arm_4` term `D(D+4)`, `D = N − Z`, is `4T(T+2)` (relabel, #13402).

## 2. Observable (measured)

AME2020 (`computations/data/ame2020.json`, parsed with `parse_float=str`; entries with
`mass_excess_estimated = false` only). Binding energy in keV from mass excesses:

    B(N, Z) = Z·Δ(¹H) + N·Δ(n) − Δ(N, Z).

For even `N`, even `Z`, with all four nuclei measured:

    δV(N, Z) = ¼ [B(N, Z) − B(N−2, Z) − B(N, Z−2) + B(N−2, Z−2)].

For even `k ≥ 4`:

- `x_k = δV(k, k)` (`N = Z`),
- `y_k = δV(k+2, k)` (`N = Z + 2`, same `Z`),
- `y'_k = δV(k+4, k)` (`N = Z + 4`, diagnostic),

and the **cusp ratio** `r_k = x_k / y_k`, kept when `x_k` and `y_k` are both defined and both positive.

## 3. Shape predictions (fixed now; scale-free)

For a shape `f(T)`, `T = |N − Z|/2`, put `E_f(N, Z) = −f(T)/A` and apply the same `δV` formula, with
each nucleus's own `A`. Then `r_f(k) = δV_f(k, k)/δV_f(k+2, k)`, an exact rational, independent of the
scale. The candidates are fixed in advance:

| id | shape `f(T)` | reading | `r_f` as `A → ∞` |
|---|---|---|---|
| `S1_su4` | `T(T+4)` | SU(4) Casimir of `(T,0,0)` | 5 |
| `S2_kink` | `T(T+2)` (`∝ D(D+4)`) | production `arm_4` linear kink | 3 |
| `S3_iso` | `T(T+1)` | isospin SU(2) Casimir | 2 |
| `S0_quad` | `T²` | no cusp (control) | 1 |

All four shapes predict `y_k / y'_k → 1` (a pure second difference of a quadratic in `T`), so the
measured `y_k / y'_k` is a preregistered diagnostic of everything in `δV` that is not this isovector
term.

## 4. Statistics and decision rule (fixed now)

- Primary: `L_f = median_k |ln(r_k / r_f(k))|` for each shape. **The shape with the smallest `L_f`
  matches better.** Ties within `0.01` are reported as ties.
- Secondary: for each `k`, which shape is nearest in `|ln|`; counts per shape.
- Diagnostic: median of `y_k / y'_k`, and the list of `k` with `x_k ≤ 0` or `y_k ≤ 0` (excluded from the
  primary).
- Reported in full: the per-`k` table (`A`, `x_k`, `y_k`, `y'_k`, `r_k`, every `r_f(k)`).

**Caveat, fixed in advance.** `δV` also carries the non-isovector part of the residual pn
interaction, pairing and shell effects. Where those add to `x_k` and `y_k` with the same sign, they
pull the measured `r_k` toward 1, below every cusp shape. A smaller measured ratio therefore favours
the shapes with the smaller cusp without showing that the isovector term has that shape. The result is
read with this caveat, and the `y/y'` diagnostic reports how large the background is. No correction
for the background is applied in this run. A background model would be a new preregistration.

## 5. Precision and provenance

`mp.dps = 95` working, 85 output, no float64 (`parse_float=str`), exact rationals for the shape
predictions. Witness `wigner-cusp-shape-test.witness.json` beside the probe, with the two-step SHA stamp. No
AME value enters any prediction.
