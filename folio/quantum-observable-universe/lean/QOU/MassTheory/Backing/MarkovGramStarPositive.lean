import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Algebra.Order.BigOperators.Group.Finset
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Positivity
import QOU.MassTheory.Backing.FrobeniusGramMatrix

/-!
# `prop:markov-gram-star-positive`

Two results.

1. **The `H₃(q)` star form** (`starGram_psd_kernel`). The Hecke star `T_w ↦ T_{w⁻¹}`
   exchanges `L₊ ↔ L₋` on the normal-form basis, so the star Gram matrix is the Gram
   matrix with those two columns swapped. Over an ordered commutative ring, at the
   Markov parameter `z = q³u`, `(q² + 1) u = 1`, `h = q − q⁻¹`, completing the square
   (`starGram_sum_sq`, an exact certificate) writes `xᵀ S x` as a sum of five squares with
   weights `1, w u², w u², u⁴, (q⁴ + 1) u²` (`w = q⁴ + q² + 1`). So `S` is positive
   semidefinite, and `xᵀ S x = 0` exactly on the line of the antisymmetriser
   `(−q³, q², q², −q, −q, 1)`.
2. **The block step** (`starForm_nonneg_and_kernel`, `star_trace_of_model`): for an
   algebra map to a direct sum of full matrix algebras carrying the star to the
   transpose, a trace `tr = Σ_λ y_λ tr ∘ φ_λ` gives `tr(a a*) = Σ_λ y_λ Σ_{r,s} (A_λ)_{rs}²`;
   it is `≥ 0` when every `y_λ ≥ 0`, and it vanishes exactly when every block with
   `y_λ > 0` vanishes.

NOT proved here: the existence of such a block model for `H_n(q)` (the Hoefsmit
orthogonal form), nor the decimal spectrum at `q₀`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/markov-gram-star-positive.md
-/

set_option autoImplicit false

namespace QOU.MassTheory.Backing.MarkovGramStarPositive

open Matrix Finset

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
variable {ι : Type*} [Fintype ι] {d : ι → Type*} [∀ i, Fintype (d i)]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- `tr(A Aᵀ) = Σ_{r,s} A_{rs}²`. -/
theorem trace_mul_transpose_eq {n : Type*} [Fintype n] (A : Matrix n n R) :
    (A * Aᵀ).trace = ∑ r, ∑ s, A r s ^ 2 := by
  simp [Matrix.trace, Matrix.mul_apply, sq]

/-- The weighted star form `Σ_λ y_λ tr(A_λ A_λᵀ)`. -/
def starForm (y : ι → R) (A : ∀ i, Matrix (d i) (d i) R) : R :=
  ∑ i, y i * (A i * (A i)ᵀ).trace

/-- **Block step.** If every `y_λ ≥ 0` then the star form is `≥ 0`, and it vanishes iff every
block with `y_λ > 0` is zero. -/
theorem starForm_nonneg_and_kernel (y : ι → R) (hy : ∀ i, 0 ≤ y i)
    (A : ∀ i, Matrix (d i) (d i) R) :
    0 ≤ starForm y A ∧ (starForm y A = 0 ↔ ∀ i, 0 < y i → A i = 0) := by
  have hterm : ∀ i, 0 ≤ y i * (A i * (A i)ᵀ).trace := fun i => by
    rw [trace_mul_transpose_eq]
    exact mul_nonneg (hy i) (Finset.sum_nonneg fun r _ => Finset.sum_nonneg fun s _ => sq_nonneg _)
  refine ⟨Finset.sum_nonneg fun i _ => hterm i, ?_⟩
  unfold starForm
  rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => hterm i]
  constructor
  · intro h i hi
    have h0 := h i (Finset.mem_univ i)
    rw [trace_mul_transpose_eq] at h0
    have hs : ∑ r, ∑ s, A i r s ^ 2 = 0 :=
      (mul_eq_zero.mp h0).resolve_left (ne_of_gt hi)
    ext r s
    have hr := (Finset.sum_eq_zero_iff_of_nonneg (fun r _ =>
      Finset.sum_nonneg fun s _ => sq_nonneg (A i r s))).mp hs r (Finset.mem_univ r)
    have hrs := (Finset.sum_eq_zero_iff_of_nonneg (fun s _ => sq_nonneg (A i r s))).mp hr s
      (Finset.mem_univ s)
    simpa using pow_eq_zero_iff (n := 2) (by norm_num) |>.mp hrs
  · intro h i _
    rcases (hy i).lt_or_eq with hi | hi
    · rw [h i hi]; simp
    · rw [← hi, zero_mul]

/-- **Block model.** If `φ : A → ⊕_λ M_{d_λ}(R)` is an algebra map carrying the star to the
transpose, and the trace is `tr = Σ_λ y_λ tr ∘ φ_λ` with every `y_λ ≥ 0`, then
`tr(a a*) ≥ 0`, with equality exactly when `φ_λ(a) = 0` for every `λ` with `y_λ > 0`. -/
theorem star_trace_of_model [∀ i, DecidableEq (d i)] {A : Type*} [Ring A] [Algebra R A]
    (φ : A →ₐ[R] ((i : ι) → Matrix (d i) (d i) R)) (st : A → A)
    (hst : ∀ a i, φ (st a) i = (φ a i)ᵀ) (tr : A → R) (y : ι → R)
    (htr : ∀ a, tr a = ∑ i, y i * (φ a i).trace) (hy : ∀ i, 0 ≤ y i) (a : A) :
    0 ≤ tr (a * st a) ∧ (tr (a * st a) = 0 ↔ ∀ i, 0 < y i → φ a i = 0) := by
  have h : tr (a * st a) = starForm y (fun i => φ a i) := by
    rw [htr]
    simp [starForm, map_mul, Pi.mul_apply, hst]
  rw [h]
  exact starForm_nonneg_and_kernel y hy _

/-! ## The star Gram matrix of `H₃(q)` at the Markov parameter

The Hecke star `T_w ↦ T_{w⁻¹}` fixes `1, σ₀, σ₁, e⁻` and exchanges `L₊ = σ₀σ₁`
with `L₋ = σ₁σ₀`, so on the normal-form basis `b*_j = b_{swap j}` with `swap`
exchanging the indices `3, 4`. The star Gram matrix is `S_ij = tr_M(bᵢ b*_j)`. -/

section H3

open QOU.MassTheory.Backing.FrobeniusGramMatrix

/-- The star Gram matrix `S_ij = tr_M(bᵢ · b_jˣ)` of `H₃(q)`. -/
def starGram {S : Type*} [CommRing S] (z h : S) : Matrix (Fin 6) (Fin 6) S :=
  Matrix.of fun i j => gram z h i (Equiv.swap (3 : Fin 6) 4 j)

/-- The five linear forms of the completed square. -/
def sqForms {S : Type*} [CommRing S] (q u : S) (x : Fin 6 → S) : Fin 5 → S :=
  let z := q ^ 3 * u
  ![x 0 + z * x 1 + z * x 2 + q ^ 6 * u ^ 2 * x 3 + q ^ 6 * u ^ 2 * x 4
      + q ^ 3 * (q ^ 4 + 1) * u ^ 2 * x 5,
    x 1 + z * x 3 + z * x 4 + q ^ 2 * (q ^ 2 - 1) * u * x 5,
    x 2 + z * x 3 + z * x 4 + q ^ 2 * (q ^ 2 - 1) * u * x 5,
    (q ^ 4 + q ^ 2 + 1) * x 3 - q ^ 2 * x 4 + q * (q ^ 4 + 1) * x 5,
    x 4 + q * x 5]

set_option maxHeartbeats 16000000 in
/-- **Completing the square.** At the Markov parameter `z = q³u`, `(q² + 1) u = 1`,
`h = q − q⁻¹`, the star form is a weighted sum of five squares with weights
`1, w u², w u², u⁴, (q⁴ + 1) u²`, where `w = q⁴ + q² + 1`. -/
theorem starGram_sum_sq {S : Type*} [CommRing S] (q qi u : S) (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * u = 1) (x : Fin 6 → S) :
    x ⬝ᵥ (starGram (q ^ 3 * u) (q - qi) *ᵥ x) =
      sqForms q u x 0 ^ 2 + (q ^ 4 + q ^ 2 + 1) * u ^ 2 * sqForms q u x 1 ^ 2
        + (q ^ 4 + q ^ 2 + 1) * u ^ 2 * sqForms q u x 2 ^ 2
        + u ^ 4 * sqForms q u x 3 ^ 2 + (q ^ 4 + 1) * u ^ 2 * sqForms q u x 4 ^ 2 := by
  have hu' : q * u + qi * u = qi := by linear_combination qi * hu - q * u * hq
  simp only [starGram, gram_eq_stated, stated, sqForms, Matrix.mulVec, dotProduct,
    Matrix.of_apply, Fin.sum_univ_six, Equiv.swap_apply_def]
  simp
  linear_combination (-15*q^9*u*(x 5)^2 - 32*q^9*(x 5)^2 + 11*q^8*qi*u*(x 5)^2 + 17*q^8*qi*(x 5)^2 - 14*q^8*u*(x 3)*(x 5) - 14*q^8*u*(x 4)*(x 5) - 24*q^8*(x 3)*(x 5) - 24*q^8*(x 4)*(x 5) - 5*q^7*qi^2*u*(x 5)^2 - 6*q^7*qi^2*(x 5)^2 + 8*q^7*qi*u*(x 3)*(x 5) + 8*q^7*qi*u*(x 4)*(x 5) + 10*q^7*qi*(x 3)*(x 5) + 10*q^7*qi*(x 4)*(x 5) - 6*q^7*u*(x 1)*(x 5) - 6*q^7*u*(x 2)*(x 5) - 3*q^7*u*(x 3)^2 - 6*q^7*u*(x 3)*(x 4) - 3*q^7*u*(x 4)^2 - 9*q^7*u*(x 5)^2 - 8*q^7*(x 1)*(x 5) - 8*q^7*(x 2)*(x 5) - 4*q^7*(x 3)^2 - 8*q^7*(x 3)*(x 4) - 4*q^7*(x 4)^2 - 12*q^7*(x 5)^2 + q^6*qi^3*u*(x 5)^2 + q^6*qi^3*(x 5)^2 - 2*q^6*qi^2*u*(x 3)*(x 5) - 2*q^6*qi^2*u*(x 4)*(x 5) - 2*q^6*qi^2*(x 3)*(x 5) - 2*q^6*qi^2*(x 4)*(x 5) + 2*q^6*qi*u*(x 1)*(x 5) + 2*q^6*qi*u*(x 2)*(x 5) + q^6*qi*u*(x 3)^2 + 2*q^6*qi*u*(x 3)*(x 4) + q^6*qi*u*(x 4)^2 + 3*q^6*qi*u*(x 5)^2 + 2*q^6*qi*(x 1)*(x 5) + 2*q^6*qi*(x 2)*(x 5) + q^6*qi*(x 3)^2 + 2*q^6*qi*(x 3)*(x 4) + q^6*qi*(x 4)^2 + 3*q^6*qi*(x 5)^2 - 2*q^6*u*(x 0)*(x 5) - 2*q^6*u*(x 1)*(x 3) - 2*q^6*u*(x 1)*(x 4) - 2*q^6*u*(x 2)*(x 3) - 2*q^6*u*(x 2)*(x 4) - 4*q^6*u*(x 3)*(x 5) - 4*q^6*u*(x 4)*(x 5) - 2*q^6*(x 0)*(x 5) - 2*q^6*(x 1)*(x 3) - 2*q^6*(x 1)*(x 4) - 2*q^6*(x 2)*(x 3) - 2*q^6*(x 2)*(x 4) - 4*q^6*(x 3)*(x 5) - 4*q^6*(x 4)*(x 5) - 7*q^5*(x 5)^2 + 4*q^4*qi*(x 5)^2 - 6*q^4*(x 3)*(x 5) - 6*q^4*(x 4)*(x 5) - q^3*qi^2*(x 5)^2 + 2*q^3*qi*(x 3)*(x 5) + 2*q^3*qi*(x 4)*(x 5) - q^3*(x 1)^2 - 2*q^3*(x 1)*(x 5) - q^3*(x 2)^2 - 2*q^3*(x 2)*(x 5) - 2*q^3*(x 3)^2 - 2*q^3*(x 3)*(x 4) - 2*q^3*(x 4)^2 - 3*q^3*(x 5)^2) * hu' + (-32*q^8*(x 5)^2 + 17*q^7*qi*(x 5)^2 - 24*q^7*(x 3)*(x 5) - 24*q^7*(x 4)*(x 5) - 6*q^6*qi^2*(x 5)^2 + 10*q^6*qi*(x 3)*(x 5) + 10*q^6*qi*(x 4)*(x 5) - 8*q^6*(x 1)*(x 5) - 8*q^6*(x 2)*(x 5) - 4*q^6*(x 3)^2 - 8*q^6*(x 3)*(x 4) - 4*q^6*(x 4)^2 + 5*q^6*(x 5)^2 + q^5*qi^3*(x 5)^2 - 2*q^5*qi^2*(x 3)*(x 5) - 2*q^5*qi^2*(x 4)*(x 5) + 2*q^5*qi*(x 1)*(x 5) + 2*q^5*qi*(x 2)*(x 5) + q^5*qi*(x 3)^2 + 2*q^5*qi*(x 3)*(x 4) + q^5*qi*(x 4)^2 - 3*q^5*qi*(x 5)^2 - 2*q^5*(x 0)*(x 5) - 2*q^5*(x 1)*(x 3) - 2*q^5*(x 1)*(x 4) - 2*q^5*(x 2)*(x 3) - 2*q^5*(x 2)*(x 4) + 6*q^5*(x 3)*(x 5) + 6*q^5*(x 4)*(x 5) + q^4*qi^2*(x 5)^2 - 2*q^4*qi*(x 3)*(x 5) - 2*q^4*qi*(x 4)*(x 5) + 2*q^4*(x 1)*(x 5) + 2*q^4*(x 2)*(x 5) + q^4*(x 3)^2 + 2*q^4*(x 3)*(x 4) + q^4*(x 4)^2 - 10*q^4*(x 5)^2 + 5*q^3*qi*(x 5)^2 - 8*q^3*(x 3)*(x 5) - 8*q^3*(x 4)*(x 5) - q^2*qi^2*(x 5)^2 + 2*q^2*qi*(x 3)*(x 5) + 2*q^2*qi*(x 4)*(x 5) - q^2*(x 1)^2 - 2*q^2*(x 1)*(x 5) - q^2*(x 2)^2 - 2*q^2*(x 2)*(x 5) - 2*q^2*(x 3)^2 - 2*q^2*(x 3)*(x 4) - 2*q^2*(x 4)^2 + 2*q^2*(x 5)^2 - q*qi*(x 5)^2 + 2*q*(x 3)*(x 5) + 2*q*(x 4)*(x 5) - (x 5)^2) * hq + (-q^12*u^3*(x 5)^2 - 2*q^11*u^3*(x 3)*(x 5) - 2*q^11*u^3*(x 4)*(x 5) - q^10*u^3*(x 3)^2 - 2*q^10*u^3*(x 3)*(x 4) - q^10*u^3*(x 4)^2 - q^10*u^3*(x 5)^2 - q^10*u^2*(x 5)^2 - 2*q^9*u^3*(x 3)*(x 5) - 2*q^9*u^3*(x 4)*(x 5) - 2*q^9*u^2*(x 3)*(x 5) - 2*q^9*u^2*(x 4)*(x 5) - q^8*u^3*(x 3)^2 - 2*q^8*u^3*(x 3)*(x 4) - q^8*u^3*(x 4)^2 - 2*q^8*u^2*(x 1)*(x 5) - 2*q^8*u^2*(x 2)*(x 5) - q^8*u^2*(x 3)^2 - 2*q^8*u^2*(x 3)*(x 4) - q^8*u^2*(x 4)^2 + 15*q^8*u*(x 5)^2 + 32*q^8*(x 5)^2 - 2*q^7*u^3*(x 3)*(x 5) - 2*q^7*u^2*(x 1)*(x 3) - 2*q^7*u^2*(x 1)*(x 4) - 2*q^7*u^2*(x 2)*(x 3) - 2*q^7*u^2*(x 2)*(x 4) + 14*q^7*u*(x 3)*(x 5) + 14*q^7*u*(x 4)*(x 5) + 24*q^7*(x 3)*(x 5) + 24*q^7*(x 4)*(x 5) - 2*q^6*u^3*(x 3)^2 - 2*q^6*u^3*(x 3)*(x 4) - q^6*u^3*(x 4)^2 + 6*q^6*u*(x 1)*(x 5) + 6*q^6*u*(x 2)*(x 5) + 3*q^6*u*(x 3)^2 + 6*q^6*u*(x 3)*(x 4) + 3*q^6*u*(x 4)^2 - 3*q^6*u*(x 5)^2 + 8*q^6*(x 1)*(x 5) + 8*q^6*(x 2)*(x 5) + 4*q^6*(x 3)^2 + 8*q^6*(x 3)*(x 4) + 4*q^6*(x 4)^2 - 5*q^6*(x 5)^2 + 2*q^5*u^3*(x 4)*(x 5) - 2*q^5*u^2*(x 3)*(x 5) + 2*q^5*u*(x 0)*(x 5) + 2*q^5*u*(x 1)*(x 3) + 2*q^5*u*(x 1)*(x 4) + 2*q^5*u*(x 2)*(x 3) + 2*q^5*u*(x 2)*(x 4) - 6*q^5*u*(x 3)*(x 5) - 6*q^5*u*(x 4)*(x 5) + 2*q^5*(x 0)*(x 5) + 2*q^5*(x 1)*(x 3) + 2*q^5*(x 1)*(x 4) + 2*q^5*(x 2)*(x 3) + 2*q^5*(x 2)*(x 4) - 6*q^5*(x 3)*(x 5) - 6*q^5*(x 4)*(x 5) - 2*q^4*u^3*(x 3)^2 - q^4*u^3*(x 4)^2 - q^4*u^3*(x 5)^2 - 2*q^4*u^2*(x 1)*(x 5) - 2*q^4*u^2*(x 2)*(x 5) - 2*q^4*u^2*(x 3)^2 - 2*q^4*u^2*(x 3)*(x 4) - q^4*u^2*(x 4)^2 - q^4*u*(x 1)^2 - 4*q^4*u*(x 1)*(x 5) - q^4*u*(x 2)^2 - 4*q^4*u*(x 2)*(x 5) - 3*q^4*u*(x 3)^2 - 4*q^4*u*(x 3)*(x 4) - 3*q^4*u*(x 4)^2 + 2*q^4*u*(x 5)^2 - 2*q^4*(x 1)*(x 5) - 2*q^4*(x 2)*(x 5) - q^4*(x 3)^2 - 2*q^4*(x 3)*(x 4) - q^4*(x 4)^2 + 10*q^4*(x 5)^2 + 2*q^3*u^3*(x 4)*(x 5) - 2*q^3*u^2*(x 1)*(x 3) - 2*q^3*u^2*(x 1)*(x 4) - 2*q^3*u^2*(x 2)*(x 3) - 2*q^3*u^2*(x 2)*(x 4) + 2*q^3*u^2*(x 3)*(x 5) + 2*q^3*u^2*(x 4)*(x 5) - 2*q^3*u*(x 0)*(x 5) - 2*q^3*u*(x 1)*(x 3) - 2*q^3*u*(x 1)*(x 4) - 2*q^3*u*(x 2)*(x 3) - 2*q^3*u*(x 2)*(x 4) + 4*q^3*u*(x 3)*(x 5) + 4*q^3*u*(x 4)*(x 5) + 8*q^3*(x 3)*(x 5) + 8*q^3*(x 4)*(x 5) - q^2*u^3*(x 3)^2 + 2*q^2*u^3*(x 3)*(x 4) - q^2*u^3*(x 5)^2 + 2*q^2*u^2*(x 1)*(x 5) + 2*q^2*u^2*(x 2)*(x 5) + 2*q^2*u^2*(x 3)*(x 4) - q^2*u^2*(x 5)^2 + 2*q^2*u*(x 1)*(x 5) + 2*q^2*u*(x 2)*(x 5) + q^2*u*(x 3)^2 + 2*q^2*u*(x 3)*(x 4) + q^2*u*(x 4)^2 - 2*q^2*u*(x 5)^2 + q^2*(x 1)^2 + 2*q^2*(x 1)*(x 5) + q^2*(x 2)^2 + 2*q^2*(x 2)*(x 5) + 2*q^2*(x 3)^2 + 2*q^2*(x 3)*(x 4) + 2*q^2*(x 4)^2 - 2*q^2*(x 5)^2 - 2*q*u^3*(x 3)*(x 5) - 2*q*u^2*(x 3)*(x 5) - 2*q*u*(x 3)*(x 5) - 2*q*u*(x 4)*(x 5) - 2*q*(x 3)*(x 5) - 2*q*(x 4)*(x 5) - u^3*(x 3)^2 - u^2*(x 3)^2 - u*(x 1)^2 - u*(x 2)^2 - u*(x 3)^2 - u*(x 4)^2 - (x 1)^2 - (x 2)^2 - (x 3)^2 - (x 4)^2) * hu

/-- The antisymmetriser `(−q³, q², q², −q, −q, 1)` spans the kernel of the star form. -/
theorem starGram_mulVec_radical {S : Type*} [CommRing S] (q qi u : S) (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * u = 1) :
    starGram (q ^ 3 * u) (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 := by
  have hu1 : (q + qi) * (q * u) = 1 := by linear_combination hu + u * hq
  obtain ⟨-, hk0, -⟩ := frobenius_gram_partial q qi (q * u) hq hu1
  have hk : gram (q ^ 3 * u) (q - qi) *ᵥ ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1] = 0 := by
    have e : q ^ 2 * (q * u) = q ^ 3 * u := by ring
    rwa [e] at hk0
  ext i
  have hi := congrFun hk i
  simp only [starGram, Matrix.mulVec, dotProduct, Matrix.of_apply, Fin.sum_univ_six,
    Equiv.swap_apply_def, Pi.zero_apply] at hi ⊢
  simp at hi ⊢
  linear_combination hi

/-- **`prop:markov-gram-star-positive`, the `H₃(q)` case.** Over an ordered commutative
ring, at the Markov parameter `z = q³/(q² + 1)` with `h = q − q⁻¹`, the star Gram form
is positive semidefinite, and it vanishes exactly on the line of the antisymmetriser
`(−q³, q², q², −q, −q, 1)`. -/
theorem starGram_psd_kernel (q qi u : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * u = 1)
    (x : Fin 6 → R) :
    0 ≤ x ⬝ᵥ (starGram (q ^ 3 * u) (q - qi) *ᵥ x) ∧
      (x ⬝ᵥ (starGram (q ^ 3 * u) (q - qi) *ᵥ x) = 0 ↔
        ∃ c : R, x = c • ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1]) := by
  rw [starGram_sum_sq q qi u hq hu x]
  have hw : 0 < q ^ 4 + q ^ 2 + 1 := by positivity
  have hb : 0 < q ^ 4 + 1 := by positivity
  have hu0 : u ≠ 0 := by
    rintro rfl; simp at hu
  have hu2 : 0 < u ^ 2 := by positivity
  have hu4 : 0 < u ^ 4 := by positivity
  have t1 : 0 ≤ (q ^ 4 + q ^ 2 + 1) * u ^ 2 * sqForms q u x 1 ^ 2 := by positivity
  have t2 : 0 ≤ (q ^ 4 + q ^ 2 + 1) * u ^ 2 * sqForms q u x 2 ^ 2 := by positivity
  have t3 : 0 ≤ u ^ 4 * sqForms q u x 3 ^ 2 := by positivity
  have t4 : 0 ≤ (q ^ 4 + 1) * u ^ 2 * sqForms q u x 4 ^ 2 := by positivity
  have t0 : 0 ≤ sqForms q u x 0 ^ 2 := sq_nonneg _
  refine ⟨by linarith, ⟨fun h0 => ?_, fun ⟨c, hc⟩ => ?_⟩⟩
  · have e0 : sqForms q u x 0 ^ 2 = 0 := by linarith
    have e1 : (q ^ 4 + q ^ 2 + 1) * u ^ 2 * sqForms q u x 1 ^ 2 = 0 := by linarith
    have e2 : (q ^ 4 + q ^ 2 + 1) * u ^ 2 * sqForms q u x 2 ^ 2 = 0 := by linarith
    have e3 : u ^ 4 * sqForms q u x 3 ^ 2 = 0 := by linarith
    have e4 : (q ^ 4 + 1) * u ^ 2 * sqForms q u x 4 ^ 2 = 0 := by linarith
    have f0 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp e0
    have f1 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp
      ((mul_eq_zero.mp e1).resolve_left (mul_pos hw hu2).ne')
    have f2 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp
      ((mul_eq_zero.mp e2).resolve_left (mul_pos hw hu2).ne')
    have f3 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp
      ((mul_eq_zero.mp e3).resolve_left hu4.ne')
    have f4 := pow_eq_zero_iff (n := 2) (by norm_num) |>.mp
      ((mul_eq_zero.mp e4).resolve_left (mul_pos hb hu2).ne')
    simp only [sqForms, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val] at f0 f1 f2 f3 f4
    have x4 : x 4 = -q * x 5 := by linear_combination f4
    have x3w : (q ^ 4 + q ^ 2 + 1) * (x 3 + q * x 5) = 0 := by
      linear_combination f3 + q ^ 2 * f4
    have x3 : x 3 = -q * x 5 := by
      have := (mul_eq_zero.mp x3w).resolve_left hw.ne'
      linear_combination this
    have x1 : x 1 = q ^ 2 * x 5 := by
      linear_combination f1 - (q ^ 3 * u) * x3 - (q ^ 3 * u) * x4 + q ^ 2 * x 5 * hu
    have x2 : x 2 = q ^ 2 * x 5 := by
      linear_combination f2 - (q ^ 3 * u) * x3 - (q ^ 3 * u) * x4 + q ^ 2 * x 5 * hu
    have x0 : x 0 = -q ^ 3 * x 5 := by
      linear_combination f0 - (q ^ 3 * u) * x1 - (q ^ 3 * u) * x2
        - q ^ 6 * u ^ 2 * x3 - q ^ 6 * u ^ 2 * x4
        + (q ^ 3 * x 5 * ((q ^ 2 - 1) * u - 1)) * hu
    refine ⟨x 5, ?_⟩
    ext i
    fin_cases i <;> simp [x0, x1, x2, x3, x4] <;> ring
  · rw [← starGram_sum_sq q qi u hq hu x, hc, Matrix.mulVec_smul,
      starGram_mulVec_radical q qi u hq hu, smul_zero, dotProduct_zero]

universe v in
/-- **`prop:markov-gram-star-positive`.** (1) The star Gram form of `H₃(q)` at the Markov
parameter `z = q³u`, `(q² + 1) u = 1`, `h = q − q⁻¹`, over an ordered commutative ring, is
positive semidefinite and vanishes exactly on the line of the antisymmetriser. (2) For any
algebra with a block model carrying the star to the transpose and a trace with weights
`y_λ ≥ 0`, `tr(a a*) ≥ 0`, with equality exactly when `a` vanishes in every block of
positive weight. -/
theorem markov_gram_star_positive :
    (∀ (q qi u : R) (x : Fin 6 → R), q * qi = 1 → (q ^ 2 + 1) * u = 1 →
      0 ≤ x ⬝ᵥ (starGram (q ^ 3 * u) (q - qi) *ᵥ x) ∧
      (x ⬝ᵥ (starGram (q ^ 3 * u) (q - qi) *ᵥ x) = 0 ↔
        ∃ c : R, x = c • ![-q ^ 3, q ^ 2, q ^ 2, -q, -q, 1])) ∧
    (∀ [∀ i, DecidableEq (d i)] (A : Type v) [Ring A] [Algebra R A]
      (φ : A →ₐ[R] ((i : ι) → Matrix (d i) (d i) R)) (st : A → A),
      (∀ a i, φ (st a) i = (φ a i)ᵀ) → ∀ (tr : A → R) (y : ι → R),
      (∀ a, tr a = ∑ i, y i * (φ a i).trace) → (∀ i, 0 ≤ y i) → ∀ a : A,
      0 ≤ tr (a * st a) ∧ (tr (a * st a) = 0 ↔ ∀ i, 0 < y i → φ a i = 0)) :=
  ⟨fun q qi u x hq hu => starGram_psd_kernel q qi u hq hu x,
   by
    intro _ A _ _ φ st hst tr y htr hy a
    exact star_trace_of_model φ st hst tr y htr hy a⟩

end H3

end QOU.MassTheory.Backing.MarkovGramStarPositive
