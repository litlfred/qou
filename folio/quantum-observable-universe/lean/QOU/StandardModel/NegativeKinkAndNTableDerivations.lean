import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.BigOperators.Ring.Finset

set_option autoImplicit false

/-!
# Negative-Kink Partial Trace and Named-Choice Reductions (`qou-nt00`, Stage `T2`)

Constructive commutative-ring and strict-ordered-ring reductions for four Named-Choice and
Free-Factor items under Milestone `qou-nt00` (*N-table to zero*) and Epic `qou-4iop`:

1. **Section 1 — Owner-tapped `N32` Negative-Kink Lemma (`qou-051k`).**
   Over `[CommRing R]`, formalises the rank-2 planar Temperley–Lieb carrier `TL2Elem R` with
   right-strand partial trace `ptrRight δ (c₁ · 1 + cₑ · e) = c₁ δ + cₑ`:
   * **Kauffman bracket crossing** (`A · A⁻¹ = 1`, `δ_K = -(A² + A⁻²)`, `β = A · 1 + A⁻¹ · e`,
     `β⁻¹ = A⁻¹ · 1 + A · e`): `β · β⁻¹ = 1`, `ptrRight δ_K β = -A³ = θ`,
     `ptrRight δ_K β⁻¹ = -A⁻³ = θ⁻¹`, bar-swap parity, and `θ · θ⁻¹ = 1`
     (`ptr_positive_kink_mul_negative_kink_eq_one`).
   * **Convention-D Hecke crossing and general tower trace step** (`q · q⁻¹ = 1`,
     `d = q + q⁻¹`, `σ = q · 1 - e`, `σ⁻¹ = q⁻¹ · 1 - e`): over any tower inclusion
     `c : R →+* E` and additive trace `τ_next : E →+ R` satisfying the cleared Markov loop law
     `(q + q⁻¹) τ_next(x e_n) = τ_next(x)`, proves
     `(q + q⁻¹) τ_next(x σ_n) = q² τ_next(x)` and `(q + q⁻¹) τ_next(x σ_n⁻¹) = q⁻² τ_next(x)`
     (`hecke_negative_kink_eq_bar_positive_kink`), writhe-normalised single-kink mirror parity,
     and the strict `1 < q` two-strand Hopf mirror gap (`hopf_writhe_normalised_mirror_gap_pos`)
     explaining why multi-crossing chiral links still require the reversed-braiding `q ↔ q⁻¹`
     antiparticle readout.

2. **Section 2 — `N24` KMS Ground-State Passivity Sign Equivalence (`qou-u5ud`).**
   Over `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, given `N18` unknot vacuum
   normalisation (`M_λ(unknot) = 0`), positive slot weights `0 < w_k`, and monotone slot profile
   `f(x_k) ≤ f(1)` with at least one strict defect `f(x_{k₀}) < f(1)`, proves
   `n24_sign_iff_kms_ground_state_passivity`: the vacuum excitation energy
   `ΔE_λ(W) := -M_λ(W)` is strictly positive if and only if `0 < λ`, matching the strictly
   negative cleared bulk quantum pressure `2 q - (q² + 1) = -(q - 1)² < 0` for `q ≠ 1`.

3. **Section 3 — `N44` Few-Cell `K₄` Port Saturation vs Bulk `D₃` Markov Edge Share (`qou-4mo9`).**
   Proves `K₄` 6-edge / degree-3 baryon port saturation `3 · s = 3 → s = 1`, proves the exact
   cleared Convention-D ribbon trace inequalities `0 < z_D`, `1 < 4 z_D`, and `z_D < 1` for
   `0 < q`, `1 ≤ q`, `5 q ≤ 7` via explicit sum-of-squares polynomial certificates, and proves
   that every convex cell-multiplicity interpolant `(1 - α_A) · 1 + α_A · z_D` stays strictly
   antitone and bounded inside `[z_D, 1]`.

4. **Section 4 — Free Factor `F3` Algebraic Origin of Factor `4` in `4 h²`.**
   Over `[CommRing R]` with `q · q⁻¹ = 1`, `d = q + q⁻¹`, `h = q - q⁻¹`, proves `d² - h² = 4`
   and `(d · h)² = (q² - q⁻²)² = 4 h² + h⁴` (`two_hop_hecke_factor_four_leading`), identifying
   the factor `4` as `[2]₁² = 4` with zero free integer choices and quantifying the exact
   `4 (d · h)² = d² (4 h²)` higher-order dressing.
-/

namespace QOU.StandardModel.NegativeKinkAndNTableDerivations

private theorem pos_two {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (0 : R) < 2 := by
  rw [show (2 : R) = 1 + 1 by ring]
  exact add_pos zero_lt_one zero_lt_one

private theorem pos_three {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (0 : R) < 3 := by
  rw [show (3 : R) = 2 + 1 by ring]
  exact add_pos pos_two zero_lt_one

private theorem pos_twenty_seven {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (0 : R) < 27 := by
  rw [show (27 : R) = 3 * (3 * 3) by ring]
  exact mul_pos pos_three (mul_pos pos_three pos_three)

private theorem pos_one_twenty_five
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    (0 : R) < 125 := by
  have h5 : (0 : R) < 5 := by
    rw [show (5 : R) = 2 + 3 by ring]
    exact add_pos pos_two pos_three
  rw [show (125 : R) = 5 * (5 * 5) by ring]
  exact mul_pos h5 (mul_pos h5 h5)

/-! ## Section 1: `N32` (`qou-051k`) — Negative-Kink Partial Trace & Hecke Twist Inversion -/

/-- Rank-2 planar Temperley–Lieb element `cOne · 1₂ + cE · e` over a commutative ring `R`. -/
@[ext]
structure TL2Elem (R : Type*) where
  /-- Coefficient of the two-strand identity `1₂`. -/
  cOne : R
  /-- Coefficient of the cup-cap generator `e` (`e² = δ · e`). -/
  cE : R
  deriving DecidableEq, Repr

namespace TL2Elem

/-- Two-strand identity element `1₂` in `TL₂(δ)`. -/
def one {R : Type*} [CommRing R] : TL2Elem R := ⟨1, 0⟩

/-- Cup-cap generator `e` in `TL₂(δ)`. -/
def cupCap {R : Type*} [CommRing R] : TL2Elem R := ⟨0, 1⟩

/-- Scalar-linear combination `a • x + b • y` in `TL₂`. -/
def linComb {R : Type*} [CommRing R] (a : R) (x : TL2Elem R) (b : R) (y : TL2Elem R) :
    TL2Elem R :=
  ⟨a * x.cOne + b * y.cOne, a * x.cE + b * y.cE⟩

/-- Multiplication in `TL₂(δ)` with loop value `e² = δ · e`. -/
def mul {R : Type*} [CommRing R] (δ : R) (x y : TL2Elem R) : TL2Elem R :=
  ⟨x.cOne * y.cOne, x.cOne * y.cE + x.cE * y.cOne + δ * x.cE * y.cE⟩

/-- Right-strand planar partial trace `ptr_R(cOne · 1₂ + cE · e) = cOne · δ + cE`,
closing the second strand into a planar loop (`ptr_R(1₂) = δ`, `ptr_R(e) = 1`). -/
def ptrRight {R : Type*} [CommRing R] (δ : R) (x : TL2Elem R) : R :=
  x.cOne * δ + x.cE

theorem ptrRight_one {R : Type*} [CommRing R] (δ : R) :
    ptrRight δ (one : TL2Elem R) = δ := by
  unfold ptrRight one
  ring

theorem ptrRight_cupCap {R : Type*} [CommRing R] (δ : R) :
    ptrRight δ (cupCap : TL2Elem R) = 1 := by
  unfold ptrRight cupCap
  ring

theorem cupCap_sq {R : Type*} [CommRing R] (δ : R) :
    mul δ (cupCap : TL2Elem R) cupCap = ⟨0, δ⟩ := by
  ext <;> simp [mul, cupCap]

end TL2Elem

/-- Kauffman bracket loop parameter `δ_K(A, A⁻¹) = -(A² + A⁻²)`. -/
def kauffmanLoop {R : Type*} [CommRing R] (A Ai : R) : R :=
  -(A ^ 2 + Ai ^ 2)

/-- Kauffman positive crossing `β = A · 1₂ + A⁻¹ · e`. -/
def kauffmanPosCrossing {R : Type*} [CommRing R] (A Ai : R) : TL2Elem R :=
  ⟨A, Ai⟩

/-- Kauffman negative crossing `β⁻¹ = A⁻¹ · 1₂ + A · e` (obtained by `A ↔ A⁻¹`). -/
def kauffmanNegCrossing {R : Type*} [CommRing R] (A Ai : R) : TL2Elem R :=
  ⟨Ai, A⟩

/-- Positive and negative Kauffman crossings are two-sided inverses in `TL₂(δ_K)` (`R2` move). -/
theorem kauffman_crossing_mul_inv_eq_one
    {R : Type*} [CommRing R] (A Ai : R) (hA : A * Ai = 1) :
    TL2Elem.mul (kauffmanLoop A Ai) (kauffmanPosCrossing A Ai) (kauffmanNegCrossing A Ai) =
        TL2Elem.one ∧
      TL2Elem.mul (kauffmanLoop A Ai) (kauffmanNegCrossing A Ai) (kauffmanPosCrossing A Ai) =
        TL2Elem.one := by
  constructor
  · ext
    · simp only [TL2Elem.mul, kauffmanPosCrossing, kauffmanNegCrossing, TL2Elem.one]
      exact hA
    · simp only [TL2Elem.mul, kauffmanLoop, kauffmanPosCrossing, kauffmanNegCrossing, TL2Elem.one]
      linear_combination -(A ^ 2 + Ai ^ 2) * hA
  · ext
    · simp only [TL2Elem.mul, kauffmanPosCrossing, kauffmanNegCrossing, TL2Elem.one]
      linear_combination hA
    · simp only [TL2Elem.mul, kauffmanLoop, kauffmanPosCrossing, kauffmanNegCrossing, TL2Elem.one]
      linear_combination -(A ^ 2 + Ai ^ 2) * hA

/-- Positive Kauffman kink twist (`R1` curl): `ptr_R(β) = -A³ = θ`. -/
theorem kauffman_ptr_positive_kink
    {R : Type*} [CommRing R] (A Ai : R) (hA : A * Ai = 1) :
    TL2Elem.ptrRight (kauffmanLoop A Ai) (kauffmanPosCrossing A Ai) = -A ^ 3 := by
  unfold TL2Elem.ptrRight kauffmanLoop kauffmanPosCrossing
  linear_combination -Ai * hA

/-- Owner-tapped `N32` Negative Kink Lemma (`qou-051k`): `ptr_R(β⁻¹) = -A⁻³ = θ⁻¹`, and
bar conjugation `A ↔ A⁻¹` maps the positive kink twist identically to the negative kink twist. -/
theorem kauffman_ptr_negative_kink
    {R : Type*} [CommRing R] (A Ai : R) (hA : A * Ai = 1) :
    TL2Elem.ptrRight (kauffmanLoop A Ai) (kauffmanNegCrossing A Ai) = -Ai ^ 3 ∧
      TL2Elem.ptrRight (kauffmanLoop Ai A) (kauffmanPosCrossing Ai A) =
        TL2Elem.ptrRight (kauffmanLoop A Ai) (kauffmanNegCrossing A Ai) := by
  constructor
  · unfold TL2Elem.ptrRight kauffmanLoop kauffmanNegCrossing
    linear_combination -A * hA
  · unfold TL2Elem.ptrRight kauffmanLoop kauffmanPosCrossing kauffmanNegCrossing
    ring

/-- Exact ribbon twist cancellation (`θ · θ⁻¹ = 1`): positive and negative kink partial traces
are multiplicative inverses in any commutative ring `R` with `A · A⁻¹ = 1`. -/
theorem ptr_positive_kink_mul_negative_kink_eq_one
    {R : Type*} [CommRing R] (A Ai : R) (hA : A * Ai = 1) :
    TL2Elem.ptrRight (kauffmanLoop A Ai) (kauffmanPosCrossing A Ai) *
        TL2Elem.ptrRight (kauffmanLoop A Ai) (kauffmanNegCrossing A Ai) = 1 := by
  rw [kauffman_ptr_positive_kink A Ai hA, (kauffman_ptr_negative_kink A Ai hA).1]
  linear_combination ((A * Ai) ^ 2 + A * Ai + 1) * hA

/-- Convention-D Hecke positive crossing `σ = q · 1₂ - e` in `TL₂([2]_q)` (`d = q + q⁻¹`). -/
def heckePosCrossing {R : Type*} [CommRing R] (q : R) : TL2Elem R :=
  ⟨q, -1⟩

/-- Convention-D Hecke negative crossing `σ⁻¹ = q⁻¹ · 1₂ - e` in `TL₂([2]_q)`. -/
def heckeNegCrossing {R : Type*} [CommRing R] (qi : R) : TL2Elem R :=
  ⟨qi, -1⟩

/-- Convention-D Hecke crossings satisfy `σ · σ⁻¹ = 1₂`, the quadratic skein law
`σ² = (q - q⁻¹) σ + 1₂`, and exact partial traces `ptr_R(σ) = q²`, `ptr_R(σ⁻¹) = q⁻²`,
`ptr_R(σ) · ptr_R(σ⁻¹) = 1`. -/
theorem hecke_tl2_kink_identities
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    TL2Elem.mul (q + qi) (heckePosCrossing q) (heckeNegCrossing qi) = TL2Elem.one ∧
      TL2Elem.mul (q + qi) (heckePosCrossing q) (heckePosCrossing q) =
        TL2Elem.linComb (q - qi) (heckePosCrossing q) 1 TL2Elem.one ∧
      TL2Elem.ptrRight (q + qi) (heckePosCrossing q) = q ^ 2 ∧
      TL2Elem.ptrRight (q + qi) (heckeNegCrossing qi) = qi ^ 2 ∧
      TL2Elem.ptrRight (q + qi) (heckePosCrossing q) *
          TL2Elem.ptrRight (q + qi) (heckeNegCrossing qi) = 1 := by
  have hpos : TL2Elem.ptrRight (q + qi) (heckePosCrossing q) = q ^ 2 := by
    unfold TL2Elem.ptrRight heckePosCrossing
    linear_combination hq
  have hneg : TL2Elem.ptrRight (q + qi) (heckeNegCrossing qi) = qi ^ 2 := by
    unfold TL2Elem.ptrRight heckeNegCrossing
    linear_combination hq
  refine ⟨?_, ?_, hpos, hneg, ?_⟩
  · ext
    · simp only [TL2Elem.mul, heckePosCrossing, heckeNegCrossing, TL2Elem.one]
      exact hq
    · simp only [TL2Elem.mul, heckePosCrossing, heckeNegCrossing, TL2Elem.one]
      ring
  · ext
    · simp only [TL2Elem.mul, TL2Elem.linComb, heckePosCrossing, TL2Elem.one]
      linear_combination hq
    · simp only [TL2Elem.mul, TL2Elem.linComb, heckePosCrossing, TL2Elem.one]
      ring
  · rw [hpos, hneg]
    linear_combination (q * qi + 1) * hq

/-- General tower Markov kink step (`N32` Convention-D Hecke tower version):
over any ring `E` with scalar ring map `c : R →+* E`, additive trace `τ_next : E →+ R`, right
`R`-linearity `τ_next(y · c(r)) = r · τ_next(y)`, and cleared loop contraction
`(q + q⁻¹) τ_next(x · e_n) = τ_next(x)`, the positive kink `σ_n = c(q) - e_n` scales the trace
by `q² / [2]_q` while the negative kink `σ_n⁻¹ = c(q⁻¹) - e_n` scales it by `q⁻² / [2]_q`
(exact bar image `q ↔ q⁻¹`), and writhe-normalised single-kink traces coincide identically. -/
theorem hecke_negative_kink_eq_bar_positive_kink
    {R E : Type*} [CommRing R] [Ring E]
    (c : R →+* E) (τ_next : E →+ R)
    (hscalar : ∀ (r : R) (y : E), τ_next (y * c r) = r * τ_next y)
    (q qi : R) (hq : q * qi = 1)
    (x e_n : E)
    (hloop : (q + qi) * τ_next (x * e_n) = τ_next x) :
    (q + qi) * τ_next (x * (c q - e_n)) = q ^ 2 * τ_next x ∧
      (q + qi) * τ_next (x * (c qi - e_n)) = qi ^ 2 * τ_next x ∧
      qi ^ 2 * ((q + qi) * τ_next (x * (c q - e_n))) = τ_next x ∧
      q ^ 2 * ((q + qi) * τ_next (x * (c qi - e_n))) = τ_next x := by
  have hpos : (q + qi) * τ_next (x * (c q - e_n)) = q ^ 2 * τ_next x := by
    rw [mul_sub, map_sub, hscalar q x]
    linear_combination (τ_next x) * hq - hloop
  have hneg : (q + qi) * τ_next (x * (c qi - e_n)) = qi ^ 2 * τ_next x := by
    rw [mul_sub, map_sub, hscalar qi x]
    linear_combination (τ_next x) * hq - hloop
  refine ⟨hpos, hneg, ?_, ?_⟩
  · rw [hpos]
    linear_combination (q * qi + 1) * (τ_next x) * hq
  · rw [hneg]
    linear_combination (q * qi + 1) * (τ_next x) * hq

alias hecke_tower_positive_and_negative_kink_cleared := hecke_negative_kink_eq_bar_positive_kink

/-- Factorisation of the writhe-normalised two-strand Hopf link mirror difference (`σ₀²` vs
`σ₀⁻²`): even after cancelling framing writhe `q^{±4}`, the mirror trace difference equals
`(q - q⁻¹)(q⁴ + q² + 2 + q⁻² + q⁻⁴)`. -/
theorem hopf_writhe_normalised_mirror_gap_factor
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (q ^ 4 * (qi ^ 3 + q)) - (qi ^ 4 * (q ^ 3 + qi)) =
      (q - qi) * (q ^ 4 + q ^ 2 + 2 + qi ^ 2 + qi ^ 4) := by
  linear_combination ((q - qi) * ((q * qi) ^ 2 + q * qi + 2) + (q ^ 3 - qi ^ 3)) * hq

/-- At any real parameter `1 < q` (`q · q⁻¹ = 1`), the writhe-normalised Hopf link and its mirror
have strictly unequal fixed-`q` traces, demonstrating constructively why multi-crossing chiral
links still require the `q ↔ q⁻¹` antiparticle readout (`N32`) beyond single kinks. -/
theorem hopf_writhe_normalised_mirror_gap_pos
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q qi : R) (hq : q * qi = 1) (hq1 : 1 < q) :
    0 < (q ^ 4 * (qi ^ 3 + q)) - (qi ^ 4 * (q ^ 3 + qi)) := by
  rw [hopf_writhe_normalised_mirror_gap_factor q qi hq]
  have hq_pos : 0 < q := lt_trans zero_lt_one hq1
  have hq_sub_pos : 0 < q - 1 := sub_pos.mpr hq1
  have hqp1_pos : 0 < q + 1 := add_pos hq_pos zero_lt_one
  have hq_mul_h : q * (q - qi) = (q - 1) * (q + 1) := by linear_combination -hq
  have hqh_pos : 0 < q * (q - qi) := by
    rw [hq_mul_h]
    exact mul_pos hq_sub_pos hqp1_pos
  have hh_pos : 0 < q - qi := pos_of_mul_pos_right hqh_pos hq_pos.le
  have hsum_eq :
      q ^ 4 + q ^ 2 + 2 + qi ^ 2 + qi ^ 4 =
        ((q ^ 2) ^ 2 + q ^ 2 + qi ^ 2 + (qi ^ 2) ^ 2) + 2 := by
    ring
  have hnonneg : 0 ≤ (q ^ 2) ^ 2 + q ^ 2 + qi ^ 2 + (qi ^ 2) ^ 2 :=
    add_nonneg
      (add_nonneg
        (add_nonneg (sq_nonneg (q ^ 2)) (sq_nonneg q))
        (sq_nonneg qi))
      (sq_nonneg (qi ^ 2))
  have hfac_pos : 0 < q ^ 4 + q ^ 2 + 2 + qi ^ 2 + qi ^ 4 := by
    rw [hsum_eq]
    exact add_pos_of_nonneg_of_pos hnonneg pos_two
  exact mul_pos hh_pos hfac_pos

/-! ## Section 2: `N24` (`qou-u5ud`) — KMS Ground-State Passivity Sign Equivalence -/

/-- Vacuum-subtracted slot defect sum `∑_k w_k (f(x_k) - f(1))`. -/
def towerDefectSum {R : Type*} [CommRing R] {n : Nat}
    (w fx : Fin n → R) (f1 : R) : R :=
  ∑ k : Fin n, w k * (fx k - f1)

/-- Signed tower functional `M_λ(W) = λ ∑_k w_k (f(x_k) - f(1))` (`N24`). -/
def towerTerm {R : Type*} [CommRing R] {n : Nat}
    (lam : R) (w fx : Fin n → R) (f1 : R) : R :=
  lam * towerDefectSum w fx f1

/-- Excitation energy above the `N18` unknot vacuum: `ΔE_λ(W) := -M_λ(W)`. -/
def vacuumExcitationEnergy {R : Type*} [CommRing R] {n : Nat}
    (lam : R) (w fx : Fin n → R) (f1 : R) : R :=
  -towerTerm lam w fx f1

/-- On the trivial unknot vacuum (`f(x_k) = f(1)` in every slot), both `M_λ` and `ΔE_λ` vanish. -/
theorem towerTerm_vacuum_zero {R : Type*} [CommRing R] {n : Nat}
    (lam : R) (w fx : Fin n → R) (f1 : R) (hvac : ∀ k : Fin n, fx k = f1) :
    towerTerm lam w fx f1 = 0 ∧ vacuumExcitationEnergy lam w fx f1 = 0 := by
  have hd : towerDefectSum w fx f1 = 0 := by
    unfold towerDefectSum
    refine Finset.sum_eq_zero fun k _ => ?_
    rw [hvac k, sub_self, mul_zero]
  unfold vacuumExcitationEnergy towerTerm
  rw [hd, mul_zero, neg_zero]
  exact ⟨rfl, rfl⟩

/-- With strictly positive slot weights `0 < w_k` and monotone slot profile `f(x_k) ≤ f(1)`,
any non-trivial defect (`∃ k₀, f(x_{k₀}) < f(1)`) has strictly negative defect sum. -/
theorem towerDefectSum_neg_of_nontrivial
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {n : Nat}
    {w fx : Fin n → R} {f1 : R}
    (hw : ∀ k : Fin n, 0 < w k)
    (hle : ∀ k : Fin n, fx k ≤ f1)
    (hstrict : ∃ k₀ : Fin n, fx k₀ < f1) :
    towerDefectSum w fx f1 < 0 := by
  unfold towerDefectSum
  have hzero : (0 : R) = ∑ _k : Fin n, (0 : R) := by simp
  rw [hzero]
  refine Finset.sum_lt_sum (fun k _ => ?_) ?_
  · exact mul_nonpos_of_nonneg_of_nonpos (hw k).le (sub_nonpos.mpr (hle k))
  · rcases hstrict with ⟨k₀, hk₀⟩
    exact ⟨k₀, Finset.mem_univ k₀, mul_neg_of_pos_of_neg (hw k₀) (sub_neg.mpr hk₀)⟩

/-- **`N24` Sign-Bit Equivalence (`qou-u5ud`).**
Given positive slot weights `0 < w_k` and monotone slot profile `f(x_k) ≤ f(1)` on non-trivial
defects (`∃ k₀, f(x_{k₀}) < f(1)`), the vacuum excitation energy `ΔE_λ(W) = -M_λ(W)` is strictly
positive (Pusz–Woronowicz KMS ground-state passivity of the unknot vacuum) if and only if
`0 < λ` (equivalently `M_λ(W) < 0`). Conversely, `λ < 0` makes every non-trivial defect strictly
lower in energy than the unknot vacuum (`ΔE_λ(W) < 0`). -/
theorem n24_sign_iff_kms_ground_state_passivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {n : Nat}
    {lam : R} {w fx : Fin n → R} {f1 : R}
    (hw : ∀ k : Fin n, 0 < w k)
    (hle : ∀ k : Fin n, fx k ≤ f1)
    (hstrict : ∃ k₀ : Fin n, fx k₀ < f1) :
    (0 < vacuumExcitationEnergy lam w fx f1 ↔ 0 < lam) ∧
      (towerTerm lam w fx f1 < 0 ↔ 0 < lam) ∧
      (lam < 0 → vacuumExcitationEnergy lam w fx f1 < 0) := by
  have hsum : towerDefectSum w fx f1 < 0 := towerDefectSum_neg_of_nontrivial hw hle hstrict
  have hpos : 0 < -towerDefectSum w fx f1 := neg_pos.mpr hsum
  have hexc_eq_r : vacuumExcitationEnergy lam w fx f1 = lam * (-towerDefectSum w fx f1) := by
    unfold vacuumExcitationEnergy towerTerm
    ring
  have hexc_eq_l : vacuumExcitationEnergy lam w fx f1 = (-towerDefectSum w fx f1) * lam := by
    unfold vacuumExcitationEnergy towerTerm
    ring
  have hiff : 0 < vacuumExcitationEnergy lam w fx f1 ↔ 0 < lam := by
    constructor
    · intro hexc
      rw [hexc_eq_l] at hexc
      exact pos_of_mul_pos_right hexc hpos.le
    · intro hlam
      rw [hexc_eq_r]
      exact mul_pos hlam hpos
  refine ⟨hiff, ?_, ?_⟩
  · unfold vacuumExcitationEnergy at hiff
    rw [neg_pos] at hiff
    exact hiff
  · intro hlam_neg
    rw [hexc_eq_r]
    exact mul_neg_of_neg_of_pos hlam_neg hpos

/-- Cleared bulk quantum pressure `q · Q_bulk(q) = 2 q - (q² + 1)`. -/
def clearedBulkQuantumPressure {R : Type*} [CommRing R] (q : R) : R :=
  2 * q - (q ^ 2 + 1)

theorem clearedBulkQuantumPressure_eq_neg_sq {R : Type*} [CommRing R] (q : R) :
    clearedBulkQuantumPressure q = -(q - 1) ^ 2 := by
  unfold clearedBulkQuantumPressure
  ring

theorem clearedBulkQuantumPressure_unit_form
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    q * (2 - q - qi) = -(q - 1) ^ 2 ∧ 2 - q - qi = 2 - qi - q := by
  constructor
  · linear_combination -hq
  · ring

/-- Cleared bulk quantum pressure is strictly negative if and only if `q ≠ 1`, aligning the
attractive bulk pressure sign with the KMS ground-state passivity sign `0 < λ` (`N24`). -/
theorem clearedBulkQuantumPressure_neg_iff
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (q : R) :
    clearedBulkQuantumPressure q < 0 ↔ q ≠ 1 := by
  rw [clearedBulkQuantumPressure_eq_neg_sq]
  constructor
  · intro hneg heq
    have hzero : -(q - 1) ^ 2 = 0 := by rw [heq]; ring
    rw [hzero] at hneg
    exact lt_irrefl 0 hneg
  · intro hne
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have h1 : q - 1 < 0 := sub_neg.mpr hlt
      have hsq : 0 < (q - 1) ^ 2 := by
        rw [sq]
        exact mul_pos_of_neg_of_neg h1 h1
      exact neg_lt_zero.mpr hsq
    · have h1 : 0 < q - 1 := sub_pos.mpr hgt
      have hsq : 0 < (q - 1) ^ 2 := by
        rw [sq]
        exact mul_pos h1 h1
      exact neg_lt_zero.mpr hsq

/-! ## Section 3: `N44` (`qou-4mo9`) — `K₄` Port Saturation vs Bulk `D₃` Markov Edge Share -/

/-- An isolated `K₄` `α`-tetrahedron has `C(4, 2) = 6` edges and vertex degree `3`. -/
theorem k4_tetrahedron_edge_and_degree_counts :
    Nat.choose 4 2 = 6 ∧ 4 - 1 = 3 := by
  decide

/-- Unique unit edge-share saturation on `K₄`: matching a degree-`3` tetrahedral vertex to a
`3`-quark baryon port budget `3 · s = 3` uniquely forces `s = 1`. -/
theorem k4_baryon_port_saturation_unique
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (s : R) (hs : (3 : R) * s = 3) :
    s = 1 := by
  have hdiff : (3 : R) * (s - 1) = 0 := by linear_combination hs
  rcases lt_trichotomy s 1 with hlt | heq | hgt
  · have hneg : (3 : R) * (s - 1) < 0 := mul_neg_of_pos_of_neg pos_three (sub_neg.mpr hlt)
    rw [hdiff] at hneg
    exact False.elim (lt_irrefl 0 hneg)
  · exact heq
  · have hpos : 0 < (3 : R) * (s - 1) := mul_pos pos_three (sub_pos.mpr hgt)
    rw [hdiff] at hpos
    exact False.elim (lt_irrefl 0 hpos)

/-- Exact criterion comparing the isolated `K₄` unit share `1` against the cleared Convention-D
bulk ribbon share `(q² + 1) z_D = q³`: `s_{K₄} < z_D` would require `1 < q² (q - 1)`. -/
theorem n44_unit_lt_zD_iff_one_lt_q_sq_mul_q_sub_one
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q zD : R) (hzD : (q ^ 2 + 1) * zD = q ^ 3) :
    (q ^ 2 + 1) * 1 < (q ^ 2 + 1) * zD ↔ 1 < q ^ 2 * (q - 1) := by
  rw [hzD]
  have hdiff : q ^ 3 - (q ^ 2 + 1) * 1 = q ^ 2 * (q - 1) - 1 := by ring
  constructor
  · intro hlt
    have h0 : 0 < q ^ 3 - (q ^ 2 + 1) * 1 := sub_pos.mpr hlt
    rw [hdiff] at h0
    exact sub_pos.mp h0
  · intro hgt
    have h0 : 0 < q ^ 2 * (q - 1) - 1 := sub_pos.mpr hgt
    rw [← hdiff] at h0
    exact sub_pos.mp h0

/-- Division-free polynomial certificates placing `z_D = q³ / (q² + 1)` strictly between the
static `12`-neighbour port cap `3 / 12 = 1 / 4` and the `K₄` unit share `1`. -/
theorem n44_polynomial_certificates {R : Type*} [CommRing R] (q : R) :
    4 * q ^ 3 - (q ^ 2 + 1) = (q - 1) * ((2 * q) ^ 2 + 3 * q + 3) + 2 ∧
      125 * (q ^ 2 + 1 - q ^ 3) =
        (7 - 5 * q) * ((5 * q + 1) ^ 2 + (3 * 3 + 2 + 2)) + 27 := by
  constructor <;> ring

/-- For every `q` satisfying `0 < q`, `1 ≤ q`, and `5 q ≤ 7` (covering `q₀ ≈ 1.10998 ≤ 1.4`
without fractional exponents or golden-ratio radicals), the Convention-D bulk Markov share
`(q² + 1) z_D = q³` satisfies `0 < z_D`, `1 < 4 z_D` (`1 / 4 < z_D`), and `z_D < 1`
(strict bulk attenuation below the `K₄` unit share). -/
theorem n44_bulk_markov_share_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q zD : R) (hq0 : 0 < q) (hq1 : 1 ≤ q) (hq75 : 5 * q ≤ 7)
    (hzD : (q ^ 2 + 1) * zD = q ^ 3) :
    0 < zD ∧ 1 < 4 * zD ∧ zD < 1 := by
  have hq2p1_pos : 0 < q ^ 2 + 1 := add_pos_of_nonneg_of_pos (sq_nonneg q) zero_lt_one
  have hzD_pos : 0 < zD := by
    have hq3_pos : 0 < q ^ 3 := by
      rw [show q ^ 3 = q * (q * q) by ring]
      exact mul_pos hq0 (mul_pos hq0 hq0)
    rw [← hzD] at hq3_pos
    exact pos_of_mul_pos_right hq3_pos hq2p1_pos.le
  have hone_lt_four_zD : 1 < 4 * zD := by
    have h4eq : (q ^ 2 + 1) * (4 * zD - 1) = (q - 1) * ((2 * q) ^ 2 + 3 * q + 3) + 2 := by
      linear_combination 4 * hzD
    have hquad_nn : 0 ≤ (2 * q) ^ 2 + 3 * q + 3 :=
      add_nonneg
        (add_nonneg (sq_nonneg (2 * q)) (mul_nonneg pos_three.le hq0.le))
        pos_three.le
    have hprod_pos : 0 < (q ^ 2 + 1) * (4 * zD - 1) := by
      rw [h4eq]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr hq1) hquad_nn) pos_two
    exact sub_pos.mp (pos_of_mul_pos_right hprod_pos hq2p1_pos.le)
  have hzD_lt_one : zD < 1 := by
    have h125eq :
        (125 * (q ^ 2 + 1)) * (1 - zD) =
          (7 - 5 * q) * ((5 * q + 1) ^ 2 + (3 * 3 + 2 + 2)) + 27 := by
      linear_combination -125 * hzD
    have h13_nn : (0 : R) ≤ 3 * 3 + 2 + 2 :=
      add_nonneg
        (add_nonneg (mul_nonneg pos_three.le pos_three.le) pos_two.le)
        pos_two.le
    have hquad2_nn : 0 ≤ (5 * q + 1) ^ 2 + (3 * 3 + 2 + 2) :=
      add_nonneg (sq_nonneg (5 * q + 1)) h13_nn
    have h125_pos : 0 < 125 * (q ^ 2 + 1) := mul_pos pos_one_twenty_five hq2p1_pos
    have hprod2_pos : 0 < (125 * (q ^ 2 + 1)) * (1 - zD) := by
      rw [h125eq]
      exact add_pos_of_nonneg_of_pos (mul_nonneg (sub_nonneg.mpr hq75) hquad2_nn) pos_twenty_seven
    exact sub_pos.mp (pos_of_mul_pos_right hprod2_pos h125_pos.le)
  exact ⟨hzD_pos, hone_lt_four_zD, hzD_lt_one⟩

/-- Convex cell-multiplicity crossover interpolant `(1 - α) · 1 + α · z_D` between isolated `K₄`
saturation (`α = 0 ↦ 1`) and bulk `D₃` Markov sharing (`α = 1 ↦ z_D`). -/
def edgeShareInterp {R : Type*} [CommRing R] (zD α : R) : R :=
  (1 - α) * 1 + α * zD

/-- Exact endpoints, `[z_D, 1]` envelope bounds, and strict antitonicity of `edgeShareInterp`
whenever `z_D < 1` (`N44`). -/
theorem n44_convex_interpolant_envelope_and_antitone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (zD : R) (hzD : zD < 1) :
    edgeShareInterp zD 0 = 1 ∧
      edgeShareInterp zD 1 = zD ∧
      (∀ α : R, 0 ≤ α → α ≤ 1 → zD ≤ edgeShareInterp zD α ∧ edgeShareInterp zD α ≤ 1) ∧
      (∀ α : R, 0 < α → α < 1 → zD < edgeShareInterp zD α ∧ edgeShareInterp zD α < 1) ∧
      (∀ α₁ α₂ : R, α₁ < α₂ → edgeShareInterp zD α₂ < edgeShareInterp zD α₁) := by
  have h1m : 0 < 1 - zD := sub_pos.mpr hzD
  refine ⟨by unfold edgeShareInterp; ring, by unfold edgeShareInterp; ring, ?_, ?_, ?_⟩
  · intro α hα0 hα1
    constructor
    · have heq : edgeShareInterp zD α - zD = (1 - α) * (1 - zD) := by
        unfold edgeShareInterp
        ring
      exact sub_nonneg.mp (by rw [heq]; exact mul_nonneg (sub_nonneg.mpr hα1) h1m.le)
    · have heq : 1 - edgeShareInterp zD α = α * (1 - zD) := by
        unfold edgeShareInterp
        ring
      exact sub_nonneg.mp (by rw [heq]; exact mul_nonneg hα0 h1m.le)
  · intro α hα0 hα1
    constructor
    · have heq : edgeShareInterp zD α - zD = (1 - α) * (1 - zD) := by
        unfold edgeShareInterp
        ring
      exact sub_pos.mp (by rw [heq]; exact mul_pos (sub_pos.mpr hα1) h1m)
    · have heq : 1 - edgeShareInterp zD α = α * (1 - zD) := by
        unfold edgeShareInterp
        ring
      exact sub_pos.mp (by rw [heq]; exact mul_pos hα0 h1m)
  · intro α₁ α₂ hlt
    have heq : edgeShareInterp zD α₁ - edgeShareInterp zD α₂ = (α₂ - α₁) * (1 - zD) := by
      unfold edgeShareInterp
      ring
    exact sub_pos.mp (by rw [heq]; exact mul_pos (sub_pos.mpr hlt) h1m)

/-! ## Section 4: Free Factor `F3` — Algebraic Origin of Factor `4` in `4 h²` -/

/-- Exact commutative-ring identity `[2]_q² - h² = 4` for `d = q + q⁻¹`, `h = q - q⁻¹` with
`q · q⁻¹ = 1`, fixing `[2]₁² = 4` as a ring invariant rather than a free integer parameter. -/
theorem qTwo_sq_sub_hSkein_sq_eq_four
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    (q + qi) ^ 2 - (q - qi) ^ 2 = 4 := by
  linear_combination 4 * hq

/-- Two-hop symmetric-times-skew factorisation `q² - q⁻² = (q + q⁻¹)(q - q⁻¹) = [2]_q · h`. -/
theorem q_sq_sub_qi_sq_eq_qTwo_mul_hSkein
    {R : Type*} [CommRing R] (q qi : R) :
    q ^ 2 - qi ^ 2 = (q + qi) * (q - qi) := by
  ring

/-- **`F3` Two-Hop Factor-`4` Theorem.**
Over any commutative ring `R` with `q · q⁻¹ = 1`, `d = q + q⁻¹`, `h = q - q⁻¹`, the squared
two-hop skein norm `(d · h)² = (q² - q⁻²)²` decomposes identically as `4 h² + h⁴`, so `4 h²` is
its exact leading `O(h²)` term (`(d · h)² - h⁴ = 4 h²`) with zero free integer choices, and
`4 (d · h)² = d² (4 h²)` quantifies the exact `[2]_q² / 4 = 1 + h² / 4` higher-order dressing
together with the squared solar/atmospheric seesaw splitting `m_{\nu_2}² = 16 h⁴ m_{\nu_3}²`. -/
theorem two_hop_hecke_factor_four_leading
    {R : Type*} [CommRing R] (q qi : R) (hq : q * qi = 1) :
    ((q + qi) * (q - qi)) ^ 2 = 4 * (q - qi) ^ 2 + (q - qi) ^ 4 ∧
      (q ^ 2 - qi ^ 2) ^ 2 - (q - qi) ^ 4 = 4 * (q - qi) ^ 2 ∧
      4 * ((q + qi) * (q - qi)) ^ 2 = (q + qi) ^ 2 * (4 * (q - qi) ^ 2) ∧
      (∀ mNu2 mNu3 : R,
        mNu2 = 4 * (q - qi) ^ 2 * mNu3 →
          mNu2 ^ 2 = 16 * (q - qi) ^ 4 * mNu3 ^ 2) := by
  refine ⟨?_, ?_, by ring, ?_⟩
  · linear_combination 4 * (q - qi) ^ 2 * hq
  · linear_combination 4 * (q - qi) ^ 2 * hq
  · intro mNu2 mNu3 hm
    rw [hm]
    ring

end QOU.StandardModel.NegativeKinkAndNTableDerivations
