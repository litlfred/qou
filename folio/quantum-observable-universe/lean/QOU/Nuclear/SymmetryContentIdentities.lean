import Mathlib.Algebra.Field.Basic
import MathlibContrib.QuantumAlgebra.YoungDiagramCells
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Content-sum identities behind the isospin symmetry-term leads (bean qou-8d6i)

Structural, sorry-free identities only. No empirical number appears. What these do NOT prove:
that any Hecke full-twist, Majorana or Kostant operator is the nuclear symmetry term, or that
its `1/A` normalisation holds (strategy-file Critique 1). Those stay readings, not stated here.

1. `contentSum` of a box set, and its sign flip under transposition (`contentSum_swap`).
2. Two-row content `C(A/2+T, A/2-T) = A^2/4 - A + T(T+1)` (`twoRow_content`).
3. Four-row content for the Wigner-favoured partition (`fourRow_content`).
4. Weighted Cauchy-Schwarz: `(sum q)^2 <= (sum w q^2)(sum 1/w)` (`sq_sum_le_weighted`), the
   harmonic-versus-arithmetic stiffness bound used by the coordination reading.
-/

namespace QOU.Nuclear.SymmetryContentIdentities

open Finset

/-- Content of a box `(row, col)`. -/
@[deprecated QOU.MathlibExt.YoungDiagramCells.content (since := "2026-12-30")]
def content (p : ℤ × ℤ) : ℤ := p.2 - p.1

/-- Content sum of a finite set of boxes. -/
def contentSum (s : Finset (ℤ × ℤ)) : ℤ := ∑ p ∈ s, content p

/-- Transposition negates the content sum, for every box set (hence every Young diagram). -/
theorem contentSum_swap (s : Finset (ℤ × ℤ)) :
    contentSum (s.image Prod.swap) = - contentSum s := by
  unfold contentSum
  rw [Finset.sum_image (fun a _ b _ h => Prod.swap_injective h)]
  rw [← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl ?_
  intro p _
  simp [content]

section Ring
variable {R : Type*} [CommRing R]

/-- Doubled content of a row of length `m` in row `r`: `2 * (m(m+1)/2 - r m) = m(m+1) - 2 r m`.
Doubling keeps everything division-free over a generic commutative ring. -/
def rowContent2 (r m : R) : R := m * (m + 1) - 2 * r * m

/-- Two-row diagram `(a+T, a-T)` with `A = 2a`: doubled content `2a^2 - 4a + 2T(T+1)`
(content `A^2/4 - A + T(T+1)`); only `T(T+1)` varies along an isobar. -/
theorem twoRow_content (a T : R) :
    rowContent2 1 (a + T) + rowContent2 2 (a - T) = 2 * a ^ 2 - 4 * a + 2 * (T * (T + 1)) := by
  unfold rowContent2; ring

/-- Four-row diagram `(b+s, b+s, b-s, b-s)` with `A = 4b`, `T = 2s`: doubled content
`4b^2 - 16b + 4s^2 + 8s` (content `A^2/8 - 2A + T(T+4)/2`). -/
theorem fourRow_content (b s : R) :
    rowContent2 1 (b + s) + rowContent2 2 (b + s) + rowContent2 3 (b - s) + rowContent2 4 (b - s)
      = 4 * b ^ 2 - 16 * b + 4 * s ^ 2 + 8 * s := by
  unfold rowContent2; ring

/-- The T-dependence of the two-row doubled content, after subtracting the `T = 0` value, is `2 T(T+1)`. -/
theorem twoRow_content_sub (a T : R) :
    (rowContent2 1 (a + T) + rowContent2 2 (a - T))
      - (rowContent2 1 a + rowContent2 2 a) = 2 * (T * (T + 1)) := by
  unfold rowContent2; ring

end Ring

section Ordered
variable {F : Type*} [Semifield F] [LinearOrder F] [IsStrictOrderedRing F] [ExistsAddOfLE F]

/-- Weighted Cauchy-Schwarz: for positive weights `w`, `(sum q)^2 <= (sum w q^2)(sum 1/w)`.
Equality holds exactly at `q i ∝ 1/w i`, the equilibrated charge. -/
theorem sq_sum_le_weighted {ι : Type*} (s : Finset ι) (w q : ι → F) (hw : ∀ i ∈ s, 0 < w i)
    (hs : s.Nonempty) :
    (∑ i ∈ s, q i) ^ 2 ≤ (∑ i ∈ s, w i * q i ^ 2) * (∑ i ∈ s, 1 / w i) := by
  have hg : ∀ i ∈ s, 0 < 1 / w i := fun i hi => one_div_pos.mpr (hw i hi)
  have hsum : 0 < ∑ i ∈ s, 1 / w i := Finset.sum_pos hg hs
  have h := Finset.sq_sum_div_le_sum_sq_div s q hg
  have e : ∀ i ∈ s, q i ^ 2 / (1 / w i) = w i * q i ^ 2 := by
    intro i hi
    have := (hw i hi).ne'
    rw [div_div_eq_mul_div, div_one, mul_comm]
  rw [Finset.sum_congr rfl e, div_le_iff₀ hsum] at h
  exact h


omit [ExistsAddOfLE F] in
/-- Equality case: the equilibrated charge `q i = c / w i` saturates the bound, so the minimum
stiffness-weighted energy at fixed total charge `Q = c * sum 1/w` is `Q^2 / sum 1/w` (harmonic mean). -/
theorem weighted_equality {ι : Type*} (s : Finset ι) (w : ι → F) (hw : ∀ i ∈ s, 0 < w i) (c : F) :
    (∑ i ∈ s, c / w i) ^ 2 = (∑ i ∈ s, w i * (c / w i) ^ 2) * (∑ i ∈ s, 1 / w i) := by
  have e : ∀ i ∈ s, w i * (c / w i) ^ 2 = c ^ 2 * (1 / w i) := by
    intro i hi
    have h0 := (hw i hi).ne'
    rw [div_pow, one_div, pow_two (w i), mul_div_assoc', mul_comm (w i) (c ^ 2),
      mul_div_mul_right _ _ h0, div_eq_mul_inv]
  have e2 : ∀ i ∈ s, c / w i = c * (1 / w i) := fun i _ => by ring
  rw [Finset.sum_congr rfl e, Finset.sum_congr rfl e2, ← Finset.mul_sum, ← Finset.mul_sum]
  ring

/-- READING (Conditional, no instance): the local isovector stiffness of a site is proportional to its
FCC coordination, `w i = z i / 12`, with the charge allowed to relax (Kron reduction). Under it the
symmetry coefficient carries the harmonic mean `F_harm = (mean 12/z)^-1`, never above the arithmetic mean.
Nothing here derives the proportionality or the overall scale `J0`. -/
class CoordinationStiffnessReading {ι : Type*} (s : Finset ι) (z : ι → F) : Prop where
  positive : ∀ i ∈ s, 0 < z i
  nonempty : s.Nonempty

/-- Under the reading, harmonic mean of `z/12` is at most the arithmetic mean (Cauchy-Schwarz with q = 1). -/
theorem harmonic_le_arithmetic {ι : Type*} (s : Finset ι) (z : ι → F)
    [h : CoordinationStiffnessReading s z] :
    (s.card : F) ^ 2 ≤ (∑ i ∈ s, z i) * (∑ i ∈ s, 1 / z i) := by
  have := sq_sum_le_weighted s z (fun _ => (1 : F)) h.positive h.nonempty
  simpa using this

end Ordered

section OrderedRing
variable {F : Type*} [CommRing F] [LinearOrder F] [IsStrictOrderedRing F]

/-- HYPOTHESIS (Conditional, no instance): the pair weight multiplying the central log-twist is extensive,
`A * alpha A = c` for one positive constant `c` (i.e. `alpha A = c / A`, written division-free). The Hecke
tower itself does not derive this: the raw content sum is `O(A^2)`, and the `1/A` is a modelling
normalisation (strategy file Critique 1). -/
class ExtensivePairWeight (alpha : ℕ → F) : Prop where
  extensive_bulk : ∃ c : F, 0 < c ∧ ∀ A : ℕ, 1 ≤ A → (A : F) * alpha A = c

/-- Conditional on `ExtensivePairWeight`: `A * alpha A * (4 * content)` equals `c (A^2 - 4A) + 4 c T(T+1)`,
i.e. `alpha * content = c (A/4 - 1) + (c/A) T(T+1)` multiplied through by `4A`... written without division:
`A * (alpha A * (A^2 - 4A + 4 T(T+1))) = c * (A^2 - 4A) + 4 c T(T+1)`. -/
theorem weighted_twoRow_content (alpha : ℕ → F) [h : ExtensivePairWeight alpha]
    (A : ℕ) (hA : 1 ≤ A) (T : F) :
    ∃ c : F, 0 < c ∧
      (A : F) * (alpha A * ((A : F) ^ 2 - 4 * A + 4 * (T * (T + 1)))) =
        c * ((A : F) ^ 2 - 4 * A) + 4 * c * (T * (T + 1)) := by
  obtain ⟨c, hc, hα⟩ := h.extensive_bulk
  refine ⟨c, hc, ?_⟩
  have := hα A hA
  linear_combination ((A : F) ^ 2 - 4 * A + 4 * (T * (T + 1))) * this

/-- Conditional on `ExtensivePairWeight`: the four-row isospin part `T(T+4)` is weighted by `c / A`:
`A * (alpha A * (T (T+4))) = c * (T (T+4))`. -/
theorem weighted_fourRow_isospin (alpha : ℕ → F) [h : ExtensivePairWeight alpha]
    (A : ℕ) (hA : 1 ≤ A) (T : F) :
    ∃ c : F, 0 < c ∧ (A : F) * (alpha A * (T * (T + 4))) = c * (T * (T + 4)) := by
  obtain ⟨c, hc, hα⟩ := h.extensive_bulk
  refine ⟨c, hc, ?_⟩
  have := hα A hA
  linear_combination (T * (T + 4)) * this

end OrderedRing

end QOU.Nuclear.SymmetryContentIdentities
