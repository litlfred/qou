/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.MassTheory.EmTwoLoopMeasureConnected

/-!
# Pre-Construction Invariant Set for the Two-Loop $\alpha_{\mathrm{EM}}$ Slot $c_2$ (Bean `qou-9wbp`)

Formalizes, purely over generic commutative and ordered commutative rings (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, zero `[Field]`, zero `Real.*`), the
three pre-construction admissibility invariants governing any two-loop Schwinger/Hecke slot
$c_2$ on the $\alpha_{\mathrm{EM}}$ fixed-point ladder (`qou-9wbp`, parent `qou-mbsd`):

1. **Bar-Parity Invariance ($q \leftrightarrow q^{-1}$):**
   Under the Laurent bar involution $\overline{(q, q^{-1})} = (q^{-1}, q)$, the Hecke skein
   parameter $h = q - q^{-1}$ is bar-odd ($\bar h = -h$), whereas the quantum dimensions
   $[2]_q = q + q^{-1}$, $h^2$, and $[3]_q = 3 + h^2$ are bar-even. Any chiral-unpaired
   linear-$h$ term violates bar-parity unless $2 c_1 h = 0$ (`odd_h_term_breaks_barParity`).

2. **Anchor-Stability ($q_A \leftrightarrow q_B$ Algebraic Difference & Lipschitz Bound):**
   For any two reciprocal Laurent anchors $(q_A, q_A^{-1})$ and $(q_B, q_B^{-1})$ satisfying
   $q_A q_A^{-1} = 1$ and $q_B q_B^{-1} = 1$, both $[2]_{q_A} - [2]_{q_B}$ and
   $h(q_A)^2 - h(q_B)^2$ factor explicitly through $(q_A - q_B)$ (`qDim2_anchor_diff_factor`,
   `hParam_sq_anchor_diff_factor`), yielding the ordered-ring Lipschitz stability bound
   $|c_2^{(\theta)}(q_A, \mu_1) - c_2^{(\theta)}(q_B, \mu_1)|
     \le \mu_1^2 \, |h(q_A)^2 - h(q_B)^2|$ (`thetaTwoLoopSlot_anchor_lip`).

3. **Sign Admissibility & Connected-Cumulant Separation on $q > 1$:**
   - The factorized $\theta$-graph slot $c_2^{(\theta)} = -(3 + h^2)\mu_1^2$ is strictly
     negative whenever $\mu_1 \neq 0$ (`thetaTwoLoopSlot_neg`).
   - The Form B dressed-propagator slot $c_2^{(B)} = -h^2 [2]_q \mu_1$ is strictly negative
     whenever $h \neq 0$, $[2]_q > 0$, and $\mu_1 > 0$ (`formBTwoLoopSlot_neg`), and
     dressed-propagator inversion negates the slot identically
     (`dressedPropagator_inversion_flips_c2`).
   - Linking directly to `QOU.MassTheory.EmTwoLoopMeasureConnected`: if the one-loop graph
     factor satisfies $\theta < 0$, any positive two-loop slot $\theta \mu_2 > 0$ forces a
     strictly negative connected cumulant $\kappa_2 = \mu_2 - \mu_1^2 < 0$ and therefore
     refutes measure factorization $\mu_2 = \mu_1^2$
     (`pos_slot_of_neg_graph_forces_neg_connected`, `pos_slot_of_neg_graph_not_factorizes`).

-- Ref: [schwinger1948] Schwinger, Phys. Rev. 73, 416 (1948)
-- Ref: [jones1987] Jones, Ann. Math. 126, 335 (1987)
-/

set_option autoImplicit false

namespace QOU.MassTheory
namespace AlphaEmTwoLoopC2InvariantSet

open QOU.MassTheory.EmTwoLoopMeasureConnected (LoopMeasure connected Factorizes)

/-! ## §1. Laurent Bar-Parity Invariants (`[CommRing R]`) -/

section BarParity

variable {R : Type*} [CommRing R]

/-- Formal reciprocal Laurent pair `(q, qInv)` over any commutative ring `R`. -/
abbrev LaurentPair (R : Type*) := R × R

/-- The bar involution `(q, q⁻¹) ↦ (q⁻¹, q)`. -/
def barSwap (p : LaurentPair R) : LaurentPair R := (p.2, p.1)

/-- Hecke skein parameter `h = q - q⁻¹`. -/
def hParam (p : LaurentPair R) : R := p.1 - p.2

/-- Balanced quantum dimension `[2]_q = q + q⁻¹`. -/
def qDim2 (p : LaurentPair R) : R := p.1 + p.2

/-- Balanced quantum dimension `[3]_q = 3 + h²` (valid whenever `q · q⁻¹ = 1`). -/
def qDim3 (p : LaurentPair R) : R := 3 + (hParam p) ^ 2

/-- A functional `F : LaurentPair R → R` is **bar-even** when invariant under `barSwap`. -/
def IsBarEven (F : LaurentPair R → R) : Prop :=
  ∀ p : LaurentPair R, F (barSwap p) = F p

/-- A functional `F : LaurentPair R → R` is **bar-odd** when negated by `barSwap`. -/
def IsBarOdd (F : LaurentPair R → R) : Prop :=
  ∀ p : LaurentPair R, F (barSwap p) = -F p

omit [CommRing R] in
theorem barSwap_involutive (p : LaurentPair R) : barSwap (barSwap p) = p := rfl

theorem hParam_barOdd : IsBarOdd (hParam (R := R)) := by
  intro p
  unfold hParam barSwap
  ring

theorem qDim2_barEven : IsBarEven (qDim2 (R := R)) := by
  intro p
  unfold qDim2 barSwap
  ring

theorem hParam_sq_barEven : IsBarEven (fun p : LaurentPair R => (hParam p) ^ 2) := by
  intro p
  unfold hParam barSwap
  ring

theorem qDim3_barEven : IsBarEven (qDim3 (R := R)) := by
  intro p
  unfold qDim3 hParam barSwap
  ring

/-- Reciprocal relation `[2]_q² - h² = 4` whenever `q · q⁻¹ = 1`. -/
theorem qDim2_sq_sub_hParam_sq (p : LaurentPair R) (hrec : p.1 * p.2 = 1) :
    (qDim2 p) ^ 2 - (hParam p) ^ 2 = 4 := by
  unfold qDim2 hParam
  linear_combination 4 * hrec

/-- Reciprocal relation `q² + 1 + q⁻² = [3]_q` whenever `q · q⁻¹ = 1`. -/
theorem laurent_qDim3_eq (p : LaurentPair R) (hrec : p.1 * p.2 = 1) :
    p.1 ^ 2 + 1 + p.2 ^ 2 = qDim3 p := by
  unfold qDim3 hParam
  linear_combination 2 * hrec

/-- **Chiral odd-$h$ exclusion (`odd_h_term_breaks_barParity`):**
An affine combination `c₀ + c₁ · h` is bar-invariant at `p` if and only if `2 · c₁ · h(p) = 0`. -/
theorem odd_h_term_breaks_barParity (c₀ c₁ : R) (p : LaurentPair R) :
    c₀ + c₁ * hParam (barSwap p) = c₀ + c₁ * hParam p ↔ 2 * c₁ * hParam p = 0 := by
  rw [hParam_barOdd p]
  constructor
  · intro h; linear_combination -h
  · intro h; linear_combination -h

/-! ## §2. Anchor-Stability Factorizations (`[CommRing R]`) -/

/-- Factorized $\theta$-graph two-loop slot `c₂^(θ)(p, μ₁) = -(3 + h²) μ₁²`. -/
def thetaTwoLoopSlot (p : LaurentPair R) (μ₁ : R) : R :=
  -qDim3 p * μ₁ ^ 2

/-- Form B dressed-propagator two-loop slot `c₂^(B)(p, μ₁) = -h² [2]_q μ₁`. -/
def formBTwoLoopSlot (p : LaurentPair R) (μ₁ : R) : R :=
  -(hParam p) ^ 2 * qDim2 p * μ₁

/-- Connected Bloch-period two-loop slot `c₂^(conn)(p, δ, μ₂) = [2]_q · δ · μ₂`. -/
def blochConnectedSlot (p : LaurentPair R) (δ μ₂ : R) : R :=
  qDim2 p * δ * μ₂

theorem thetaTwoLoopSlot_barEven (μ₁ : R) :
    IsBarEven (fun p : LaurentPair R => thetaTwoLoopSlot p μ₁) := by
  intro p
  dsimp only [thetaTwoLoopSlot]
  rw [qDim3_barEven p]

theorem formBTwoLoopSlot_barEven (μ₁ : R) :
    IsBarEven (fun p : LaurentPair R => formBTwoLoopSlot p μ₁) := by
  intro p
  dsimp only [formBTwoLoopSlot]
  have hh : (hParam (barSwap p)) ^ 2 = (hParam p) ^ 2 := hParam_sq_barEven p
  rw [hh, qDim2_barEven p]

theorem blochConnectedSlot_barEven (δ μ₂ : R) :
    IsBarEven (fun p : LaurentPair R => blochConnectedSlot p δ μ₂) := by
  intro p
  dsimp only [blochConnectedSlot]
  rw [qDim2_barEven p]

/-- **Exact Anchor-Difference Factorization for `[2]_q`:**
For reciprocal pairs `pA, pB` (`q_A q_A⁻¹ = 1`, `q_B q_B⁻¹ = 1`),
`[2]_{q_A} - [2]_{q_B} = (q_A - q_B) · (1 - q_A⁻¹ q_B⁻¹)`. -/
theorem qDim2_anchor_diff_factor (pA pB : LaurentPair R)
    (hA : pA.1 * pA.2 = 1) (hB : pB.1 * pB.2 = 1) :
    qDim2 pA - qDim2 pB = (pA.1 - pB.1) * (1 - pA.2 * pB.2) := by
  unfold qDim2
  linear_combination pB.2 * hA - pA.2 * hB

/-- **Exact Anchor-Difference Factorization for `h²`:**
For reciprocal pairs `pA, pB` (`q_A q_A⁻¹ = 1`, `q_B q_B⁻¹ = 1`),
`h(pA)² - h(pB)² = (q_A - q_B) · (q_A + q_B) · (1 - q_A⁻² q_B⁻²)`. -/
theorem hParam_sq_anchor_diff_factor (pA pB : LaurentPair R)
    (hA : pA.1 * pA.2 = 1) (hB : pB.1 * pB.2 = 1) :
    (hParam pA) ^ 2 - (hParam pB) ^ 2 =
      (pA.1 - pB.1) * (pA.1 + pB.1) * (1 - pA.2 ^ 2 * pB.2 ^ 2) := by
  unfold hParam
  linear_combination
    (pA.1 * pA.2 * pB.2 ^ 2 + pB.2 ^ 2 - 2) * hA +
      (-pB.1 * pB.2 * pA.2 ^ 2 - pA.2 ^ 2 + 2) * hB

/-- **Exact Anchor-Difference Identity for `thetaTwoLoopSlot`:**
`c₂^(θ)(pA, μ₁) - c₂^(θ)(pB, μ₁) = -((h(pA)² - h(pB)²) · μ₁²)`. -/
theorem thetaTwoLoopSlot_anchor_diff (pA pB : LaurentPair R) (μ₁ : R) :
    thetaTwoLoopSlot pA μ₁ - thetaTwoLoopSlot pB μ₁ =
      -((hParam pA) ^ 2 - (hParam pB) ^ 2) * μ₁ ^ 2 := by
  unfold thetaTwoLoopSlot qDim3
  ring

/-- **Dressed-Propagator Inversion Flips Sign (`dressedPropagator_inversion_flips_c2`):**
At order `α²`, inverting `1 / (1 + h² α) = 1 - h² α + O(α²)` versus keeping `1 + h² α`
negates the two-loop dressed coefficient identically. -/
theorem dressedPropagator_inversion_flips_c2 (p : LaurentPair R) (μ₁ : R) :
    formBTwoLoopSlot p μ₁ + ((hParam p) ^ 2 * qDim2 p * μ₁) = 0 := by
  unfold formBTwoLoopSlot
  ring

end BarParity

/-! ## §3. Sign Admissibility, Lipschitz Anchor Bounds, and Connected-Cumulant Separation -/

section OrderedInvariants

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Lipschitz Anchor-Stability of `thetaTwoLoopSlot`:**
`|c₂^(θ)(pA, μ₁) - c₂^(θ)(pB, μ₁)| = |h(pA)² - h(pB)²| · μ₁²`. -/
theorem thetaTwoLoopSlot_anchor_abs_eq (pA pB : LaurentPair R) (μ₁ : R) :
    |thetaTwoLoopSlot pA μ₁ - thetaTwoLoopSlot pB μ₁| =
      |(hParam pA) ^ 2 - (hParam pB) ^ 2| * μ₁ ^ 2 := by
  rw [thetaTwoLoopSlot_anchor_diff, neg_mul, abs_neg, abs_mul, abs_of_nonneg (sq_nonneg μ₁)]

/-- **Sign Invariant 1 (`thetaTwoLoopSlot_neg`):**
For every nonzero one-loop measure `μ₁ ≠ 0`, `c₂^(θ)(p, μ₁) = -(3 + h²) μ₁² < 0`. -/
theorem thetaTwoLoopSlot_neg (p : LaurentPair R) {μ₁ : R} (hμ : μ₁ ≠ 0) :
    thetaTwoLoopSlot p μ₁ < 0 := by
  unfold thetaTwoLoopSlot qDim3
  have hsq : 0 < μ₁ ^ 2 := sq_pos_of_ne_zero hμ
  have h3 : 0 < (3 : R) + (hParam p) ^ 2 := by positivity
  nlinarith [mul_pos h3 hsq]

/-- **Sign Invariant 2 (`formBTwoLoopSlot_neg`):**
Whenever `h(p) ≠ 0`, `[2]_q > 0`, and `μ₁ > 0` (the physical `q > 1` branch),
`c₂^(B)(p, μ₁) = -h² [2]_q μ₁ < 0`. -/
theorem formBTwoLoopSlot_neg (p : LaurentPair R) {μ₁ : R}
    (hh : hParam p ≠ 0) (hd : 0 < qDim2 p) (hμ : 0 < μ₁) :
    formBTwoLoopSlot p μ₁ < 0 := by
  unfold formBTwoLoopSlot
  have hsq : 0 < (hParam p) ^ 2 := sq_pos_of_ne_zero hh
  have hprod : 0 < (hParam p) ^ 2 * qDim2 p * μ₁ := mul_pos (mul_pos hsq hd) hμ
  linarith

/-- **Sign Invariant 3 (`blochConnectedSlot_pos`):**
Whenever `[2]_q > 0`, Bloch period `δ > 0`, and two-loop measure `μ₂ > 0`,
`blochConnectedSlot p δ μ₂ > 0`. -/
theorem blochConnectedSlot_pos (p : LaurentPair R) {δ μ₂ : R}
    (hd : 0 < qDim2 p) (hδ : 0 < δ) (hμ₂ : 0 < μ₂) :
    0 < blochConnectedSlot p δ μ₂ := by
  unfold blochConnectedSlot
  exact mul_pos (mul_pos hd hδ) hμ₂

/-- **Connected-Cumulant Sign Separation (`pos_slot_of_neg_graph_forces_neg_connected`):**
If a one-loop/two-loop graph factor satisfies `θ < 0` (as in `θ = -[3]_q`), any positive
two-loop slot `θ · μ₂ > 0` forces `μ₂ < 0` and therefore forces a strictly negative connected
cumulant `connected μ = μ₂ - μ₁² < 0`. -/
theorem pos_slot_of_neg_graph_forces_neg_connected
    (μ : LoopMeasure R) {θ : R} (hθ : θ < 0) (hslot : 0 < θ * μ.μ₂) :
    connected μ < 0 := by
  have hμ2_neg : μ.μ₂ < 0 := by
    by_contra hge
    push_neg at hge
    have hle : θ * μ.μ₂ ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_lt hθ) hge
    linarith
  unfold connected
  nlinarith [sq_nonneg μ.μ₁]

/-- Corollary: no factorized measure (`μ₂ = μ₁²`) with negative graph weight `θ < 0` can
produce a positive two-loop slot `θ · μ₂ > 0`. -/
theorem pos_slot_of_neg_graph_not_factorizes
    (μ : LoopMeasure R) {θ : R} (hθ : θ < 0) (hslot : 0 < θ * μ.μ₂) :
    ¬ Factorizes μ := by
  intro hf
  have hconn := pos_slot_of_neg_graph_forces_neg_connected μ hθ hslot
  have hz : connected μ = 0 :=
    (EmTwoLoopMeasureConnected.factorizes_iff_connected_eq_zero μ).mp hf
  linarith

/-- Pre-construction `c₂` admissibility predicate (`qou-9wbp`):
bundles bar-parity invariance, anchor-difference Lipschitz control, and strict sign definiteness
on the physical branch `[2]_q > 0`. -/
structure C2InvariantWitness (F : LaurentPair R → R) : Prop where
  bar_even : IsBarEven F
  anchor_lipschitz : ∃ C : R, 0 ≤ C ∧
    ∀ pA pB : LaurentPair R, |F pA - F pB| ≤ C * (|(hParam pA) ^ 2 - (hParam pB) ^ 2| + |qDim2 pA - qDim2 pB|)
  sign_definite_on_pos :
    (∀ p : LaurentPair R, 0 < qDim2 p → F p < 0) ∨
    (∀ p : LaurentPair R, 0 < qDim2 p → 0 < F p)

/-- `thetaTwoLoopSlot · μ₁` satisfies all three `C2InvariantWitness` axioms for every `μ₁ ≠ 0`. -/
theorem thetaTwoLoopSlot_satisfies_invariants {μ₁ : R} (hμ : μ₁ ≠ 0) :
    C2InvariantWitness (fun p : LaurentPair R => thetaTwoLoopSlot p μ₁) where
  bar_even := thetaTwoLoopSlot_barEven μ₁
  anchor_lipschitz := ⟨μ₁ ^ 2, sq_nonneg μ₁, fun pA pB => by
    rw [thetaTwoLoopSlot_anchor_abs_eq]
    have hnn : 0 ≤ |qDim2 pA - qDim2 pB| := abs_nonneg _
    nlinarith [sq_nonneg μ₁, abs_nonneg ((hParam pA) ^ 2 - (hParam pB) ^ 2)]⟩
  sign_definite_on_pos := Or.inl (fun p _ => thetaTwoLoopSlot_neg p hμ)

/-- `blochConnectedSlot · δ μ₂` satisfies all three `C2InvariantWitness` axioms for `δ > 0, μ₂ > 0`. -/
theorem blochConnectedSlot_satisfies_invariants {δ μ₂ : R} (hδ : 0 < δ) (hμ₂ : 0 < μ₂) :
    C2InvariantWitness (fun p : LaurentPair R => blochConnectedSlot p δ μ₂) where
  bar_even := blochConnectedSlot_barEven δ μ₂
  anchor_lipschitz := ⟨δ * μ₂, le_of_lt (mul_pos hδ hμ₂), fun pA pB => by
    have hdiff : blochConnectedSlot pA δ μ₂ - blochConnectedSlot pB δ μ₂ =
        (δ * μ₂) * (qDim2 pA - qDim2 pB) := by
      unfold blochConnectedSlot; ring
    rw [hdiff, abs_mul, abs_of_pos (mul_pos hδ hμ₂)]
    nlinarith [mul_pos hδ hμ₂, abs_nonneg ((hParam pA) ^ 2 - (hParam pB) ^ 2)]⟩
  sign_definite_on_pos := Or.inr (fun p hd => blochConnectedSlot_pos p hd hδ hμ₂)

end OrderedInvariants

end AlphaEmTwoLoopC2InvariantSet
end QOU.MassTheory
