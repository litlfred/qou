import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Backing for `prop:wedderburn-as-noncomm-fourier`

The narrative proof cites the split semisimplicity of `H_n(q)` at generic `q`
(Geck–Pfeiffer), i.e. the Wedderburn–Artin isomorphism
`𝓕 : H_n(q) ≅ ⨁_l End(S^l)`, and proves the rest. This file proves that rest
on the Fourier side `A = Π_λ M_{d_λ}(R)`, over any commutative ring `R`:

* Step 2: a linear form `τ` on `M_d(R)` with `τ(XY) = τ(YX)` is
  `τ(E₀₀) · Tr` (`trace_form_eq_smul_trace`);
* Step 3: any such trace on `Π_λ M_{d_λ}(R)` is the inverse-Fourier sum
  `τ(x) = Σ_λ p_λ · Tr(x_λ)` with `p_λ = τ(E₀₀ in block λ)`, the block weights
  `P_λ = τ(e_λ)` satisfy `d_λ · p_λ = P_λ` (so `p_λ = P_λ/d_λ` when `d_λ` is
  invertible) and `Σ_λ P_λ = τ(1)`, and the weights `p_λ` are unique
  (`trace_inverse_fourier`);
* Step 5: the two-point case `span{1, σ}`, with `[2]_q = q + q⁻¹` a unit (inverse `s`):
  with
  `P₊ = (z + q⁻¹) s`, `P₋ = (q − z) s`,
  `P₊ + P₋ = 1`, `q P₊ − q⁻¹ P₋ = z` and
  `P₊(aq + b) + P₋(−a q⁻¹ + b) = z a + b` (`two_point_inverse_fourier`).

No division is taken: `1/d_λ` is carried by the relation `d_λ p_λ = P_λ`, and
`1/[2]_q` by the unit hypothesis `[2]_q · s = 1`.

-- Ref: [leitner2026] quantum-observable-universe/mass-archimedean-realisation/wedderburn-as-noncomm-fourier.md
-/

namespace QOU.MassTheory.Backing.WedderburnAsNoncommFourier

open Matrix Finset

variable {K : Type*} [CommRing K]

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

/-- The matrix unit `E₀₀` of the block `λ` (for `0 < d_λ`). -/
def unit00 (hd : ∀ l, 0 < d l) (l : ι) : FourierSide (K := K) d :=
  Pi.single l (single ⟨0, hd l⟩ ⟨0, hd l⟩ 1)

/-- Step 3: the trace is the inverse Fourier sum `τ x = Σ_λ p_λ Tr(x_λ)` with
`p_λ = τ(E₀₀ in block λ)`; the block weights `P_λ = τ(e_λ)` satisfy `d_λ p_λ = P_λ` and sum
to `τ(1)`; and the weights `p_λ` are uniquely determined. -/
theorem trace_inverse_fourier (τ : FourierSide (K := K) d →ₗ[K] K)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (hd : ∀ l, 0 < d l) :
    (∀ x, τ x = ∑ l, τ (unit00 d hd l) * (x l).trace) ∧
      (∀ l, (d l : K) * τ (unit00 d hd l) = τ (idem d l)) ∧
      ∑ l, τ (idem d l) = τ 1 ∧
      (∀ w : ι → K, (∀ x, τ x = ∑ l, w l * (x l).trace) →
        ∀ l, w l = τ (unit00 d hd l)) := by
  -- the block restriction of τ
  let τb : (l : ι) → Matrix (Fin (d l)) (Fin (d l)) K →ₗ[K] K :=
    fun l => τ.comp (LinearMap.single K (fun l => Matrix (Fin (d l)) (Fin (d l)) K) l)
  have hτb : ∀ l (X Y : Matrix (Fin (d l)) (Fin (d l)) K), τb l (X * Y) = τb l (Y * X) := by
    intro l X Y
    simp only [τb, LinearMap.comp_apply, LinearMap.coe_single]
    rw [Pi.single_mul, Pi.single_mul, hτ]
  have hblock : ∀ l (X : Matrix (Fin (d l)) (Fin (d l)) K),
      τb l X = τ (unit00 d hd l) * X.trace := fun l X =>
    trace_form_eq_smul_trace (τb l) (hτb l) ⟨0, hd l⟩ X
  have hsum : ∀ x : FourierSide (K := K) d, x = ∑ l, Pi.single l (x l) :=
    fun x => (Finset.univ_sum_single x).symm
  have hexp : ∀ x, τ x = ∑ l, τ (unit00 d hd l) * (x l).trace := by
    intro x
    conv_lhs => rw [hsum x]
    rw [map_sum]
    exact sum_congr rfl fun l _ => hblock l (x l)
  have hP : ∀ l, (d l : K) * τ (unit00 d hd l) = τ (idem d l) := by
    intro l
    have h := hblock l 1
    have hid : τb l 1 = τ (idem d l) := rfl
    rw [hid, trace_one, Fintype.card_fin] at h
    rw [h, mul_comm]
  refine ⟨hexp, hP, ?_, ?_⟩
  · have h1 : (1 : FourierSide (K := K) d) = ∑ l, idem d l := hsum 1
    rw [h1, map_sum]
  · intro w hw l
    have h := hw (unit00 d hd l)
    rw [sum_eq_single l] at h
    · simp only [unit00, Pi.single_eq_same, trace_single_eq_same, mul_one] at h
      exact h.symm
    · intro μ _ hμ
      simp [unit00, Pi.single_eq_of_ne hμ]
    · intro h; exact absurd (mem_univ l) h

end Spectrum

/-- Step 5: the two-point inverse Fourier sum on `span{1, σ}` reproduces the
vertex factor `z a + b`; `s` is the inverse of `[2]_q = q + qi`. The identities hold for
every `qi` with `q + qi` a unit; the block's case is `qi = q⁻¹`. -/
theorem two_point_inverse_fourier (q qi s z a b : K)
    (hs : (q + qi) * s = 1) :
    let Pp := (z + qi) * s
    let Pm := (q - z) * s
    Pp + Pm = 1 ∧ q * Pp - qi * Pm = z ∧
      Pp * (a * q + b) + Pm * (-a * qi + b) = z * a + b := by
  intro Pp Pm
  simp only [Pp, Pm]
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hs
  · linear_combination z * hs
  · linear_combination (z * a + b) * hs

end QOU.MassTheory.Backing.WedderburnAsNoncommFourier
