# Preregistration: the one-row and one-column Wenzl weights from the symmetriser trace

Frozen 2026-12-07, before any Lean is written or any check is run. Ledger lead: section A item 2
of the 2026-12-07 ledger-tractability review (literature lead row 8; beans `qou-mlun`,
`qou-juz3`, `qou-7crn`, `qou-s7z2`, `qou-cc97`, `qou-68e1`).

## Literature and corpus first

- Jones, *Ann. of Math.* 126 (1987) §5 and Wenzl, *Invent. Math.* 92 (1988): the Ocneanu trace at
  parameter `z` is `tr = Σ_λ w_λ(z) χ_λ`; Geck–Pfeiffer (2000) ch. 7–8: every trace on `H_n(q)` is a
  combination of irreducible characters.
- **Already on main, not to be redone.** The weighted-character form at **every** `z` is proved:
  `SeminormalRep.ocneanuMarkovTraceEveryZ` (`OcneanuMarkovTraceEveryZ.lean`, 2026-11-20) with
  `tr = wtraceW (ocneanuWeight q z)`, uniqueness `eq_ocneanuWtrace_of_markov`, and on the Wenzl
  lattice `ocneanuWeight q z_r = wenzlWeight r (q²)` (`ocneanuWeight_wenzlZ`); the `gl_d` Jimbo
  trace is the level-`d` member (`JimboGL.jimboTrace_eq_wenzl`). So the ledger's "Markov trace as
  a Wenzl-weighted character sum" is closed; what is missing is the **closed form of the weights
  on the shapes the cable symmetriser sees**, and the bridge to `tr_symL` (#12742/#12745).

## Statements (frozen)

Notation: `[j] = Σ_{i<j} q^{2i}`, `[k]! = Π_{1≤h≤k} [h]`, `h = q − q⁻¹`, `(k)` the one-row
diagram, `(1^k)` its transpose. Field `K`, every `z : K`, no ordering, no measured value.

- **T1 (row).** If `q^{2h} ≠ 1` for `1 ≤ h ≤ k`: `[k]! · w_{(k)}(q, z) = Π_{j<k} (1 + z q [j])`.
- **T2 (column).** Same hypothesis and `q ≠ 0`: `[k]! · w_{(1^k)}(q, z) = Π_{j<k} (1 + (h − z) q [j])`.
- **T3 (bridge).** For the Ocneanu trace on `H_∞(q)` at parameter `z` (generic `q`), the
  lower-parabolic symmetriser on `k` generators satisfies
  `tr(SymL 0 k) = [k+1]! · w_{(k+1)}(q, z)`: the one-row weight is read off the symmetriser trace.
- **T4 (level d).** At `z = z_d`: `[k]! · wenzlWeight d (q²) (k) = Π_{j<k} (1 + z_d q [j])`.

## Predicted outcome

All four hold, by a per-cell factorisation: the numerator factor of cell `(0, j)` is
`(q² − 1)(1 + z q [j])` and the hook of `(0, j)` in `(k)` is `k − j`, so the denominator is
`Π_h (q² − 1)[h]`. T2 is T1 through `ocneanuWeight_transpose_reflect`. Falsifier: an exact
`ℚ(q, z)` comparison against the defining product for `k ≤ 6`, run before the Lean.
