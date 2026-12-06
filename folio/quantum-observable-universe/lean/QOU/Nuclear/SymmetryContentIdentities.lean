import Mathlib.Algebra.Field.Basic
import Mathlib.Algebra.CharZero.Defs
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith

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

section Field
variable {R : Type*} [Field R] [CharZero R]

/-- Content of a row of length `m` in row `r`: `m(m+1)/2 - r m`. -/
def rowContent (r m : R) : R := m * (m + 1) / 2 - r * m

/-- Two-row diagram `(A/2+T, A/2-T)`: content `A^2/4 - A + T(T+1)`; only `T(T+1)` varies along an isobar. -/
theorem twoRow_content (A T : R) :
    rowContent 1 (A / 2 + T) + rowContent 2 (A / 2 - T) = A ^ 2 / 4 - A + T * (T + 1) := by
  unfold rowContent; ring

/-- Four-row diagram `(A/4+T/2, A/4+T/2, A/4-T/2, A/4-T/2)`: content `A^2/8 - 2A + T(T+4)/2`. -/
theorem fourRow_content (A T : R) :
    rowContent 1 (A / 4 + T / 2) + rowContent 2 (A / 4 + T / 2)
      + rowContent 3 (A / 4 - T / 2) + rowContent 4 (A / 4 - T / 2)
      = A ^ 2 / 8 - 2 * A + T * (T + 4) / 2 := by
  unfold rowContent; ring

/-- The T-dependence of the two-row content, after subtracting the `T = 0` value, is `T(T+1)`. -/
theorem twoRow_content_sub (A T : R) :
    (rowContent 1 (A / 2 + T) + rowContent 2 (A / 2 - T))
      - (rowContent 1 (A / 2) + rowContent 2 (A / 2)) = T * (T + 1) := by
  unfold rowContent; ring

end Field

section Ordered
variable {F : Type*} [Field F] [LinearOrder F] [IsStrictOrderedRing F]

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
    field_simp
  rw [Finset.sum_congr rfl e, div_le_iff₀ hsum] at h
  exact h


/-- Equality case: the equilibrated charge `q i = c / w i` saturates the bound, so the minimum
stiffness-weighted energy at fixed total charge `Q = c * sum 1/w` is `Q^2 / sum 1/w` (harmonic mean). -/
theorem weighted_equality {ι : Type*} (s : Finset ι) (w : ι → F) (hw : ∀ i ∈ s, 0 < w i) (c : F) :
    (∑ i ∈ s, c / w i) ^ 2 = (∑ i ∈ s, w i * (c / w i) ^ 2) * (∑ i ∈ s, 1 / w i) := by
  have e : ∀ i ∈ s, w i * (c / w i) ^ 2 = c ^ 2 * (1 / w i) := by
    intro i hi
    have := (hw i hi).ne'
    field_simp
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

/-- HYPOTHESIS (Conditional, no instance): the pair weight multiplying the central log-twist is extensive,
`alpha A = c / A` for one positive constant `c`. The Hecke tower itself does not derive this: the raw
content sum is `O(A^2)`, and the `1/A` is a modelling normalisation (strategy file Critique 1). -/
class ExtensivePairWeight (alpha : ℕ → F) : Prop where
  extensive_bulk : ∃ c : F, 0 < c ∧ ∀ A : ℕ, 1 ≤ A → alpha A = c / A

/-- Conditional on `ExtensivePairWeight`: the weighted two-row content is `c (A/4 - 1)` plus `(c/A) T(T+1)`. -/
theorem weighted_twoRow_content (alpha : ℕ → F) [h : ExtensivePairWeight alpha]
    (A : ℕ) (hA : 1 ≤ A) (T : F) :
    ∃ c : F, 0 < c ∧
      alpha A * ((A : F) ^ 2 / 4 - A + T * (T + 1)) = c * ((A : F) / 4 - 1) + c / A * (T * (T + 1)) := by
  obtain ⟨c, hc, hα⟩ := h.extensive_bulk
  refine ⟨c, hc, ?_⟩
  have hA' : (A : F) ≠ 0 := by
    have : (0 : F) < A := by exact_mod_cast hA
    exact this.ne'
  rw [hα A hA]
  field_simp

/-- Conditional on `ExtensivePairWeight`: the four-row conjugate content gives `-(c/(2A)) T(T+4)` for the
isospin-dependent part. -/
theorem weighted_fourRow_isospin (alpha : ℕ → F) [h : ExtensivePairWeight alpha]
    (A : ℕ) (hA : 1 ≤ A) (T : F) :
    ∃ c : F, 0 < c ∧ alpha A * (-(1 / 2 : F) * (T * (T + 4))) = -(c / (2 * A)) * (T * (T + 4)) := by
  obtain ⟨c, hc, hα⟩ := h.extensive_bulk
  refine ⟨c, hc, ?_⟩
  have hA' : (A : F) ≠ 0 := by
    have : (0 : F) < A := by exact_mod_cast hA
    exact this.ne'
  rw [hα A hA]
  field_simp

end Ordered

end QOU.Nuclear.SymmetryContentIdentities
