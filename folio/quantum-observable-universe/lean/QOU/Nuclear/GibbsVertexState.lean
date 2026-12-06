import Mathlib.Algebra.Field.Basic
import Mathlib.Data.Matrix.Basic
import Mathlib.LinearAlgebra.Matrix.Notation
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases

/-!
# The Gibbs weight of `K = q^H` as a state: spin-1/2 identities (scope a, Conditional only)

Generic field `R`, `qi` the inverse of `q` (`q * qi = 1`), `q + qi ≠ 0`. No measured value enters.

Proved here (no instance of any class is given):
* the Gibbs weights `q/(q+qi)`, `qi/(q+qi)` of `K = diag(q, qi)` sum to 1, have ratio `q²`, and are exchanged by `q ↔ qi`;
* the finite-dimensional KMS relation for the flow `Ad K` on `2×2` matrices forces `ω(E₁₁) = q²·ω(E₂₂)`, hence the Gibbs weights;
* the Haar weights `h(a*a), h(b*b)` of `SU_q(2)` at spin 1/2 (Carey–Rennie–Tong, Prop. 1 and eq. (2), `n = 1`)
  equal the Gibbs weights at the inverse parameter (the `q → 1/q` equality);
* the Markov scalar of the partial quantum trace of the braiding is `q²/(q+qi) = q³/(q²+1)`;
* the singlet carries `1/(q+qi)²`, and `[2]² = [3] + [1]`;
* the Hecke relation `(Ř − q)(Ř + qi) = 0` for the explicit `4×4` braiding on `V ⊗ V`;
* the uniform-over-Gibbs ratio on the extremal vector of `V^{⊗N}` is `(1+o)^{-N}`, on the singlet `1/(1-o²)`.

The class `VertexOnExtremalLegs` is the physical dictionary (Conditional, open): the vertex amplitude sits on the extremal vector of
`N` legs and the scored value is the uniform-state value. Theorem `vertexOnExtremalLegs_iff` shows it is exactly the
`OneSidedVertexNormalised N` scaling, so the exponent is the leg count, not a consequence of the Gibbs state alone.

-- Ref: [leitner2026] docs/audits/2026-12-06-gibbs-state-as-vertex-state.md
-- Ref: Carey, Rennie, Tong, arXiv:0802.0317, Prop. 1 and eq. (2)
-/

namespace QOU.Nuclear.GibbsVertexState

variable {R : Type*} [Field R]

/-- Gibbs weight of the up state for `K = diag(q, qi)`. -/
def gibbsUp (q qi : R) : R := q / (q + qi)
/-- Gibbs weight of the down state. -/
def gibbsDown (q qi : R) : R := qi / (q + qi)

theorem gibbs_sum (q qi : R) (hs : q + qi ≠ 0) : gibbsUp q qi + gibbsDown q qi = 1 := by
  unfold gibbsUp gibbsDown; field_simp

theorem gibbs_ratio (q qi : R) (hqi : q * qi = 1) (hs : q + qi ≠ 0) :
    gibbsUp q qi = q ^ 2 * gibbsDown q qi := by
  unfold gibbsUp gibbsDown; rw [← mul_div_assoc, div_left_inj' hs]; linear_combination (-q) * hqi

theorem gibbsUp_eq_sq (q qi : R) (hqi : q * qi = 1) (hs : q + qi ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    gibbsUp q qi = q ^ 2 / (q ^ 2 + 1) := by
  unfold gibbsUp; rw [div_eq_div_iff hs h1]; linear_combination (-q) * hqi

/-- `q ↔ 1/q` exchanges the two Gibbs weights. -/
theorem gibbs_swap (q qi : R) : gibbsUp qi q = gibbsDown q qi ∧ gibbsDown qi q = gibbsUp q qi := by
  unfold gibbsUp gibbsDown; rw [add_comm qi q]; exact ⟨rfl, rfl⟩

/-- The KMS relation for the flow `Ad K` on `2×2` matrices forces `ω(E₁₁) = q² ω(E₂₂)`; with `ω(1) = 1` this is the Gibbs weight. -/
theorem kms_forces_gibbs (q qi : R) (hqi : q * qi = 1) (hs : q + qi ≠ 0)
    (ω : Matrix (Fin 2) (Fin 2) R →ₗ[R] R) (h1 : ω 1 = 1)
    (hK : ∀ x y : Matrix (Fin 2) (Fin 2) R,
      ω (x * y) = ω (y * (!![q, 0; 0, qi] * x * !![qi, 0; 0, q]))) :
    ω !![1, 0; 0, 0] = gibbsUp q qi := by
  have e := hK !![0, 1; 0, 0] !![0, 0; 1, 0]
  have m1 : (!![0, 1; 0, 0] * !![0, 0; 1, 0] : Matrix (Fin 2) (Fin 2) R) = !![1, 0; 0, 0] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two]
  have m2 : (!![0, 0; 1, 0] * (!![q, 0; 0, qi] * !![0, 1; 0, 0] * !![qi, 0; 0, q]) : Matrix (Fin 2) (Fin 2) R)
      = (q ^ 2) • !![0, 0; 0, 1] := by
    ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_apply, Fin.sum_univ_two] <;> ring
  rw [m1, m2, map_smul] at e
  simp only [smul_eq_mul] at e
  have hsum : ω !![1, 0; 0, 0] + ω !![0, 0; 0, 1] = 1 := by
    have hm : (!![1, 0; 0, 0] + !![0, 0; 0, 1] : Matrix (Fin 2) (Fin 2) R) = 1 := by
      ext i j; fin_cases i <;> fin_cases j <;> simp
    rw [← map_add, hm, h1]
  have hq : q ≠ 0 := by
    intro h; rw [h] at hqi; simp at hqi
  have this : ω !![0, 0; 0, 1] = 1 - ω !![1, 0; 0, 0] := by linear_combination hsum
  rw [this] at e
  unfold gibbsUp
  rw [eq_div_iff hs]
  have h0 : q * (ω !![1, 0; 0, 0] * (q + qi) - q) = 0 := by
    linear_combination e + (ω !![1, 0; 0, 0]) * hqi
  rcases mul_eq_zero.mp h0 with h | h
  · exact absurd h hq
  · linear_combination h

/-- The Haar weights of `SU_q(2)` at spin 1/2 (Carey–Rennie–Tong, parameter `Q = qi`) are the Gibbs weights:
from `h(a*a) + h(b*b) = 1` and `h(b*b)(1 + Q²) = 1` one gets `h(b*b) = gibbsUp` and `h(a*a) = gibbsDown`.
The input `h(b*b)(1+Q²) = 1` is the cited relation, not derived here. -/
theorem haar_eq_gibbs (q qi x y : R) (hqi : q * qi = 1) (hs : q + qi ≠ 0)
    (hxy : x + y = 1) (hy : y * (1 + qi ^ 2) = 1) :
    y = gibbsUp q qi ∧ x = gibbsDown q qi := by
  have hyU : y = gibbsUp q qi := by
    unfold gibbsUp; rw [eq_div_iff hs]
    linear_combination q * hy + (-(y * qi)) * hqi
  refine ⟨hyU, ?_⟩
  have := gibbs_sum q qi hs
  linear_combination hxy - hyU - this

/-- Markov scalar: the partial quantum trace of the braiding `Ř` against `K` on the second leg is the scalar
`q²/(q+qi)`, the same on both diagonal entries. -/
theorem markov_scalar_entries (q qi : R) (hqi : q * qi = 1) :
    q * q + qi * 0 = q * (q - qi) + qi * q := by
  ring

theorem markov_scalar_eq (q qi : R) (hqi : q * qi = 1) (hq : q ≠ 0) (hs : q + qi ≠ 0) (h1 : q ^ 2 + 1 ≠ 0) :
    (q * q + qi * 0) / (q + qi) = q ^ 3 / (q ^ 2 + 1) := by
  rw [div_eq_div_iff hs h1]; linear_combination (-(q ^ 2)) * hqi

/-- The singlet carries `1/(q+qi)²`, and `[2]² = [3] + [1]`. -/
theorem singlet_weight (q qi : R) (hqi : q * qi = 1) (hs : q + qi ≠ 0) :
    gibbsUp q qi * gibbsDown q qi = 1 / (q + qi) ^ 2 := by
  unfold gibbsUp gibbsDown; field_simp; linear_combination hqi

theorem qdim_two_sq (q qi : R) (hqi : q * qi = 1) :
    (q + qi) ^ 2 = (q ^ 2 + 1 + qi ^ 2) + 1 := by
  linear_combination 2 * hqi

/-- The Hecke relation for the braiding on `V ⊗ V`, eigenvalues `q` (three-dimensional) and `-qi` (singlet). -/
theorem hecke_relation (q qi : R) (hqi : q * qi = 1) :
    ((!![q, 0, 0, 0; 0, 0, 1, 0; 0, 1, q - qi, 0; 0, 0, 0, q] : Matrix (Fin 4) (Fin 4) R) - q • 1) *
      (!![q, 0, 0, 0; 0, 0, 1, 0; 0, 1, q - qi, 0; 0, 0, 0, q] + qi • 1) = 0 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.mul_apply, Fin.sum_univ_four, Matrix.one_apply, Matrix.sub_apply, Matrix.add_apply] <;>
    first | ring1 | linear_combination (-1 : R) * hqi | linear_combination hqi | linear_combination (q - qi) * hqi

section Exponent

variable (q qi o : R)

theorem two_gibbsUp (hs : q + qi ≠ 0) (ho : o * (q + qi) = q - qi) : 2 * gibbsUp q qi = 1 + o := by
  unfold gibbsUp; rw [mul_div_assoc', div_eq_iff hs]; linear_combination (-1 : R) * ho

theorem two_gibbsDown (hs : q + qi ≠ 0) (ho : o * (q + qi) = q - qi) : 2 * gibbsDown q qi = 1 - o := by
  unfold gibbsDown; rw [mul_div_assoc', div_eq_iff hs]; linear_combination ho

/-- Extremal vector of `N` legs: uniform weight times `(1+o)^N` is the Gibbs weight. -/
theorem extremal_ratio (N : ℕ) (h2 : (2 : R) ≠ 0) (hs : q + qi ≠ 0) (ho : o * (q + qi) = q - qi) :
    (1 / 2 : R) ^ N * (1 + o) ^ N = gibbsUp q qi ^ N := by
  rw [← mul_pow, ← two_gibbsUp q qi o hs ho]; congr 1; field_simp

/-- Singlet: uniform weight `1/4` times `1/(1-o²)` is not the Gibbs weight but the Gibbs weight is `(1-o²)/4`. -/
theorem singlet_ratio (h2 : (2 : R) ≠ 0) (hs : q + qi ≠ 0) (ho : o * (q + qi) = q - qi) :
    gibbsUp q qi * gibbsDown q qi = (1 - o ^ 2) / 4 := by
  have h1 := two_gibbsUp q qi o hs ho
  have hd := two_gibbsDown q qi o hs ho
  have : (2 * gibbsUp q qi) * (2 * gibbsDown q qi) = (1 + o) * (1 - o) := by rw [h1, hd]
  have h4 : (4 : R) ≠ 0 := by
    have := mul_ne_zero h2 h2
    simpa [show (2 : R) * 2 = 4 by norm_num] using this
  rw [eq_div_iff h4]; linear_combination this

end Exponent

/-- **Conjecture (the physical dictionary; no instance).** The vertex amplitude sits on the extremal vector of `N` legs
and the scored value is the uniform-state value: `Q_total · (Gibbs weight)^N = Q_scored · (uniform weight)^N`. -/
class VertexOnExtremalLegs (N : ℕ) (q qi qTotal qScored : R) : Prop where
  scale : qTotal * gibbsUp q qi ^ N = qScored * (1 / 2 : R) ^ N

/-- The dictionary is exactly the `OneSidedVertexNormalised N` scaling `Q_total (2q)^N = Q_scored (q+qi)^N`:
the exponent is the leg count, and is not a consequence of the Gibbs state alone. -/
theorem vertexOnExtremalLegs_iff (N : ℕ) (q qi qTotal qScored : R) (h2 : (2 : R) ≠ 0) (hs : q + qi ≠ 0) :
    VertexOnExtremalLegs N q qi qTotal qScored ↔ qTotal * (2 * q) ^ N = qScored * (q + qi) ^ N := by
  have hA : (q + qi) ^ N ≠ 0 := pow_ne_zero _ hs
  have hB : (2 : R) ^ N ≠ 0 := pow_ne_zero _ h2
  have hu : gibbsUp q qi ^ N * (q + qi) ^ N = q ^ N := by
    rw [← mul_pow]; unfold gibbsUp; rw [div_mul_cancel₀ _ hs]
  have hh : (1 / 2 : R) ^ N * 2 ^ N = 1 := by rw [← mul_pow, one_div_mul_cancel h2, one_pow]
  constructor
  · intro h
    rw [mul_pow]
    linear_combination ((q + qi) ^ N * 2 ^ N) * h.scale + (-(qTotal * 2 ^ N)) * hu + (qScored * (q + qi) ^ N) * hh
  · intro g
    refine ⟨?_⟩
    have h0 : (qTotal * gibbsUp q qi ^ N - qScored * (1 / 2 : R) ^ N) * ((q + qi) ^ N * 2 ^ N) = 0 := by
      rw [mul_pow] at g
      linear_combination g + (qTotal * 2 ^ N) * hu - (qScored * (q + qi) ^ N) * hh
    rcases mul_eq_zero.mp h0 with h | h
    · linear_combination h
    · exact absurd h (mul_ne_zero hA hB)

/-- Gibbs weight of one doublet leg in the up (`true`) or down (`false`) state. -/
def legWeight (b : Bool) (q qi : R) : R := if b then gibbsUp q qi else gibbsDown q qi

/-- **Conjecture (weak vertex = a doublet pair; no instance).** The weak vertex is a 2-dimensional representation, so it lives on two
doublet legs, with leg states `b1`, `b2`: `Q_total · (w b1)(w b2) = Q_scored · (1/2)²`. The leg states are not fixed by the premise. -/
class TwoDoubletLegs (b1 b2 : Bool) (q qi qTotal qScored : R) : Prop where
  scale : qTotal * (legWeight b1 q qi * legWeight b2 q qi) = qScored * (1 / 2 : R) ^ 2

/-- Both legs up (the highest-weight, one-sided choice) is the extremal-vector dictionary with `N = 2`. -/
theorem twoDoublet_up_up_iff (q qi qTotal qScored : R) :
    TwoDoubletLegs true true q qi qTotal qScored ↔ VertexOnExtremalLegs 2 q qi qTotal qScored := by
  constructor
  · intro h; refine ⟨?_⟩; have := h.scale; simp only [legWeight, if_true] at this; rw [← sq] at this; exact this
  · intro h; refine ⟨?_⟩; have := h.scale; simp only [legWeight, if_true]; rw [← sq]; exact this

/-- Both legs down is the same dictionary at the exchanged parameter `q ↔ qi`. -/
theorem twoDoublet_down_down_iff (q qi qTotal qScored : R) :
    TwoDoubletLegs false false q qi qTotal qScored ↔ VertexOnExtremalLegs 2 qi q qTotal qScored := by
  have h := (gibbs_swap q qi).1
  constructor
  · intro hh; refine ⟨?_⟩; have := hh.scale; simp only [legWeight, if_false] at this; rw [← sq] at this
    rw [h]; exact this
  · intro hh; refine ⟨?_⟩; have := hh.scale; rw [h] at this; simp only [legWeight, if_false]; rw [← sq]; exact this

/-- One leg up and one down (the `m = 0` sector, including the singlet): the scaling is bar-even,
`4 Q_total = Q_scored (q+qi)²`, with no handed factor. -/
theorem twoDoublet_mixed_iff (q qi qTotal qScored : R) (hqi : q * qi = 1) (h2 : (2 : R) ≠ 0) (hs : q + qi ≠ 0) :
    TwoDoubletLegs true false q qi qTotal qScored ↔ qTotal * 4 = qScored * (q + qi) ^ 2 := by
  have hw : legWeight true q qi * legWeight false q qi = 1 / (q + qi) ^ 2 := by
    simp only [legWeight, if_true, if_false]; exact singlet_weight q qi hqi hs
  have hs2 : (q + qi) ^ 2 ≠ 0 := pow_ne_zero _ hs
  have h4 : (4 : R) ≠ 0 := by
    have := mul_ne_zero h2 h2
    simpa [show (2 : R) * 2 = 4 by norm_num] using this
  constructor
  · intro h
    have e := h.scale
    rw [hw] at e
    field_simp at e
    linear_combination e
  · intro g
    refine ⟨?_⟩
    rw [hw]
    field_simp
    linear_combination g

/-- K-weight (in units where one doublet leg has weight `±1`) of a pair of leg states. -/
def pairWeight (b1 b2 : Bool) : ℤ := (if b1 then 1 else -1) + (if b2 then 1 else -1)

/-- In `V ⊗ V` the only basis vectors of non-zero weight are the two extremal ones (both legs equal). So a vertex that
carries charge (non-zero weight) is automatically extremal: this is the combinatorial content of the premise that closes D1. -/
theorem charged_pair_extremal (b1 b2 : Bool) : pairWeight b1 b2 ≠ 0 ↔ b1 = b2 := by
  cases b1 <;> cases b2 <;> simp [pairWeight]

/-- The Gibbs weight of a leg pair depends only on its total weight: `q^m/(q+qi)²`. -/
theorem pair_gibbs_up_up (q qi : R) :
    legWeight true q qi * legWeight true q qi = q ^ 2 / (q + qi) ^ 2 := by
  simp only [legWeight, if_true, gibbsUp]; rw [div_mul_div_comm]; ring_nf

theorem pair_gibbs_down_down (q qi : R) :
    legWeight false q qi * legWeight false q qi = qi ^ 2 / (q + qi) ^ 2 := by
  simp only [legWeight, Bool.false_eq_true, if_false, gibbsDown]; rw [div_mul_div_comm]; ring_nf

theorem pair_gibbs_mixed_comm (q qi : R) :
    legWeight true q qi * legWeight false q qi = legWeight false q qi * legWeight true q qi := mul_comm _ _

/-- **Conjecture (singlet projected out; no instance).** The vertex lives on the highest-weight vector of the `q`-symmetric
triplet block (the `q`-antisymmetric singlet is removed), with the uniform reference uniform over that 3-dimensional block:
`Q_total · q²/[3] = Q_scored · (1/3)`, with `[3] = q² + 1 + qi²`. -/
class SymmetricBlockVertex (q qi qTotal qScored : R) : Prop where
  scale : qTotal * (q ^ 2 / (q ^ 2 + 1 + qi ^ 2)) = qScored * (1 / 3 : R)

theorem symmetricBlockVertex_iff (q qi qTotal qScored : R) (h3 : (3 : R) ≠ 0) (hb : q ^ 2 + 1 + qi ^ 2 ≠ 0) :
    SymmetricBlockVertex q qi qTotal qScored ↔ qTotal * (3 * q ^ 2) = qScored * (q ^ 2 + 1 + qi ^ 2) := by
  constructor
  · intro h; have e := h.scale; field_simp at e; linear_combination e
  · intro g; refine ⟨?_⟩; field_simp; linear_combination g

/-- The block factor is the product reading times a bar-even correction: `[3]/(3q²) = ((q+qi)²/(4q²)) · (4[3]/(3(q+qi)²))`. -/
theorem block_factor_eq_product_times_correction (q qi : R) (h3 : (3 : R) ≠ 0) (h4 : (4 : R) ≠ 0)
    (hq : q ≠ 0) (hs : q + qi ≠ 0) :
    (q ^ 2 + 1 + qi ^ 2) / (3 * q ^ 2) =
      ((q + qi) ^ 2 / (4 * q ^ 2)) * (4 * (q ^ 2 + 1 + qi ^ 2) / (3 * (q + qi) ^ 2)) := by
  field_simp

/-- **Conjecture (flat classical limit of the weak fibre; no instance).** The fibre has dimension `n`, and at `q = 1` the braiding is
the flip, so the antisymmetric channel has rank `n(n-1)/2`; axiom 5 (`Λ²V = 1`) makes that rank `1`. The content is the rank count
`n(n-1) = 2`, carried as a hypothesis. Without flatness an `n = 3` fibre with a rank-1 antisymmetric channel exists (PR 12550). -/
class FlatDoubletPremise (n : ℕ) : Prop where
  antisymRank : n * (n - 1) = 2

/-- Under the flat-limit premise the fibre is the doublet. -/
theorem flatDoublet_dim_two (n : ℕ) [h : FlatDoubletPremise n] : n = 2 := by
  have e := h.antisymRank
  have hn : n ≤ 2 := by
    by_contra hc
    have h3 : 3 ≤ n := by omega
    have : 3 * 2 ≤ n * (n - 1) := Nat.mul_le_mul h3 (by omega)
    omega
  have hc : n = 0 ∨ n = 1 ∨ n = 2 := by omega
  rcases hc with rfl | rfl | rfl
  · simp at e
  · simp at e
  · rfl

/-- Conversely `n = 2` satisfies the premise, so the class is consistent and not vacuous. -/
theorem flatDoublet_two : FlatDoubletPremise 2 := ⟨by norm_num⟩

/-- Rank-3 fibre violates it: antisymmetric rank would be `3`, not `1`. -/
theorem flatDoublet_not_three : ¬ FlatDoubletPremise 3 := fun h => by
  have := h.antisymRank; omega

end QOU.Nuclear.GibbsVertexState
