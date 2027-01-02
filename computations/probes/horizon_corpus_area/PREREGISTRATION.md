# Pre-registration: a horizon area from corpus objects (bean `qou-slfm`, 2026-12-27)

Written and committed **before** the Lean file and the probe below were written or run.
Owner card 2026-12-27 18:12Z, option "One research pass on an area".

## Why a new area is needed

`QOU.GravitySpacetime.HorizonLockContent.horizon_laws_iff` (PR 18223) shows the three laws of
`LCQHorizonPunctureAreaConjecture` have exactly one solution for every puncture entropy `s`:
they *define* the area `A` and the boost energy `B` from `s`. So the class asserts nothing.
It gains content only if `A` is defined independently of the laws.

## Literature read first

| source | what it says about where `A` comes from |
|---|---|
| Ashtekar, Baez, Corichi, Krasnov, gr-qc/9710007 | `A` is the LQG area operator, `8πγℓ_P² Σ √(j(j+1))`. `S ∝ A`, and the 1/4 holds only for one value `γ₀` of the Immirzi parameter, fixed by matching. |
| Kaul, Majumdar, gr-qc/0002040 | Counts SU(2) Chern–Simons conformal blocks on the punctured horizon: `S = N ln 2 − (3/2) ln N + …`; states plainly that the Barbero–Immirzi parameter is "fitted". |
| Carlip, gr-qc/0005017 | 1/4 from the Cardy formula; the area enters through a central charge proportional to `A/G`, an independent geometric input. |
| Frodden, Ghosh, Perez, arXiv:1110.4055 | Local first law `δE = (κ/8π) δA` with `E = A/(8πℓ)`. This is exactly the shape of the class's laws 2 and 3, which is why `w` cancels and the class is empty. |
| Jacobson, gr-qc/9504004 | Same structure read the other way: `δQ = T dS` with `S = ηA` gives Einstein's equation; `η` is input. |

Lesson taken from the literature: even LQG needs one fitted number (γ) to get 1/4 from an
independent area spectrum. The corpus pass below allows **no** fitted number.

## Fixed choices (not tuned)

* **Planck area.** The class writes `ℓ_P² = ħ G c⁻³`. With the corpus constants `ħ_q = 1 − q⁻¹`,
  `c_q = (q − 1)⁻¹`, `G_q = q²/(q − 1)⁴` this is `q`
  (`gravCoupling_planck_units_and_newton_area`). This is forced by the class's own formula. The
  other corpus normalisation `G(ħ/c)² = 1` is reported as a comparison only.
* **Puncture entropy.** `s = ln 2`, the Catalan singlet rate (`tlSingletDim_even`,
  `catalan_two_sided_exponential_bounds`). Comparisons: `ln [2]_q`, `s_Haar(q)`.
* **No area unit is chosen.** Every candidate below is a corpus object with no free constant.

## Candidate corpus areas (all listed now; none added or dropped after the run)

Per puncture area `a₀`, so `A(N) = N a₀`:

* **C1** square of the one-step causal-cone radius: `a₀ = (horizConeRadius q 1)² = q⁻²`.
* **C2** one null step, radius × Reeb time: `a₀ = q⁻¹ · ħ_q = (q − 1)/q²`.
* **C3** unit Reeb circuit squared: `a₀ = ℓ_P(q)² = 1` (`normalisedCircuitLength_eq_one`).
* **C4** cone radius times puncture count, unit circuit width (the coordinator's suggestion):
  `A(N) = horizConeRadius q N · 1`, so `a₀ = q⁻¹`.
* **C5** one corpus Planck area per puncture: `a₀ = ħ_q G_q / c_q³ = q`.

Non-extensive candidate:

* **C6** the disc swept by the causal cone of `N` steps: `A(N) = κ (horizConeRadius q N)² = κ N² q⁻²`
  for any unit constant `κ`.

Comparisons only, not corpus areas (they import a number from outside the corpus): solid angles
`a₀ ∈ {π, 2π, 4π}`, and the LQG spin-½ quantum `8πγ √3/2` with `γ ∈ {ħ_q, q − 1}`.

## Predictions

1. **P1 (Lean, generic ring).** With `A` fixed to a corpus area `N a₀`, the three laws have a
   solution if and only if `a₀ = 4 q s`. So the restated class has content: it fixes `s`.
2. **P2 (Lean, ordered field, no `q₀`).** For every `q > 1`, C1–C5 all have `a₀ ≤ q`, so each
   requires `s ≤ 1/4`. Since `ln 2 > 1/4` (and `ln [2]_q ≥ ln 2`), all five fail for every `q > 1`,
   not only at the pinned `q₀`.
3. **P3 (Lean).** C6 fails for every `s` in characteristic ≠ 2: an `N²` area cannot match an
   extensive entropy.
4. **P4 (probe, 80 dps).** At `q₀` the ratio `a₀/(4 q₀ ln 2)` lies in `[0.0, 0.40]` for C1–C5.
5. **P5 (probe).** For the comparison candidates, the equation `a₀ = 4 q ln 2` has a root `q > 1`
   only for those with `a₀ > 1`; we report each root and its distance from `q₀` and do **not**
   treat a nearby root as support (it would be selection against the target).

Expected verdict: a scope-(a) negative for C1–C6 — these corpus areas, alone, do not give
`S = A/4`. The restated class keeps content; whether any other corpus area satisfies it stays
open.
