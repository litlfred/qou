import Mathlib.RingTheory.Norm.Transitivity
import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
import Mathlib.RingTheory.IntegralClosure.IntegrallyClosed
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.RingTheory.Polynomial.RationalRoot
import Mathlib.RingTheory.PrincipalIdealDomain
import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic

set_option autoImplicit false

namespace MathlibExt

/-- A number `z` that satisfies `T² v + v = z T v` for an operator `T` of finite order and a vector
`v ≠ 0` is integral: the vectors `Tᵏ v` generate a lattice that `z` preserves. -/
theorem isIntegral_of_recurrence {A M : Type*} [CommRing A] [AddCommGroup M] [Module A M]
    [NoZeroSMulDivisors A M] (T : M →ₗ[A] M) {n : ℕ} (hn : 0 < n) (hT : T ^ n = 1) {v : M}
    (hv : v ≠ 0) {z : A} (h : T (T v) + v = z • T v) : IsIntegral ℤ z := by
  have hrec : ∀ j : ℕ, z • (T ^ (j + 1)) v = (T ^ (j + 2)) v + (T ^ j) v := fun j => by
    rw [pow_succ, pow_succ, pow_succ, Module.End.mul_apply, Module.End.mul_apply,
      Module.End.mul_apply, ← map_smul, ← h, map_add]
  have hper : ∀ k : ℕ, (T ^ (k + n)) v = (T ^ k) v := fun k => by rw [pow_add, hT, mul_one]
  haveI : Nontrivial A := ⟨⟨1, 0, fun h01 => hv (by rw [← one_smul A v, h01, zero_smul])⟩⟩
  haveI : NoZeroDivisors A := ⟨fun {a b} hab => by
    have h1 : a • b • v = 0 := by rw [smul_smul, hab, zero_smul]
    exact (eq_zero_or_eq_zero_of_smul_eq_zero h1).imp_right fun h2 =>
      (eq_zero_or_eq_zero_of_smul_eq_zero h2).resolve_right hv⟩
  haveI : IsDomain A := NoZeroDivisors.to_isDomain A
  haveI : Module.IsTorsionFree A M := ⟨fun r hr x y hxy => sub_eq_zero.1 <|
    (eq_zero_or_eq_zero_of_smul_eq_zero ((smul_sub r x y).trans (sub_eq_zero.2 hxy))).resolve_left
      hr.ne_zero⟩
  let N : Submodule ℤ M := Submodule.span ℤ (Set.range fun k : ℕ => (T ^ k) v)
  have hmem : ∀ k : ℕ, (T ^ k) v ∈ N := fun k => Submodule.subset_span ⟨k, rfl⟩
  refine isIntegral_of_smul_mem_submodule N (fun h0 => hv ?_) ?_ z fun x hx => ?_
  · have := hmem 0
    rw [h0, Submodule.mem_bot] at this
    exact this
  · refine Submodule.fg_span ((Set.finite_range fun k : Fin n => (T ^ (k : ℕ)) v).subset ?_)
    rintro _ ⟨k, rfl⟩
    refine ⟨⟨k % n, Nat.mod_lt _ hn⟩, ?_⟩
    dsimp only
    conv_rhs => rw [← Nat.mod_add_div k n, pow_add, pow_mul, hT, one_pow, mul_one]
  · induction hx using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨k, rfl⟩ := hx
      dsimp only
      obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, by omega⟩
      rw [← hper k, show k + (m + 1) = (k + m) + 1 by ring, hrec]
      exact N.add_mem (hmem _) (hmem _)
    | zero => rw [smul_zero]; exact N.zero_mem
    | add x y _ _ hx hy => rw [smul_add]; exact N.add_mem hx hy
    | smul a x _ hx => rw [smul_comm]; exact N.smul_mem a hx

open IntermediateField in
/-- The real part of a root of unity is an algebraic integer only if it is `0`, `1` or `-1`. -/
theorem re_of_isIntegral {w : ℂ} {n : ℕ} (hn : 0 < n) (hw : w ^ n = 1)
    (h : IsIntegral ℤ (w.re : ℂ)) : w.re = 0 ∨ |w.re| = 1 := by
  by_contra hcon
  push_neg at hcon
  have hnorm : ∀ u : ℂ, u ^ n = 1 → ‖u‖ = 1 := fun u hu =>
    Complex.norm_eq_one_of_pow_eq_one hu hn.ne'
  have hinv : w ^ (n - 1) = (starRingEnd ℂ) w := by
    have h1 : w ^ (n - 1) * w = 1 := by rw [← pow_succ, Nat.sub_add_cancel hn, hw]
    have h2 : (starRingEnd ℂ) w * w = 1 := by
      rw [mul_comm, Complex.mul_conj, Complex.normSq_eq_norm_sq, hnorm w hw]; simp
    have hw0 : w ≠ 0 := right_ne_zero_of_mul_eq_one h1
    exact mul_right_cancel₀ hw0 (h1.trans h2.symm)
  have hint : IsIntegral ℚ w := ⟨Polynomial.X ^ n - 1, Polynomial.monic_X_pow_sub_C 1 hn.ne', by
    simp [hw]⟩
  have : FiniteDimensional ℚ ℚ⟮w⟯ := adjoin.finiteDimensional hint
  let g : ℚ⟮w⟯ := AdjoinSimple.gen ℚ w
  have hg : (g : ℂ) = w := AdjoinSimple.coe_gen ℚ w
  let y : ℚ⟮w⟯ := algebraMap ℚ ℚ⟮w⟯ 2⁻¹ * (g + g ^ (n - 1))
  have hy : (y : ℂ) = w.re := by
    have : (y : ℂ) = algebraMap ℚ ℂ 2⁻¹ * (w + w ^ (n - 1)) := rfl
    rw [this, hinv, Complex.add_conj, eq_ratCast]; push_cast; ring
  have hyint : IsIntegral ℤ y := by
    rw [← isIntegral_algebraMap_iff (A := ℚ⟮w⟯) (B := ℂ)]
    change IsIntegral ℤ (y : ℂ)
    rw [hy]; exact h
  have hle : ∀ σ : ℚ⟮w⟯ →ₐ[ℚ] ℂ, ‖σ y‖ ≤ 1 := by
    intro σ
    have hσ : σ g ^ n = 1 := by
      rw [← map_pow, show g ^ n = 1 from Subtype.ext (by simpa [hg] using hw), map_one]
    have h1 : σ y = (σ g + σ g ^ (n - 1)) * 2⁻¹ := by
      rw [map_mul, AlgHom.commutes, map_add, map_pow, eq_ratCast]; push_cast; ring
    rw [h1, norm_mul, norm_inv]
    have h2 := norm_add_le (σ g) (σ g ^ (n - 1))
    rw [norm_pow, hnorm _ hσ, one_pow] at h2
    have h3 : ‖(2 : ℂ)‖ = 2 := by simp
    rw [h3]; linarith
  obtain ⟨N, hN⟩ : ∃ N : ℤ, (algebraMap ℤ ℚ N) = Algebra.norm ℚ y :=
    IsIntegrallyClosed.isIntegral_iff.1 (Algebra.isIntegral_norm ℚ hyint)
  have hprod := Algebra.norm_eq_prod_embeddings ℚ ℂ y
  have hy0 : y ≠ 0 := fun h0 => hcon.1 (by
    have : (w.re : ℂ) = 0 := by rw [← hy, h0]; rfl
    exact_mod_cast this)
  have hN0 : N ≠ 0 := by
    rintro rfl
    exact hy0 (Algebra.norm_eq_zero_iff.1 (by rw [← hN]; simp))
  have h1 : (1 : ℝ) ≤ ‖algebraMap ℚ ℂ (Algebra.norm ℚ y)‖ := by
    rw [← hN]
    have : (1 : ℤ) ≤ |N| := Int.one_le_abs hN0
    have h2 : (1 : ℝ) ≤ |(N : ℝ)| := by exact_mod_cast this
    simpa using h2
  rw [hprod, norm_prod] at h1
  have h2 : |w.re| < 1 :=
    lt_of_le_of_ne ((Complex.abs_re_le_norm w).trans_eq (hnorm w hw)) hcon.2
  have h3 : ‖(ℚ⟮w⟯.val) y‖ = |w.re| := by
    change ‖(y : ℂ)‖ = |w.re|
    rw [hy, Complex.norm_real, Real.norm_eq_abs]
  refine absurd h1 (not_le.2 ?_)
  have hpos : ∀ σ : ℚ⟮w⟯ →ₐ[ℚ] ℂ, 0 < ‖σ y‖ := fun σ =>
    norm_pos_iff.2 ((map_ne_zero σ).2 hy0)
  exact (Finset.prod_lt_prod₀ (g := fun _ => (1 : ℝ)) (fun σ _ => hpos σ) (fun σ _ => hle σ)
    ⟨ℚ⟮w⟯.val, Finset.mem_univ _, h3.trans_lt h2⟩).trans_eq Finset.prod_const_one

end MathlibExt
