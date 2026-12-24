import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.LinearAlgebra.Pi
import Mathlib.Algebra.BigOperators.Pi
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring
import BraidKnotOctonion.JonesMarkovTraceAllStrands

/-!
# Backing for `prop:wedderburn-as-noncomm-fourier`

`hecke_inverse_fourier` is the statement: on `H_{n+1}(q)` over `ℂ`, `q` not a root of unity, every
Markov trace is the inverse Fourier sum over the blocks, with unique weights.
`markov_trace_inverse_fourier` is the same without division over any commutative ring in which the
blocks separate. The isomorphism onto the matrix blocks is
`QOU.SchurWeyl.heckeProductOf_bijective`. The rest is on the Fourier side `Π_λ M_{d_λ}(R)`:

* Step 2: a linear form `τ` on `M_d(R)` with `τ(XY) = τ(YX)` is
  `τ(E₀₀) · Tr` (`trace_form_eq_smul_trace`);
* Step 3: any such trace on `Π_λ M_{d_λ}(R)` is the inverse-Fourier sum
  `τ(x) = Σ_λ p_λ · Tr(x_λ)` with `p_λ = τ(E₀₀ in block λ)`, the block weights
  `P_λ = τ(e_λ)` satisfy `d_λ · p_λ = P_λ` (so `p_λ = P_λ/d_λ` when `d_λ` is
  invertible) and `Σ_λ P_λ = τ(1)`, and the weights `p_λ` are unique
  (`trace_inverse_fourier`);
* Example: the two-point case `span{1, σ}`, with `[2]_q = q + q⁻¹` a unit (inverse `s`):
  with
  `P₊ = (z + q⁻¹) s`, `P₋ = (q − z) s`,
  `P₊ + P₋ = 1`, `q P₊ − q⁻¹ P₋ = z` and
  `P₊(aq + b) + P₋(−a q⁻¹ + b) = z a + b` (`two_point_inverse_fourier`).

Over a ring no division is taken: `1/d_λ` is carried by the relation `d_λ p_λ = P_λ`, and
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

variable {ι : Type*} [Fintype ι] [DecidableEq ι] {n : ι → Type*} [∀ l, Fintype (n l)]
  [∀ l, DecidableEq (n l)]

variable (K n) in
/-- The Fourier side `Π_λ M_{d_λ}(K)`, the block `λ` indexed by any finite type `n λ`. -/
abbrev FourierSide := (l : ι) → Matrix (n l) (n l) K

/-- The central idempotent `e_λ` of the block `λ`. -/
def idem (l : ι) : FourierSide K n := Pi.single l 1

/-- The matrix unit of the block `λ` at the diagonal place `i₀ λ`. -/
def unit00 (i₀ : ∀ l, n l) (l : ι) : FourierSide K n :=
  Pi.single l (single (i₀ l) (i₀ l) 1)

/-- Step 3: the trace is the inverse Fourier sum `τ x = Σ_λ p_λ Tr(x_λ)` with
`p_λ = τ(E₀₀ in block λ)`; the block weights `P_λ = τ(e_λ)` satisfy `d_λ p_λ = P_λ` and sum
to `τ(1)`; and the weights `p_λ` are uniquely determined. -/
theorem trace_inverse_fourier (τ : FourierSide K n →ₗ[K] K)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) (i₀ : ∀ l, n l) :
    (∀ x, τ x = ∑ l, τ (unit00 i₀ l) * (x l).trace) ∧
      (∀ l, (Fintype.card (n l) : K) * τ (unit00 i₀ l) = τ (idem l)) ∧
      ∑ l, τ (idem l) = τ 1 ∧
      (∀ w : ι → K, (∀ x, τ x = ∑ l, w l * (x l).trace) →
        ∀ l, w l = τ (unit00 i₀ l)) := by
  have hblock : ∀ l X, τ (Pi.single l X) = τ (unit00 i₀ l) * X.trace := fun l X =>
    trace_form_eq_smul_trace (τ.comp (LinearMap.single K (fun l => Matrix (n l) (n l) K) l)) (fun X Y => by
      simp only [LinearMap.comp_apply, LinearMap.coe_single]
      rw [Pi.single_mul, Pi.single_mul, hτ]) (i₀ l) X
  refine ⟨fun x => ?_, fun l => ?_, ?_, fun w hw l => ?_⟩
  · conv_lhs => rw [← Finset.univ_sum_single x, map_sum]
    exact sum_congr rfl fun l _ => hblock l (x l)
  · rw [idem, hblock, trace_one, mul_comm]
  · rw [← map_sum]
    exact congrArg τ (Finset.univ_sum_single (1 : FourierSide K n))
  · have h := hw (unit00 i₀ l)
    rw [sum_eq_single l (fun μ _ hμ => by simp [unit00, Pi.single_eq_of_ne hμ])
      (fun h => absurd (mem_univ l) h)] at h
    simpa [unit00] using h.symm

end Spectrum

/-- Example: the two-point inverse Fourier sum on `span{1, σ}` reproduces the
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

/-! ## The Hecke algebra -/

section Hecke

open QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.Mathlib

variable {R : Type*} [CommRing R]

/-- **The Markov trace is an inverse Fourier sum on `H_{n+1}(q)`**, over a commutative ring in which
the blocks separate. `F` is the Fourier transform `β ↦ (ρ_λ(β))_λ`, an isomorphism onto the product
of the matrix algebras. -/
theorem markov_trace_inverse_fourier {q qi z : R} (hqi : q * qi = 1) (hq2 : GenericUnits q) (n : ℕ)
    (hsep : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m))
    (T : HeckeCoset.MarkovTraceFamily R q qi z) :
    ∃ p : Nat.Partition (n + 1) → R,
      (∀ β, T.tr n β = ∑ lam, p lam * (heckeWedderburnOf q qi hqi hq2 n hsep β lam).trace) ∧
      (∀ lam, (Fintype.card (StandardYoungTableau (partitionShape lam)) : R) * p lam
        = T.tr n ((heckeWedderburnOf q qi hqi hq2 n hsep).symm (Pi.single lam 1))) ∧
      ∑ lam, T.tr n ((heckeWedderburnOf q qi hqi hq2 n hsep).symm (Pi.single lam 1)) = 1 ∧
      ∀ w : Nat.Partition (n + 1) → R,
        (∀ β, T.tr n β = ∑ lam, w lam * (heckeWedderburnOf q qi hqi hq2 n hsep β lam).trace) →
          w = p := by
  set F := heckeWedderburnOf q qi hqi hq2 n hsep
  obtain ⟨h1, h2, h3, h4⟩ := trace_inverse_fourier ((T.tr n).comp F.symm.toLinearMap) (fun x y => by
    simp only [LinearMap.comp_apply, AlgEquiv.toLinearMap_apply, map_mul]
    exact T.tr_cyclic n _ _) fun _ => Nonempty.some inferInstance
  refine ⟨_, fun β => ?_, h2, h3.trans ?_, fun w hw => funext (h4 w fun x => ?_)⟩
  · simpa using h1 (F β)
  · simp [T.tr_one]
  · simpa using hw (F.symm x)

/-- **`prop:wedderburn-as-noncomm-fourier`.** Let `q ∈ ℂ`, `q ≠ 0`, not be a root of unity. The
seminormal representations on `S^λ`, the space with basis the standard tableaux of shape `λ`, give
an isomorphism `F` of `H_{n+1}(q)` onto `∏_λ End(S^λ)`. With `P_λ = tr(e_λ)`, `e_λ` the central
idempotent of the block `λ` and `d_λ` its dimension, every Markov trace is
`tr(β) = ∑_λ (P_λ / d_λ) Tr F(β)_λ`; the weights sum to `1` and are the only ones. -/
theorem hecke_inverse_fourier {q : ℂ} (hq0 : q ≠ 0) (hq2 : NotRootOfUnity q) {z : ℂ}
    (T : HeckeCoset.MarkovTraceFamily ℂ q q⁻¹ z) (n : ℕ) :
    ∃ F : Hecke ℂ q q⁻¹ n ≃ₐ[ℂ] ((lam : Nat.Partition (n + 1)) →
        Module.End ℂ (StandardYoungTableau (partitionShape lam) → ℂ)),
      (∀ β lam, F β lam = toLin' (SeminormalRep.seminormalRepOf q q⁻¹ (mul_inv_cancel₀ hq0)
        (notRootOfUnity_iff_genericUnits.1 hq2) n (partitionShape_card_succ lam) β)) ∧
      (∀ β, T.tr n β = ∑ lam, T.tr n (F.symm (Pi.single lam 1))
        / Fintype.card (StandardYoungTableau (partitionShape lam))
          * LinearMap.trace ℂ _ (F β lam)) ∧
      ∑ lam, T.tr n (F.symm (Pi.single lam 1)) = 1 ∧
      ∀ w : Nat.Partition (n + 1) → ℂ,
        (∀ β, T.tr n β = ∑ lam, w lam
          / Fintype.card (StandardYoungTableau (partitionShape lam))
            * LinearMap.trace ℂ _ (F β lam)) →
        ∀ lam, w lam = T.tr n (F.symm (Pi.single lam 1)) := by
  have hsep : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
      ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m) := fun lam lam' h => by
    obtain ⟨m, hm⟩ := contentPowSum_separates q hq0 hq2 n lam lam' h
    refine ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)⟩
    simpa [contentPowSumR, rzpow_eq_zpow] using hm
  have hd : ∀ lam : Nat.Partition (n + 1),
      (Fintype.card (StandardYoungTableau (partitionShape lam)) : ℂ) ≠ 0 := fun lam =>
    Nat.cast_ne_zero.2 Fintype.card_ne_zero
  obtain ⟨p, h1, h2, h3, h4⟩ := markov_trace_inverse_fourier (mul_inv_cancel₀ hq0)
    (notRootOfUnity_iff_genericUnits.1 hq2) n hsep T
  set F₀ := heckeWedderburnOf q q⁻¹ (mul_inv_cancel₀ hq0)
    (notRootOfUnity_iff_genericUnits.1 hq2) n hsep
  let F := F₀.trans (AlgEquiv.piCongrRight fun _ => toLinAlgEquiv')
  have hF : ∀ lam, F.symm (Pi.single lam 1) = F₀.symm (Pi.single lam 1) := fun lam => by
    rw [AlgEquiv.symm_apply_eq]
    funext μ
    rcases eq_or_ne μ lam with rfl | h
    · simp [F]
    · simp [F, Pi.single_eq_of_ne h]
  have ht : ∀ β lam, LinearMap.trace ℂ _ (F β lam) = (F₀ β lam).trace := fun β lam =>
    trace_toLin'_eq (F₀ β lam)
  refine ⟨F, fun β lam => rfl, fun β => ?_, by simpa only [hF] using h3, fun w hw lam => ?_⟩
  · rw [h1]
    exact sum_congr rfl fun lam _ => by rw [hF, ht, ← h2, mul_div_cancel_left₀ _ (hd lam)]
  · rw [hF, ← h2, ← congrFun (h4 _ fun β => by simpa only [ht] using hw β) lam,
      mul_div_cancel₀ _ (hd lam)]

end Hecke

end QOU.MassTheory.Backing.WedderburnAsNoncommFourier
