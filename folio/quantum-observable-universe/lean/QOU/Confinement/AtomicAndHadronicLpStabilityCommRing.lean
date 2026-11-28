/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import ToricConicOpt.LPWeakDuality
import HeckeTemperleyLieb.HeckeH3GramNondegeneracy
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Division-Free `[CommRing R]` & `[IsStrictOrderedRing R]` Atomic and Hadronic LP-Dual Stability (`qou-k6ub`, `qou-etfq`, `qou-ihbz`, `qou-aei3`)

Proves constructive, sorry-free `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
theorems resolving the pure-algebraic and ordered-ring obligations across LP-dual stability beans
`qou-k6ub`, `qou-etfq`, `qou-ihbz`, and `qou-aei3` (`0 sorry`, `0` custom axioms, `0` `[Field]`
binders, `0` `Real.*` imports):

1. **§1 — Constructive `H₂(q)` Bare-Hydrogen Annihilator & `𝓑₃`-Dressed LP Stabilisation (`qou-k6ub`, `qou-aei3`):**
   - Derives over arbitrary `[CommRing R]` the cleared Convention-D Markov trace
     `h2ClearedMarkovTrace q (α, β) = (q^2 + 1) α + q^3 β` and bare hydrogen `[e, p] = σ₀⁻¹`
     traced pairing `h2ClearedBareVolume q (α, β) = α + q (q^2 + 1) β` directly from `(q^2 + 1) z = q^3`
     and `q h = q^2 - 1`, with exact `2 × 2` pairing determinant `q (q^4 + q^2 + 1)`.
   - Constructs both the denominator-free bare annihilator `h2ClearedBareAnnihilator q` and the
     unit-normalised bare annihilator `h2UnitBareAnnihilator q u` (`h2ClearedBareVolume = 0`,
     `h2ClearedMarkovTrace = q^2 + 1`).
   - Proves the pin-independent rationalized ratio inequality `5000 < 2685 * q^10` for all
     `11 ≤ 10 * q` over any `[IsStrictOrderedRing R]` (the cleared `[OrderedRing]` form of
     `q⁻¹⁰ < 0.537` for `q ≥ 1.1`, `0` `Real.*`).
   - On the genuine two-channel `H₂(q)` Wedderburn LP cone `(x_s, x_a) ∈ R × R` (`x_s ≥ 0`, `x_a ≥ 0`,
     `w_s x_s + w_a x_a = w_s w_a (q^2 + 1)`), proves constructively (`h2_wedderburn_bare_unstable_and_dressed_stable`)
     that **both** halves of `prop:atomic-lp-stability` hold for every `q ≥ 1` and `w_s, w_a > 0`:
     bare `σ₀⁻¹` (eigenvalues `+q⁻¹` and `-q`) admits the explicit LP-feasible Markov-normalised
     annihilator `(q^2 w_a, w_s)`, while `𝓑₃`-dressed pairing (positive channel ratio `q⁻¹⁰`) has
     **no** LP-feasible Markov-normalised annihilator.

2. **§2 — Generic `[IsStrictOrderedRing R]` Operator-Selection LP Feasibility, Weak Duality, & Closed-Form `H₃(q)` Strong Duality (`qou-etfq`, `qou-ihbz`):**
   - Lifts the standard-form operator-selection LP (`opSelAR`, `opSelRhsR`, `opSelCostR`, `chanR`)
     from `ℝ` to arbitrary `[CommRing R]` / `[IsStrictOrderedRing R]`, proving feasibility stability
     (`stable_of_feasible_orderedRing`), channel sum (`count_of_feasible_orderedRing`), weak duality
     (`opSel_weak_duality_orderedRing`), and zero-duality-gap primal-dual optimality
     (`opSel_zero_gap_optimality_orderedRing`).
   - Constructs the **exact closed-form primal-dual optimal pair** (`h3OptPrimal`, `h3OptDual`) of
     the 6-channel `H₃(q)` operator-selection LP (`gramMatrix z h`) for all `0 ≤ z ≤ 1`, `0 ≤ h`
     (satisfied at `q_0^(p)` under Convention D, where `z_D ≈ 0.61269` and `h ≈ 0.20916`), proving
     primal feasibility, dual feasibility (`y* = 0`, `y₀* = z^2`), and exact zero duality gap
     `dualityGap = 0` over `[IsStrictOrderedRing R]` without Farkas / `ℝ`.

3. **§3 — Convention-D `H₃(q)` Gram Radical Singularity & Strict Positivity of `G_D · x(σ₀ σ₁⁻¹)` (`qou-etfq`):**
   - Proves over arbitrary `[CommRing R]` that under Convention D (`(q^2 + 1) z = q^3`, `q h = q^2 - 1`),
     the cleared antisymmetriser `h3AntisymmetriserCleared q = ![q^3, -q^2, -q^2, q, q, -1]` lies in
     the exact radical of `QOU.Machinery.H3.gramMatrix z h` and `q^3 * (q^2 + 1)^2 * det(G) = 0`.
   - Proves the exact closed-form evaluation of `q^2 * (q^2 + 1)^2 * (G_D · x(σ₀ σ₁⁻¹))`
     (`![q^4, q(q^4 + 1), q^5(q^2 + 1), q^8, q^2(q^2 + 1)(q^4 + 1), q^5(q^4 + 1)]`) and proves over
     `[IsStrictOrderedRing R]` that for every `q ≥ 1`, **all six components are strictly positive**.

-- Ref: [bertsimas1997] D. Bertsimas, J. N. Tsitsiklis, Introduction to Linear Optimization (1997).
-- Ref: [wenzl1990] H. Wenzl, Commun. Math. Phys. 133 (1990), 383–432.
-/

set_option autoImplicit false

open scoped BigOperators

namespace QOU.Confinement.AtomicAndHadronicLpStabilityCommRing

open QOU.Optimization
open QOU.Machinery.H3

/-! ## §1. Constructive `H₂(q)` Bare Annihilator & `𝓑₃`-Dressed LP Stabilisation (`qou-k6ub`, `qou-aei3`) -/

/-- Cleared Convention-D Markov trace `(q^2 + 1) τ_D(α · 1 + β · σ₀) = (q^2 + 1) α + q^3 β` on `H₂(q)`. -/
def h2ClearedMarkovTrace {R : Type*} [CommRing R] (q : R) (X : R × R) : R :=
  (q ^ 2 + 1) * X.1 + q ^ 3 * X.2

/-- Cleared Convention-D bare-hydrogen pairing `q (q^2 + 1) τ_D(σ₀⁻¹ (α · 1 + β · σ₀)) = α + q (q^2 + 1) β`. -/
def h2ClearedBareVolume {R : Type*} [CommRing R] (q : R) (X : R × R) : R :=
  X.1 + q * (q ^ 2 + 1) * X.2

/-- Exact `[CommRing R]` derivation of `h2ClearedBareVolume` from `σ₀⁻¹ (α · 1 + β · σ₀) = (β - h α) · 1 + α · σ₀`
under Convention D (`(q^2 + 1) * z = q^3`, `q * h = q^2 - 1`). -/
theorem h2_bare_pairing_from_conventionD {R : Type*} [CommRing R]
    (q z h : R) (hz : (q ^ 2 + 1) * z = q ^ 3) (hh : q * h = q ^ 2 - 1) (X : R × R) :
    q * (q ^ 2 + 1) * ((X.2 - h * X.1) + z * X.1) = h2ClearedBareVolume q X := by
  unfold h2ClearedBareVolume
  linear_combination q * X.1 * hz - (q ^ 2 + 1) * X.1 * hh

/-- Determinant `(q^2 + 1) * (q (q^2 + 1)) - q^3` of the `2 × 2` `(τ_D, V_bare)` system on `H₂(q)`. -/
def h2BarePairingDet {R : Type*} [CommRing R] (q : R) : R :=
  (q ^ 2 + 1) * (q * (q ^ 2 + 1)) - q ^ 3

theorem h2BarePairingDet_eq {R : Type*} [CommRing R] (q : R) :
    h2BarePairingDet q = q * (q ^ 4 + q ^ 2 + 1) := by
  unfold h2BarePairingDet
  ring

/-- Denominator-free bare annihilator `X* = (q (q^2 + 1)^2, -(q^2 + 1))` in `H₂(q)` over `[CommRing R]`. -/
def h2ClearedBareAnnihilator {R : Type*} [CommRing R] (q : R) : R × R :=
  (q * (q ^ 2 + 1) ^ 2, -(q ^ 2 + 1))

theorem h2ClearedBareAnnihilator_spec {R : Type*} [CommRing R] (q : R) :
    h2ClearedBareVolume q (h2ClearedBareAnnihilator q) = 0 ∧
      h2ClearedMarkovTrace q (h2ClearedBareAnnihilator q) =
        q * (q ^ 4 + q ^ 2 + 1) * (q ^ 2 + 1) := by
  unfold h2ClearedBareVolume h2ClearedMarkovTrace h2ClearedBareAnnihilator
  constructor <;> ring

/-- Unit-normalised bare annihilator `X*` over `[CommRing R]` when `u : Rˣ` witnesses `u = q (q^4 + q^2 + 1)`. -/
def h2UnitBareAnnihilator {R : Type*} [CommRing R] (q : R) (u : Rˣ) : R × R :=
  (q * (q ^ 2 + 1) ^ 2 * ((u⁻¹ : Rˣ) : R), -(q ^ 2 + 1) * ((u⁻¹ : Rˣ) : R))

/-- **Constructive `[CommRing R]` bare annihilator with unit Markov normalisation (`qou-k6ub`).** -/
theorem h2UnitBareAnnihilator_spec {R : Type*} [CommRing R]
    (q : R) (u : Rˣ) (hu : (u : R) = q * (q ^ 4 + q ^ 2 + 1)) :
    h2ClearedMarkovTrace q (h2UnitBareAnnihilator q u) = q ^ 2 + 1 ∧
      h2ClearedBareVolume q (h2UnitBareAnnihilator q u) = 0 := by
  constructor
  · unfold h2ClearedMarkovTrace h2UnitBareAnnihilator
    dsimp only
    calc (q ^ 2 + 1) * (q * (q ^ 2 + 1) ^ 2 * ↑u⁻¹) + q ^ 3 * (-(q ^ 2 + 1) * ↑u⁻¹)
        = (q * (q ^ 4 + q ^ 2 + 1)) * ↑u⁻¹ * (q ^ 2 + 1) := by ring
      _ = (u : R) * ↑u⁻¹ * (q ^ 2 + 1) := by rw [← hu]
      _ = q ^ 2 + 1 := by rw [Units.mul_inv, one_mul]
  · unfold h2ClearedBareVolume h2UnitBareAnnihilator
    dsimp only
    ring

/-- **Pin-independent `[IsStrictOrderedRing R]` ratio separation (`qou-k6ub`, zero `Real.*`).**
For every `q ∈ R` satisfying `11 ≤ 10 * q` (cleared form of `1.1 ≤ q`), `5000 < 2685 * q ^ 10`
(cleared form of `q⁻¹⁰ < 0.537`). -/
theorem cleared_bare_ne_dressed_ratio {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q : R) (hq : 11 ≤ 10 * q) :
    (5000 : R) < 2685 * q ^ 10 ∧ (5000 : R) ≠ 2685 * q ^ 10 := by
  have hpow : (11 : R) ^ 10 ≤ (10 * q) ^ 10 :=
    pow_le_pow_left₀ (by norm_num : (0 : R) ≤ 11) hq 10
  have hmul : 2685 * (11 : R) ^ 10 ≤ (10 : R) ^ 10 * (2685 * q ^ 10) := by
    have h := mul_le_mul_of_nonneg_left hpow (by norm_num : (0 : R) ≤ 2685)
    calc 2685 * (11 : R) ^ 10 ≤ 2685 * (10 * q) ^ 10 := h
      _ = (10 : R) ^ 10 * (2685 * q ^ 10) := by ring
  have hnum : (10 : R) ^ 10 * 5000 < 2685 * (11 : R) ^ 10 := by norm_num
  have hlt10 : (10 : R) ^ 10 * 5000 < (10 : R) ^ 10 * (2685 * q ^ 10) := lt_of_lt_of_le hnum hmul
  have hlt : (5000 : R) < 2685 * q ^ 10 := by
    by_contra hge
    push_neg at hge
    have hcontra := mul_le_mul_of_nonneg_left hge (by norm_num : (0 : R) ≤ 10 ^ 10)
    linarith
  exact ⟨hlt, ne_of_lt hlt⟩

/-- Two-channel `H₂(q)` Wedderburn LP-feasible Markov normalisation predicate `(x_s, x_a) ≥ 0`
with weighted trace `w_s * x_s + w_a * x_a = normTarget`. -/
def h2WedderburnNormalised {R : Type*} [CommRing R] [LinearOrder R]
    (w_s w_a normTarget : R) (X : R × R) : Prop :=
  0 ≤ X.1 ∧ 0 ≤ X.2 ∧ w_s * X.1 + w_a * X.2 = normTarget

/-- Cleared bare `σ₀⁻¹` Wedderburn pairing (`+q⁻¹` on `e_s`, `-q` on `e_a`, cleared by `q`):
`w_s * x_s - q^2 * w_a * x_a`. -/
def h2WedderburnBareVolume {R : Type*} [CommRing R] (q w_s w_a : R) (X : R × R) : R :=
  w_s * X.1 - q ^ 2 * w_a * X.2

/-- Cleared `𝓑₃`-dressed Wedderburn pairing with positive channel ratio `q⁻¹⁰` (cleared by `q¹⁰`):
`w_s * x_s + q^10 * w_a * x_a`. -/
def h2WedderburnDressedVolume {R : Type*} [CommRing R] (q w_s w_a : R) (X : R × R) : R :=
  w_s * X.1 + q ^ 10 * w_a * X.2

/-- **Constructive `[IsStrictOrderedRing R]` discharge of both halves of `prop:atomic-lp-stability`
on genuine `H₂(q)` Wedderburn candidates (`qou-k6ub`).**
For any `1 ≤ q` and positive channel weights `0 < w_s`, `0 < w_a`:
1. `(q^2 * w_a, w_s)` is LP-feasible, Markov-normalised, and annihilates `h2WedderburnBareVolume`;
2. **No** LP-feasible Markov-normalised candidate annihilates `h2WedderburnDressedVolume`. -/
theorem h2_wedderburn_bare_unstable_and_dressed_stable
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q w_s w_a : R) (hq : 1 ≤ q) (hws : 0 < w_s) (hwa : 0 < w_a) :
    (∃ X : R × R,
      h2WedderburnNormalised w_s w_a (w_s * w_a * (q ^ 2 + 1)) X ∧
        h2WedderburnBareVolume q w_s w_a X = 0) ∧
    (¬ ∃ X : R × R,
      h2WedderburnNormalised w_s w_a (w_s * w_a * (q ^ 2 + 1)) X ∧
        h2WedderburnDressedVolume q w_s w_a X = 0) := by
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  constructor
  · refine ⟨(q ^ 2 * w_a, w_s), ⟨?_, le_of_lt hws, ?_⟩, ?_⟩
    · exact mul_nonneg (pow_nonneg (le_of_lt hq0) 2) (le_of_lt hwa)
    · ring
    · unfold h2WedderburnBareVolume
      ring
  · rintro ⟨X, ⟨hx1, hx2, hnorm⟩, hdressed⟩
    unfold h2WedderburnDressedVolume at hdressed
    have hq10 : 1 ≤ q ^ 10 := one_le_pow₀ hq
    have hterm1 : 0 ≤ w_s * X.1 := mul_nonneg (le_of_lt hws) hx1
    have hwa_x2 : 0 ≤ w_a * X.2 := mul_nonneg (le_of_lt hwa) hx2
    have hle_q10 : w_a * X.2 ≤ q ^ 10 * (w_a * X.2) := by
      have h := mul_le_mul_of_nonneg_right hq10 hwa_x2
      simpa only [one_mul] using h
    have hsum_le : w_s * X.1 + w_a * X.2 ≤ w_s * X.1 + q ^ 10 * w_a * X.2 := by
      linarith
    have htarget_pos : 0 < w_s * w_a * (q ^ 2 + 1) := by
      have hq2 : 0 < q ^ 2 + 1 := by positivity
      exact mul_pos (mul_pos hws hwa) hq2
    linarith

/-! ## §2. Generic `[IsStrictOrderedRing R]` Operator-Selection LP & Closed-Form `H₃(q)` Strong Duality (`qou-etfq`, `qou-ihbz`) -/

/-- Standard-form constraint matrix of the `k`-channel operator-selection LP over `[CommRing R]`. -/
def opSelAR {R : Type*} [CommRing R] (k : ℕ) (G : Fin k → Fin k → R) :
    Fin (k + 1) → Fin (k + k) → R :=
  Fin.lastCases
    (fun col => Fin.addCases (fun _ => (1 : R)) (fun _ => 0) col)
    (fun i col => Fin.addCases (fun j => G i j) (fun i' => if i' = i then -1 else 0) col)

/-- Right-hand side `0` on the `G x - s = 0` rows and `(n : R)` on the count row. -/
def opSelRhsR {R : Type*} [CommRing R] (k n : ℕ) : Fin (k + 1) → R :=
  Fin.lastCases (n : R) (fun _ => 0)

/-- Cost vector `t` on channel variables and `0` on slack variables. -/
def opSelCostR {R : Type*} [CommRing R] (k : ℕ) (t : Fin k → R) : Fin (k + k) → R :=
  Fin.addCases t (fun _ => 0)

/-- Channel coordinates `x_j = z (castAdd k j)` of a standard-form point `z`. -/
def chanR {R : Type*} {k : ℕ} (z : Fin (k + k) → R) (j : Fin k) : R :=
  z (Fin.castAdd k j)

theorem stable_of_feasible_orderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k n : ℕ} {G : Fin k → Fin k → R} {z : Fin (k + k) → R}
    (hz : PrimalFeasible (opSelAR k G) (opSelRhsR k n) z) (i : Fin k) :
    0 ≤ ∑ j, G i j * chanR z j := by
  have h := hz.eq (Fin.castSucc i)
  simp only [opSelAR, opSelRhsR, Fin.lastCases_castSucc, Fin.sum_univ_add,
    Fin.addCases_left, Fin.addCases_right] at h
  have hs : ∑ i' : Fin k, (if i' = i then (-1 : R) else 0) * z (Fin.natAdd k i')
      = -z (Fin.natAdd k i) := by
    simp [ite_mul, Finset.sum_ite_eq']
  rw [hs] at h
  have hnn := hz.nonneg (Fin.natAdd k i)
  simp only [chanR]
  linarith

theorem count_of_feasible_orderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k n : ℕ} {G : Fin k → Fin k → R} {z : Fin (k + k) → R}
    (hz : PrimalFeasible (opSelAR k G) (opSelRhsR k n) z) :
    ∑ j, chanR z j = (n : R) := by
  have h := hz.eq (Fin.last k)
  simp only [opSelAR, opSelRhsR, Fin.lastCases_last, Fin.sum_univ_add,
    Fin.addCases_left, Fin.addCases_right, one_mul, zero_mul,
    Finset.sum_const_zero, add_zero] at h
  simpa [chanR] using h

theorem primalObj_opSelCostR {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k : ℕ} (t : Fin k → R) (z : Fin (k + k) → R) :
    primalObj (opSelCostR k t) z = ∑ j, t j * chanR z j := by
  unfold primalObj opSelCostR chanR
  rw [Fin.sum_univ_add]
  simp only [Fin.addCases_left, Fin.addCases_right, zero_mul, Finset.sum_const_zero, add_zero]

theorem dualObj_opSelRhsR {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (k n : ℕ) (l : Fin (k + 1) → R) :
    dualObj (opSelRhsR k n) l = (n : R) * l (Fin.last k) := by
  simp [dualObj, opSelRhsR, Fin.sum_univ_castSucc]

/-- **Generic `[IsStrictOrderedRing R]` weak duality for the operator-selection LP (`qou-etfq`).** -/
theorem opSel_weak_duality_orderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k n : ℕ} {G : Fin k → Fin k → R} {t : Fin k → R}
    {z : Fin (k + k) → R} {l : Fin (k + 1) → R}
    (hp : PrimalFeasible (opSelAR k G) (opSelRhsR k n) z)
    (hd : DualFeasible (opSelAR k G) (opSelCostR k t) l) :
    (n : R) * l (Fin.last k) ≤ ∑ j, t j * chanR z j := by
  have hwd := lp_weak_duality hp hd
  rwa [← dualObj, dualObj_opSelRhsR, ← primalObj, primalObj_opSelCostR] at hwd

/-- **Certificate-driven `[IsStrictOrderedRing R]` strong duality & mutual optimality (`qou-etfq`).**
Whenever `(z, l)` is primal-dual feasible with zero `dualityGap`, `G x ≥ 0`, `∑ x_j = n`,
`∑ t_j x_j = n * y₀*`, `z` minimizes `∑ t_j x_j` over all primal-feasible competitors, and `l`
maximizes `n * y₀` over all dual-feasible competitors. -/
theorem opSel_zero_gap_optimality_orderedRing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {k n : ℕ} {G : Fin k → Fin k → R} {t : Fin k → R}
    {z : Fin (k + k) → R} {l : Fin (k + 1) → R}
    (hp : PrimalFeasible (opSelAR k G) (opSelRhsR k n) z)
    (hd : DualFeasible (opSelAR k G) (opSelCostR k t) l)
    (hgap : dualityGap (opSelCostR k t) z (opSelRhsR k n) l = 0) :
    (∀ i, 0 ≤ ∑ j, G i j * chanR z j) ∧
      (∑ j, chanR z j = (n : R)) ∧
      (∑ j, t j * chanR z j = (n : R) * l (Fin.last k)) ∧
      (∀ z', PrimalFeasible (opSelAR k G) (opSelRhsR k n) z' →
        ∑ j, t j * chanR z j ≤ ∑ j, t j * chanR z' j) ∧
      (∀ l', DualFeasible (opSelAR k G) (opSelCostR k t) l' →
        (n : R) * l' (Fin.last k) ≤ (n : R) * l (Fin.last k)) := by
  have heq : ∑ j, t j * chanR z j = (n : R) * l (Fin.last k) := by
    unfold dualityGap at hgap
    rw [primalObj_opSelCostR, dualObj_opSelRhsR] at hgap
    exact sub_eq_zero.mp hgap
  refine ⟨stable_of_feasible_orderedRing hp, count_of_feasible_orderedRing hp, heq, ?_, ?_⟩
  · intro z' hp'
    rw [heq]
    exact opSel_weak_duality_orderedRing hp' hd
  · intro l' hd'
    rw [← heq]
    exact opSel_weak_duality_orderedRing hp hd'

/-- Markov-trace cost vector `t_j = tr_M(b_j) = (gramMatrix z h)_{0, j}` on the 6-channel `H₃(q)` NF basis. -/
def h3TraceCost {R : Type*} [CommRing R] (z h : R) : Fin 6 → R :=
  fun j => gramMatrix z h 0 j

/-- Closed-form primal-optimal vector concentrated on channel `3` (`L_+ = σ₀ σ₁`) with exact slack `n • G_{•, 3}`. -/
def h3OptPrimal {R : Type*} [CommRing R] (n : ℕ) (z h : R) : Fin (6 + 6) → R :=
  Fin.addCases
    (fun j => if j = 3 then (n : R) else 0)
    (fun i => (n : R) * gramMatrix z h i 3)

/-- Closed-form dual-optimal vector (`y* = 0` on `G x ≥ 0` rows, `y₀* = z^2` on the count row). -/
def h3OptDual {R : Type*} [CommRing R] (z : R) : Fin (6 + 1) → R :=
  Fin.lastCases (z ^ 2) (fun _ => 0)

/-- **Exact closed-form strong duality on the 6-channel `H₃(q)` operator-selection LP (`qou-etfq`).**
For any `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` and `z, h : R` with `0 ≤ z`,
`z ≤ 1`, `0 ≤ h`, `(h3OptPrimal n z h, h3OptDual z)` is primal-dual feasible with `dualityGap = 0`
(`primalObj = dualObj = n * z^2`). -/
theorem h3_opSel_closed_form_strong_duality
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (n : ℕ) (z h : R) (hz0 : 0 ≤ z) (hz1 : z ≤ 1) (hh0 : 0 ≤ h) :
    PrimalFeasible (opSelAR 6 (gramMatrix z h)) (opSelRhsR 6 n) (h3OptPrimal n z h) ∧
      DualFeasible (opSelAR 6 (gramMatrix z h)) (opSelCostR 6 (h3TraceCost z h)) (h3OptDual z) ∧
      dualityGap (opSelCostR 6 (h3TraceCost z h)) (h3OptPrimal n z h)
        (opSelRhsR 6 n) (h3OptDual z) = 0 := by
  have hn0 : (0 : R) ≤ (n : R) := Nat.cast_nonneg n
  have hpf : PrimalFeasible (opSelAR 6 (gramMatrix z h)) (opSelRhsR 6 n) (h3OptPrimal n z h) := by
    refine ⟨?_, ?_⟩
    · intro row
      refine Fin.lastCases ?_ ?_ row
      · simp only [opSelAR, opSelRhsR, h3OptPrimal, Fin.lastCases_last, Fin.sum_univ_add,
          Fin.addCases_left, Fin.addCases_right, one_mul, zero_mul, Finset.sum_const_zero,
          add_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
      · intro i
        simp only [opSelAR, opSelRhsR, h3OptPrimal, Fin.lastCases_castSucc, Fin.sum_univ_add,
          Fin.addCases_left, Fin.addCases_right]
        have hsum1 : (∑ x : Fin 6, gramMatrix z h i x * (if x = 3 then (n : R) else 0)) =
            gramMatrix z h i 3 * (n : R) := by
          simp [mul_ite, Finset.sum_ite_eq']
        have hsum2 : (∑ x : Fin 6, (if x = i then (-1 : R) else 0) * ((n : R) * gramMatrix z h x 3)) =
            -((n : R) * gramMatrix z h i 3) := by
          simp [ite_mul, Finset.sum_ite_eq']
        rw [hsum1, hsum2]
        ring
    · intro col
      refine Fin.addCases ?_ ?_ col
      · intro j
        simp only [h3OptPrimal, Fin.addCases_left]
        by_cases hj : j = 3 <;> simp [hj, hn0]
      · intro i
        simp only [h3OptPrimal, Fin.addCases_right]
        refine mul_nonneg hn0 ?_
        have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by decide +revert +revert
        rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;>
          simp [gramMatrix] <;>
          positivity
  have hdf : DualFeasible (opSelAR 6 (gramMatrix z h)) (opSelCostR 6 (h3TraceCost z h))
      (h3OptDual z) := by
    refine ⟨fun col => ?_⟩
    refine Fin.addCases ?_ ?_ col
    · intro j
      rw [Fin.sum_univ_castSucc]
      simp only [h3OptDual, opSelAR, opSelCostR, h3TraceCost, Fin.lastCases_castSucc,
        Fin.lastCases_last, Fin.addCases_left, zero_mul, Finset.sum_const_zero, zero_add, mul_one]
      have hz2_le_z : z ^ 2 ≤ z := by nlinarith
      have hj : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 ∨ j = 4 ∨ j = 5 := by decide +revert
      rcases hj with rfl | rfl | rfl | rfl | rfl | rfl <;> simp [gramMatrix]
      · rw [abs_of_nonneg hz0]
        exact hz1
      · exact hz2_le_z
      · exact hz2_le_z
      · have hhz2 : 0 ≤ h * z ^ 2 := by positivity
        linarith
    · intro i
      rw [Fin.sum_univ_castSucc]
      simp only [h3OptDual, opSelAR, opSelCostR, Fin.lastCases_castSucc, Fin.lastCases_last,
        Fin.addCases_right, zero_mul, mul_zero, Finset.sum_const_zero, add_zero]
      exact le_rfl
  refine ⟨hpf, hdf, ?_⟩
  unfold dualityGap
  rw [primalObj_opSelCostR, dualObj_opSelRhsR]
  simp only [h3OptDual, Fin.lastCases_last, chanR, h3OptPrimal, Fin.addCases_left,
    mul_ite, mul_zero, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
  have ht3 : h3TraceCost z h 3 = z ^ 2 := by simp [h3TraceCost, gramMatrix]
  rw [ht3, mul_comm]
  exact sub_self _

/-! ## §3. Convention-D `H₃(q)` Gram Radical Singularity & Strict Positivity of `G_D · x(σ₀ σ₁⁻¹)` (`qou-etfq`) -/

/-- Cleared 3-row antisymmetriser `![q^3, -q^2, -q^2, q, q, -1]` in the NF basis `[γ, σ₀, σ₁, L₊, L₋, e⁻]`. -/
def h3AntisymmetriserCleared {R : Type*} [CommRing R] (q : R) : Fin 6 → R :=
  ![q ^ 3, -q ^ 2, -q ^ 2, q, q, -1]

/-- Sub-braid `σ₀ σ₁⁻¹ = L₊ - h σ₀` coordinate vector `![0, -h, 0, 1, 0, 0]` in `[γ, σ₀, σ₁, L₊, L₋, e⁻]`. -/
def subBraidSigma0Sigma1Inv {R : Type*} [CommRing R] (h : R) : Fin 6 → R :=
  ![0, -h, 0, 1, 0, 0]

/-- Exact cleared profile `q^2 * (q^2 + 1)^2 * (G_D · x(σ₀ σ₁⁻¹))` under Convention D. -/
def h3SubBraidClearedProfile {R : Type*} [CommRing R] (q : R) : Fin 6 → R :=
  ![q ^ 4,
    q * (q ^ 4 + 1),
    q ^ 5 * (q ^ 2 + 1),
    q ^ 8,
    q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + 1),
    q ^ 5 * (q ^ 4 + 1)]

private lemma cleared_convD_powers {R : Type*} [CommRing R]
    {q z h : R} (hz : (q ^ 2 + 1) * z = q ^ 3) (hh : q * h = q ^ 2 - 1) :
    (q ^ 2 + 1) ^ 2 * z ^ 2 = q ^ 6 ∧
      q ^ 2 * h ^ 2 = (q ^ 2 - 1) ^ 2 ∧
      q ^ 3 * h ^ 3 = (q ^ 2 - 1) ^ 3 ∧
      q ^ 4 * h ^ 4 = (q ^ 2 - 1) ^ 4 := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination ((q ^ 2 + 1) * z + q ^ 3) * hz
  · linear_combination (q * h + (q ^ 2 - 1)) * hh
  · linear_combination (q ^ 2 * h ^ 2 + q * h * (q ^ 2 - 1) + (q ^ 2 - 1) ^ 2) * hh
  · linear_combination
      (q ^ 3 * h ^ 3 + q ^ 2 * h ^ 2 * (q ^ 2 - 1) + q * h * (q ^ 2 - 1) ^ 2 +
        (q ^ 2 - 1) ^ 3) * hh

/-- **Exact `[CommRing R]` Convention-D radical & determinant singularity of `H₃(q)` (`qou-etfq`).**
Whenever `(q^2 + 1) * z = q^3` and `q * h = q^2 - 1`:
1. `q^4 * (q^2 + 1)^2 * (G · v_rad)_i = 0` for every row `i : Fin 6` (while `v_rad 5 = -1`);
2. `q^3 * (q^2 + 1)^2 * det(G) = 0`. -/
theorem h3_conventionD_gram_kills_antisymmetriser {R : Type*} [CommRing R]
    (q z h : R) (hz : (q ^ 2 + 1) * z = q ^ 3) (hh : q * h = q ^ 2 - 1) :
    (∀ i : Fin 6,
      q ^ 4 * (q ^ 2 + 1) ^ 2 *
        (∑ j : Fin 6, gramMatrix z h i j * h3AntisymmetriserCleared q j) = 0) ∧
      q ^ 3 * (q ^ 2 + 1) ^ 2 * (gramMatrix z h).det = 0 := by
  rcases cleared_convD_powers hz hh with ⟨hz2, hh2, hh3, hh4⟩
  have m01 : q ^ 4 * (q ^ 2 + 1) ^ 2 * z = q ^ 7 * (q ^ 2 + 1) := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * z = q ^ 4 * (q ^ 2 + 1) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 7 * (q ^ 2 + 1) := by rw [hz]; ring
  have m02 : q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2 = q ^ 10 := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2 = q ^ 4 * ((q ^ 2 + 1) ^ 2 * z ^ 2) := by ring
      _ = q ^ 10 := by rw [hz2]; ring
  have m11 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z) = q ^ 6 * (q ^ 2 - 1) * (q ^ 2 + 1) := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z)
        = q ^ 3 * (q ^ 2 + 1) * (q * h) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 6 * (q ^ 2 - 1) * (q ^ 2 + 1) := by rw [hh, hz]; ring
  have m12 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2) = q ^ 9 * (q ^ 2 - 1) := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)
        = q ^ 3 * (q * h) * ((q ^ 2 + 1) ^ 2 * z ^ 2) := by ring
      _ = q ^ 9 * (q ^ 2 - 1) := by rw [hh, hz2]; ring
  have m21 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z) = q ^ 5 * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z)
        = q ^ 2 * (q ^ 2 + 1) * (q ^ 2 * h ^ 2) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 5 * (q ^ 2 - 1) ^ 2 * (q ^ 2 + 1) := by rw [hh2, hz]; ring
  have m22 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2) = q ^ 8 * (q ^ 2 - 1) ^ 2 := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2)
        = q ^ 2 * (q ^ 2 * h ^ 2) * ((q ^ 2 + 1) ^ 2 * z ^ 2) := by ring
      _ = q ^ 8 * (q ^ 2 - 1) ^ 2 := by rw [hh2, hz2]; ring
  have m31 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z) = q ^ 4 * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z)
        = q * (q ^ 2 + 1) * (q ^ 3 * h ^ 3) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 4 * (q ^ 2 - 1) ^ 3 * (q ^ 2 + 1) := by rw [hh3, hz]; ring
  have m32 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z ^ 2) = q ^ 7 * (q ^ 2 - 1) ^ 3 := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z ^ 2)
        = q * (q ^ 3 * h ^ 3) * ((q ^ 2 + 1) ^ 2 * z ^ 2) := by ring
      _ = q ^ 7 * (q ^ 2 - 1) ^ 3 := by rw [hh3, hz2]; ring
  have m42 : q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 4 * z ^ 2) = q ^ 6 * (q ^ 2 - 1) ^ 4 := by
    calc q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 4 * z ^ 2)
        = (q ^ 4 * h ^ 4) * ((q ^ 2 + 1) ^ 2 * z ^ 2) := by ring
      _ = q ^ 6 * (q ^ 2 - 1) ^ 4 := by rw [hh4, hz2]; ring
  constructor
  · intro i
    fin_cases i <;>
      simp only [Fin.sum_univ_six, gramMatrix, h3AntisymmetriserCleared, Matrix.of_apply,
        Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val]
    · calc q ^ 4 * (q ^ 2 + 1) ^ 2 *
            (1 * q ^ 3 + z * -q ^ 2 + z * -q ^ 2 + z ^ 2 * q + z ^ 2 * q + (h * z ^ 2 + z) * -1)
          = q ^ 7 * (q ^ 2 + 1) ^ 2 - (2 * q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)) := by ring
        _ = 0 := by rw [m01, m02, m12]; ring
    · calc q ^ 4 * (q ^ 2 + 1) ^ 2 *
            (z * q ^ 3 + (h * z + 1) * -q ^ 2 + z ^ 2 * -q ^ 2 + (h * z ^ 2 + z) * q +
              (h * z ^ 2 + z) * q + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * -1)
          = -q ^ 6 * (q ^ 2 + 1) ^ 2 + (q ^ 3 + 2 * q) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z) -
              (q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2) -
              (q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z)) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2)) := by ring
        _ = 0 := by rw [m01, m02, m11, m12, m22]; ring
    · calc q ^ 4 * (q ^ 2 + 1) ^ 2 *
            (z * q ^ 3 + z ^ 2 * -q ^ 2 + (h * z + 1) * -q ^ 2 + (h * z ^ 2 + z) * q +
              (h * z ^ 2 + z) * q + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * -1)
          = -q ^ 6 * (q ^ 2 + 1) ^ 2 + (q ^ 3 + 2 * q) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z) -
              (q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2) -
              (q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z)) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2)) := by ring
        _ = 0 := by rw [m01, m02, m11, m12, m22]; ring
    · calc q ^ 4 * (q ^ 2 + 1) ^ 2 *
            (z ^ 2 * q ^ 3 + (h * z ^ 2 + z) * -q ^ 2 + (h * z ^ 2 + z) * -q ^ 2 +
              (h ^ 2 * z ^ 2 + h * z + z ^ 2) * q + (h ^ 2 * z ^ 2 + 2 * h * z + 1) * q +
              (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * -1)
          = q ^ 5 * (q ^ 2 + 1) ^ 2 - (2 * q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z) +
              (q ^ 3 + q) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2) +
              3 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z)) -
              (2 * q ^ 2 + 2) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z)) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z ^ 2)) := by ring
        _ = 0 := by rw [m01, m02, m11, m12, m21, m22, m32]; ring
    · calc q ^ 4 * (q ^ 2 + 1) ^ 2 *
            (z ^ 2 * q ^ 3 + (h * z ^ 2 + z) * -q ^ 2 + (h * z ^ 2 + z) * -q ^ 2 +
              (h ^ 2 * z ^ 2 + 2 * h * z + 1) * q + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * q +
              (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * -1)
          = q ^ 5 * (q ^ 2 + 1) ^ 2 - (2 * q ^ 2 + 1) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z) +
              (q ^ 3 + q) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2) +
              3 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z)) -
              (2 * q ^ 2 + 2) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z)) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z ^ 2)) := by ring
        _ = 0 := by rw [m01, m02, m11, m12, m21, m22, m32]; ring
    · calc q ^ 4 * (q ^ 2 + 1) ^ 2 *
            ((h * z ^ 2 + z) * q ^ 3 + (h ^ 2 * z ^ 2 + h * z + z ^ 2) * -q ^ 2 +
              (h ^ 2 * z ^ 2 + h * z + z ^ 2) * -q ^ 2 +
              (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * q +
              (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z) * q +
              (h ^ 4 * z ^ 2 + h ^ 3 * z + 3 * h ^ 2 * z ^ 2 + 3 * h * z + 1) * -1)
          = -q ^ 4 * (q ^ 2 + 1) ^ 2 + (q ^ 3 + 2 * q) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z) -
              2 * q ^ 2 * (q ^ 4 * (q ^ 2 + 1) ^ 2 * z ^ 2) -
              (2 * q ^ 2 + 3) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z)) +
              (q ^ 3 + 4 * q) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h * z ^ 2)) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z)) -
              (2 * q ^ 2 + 3) * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 2 * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z)) +
              2 * q * (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 3 * z ^ 2)) -
              (q ^ 4 * (q ^ 2 + 1) ^ 2 * (h ^ 4 * z ^ 2)) := by ring
        _ = 0 := by rw [m01, m02, m11, m12, m21, m22, m31, m32, m42]; ring
  · rw [gramMatrix_det]
    suffices hfac : q ^ 3 * (q ^ 2 + 1) ^ 2 * ((h ^ 2 + 4) * z ^ 2 - (h ^ 3 + 4 * h) * z - 1) = 0 by
      calc q ^ 3 * (q ^ 2 + 1) ^ 2 * (-(z ^ 2 - h * z - 1) ^ 5 *
              ((h ^ 2 + 4) * z ^ 2 - (h ^ 3 + 4 * h) * z - 1))
          = -(z ^ 2 - h * z - 1) ^ 5 *
              (q ^ 3 * (q ^ 2 + 1) ^ 2 * ((h ^ 2 + 4) * z ^ 2 - (h ^ 3 + 4 * h) * z - 1)) := by ring
        _ = 0 := by rw [hfac, mul_zero]
    calc q ^ 3 * (q ^ 2 + 1) ^ 2 * ((h ^ 2 + 4) * z ^ 2 - (h ^ 3 + 4 * h) * z - 1)
        = q * (q ^ 2 * h ^ 2) * ((q ^ 2 + 1) ^ 2 * z ^ 2) +
            4 * q ^ 3 * ((q ^ 2 + 1) ^ 2 * z ^ 2) -
            (q ^ 2 + 1) * (q ^ 3 * h ^ 3) * ((q ^ 2 + 1) * z) -
            4 * q ^ 2 * (q ^ 2 + 1) * (q * h) * ((q ^ 2 + 1) * z) -
            q ^ 3 * (q ^ 2 + 1) ^ 2 := by ring
      _ = 0 := by rw [hh2, hz2, hh3, hz, hh]; ring

/-- **Exact Convention-D closed form of `G_D · x(σ₀ σ₁⁻¹)` over `[CommRing R]` (`qou-etfq`).** -/
theorem h3_conventionD_subBraid_gram_eq {R : Type*} [CommRing R]
    (q z h : R) (hz : (q ^ 2 + 1) * z = q ^ 3) (hh : q * h = q ^ 2 - 1) (i : Fin 6) :
    q ^ 2 * (q ^ 2 + 1) ^ 2 *
      (∑ j : Fin 6, gramMatrix z h i j * subBraidSigma0Sigma1Inv h j) =
        h3SubBraidClearedProfile q i := by
  rcases cleared_convD_powers hz hh with ⟨hz2, hh2, _, _⟩
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by decide +revert
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [Fin.sum_univ_six, gramMatrix, subBraidSigma0Sigma1Inv, h3SubBraidClearedProfile]
  · calc q ^ 2 * (q ^ 2 + 1) ^ 2 * (-(z * h) + z ^ 2)
        = q ^ 2 * ((q ^ 2 + 1) ^ 2 * z ^ 2) - q * (q ^ 2 + 1) * (q * h) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 4 := by rw [hz2, hh, hz]; ring
  · calc q ^ 2 * (q ^ 2 + 1) ^ 2 * (-((h * z + 1) * h) + (h * z ^ 2 + z))
        = q * (q * h) * ((q ^ 2 + 1) ^ 2 * z ^ 2) + q ^ 2 * (q ^ 2 + 1) * ((q ^ 2 + 1) * z) -
            (q ^ 2 + 1) * (q ^ 2 * h ^ 2) * ((q ^ 2 + 1) * z) - q * (q ^ 2 + 1) ^ 2 * (q * h) := by ring
      _ = q * (q ^ 4 + 1) := by rw [hh, hz2, hz, hh2]; ring
  · calc q ^ 2 * (q ^ 2 + 1) ^ 2 * (-(z ^ 2 * h) + (h * z ^ 2 + z))
        = q ^ 2 * (q ^ 2 + 1) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 5 * (q ^ 2 + 1) := by rw [hz]; ring
  · calc q ^ 2 * (q ^ 2 + 1) ^ 2 * (-((h * z ^ 2 + z) * h) + (h ^ 2 * z ^ 2 + h * z + z ^ 2))
        = q ^ 2 * ((q ^ 2 + 1) ^ 2 * z ^ 2) := by ring
      _ = q ^ 8 := by rw [hz2]; ring
  · calc q ^ 2 * (q ^ 2 + 1) ^ 2 * (-((h * z ^ 2 + z) * h) + (h ^ 2 * z ^ 2 + 2 * h * z + 1))
        = q * (q ^ 2 + 1) * (q * h) * ((q ^ 2 + 1) * z) + q ^ 2 * (q ^ 2 + 1) ^ 2 := by ring
      _ = q ^ 2 * (q ^ 2 + 1) * (q ^ 4 + 1) := by rw [hh, hz]; ring
  · calc q ^ 2 * (q ^ 2 + 1) ^ 2 *
          (-((h ^ 2 * z ^ 2 + h * z + z ^ 2) * h) + (h ^ 3 * z ^ 2 + h ^ 2 * z + 2 * h * z ^ 2 + z))
        = q * (q * h) * ((q ^ 2 + 1) ^ 2 * z ^ 2) + q ^ 2 * (q ^ 2 + 1) * ((q ^ 2 + 1) * z) := by ring
      _ = q ^ 5 * (q ^ 4 + 1) := by rw [hh, hz2, hz]; ring

/-- **Unconditional `[IsStrictOrderedRing R]` positivity of `G_D · x(σ₀ σ₁⁻¹)` (`qou-etfq` 2026-08-22 note).**
For every `q ≥ 1` under Convention D, all six cleared entries of `G_D · x(σ₀ σ₁⁻¹)` are strictly positive. -/
theorem h3_conventionD_subBraid_gram_strictly_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q z h : R) (hq : 1 ≤ q) (hz : (q ^ 2 + 1) * z = q ^ 3) (hh : q * h = q ^ 2 - 1)
    (i : Fin 6) :
    0 < q ^ 2 * (q ^ 2 + 1) ^ 2 *
      (∑ j : Fin 6, gramMatrix z h i j * subBraidSigma0Sigma1Inv h j) := by
  rw [h3_conventionD_subBraid_gram_eq q z h hz hh i]
  have hq0 : 0 < q := lt_of_lt_of_le zero_lt_one hq
  have hi : i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3 ∨ i = 4 ∨ i = 5 := by decide +revert
  rcases hi with rfl | rfl | rfl | rfl | rfl | rfl <;>
    simp [h3SubBraidClearedProfile] <;>
    positivity

end QOU.Confinement.AtomicAndHadronicLpStabilityCommRing
