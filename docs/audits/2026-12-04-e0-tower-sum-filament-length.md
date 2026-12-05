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
3. Closed form: `1/(1 − ℏ_q²) = q²/(2q − 1)` (`tower_factor_inv`). The canonical scale is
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
* **(D2) Pairing.** Settled within the corpus in §4: the corpus Frobenius dual gives `+ℏ_q²`, given the
  `ℏ_q` jet coordinate.

## 4. The pairing in the jet-up step: the corpus definition forces `+ℏ²` (D2 settled within the corpus)

`prop:jet-tower-convergence` says the `ℏ_q²` per level comes from each jet-up step "pairing a Kähler
form with its Frobenius dual". The corpus defines that dual (`def:frobenius-dual-h3`): for
`K = Σ c_j b_j` in NF, `K^∨` is the element with `⟨K^∨, b_j⟩_F = c_j` under the **bilinear**
Markov-trace pairing (non-degenerate on `H₃/rad tr_M ≅ TL₃`). Then

  `⟨K^∨, K⟩_F = Σ_j c_j ⟨K^∨, b_j⟩_F = Σ_j c_j²`

whatever the Gram matrix is (`frobeniusDual_pair_self`). It is a sum of squares of the coefficients,
never barred. A level-`n` step with the single jet coefficient `ℏ_q^n` therefore has weight `ℏ_q^{2n}`
(`frobeniusDual_single`), and over an ordered field the weight is `≥ 0` (`frobeniusDual_pair_nonneg`).
So **the corpus's own mechanism gives the ruled weight `ℏ_q²` and the ruled all-plus sign; it cannot
produce the dissipative sign.** The dissipative sign belongs to the `q`-heat resolvent (#11039), a
different object from the Frobenius pairing.

For comparison, two pairings the corpus does not use (Lean, same file):

| pairing of a step of weight `ℏ_q` | weight per level | tower factor | at `q₀` | bar-invariant |
|---|---|---|---|---|
| corpus Frobenius dual (bilinear, coefficient duality) | `+ℏ_q²` | `q²/(2q − 1)` (ruled) | 1.009915 | no |
| bar image (dual basis `σ ↦ σ⁻¹` of the symmetrising form `τ(T_w) = δ_{w,1}`) | `ℏ_q ℏ_{q⁻¹} = −Δ₂` | `q/(q² − q + 1)` | 0.989221 | yes |
| self-pairing with a modular half-twist `q` (KMS) | `+Δ₂` | `q/(−q² + 3q − 1)` | 1.011017 | yes |

`Δ₂ = qℏ_q² = (q − 1)²/q` is the corpus step `Δ₊Δ₋` (`QStepIdentities`). The values are for scale only
and are not scored or compared with data.

**What is still assumed (the remaining datum):** that the level-`n` jet-up state has the single NF
coefficient `ℏ_q^n`, i.e. that the jet coordinate of the step is `ℏ_q` (item 1 makes `q = 1/(1 − ℏ_q)`,
so the coefficients of `q` in that coordinate are all 1, and item 4 is then exactly the tower). The
recursive brane tower `A_{n+1} = Sym(Ω¹_{A_n})` carries no `ℏ` grading of its own and states that a
Frobenius form on `A_n`, `n ≥ 1`, is not required (`def:recursive-brane-tower`). So the weight is
derived from the pairing **given** the `ℏ_q`-adic jet coordinate; the coordinate itself (versus, e.g.,
`q − 1` or `h`) is the one open input. In `q − 1` the same argument would give `1/(1 − (q−1)²)`.

Changing the tower factor is a master-parameter-class change and needs Carl's own tap; nothing here
proposes one.

## 4b. The jet coordinate and the mode (Dec 5, second pass)

**Jet coordinate.** Of the corpus `q`-steps (`def:q-step`: `Δ₊ = q − 1`, `Δ₋ = ℏ_q`, `h`), the generator
`q` has a full jet tower only in `Δ₋`. There `q = Σ_n Δ₋ⁿ`, with every level populated by coefficient 1
(`q_partial`). In `Δ₊` it is `q = 1 + Δ₊` (`q_forward`): two levels and then nothing, so the Frobenius
self-pairing tower stops at `1 + Δ₊²`. That is the terminating picture `qou-y3bm` asked to reconcile. In
`h`, `q` has no rational expansion at all. The bar involution swaps the two steps (`ℏ_{q⁻¹} = −Δ₊`), and the
full tower of `q⁻¹` in `Δ₊` is the bar image of the ruled one (`qinv_forward_partial`, `tower_bar`).
So the 2026-09-03 full-tower ruling ("make use of the full tower") picks out `Δ₋ = ℏ_q` as the one step
in which every jet level of the generator is populated. This is a reading of the ruling, not a new
choice.

**Mode (D1).** In the Frobenius/jet picture (§2 item 4, §4) the tower is the self-pairing of the
generator's jet expansion, and no Laplacian mode index occurs. The Laplacian picture
(`prop:brane-tower-q-laplacian-decay`) agrees with it exactly at `k = 1`, because `[1]_q = 1`, the
trivial isotypic mode. So D1 is not an extra datum in the Frobenius picture. It only arises if one starts
from the Laplacian tower.

**What is left, as one statement:** E₀'s tower is the Frobenius self-pairing of the jet expansion of the
generator `q` in its full-tower coordinate. That it is `q`'s expansion, and not that of another element
(for example the class mass `[4]/q³`), is the one remaining input. With it, `1/(1 − ℏ_q²) = q²/(2q − 1)` is
derived from corpus definitions (`def:q-step`, `def:frobenius-dual-h3`) and the full-tower ruling.

**Whose tower (Dec 5, third pass).** The electron's class mass is a polynomial in `ℏ_q`:
`[4]/q³ = 1 + q⁻² + q⁻⁴ + q⁻⁶ = 4 − 12ℏ + 22ℏ² − 24ℏ³ + 16ℏ⁴ − 6ℏ⁵ + ℏ⁶` (`classMass_eq`,
`classMass_hbar_poly`). Its jet tower stops at level 6, and its coefficients are not units. The
rewrite share `f = (1 − q⁻²)/(1 + q⁻⁴)` has `ℏ`-coefficients `0, 1, 3/2, 0, −5/2, −5/2, 7/4, 6, 3, −29/4, …`
(computed exactly with sympy, not in Lean), so they are not units either. Of the three candidates, only
the generator `q` has a full tower with unit coefficients. The self-pairing of the class-mass or `f`
expansion is therefore not the ruled factor, and the tower cannot be read off the electron's own mass.
It belongs to the generator, which is the aether parameter itself. So the remaining input sharpens to
this: E₀'s tower factor is a property of `q`, the same for every particle's unit, and not of the electron
word. That fits its use as a universal factor in `qbeta_e0.canonical`.

**From front G (flavour C1, PR 11622).** If β-decay is read as a difference of Cartan-refined labelled
masses, the proton's refined mass is the `uud` piece of the trace, while the `q₀` proton pin uses the whole
trace. That reading cannot share the mass-channel unit without moving the pin, so the n−p difference needs
its own unit (C3). The refined reading does not remove E₀; it makes E₀ the unit of the sector-resolved
channel. See `docs/audits/2026-12-04-flavour-c1-labelled-trace.md`.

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
What is left of `6tos` is exactly `qou-y3bm`/`qou-mc6a` (datum D1 and the jet coordinate of §4). Recommendation: close `6tos`
as superseded by `y3bm`, with a pointer here. This is left to the beans owner (M5 agreed to close it if
M4 agrees).

## 7. Next leads (this thread keeps deriving)

* Jet coordinate: find the corpus object that fixes the jet coordinate of a brane step as `ℏ_q`
  (candidates: the backward step `Δ₋` of `QStepIdentities`, the `ℏ`-adic filtration of `U_ℏ`).
* D1: identify the Laplacian mode of the decay channel from the electron's class (Hopf link, two
  components) and test whether `k = 1` is forced.
* Parity: test whether any jet grading built from θ-covariant steps (`h`, `1 − q⁻²`) reproduces the
  corpus `ℏ_q` grading at first order. This is a reading only, and needs preregistration before any
  scoring.
