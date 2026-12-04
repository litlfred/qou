# The E₀ tower sum and the filament length L_q (Dec 4 2026, sibling M4)

Beans: `qou-y3bm` (tower sum canonical by ruling, never derived), `qou-mc6a` (is `L_q = √ℏ_q`
right), `qou-b7w0` (E₀ underived; overclaim sites), `qou-6tos` (MeV scale). Lean:
`QOU/Nuclear/TowerFactorStructure.lean` (sorry-free, over any field / ℚ). Earlier Lean this builds
on: `QOU/Nuclear/TowerGeometricSum.lean`, `QOU/Nuclear/TowerDissipativeReadings.lean`,
`QOU/Core/QStepIdentities.lean`, `QOU/Observations/E0ParityNoGo.lean`,
`QOU/Observations/E0BraidClassUnit.lean`.

No number in this note changes any production value, and nothing is adopted. Owner rulings in force:
U-1 = `m_e/f` (Dec 4 15:44Z), tower factor all-plus `1/(1 − ℏ_q²)` with dissipative readings as backups
(Dec 3 ~17:34Z).

## 1. Literature first

* Geometric series as a diagonal / Poisson kernel: `Σ r^{2n} = (1/2π)∫|1 − r e^{iθ}|^{−2} dθ = 1/(1 − r²)`
  (standard; any harmonic-analysis text, e.g. Katznelson, *An Introduction to Harmonic Analysis*, ch. I).
  Used here only as a reading of §2 item 4.
* Habiro, *On the quantum sl₂ invariants of knots and integral homology spheres* (2002), and *Cyclotomic
  completions of polynomial rings* (2004): Habiro-ring elements are finite sums `Σ c_n (q;q)_n` at every
  root of unity. A function with a pole at `q = 1/2` and value `−1/3` at `q = −1` is not one.
* Hecke algebra symmetrising form, dual basis `T_w ↦ T_{w⁻¹}^{−1}` (Geck–Pfeiffer, *Characters of
  finite Coxeter groups and Iwahori–Hecke algebras*, §8.1). In convention D the dual of `σ` is
  `σ⁻¹ = σ − h`, the bar image.
* Woronowicz, *Compact matrix pseudogroups* (1987); Klimyk–Schmüdgen, *Quantum Groups and Their
  Representations*, §4.3: the Haar state of `SU_q(2)` is positive at real `q` and KMS for a modular
  automorphism scaling degree-one generators by powers of `q`.
* Library rescan: the corpus states the same series twice, in `def:gravitational-constant` /
  `prop:operational-entropy-self-consistency` (`S_cell = η_q ℏ_q²/(1 − ℏ_q²)`, "one writes") and in
  `prop:jet-tower-convergence` (`ℏ_q^{2n}` per brane level). Neither derives the per-level weight.
  A derivation of one closes both.

## 2. What is now proved (Lean, `TowerFactorStructure`)

1. `q · (1 − ℏ_q) = 1`: `q` is the generator `1/(1 − ℏ_q)`, and its `ℏ_q`-adic coefficients are all 1
   (`q_mul_one_sub_hbar`, `q_partial`).
2. Every finite truncation is exact: `(1 − ℏ²) Σ_{n<N} ℏ^{2n} = 1 − ℏ^{2N}` (`tower_partial`). The
   tower needs no infinite series and no `tsum`.
3. Closed form: `1/(1 − ℏ_q²) = q²/(2q − 1)` (`tower_factor_eq`). The canonical scale is
   `m_e (q⁴ + 1)/((q² − 1)(2q − 1))` (`canonical_scale_closed`). With
   `QStepIdentities.zmod7_two_q_sub_one`, `1/(2q − 1)` is not in the corpus ground ring; at `q = −1`
   the factor is `−1/3`, so it is not a Habiro-ring element either. The "Habiro element terminates at
   M = 8" picture of `qou-y3bm` and the geometric series live in different completions: the series is
   the `(q − 1)`-adic expansion at the single place `q = 1`.
4. The tower is the diagonal `i = j` of `q`'s `ℏ`-expansion times itself (`tower_is_diagonal`): the
   sum of the squares of `q`'s jet coefficients, weighted `ℏ^{2n}`. It is a statement about orthogonal
   jet levels. No length enters.
5. Mode family: on the algebraic `q`-Laplacian mode `k` (eigenvalue `[k]_q²`, no length) the all-plus
   tower is `1/(1 − ℏ²[k]²)`, equal to the ruled factor iff `[k]² = 1`; `[1] = 1`
   (`mode_tower_eq_ruled_iff`, `qint_one`). At `q₀`, `ℏ²[k]² < 1` exactly for `k ≤ 8` (0.0098, 0.040,
   0.091, 0.166, 0.268, 0.401, 0.571, 0.786; `k = 9`: 1.054).
6. Parity. Under the Hecke sign automorphism `θ : q ↦ −q`, the U-1 class-unit factor
   `(q⁴ + 1)/(q²(q² − 1))` is even (`classUnit_theta_even`); the tower factor is not θ-homogeneous
   (`towerFactor_not_theta_homogeneous`) and not bar-invariant (`towerFactor_not_bar_invariant`). So
   after the U-1 ruling **the tower factor is the only θ-breaking factor in the canonical scale**. The
   defect is inherited from `ℏ_q` itself: `ℏ_{−q} = 1 + q⁻¹` (`hbar_theta`).

## 3. L_q (`qou-mc6a`): what is settled and what is not

`L_q` does not occur in the algebraic `q`-Laplacian (`Δ_q zᵏ = −[k]² zᵏ`). It enters only through the
archimedean unit-restoring step `ℏ_q/L_q²` of `prop:discrete-vortex-spectrum`. If the tower is built
from the algebraic Laplacian (the form `def:q-resolvent` uses), item 5 says the ruled factor is the
`k = 1` mode, and `L_q = √ℏ_q` is just the dictionary between the two charts, not a physical length.
The Kelvin precedent `L_q = L` belongs to the geometric chart, where `L` is a period that the corpus
never derives. So the question "is `√ℏ_q` the right filament length" reduces to two data:

* **(D1) Mode.** Why E₀'s channel is the `k = 1` mode. Not derived. (`k = 2` would give
  `1/(1 − ℏ²[2]²) = 1.041` at `q₀`.)
* **(D2) Pairing.** See §4.

## 4. The new lead: the pairing in the jet-up step fixes both weight and sign

`prop:jet-tower-convergence` says the `ℏ_q²` per level comes from each jet-up step "pairing a Kähler
form with its Frobenius dual". The weight depends on which pairing (Lean, same file):

| pairing of a step of weight `ℏ_q` | weight per level | tower factor | at `q₀` | bar-invariant |
|---|---|---|---|---|
| with itself (sesquilinear, real `q`; Haar state without twist) | `+ℏ_q²` | `q²/(2q − 1)` (ruled) | 1.009915 | no |
| with its convention-D Frobenius dual (`σ⁻¹ = σ − h`, the bar image) | `ℏ_q ℏ_{q⁻¹} = −Δ₂` | `q/(q² − q + 1)` | 0.989221 | yes |
| with itself under a modular half-twist `q` (KMS) | `+Δ₂` | `q/(−q² + 3q − 1)` | 1.011017 | yes |

Here `Δ₂ = qℏ_q² = (q − 1)²/q` is the corpus step `Δ₊Δ₋` (`QStepIdentities`). The values are listed for
scale only and are not scored or compared with data.

Reading of the table, kept as a reading: taken literally, the corpus mechanism (Frobenius dual) gives
the bar-invariant weight `Δ₂` *with the dissipative sign*. That is the sign of the `q`-heat equation
(#11039), and its denominator is the sixth cyclotomic polynomial. The ruled factor is what a positive
(Haar-type) pairing without modular twist gives, which also explains its all-plus sign. So the
ruled tower and the dissipative backups are not two arbitrary sign choices. They are the self-pairing
and the Frobenius pairing of the same jet-up step.

**Missing datum, stated exactly:** which bilinear/sesquilinear form realises "Frobenius dual" in
`A_{n+1} = A_n ⊗ Ω¹(A_n)`. Fixing it fixes the per-level weight and its sign together. The ruled
choice corresponds to the self-pairing. Changing the tower factor is a master-parameter-class change
and needs Carl's own tap; nothing here proposes one.

## 5. Overclaim sites (`qou-b7w0`)

The three sites named in `qou-b7w0` were already corrected on Dec 4 (red team E):
`rem:energy-scale-planck` ("candidate scale … not derived"), `qbeta_e0_is_derived_probe.py` (§0
correction), and the dashboard role (3e607223c). Two stale sentences remain in
`rem:energy-scale-planck`. Both are corpus-derived fixes, made in this PR:

* "convention U-1 selects `E_0`" now reads "convention U-1 selects the class unit `m_e/f`, with `E_0`
  its backup" (owner ruling Dec 4 15:44Z).
* "the 1 % residual between `E_0` and `m_e c_q² ℏ_q`" compared a quantity with itself
  (`E_0 = m_e c_q² ℏ_q` by the boxed formula). It now reads "between the tower-summed and order-zero
  scales".

`qbeta_e0.TOWER_FACTOR_DOC` now points here and gives the closed form. No number changes.

## 6. `qou-6tos`

`N21` (`Q_β(n)` as unit) is retired into U-1 (#11328), and the unit is `m_e/f` times the tower factor.
What is left of `6tos` is exactly `qou-y3bm`/`qou-mc6a` (data D1, D2 above). Recommendation: close `6tos`
as superseded by `y3bm`, with a pointer here. This is left to the beans owner (M5 agreed to close it if
M4 agrees).

## 7. Next leads (this thread keeps deriving)

* D2: compute the Frobenius dual of a Kähler 1-form in the corpus's `Ω¹` of the Hecke/`U_q` jet tower
  (`recursive-brane-tower`) explicitly, at level 1, and read off which pairing the existing definitions
  already use.
* D1: identify the Laplacian mode of the decay channel from the electron's class (Hopf link, two
  components) and test whether `k = 1` is forced.
* Parity: test whether any jet grading built from θ-covariant steps (`h`, `1 − q⁻²`) reproduces the
  corpus `ℏ_q` grading at first order. This is a reading only, and needs preregistration before any
  scoring.
