import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Backing for `prop:wedderburn-as-noncomm-fourier`

The narrative proof cites the split semisimplicity of `H_n(q)` at generic `q`
(Geck–Pfeiffer), i.e. the Wedderburn–Artin isomorphism
`𝓕 : H_n(q) ≅ ⨁_l End(S^l)`, and proves the rest. This file proves that rest
on the Fourier side `A = Π_λ M_{d_λ}(K)`:

* Step 2: a linear form `τ` on `M_d(K)` with `τ(XY) = τ(YX)` is
  `τ(E₀₀) · Tr` (`trace_form_eq_smul_trace`);
* Step 3: any such trace on `Π_λ M_{d_λ}(K)` is the inverse-Fourier sum
  `τ(x) = Σ_λ P_λ · Tr(x_λ)/d_λ` with `P_λ = τ(e_λ)`, `Σ_λ P_λ = τ(1)`, and the
  weights are unique (`trace_inverse_fourier`);
* Step 5: the two-point case `span{1, σ}`: with
  `P₊ = (z + q⁻¹)/(q + q⁻¹)`, `P₋ = (q − z)/(q + q⁻¹)`,
  `P₊ + P₋ = 1`, `q P₊ − q⁻¹ P₋ = z` and
  `P₊(aq + b) + P₋(−a q⁻¹ + b) = z a + b` (`two_point_inverse_fourier`).

`K` is a field because the weights divide by `d_λ` and by `q + q⁻¹`.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/wedderburn-as-noncomm-fourier.md
-/

namespace QOU.MassTheory.Backing.WedderburnAsNoncommFourier

open Matrix Finset

variable {K : Type*} [Field K]

section Block

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- Step 2: a trace-like linear form on a matrix algebra is a multiple of the
matrix trace. -/
theorem trace_form_eq_smul_trace (τ : Matrix n n K →ₗ[K] K)
    (hτ : ∀ X Y, τ (X * Y) = τ (Y * X)) (i₀ : n) (X : Matrix n n K) :
    τ X = τ (single i₀ i₀ 1) * X.trace := by
  have hoff : ∀ i j, i ≠ j → τ (single i j (1 : K)) = 0 := by
    intro i j hij
    have h1 : single i i (1 : K) * single i j 1 = single i j 1 := by
      rw [single_mul_single_same, mul_one]
    have h2 : single i j (1 : K) * single i i 1 = 0 := by
      simp [Ne.symm hij]
    have := hτ (single i i (1 : K)) (single i j 1)
    rw [h1, h2, map_zero] at this
    exact this
  have hdiag : ∀ i, τ (single i i (1 : K)) = τ (single i₀ i₀ 1) := by
    intro i
    have h1 : single i i₀ (1 : K) * single i₀ i 1 = single i i 1 := by
      rw [single_mul_single_same, mul_one]
    have h2 : single i₀ i (1 : K) * single i i₀ 1 = single i₀ i₀ 1 := by
      rw [single_mul_single_same, mul_one]
    rw [← h1, hτ, h2]
  have hsc : ∀ (i j : n) (a : K), single i j a = a • single i j (1 : K) := by
    intro i j a; rw [smul_single, smul_eq_mul, mul_one]
  conv_lhs => rw [matrix_eq_sum_single X]
  rw [map_sum, trace, mul_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [map_sum, sum_eq_single i]
  · rw [hsc, map_smul, smul_eq_mul, hdiag, diag_apply, mul_comm]
  · intro j _ hji
    rw [hsc, map_smul, hoff i j (Ne.symm hji), smul_zero]
  · intro h; exact absurd (mem_univ i) h

end Block

section Spectrum

variable {ι : Type*} [Fintype ι] [DecidableEq ι] (d : ι → ℕ)

/-- The Fourier side `Π_λ M_{d_λ}(K)`. -/
abbrev FourierSide := (l : ι) → Matrix (Fin (d l)) (Fin (d l)) K

/-- The central idempotent `e_λ` of the block `λ`. -/
def idem (l : ι) : FourierSide (K := K) d := Pi.single l 1

/-- Step 3: the trace is the inverse Fourier sum with weights `P_λ = τ(e_λ)`;
the weights sum to `τ(1)` and are uniquely determined. -/
theorem trace_inverse_fourier (τ : FourierSide (K := K) d →ₗ[K] K)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hd : ∀ l, (d l : K) ≠ 0) :
    (∀ x, τ x = ∑ l, τ (idem d l) * (x l).trace / (d l : K)) ∧
      ∑ l, τ (idem d l) = τ 1 ∧
      (∀ w : ι → K, (∀ x, τ x = ∑ l, w l * (x l).trace / (d l : K)) →
        ∀ l, w l = τ (idem d l)) := by
  -- the block restriction of τ
  let τb : (l : ι) → Matrix (Fin (d l)) (Fin (d l)) K →ₗ[K] K :=
    fun l => τ.comp (LinearMap.single K (fun l => Matrix (Fin (d l)) (Fin (d l)) K) l)
  have hτb : ∀ l (X Y : Matrix (Fin (d l)) (Fin (d l)) K), τb l (X * Y) = τb l (Y * X) := by
    intro l X Y
    simp only [τb, LinearMap.comp_apply, LinearMap.coe_single]
    rw [Pi.single_mul, Pi.single_mul, hτ]
  have hpos : ∀ l, 0 < d l := by
    intro l; rcases Nat.eq_zero_or_pos (d l) with h | h
    · exact absurd (by rw [h]; simp) (hd l)
    · exact h
  have hblock : ∀ l (X : Matrix (Fin (d l)) (Fin (d l)) K),
      τb l X = τ (idem d l) * X.trace / (d l : K) := by
    intro l X
    have h1 := trace_form_eq_smul_trace (τb l) (hτb l) ⟨0, hpos l⟩ X
    have h2 := trace_form_eq_smul_trace (τb l) (hτb l) ⟨0, hpos l⟩ 1
    have hid : τb l 1 = τ (idem d l) := rfl
    rw [hid, trace_one, Fintype.card_fin] at h2
    rw [h1, h2]
    field_simp [hd l]
  have hsum : ∀ x : FourierSide (K := K) d, x = ∑ l, Pi.single l (x l) :=
    fun x => (Finset.univ_sum_single x).symm
  have hexp : ∀ x, τ x = ∑ l, τ (idem d l) * (x l).trace / (d l : K) := by
    intro x
    conv_lhs => rw [hsum x]
    rw [map_sum]
    exact sum_congr rfl fun l _ => hblock l (x l)
  refine ⟨hexp, ?_, ?_⟩
  · rw [hexp 1]
    refine sum_congr rfl fun l _ => ?_
    rw [Pi.one_apply, trace_one, Fintype.card_fin]
    field_simp [hd l]
  · intro w hw l
    have h := hw (idem d l)
    rw [sum_eq_single l] at h
    · simp only [idem, Pi.single_eq_same, trace_one, Fintype.card_fin] at h
      rw [idem, h]; field_simp [hd l]
    · intro μ _ hμ
      simp [idem, Pi.single_eq_of_ne hμ]
    · intro h; exact absurd (mem_univ l) h

end Spectrum

/-- Step 5: the two-point inverse Fourier sum on `span{1, σ}` reproduces the
vertex factor `z a + b`. -/
theorem two_point_inverse_fourier (q z a b : K) (h2 : q + q⁻¹ ≠ 0) :
    let Pp := (z + q⁻¹) / (q + q⁻¹)
    let Pm := (q - z) / (q + q⁻¹)
    Pp + Pm = 1 ∧ q * Pp - q⁻¹ * Pm = z ∧
      Pp * (a * q + b) + Pm * (-a * q⁻¹ + b) = z * a + b := by
  intro Pp Pm
  simp only [Pp, Pm]
  generalize q⁻¹ = r at h2 ⊢
  refine ⟨?_, ?_, ?_⟩
  · rw [← add_div, div_eq_one_iff_eq h2]; ring
  · rw [mul_div_assoc', mul_div_assoc', div_sub_div_same, div_eq_iff h2]; ring
  · rw [div_mul_eq_mul_div, div_mul_eq_mul_div, ← add_div, div_eq_iff h2]; ring

end QOU.MassTheory.Backing.WedderburnAsNoncommFourier
