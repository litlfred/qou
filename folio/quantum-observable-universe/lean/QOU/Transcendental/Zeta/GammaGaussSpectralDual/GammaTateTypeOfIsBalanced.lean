import QOU.Transcendental.Zeta.GammaGaussSpectralDual
import QOU.Transcendental.Zeta.GammaGaussSpectralDual.LogGammaDistribution
import QOU.Transcendental.MathlibExt.OddDistribution.GaussSumMulLFunctionEqBernoulli
import Mathlib.NumberTheory.LSeries.Nonvanishing
import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
import Mathlib.Analysis.Complex.Polynomial.Basic

/-!
# The Koblitz–Ogus criterion

Modulo logarithms of algebraic numbers, `a ↦ log Γ(a) - a log π` is an odd distribution on `ℤ/N`: the
reflection formula gives oddness and the multiplication formula gives the distribution relations. A
balanced monomial is a weight orthogonal to every translate of the first Bernoulli function, so it
kills every odd distribution (`OddDistribution.sum_smul_eq_zero`). The analytic input is
`L(χ, 1) ≠ 0` for odd `χ`, through `G(ψ) L(ψ⁻¹, 1) = -πi Σ_j ψ(j) B₁(j/f)`.

Ref: N. Koblitz, A. Ogus, *Algebraicity of some products of values of the Γ function*, appendix to
P. Deligne, *Valeurs de fonctions L et périodes d'intégrales*, Proc. Sympos. Pure Math. 33 (1979),
part 2, 343–346.

Archimedean step: T3 gammaTateType_of_isBalanced
-/

set_option autoImplicit false
open Finset BetaSystem

namespace QOU.Transcendental.Zeta.GammaGaussSpectralDual
variable {N : ℕ} [NeZero N]

/-- **The Koblitz–Ogus criterion.** A balanced `Γ` monomial at level `N` is an algebraic number
times `π^w`, where `w` is its weight. -/
theorem gammaTateType_of_isBalanced {m : Monomial} (hl : IsLevel N m) (hb : IsBalanced N m) :
    GammaTateType m (weight m 1) := by
  have hN : 0 < N := Nat.pos_of_ne_zero (NeZero.ne N)
  have hNq : (N : ℚ) ≠ 0 := Nat.cast_ne_zero.mpr hN.ne'
  -- the numerators
  set num : ℚ → ℤ := fun a => ⌊a * N⌋
  have hnum : ∀ a ∈ m.support, a = (num a : ℚ) / N ∧ ¬ (N : ℤ) ∣ num a := fun a ha => by
    obtain ⟨r, hr, hd⟩ := hl a ha
    have : num a = r := by
      simp only [num]; rw [hr, div_mul_cancel₀ _ hNq, Int.floor_intCast]
    rw [this]; exact ⟨hr, hd⟩
  set cls : ℚ → ZMod N := fun a => (num a : ZMod N)
  have hcls : ∀ a ∈ m.support, cls a ≠ 0 := fun a ha h =>
    (hnum a ha).2 ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h)
  have hval : ∀ a ∈ m.support, ((cls a).val : ℚ) / N = Int.fract a := fun a ha => by
    have := OddDistribution.fract_eq (hnum a ha).1 1
    rw [Int.cast_one, one_mul, one_mul] at this
    rw [this]; exact OddDistribution.val_intCast_div _
  -- the Bernoulli number at a translate
  have hB : ∀ t : ℤ, IsCoprime t (N : ℤ) → ∀ a ∈ m.support,
      OddDistribution.bernoulliOne ((t : ZMod N) * cls a) = Int.fract ((t : ℚ) * a) - 1 / 2 := by
    intro t ht a ha
    have h1 : (t : ZMod N) * cls a = ((t * num a : ℤ) : ZMod N) := by push_cast; rfl
    have h2 : ((t * num a : ℤ) : ZMod N) ≠ 0 := fun h => (hnum a ha).2
      (ht.symm.dvd_of_dvd_mul_left ((ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp h))
    rw [h1, OddDistribution.bernoulliOne, if_neg h2, OddDistribution.fract_eq (hnum a ha).1 t, OddDistribution.val_intCast_div]
  have hfr : ∀ a ∈ m.support, Int.fract a ≠ 0 := fun a ha => by
    have := fract_mul_ne_zero hN (hnum a ha).2 (isCoprime_one_left (x := (N : ℤ)))
    rwa [Int.cast_one, one_mul, ← (hnum a ha).1] at this
  -- the total degree is twice the weight
  have hdeg : ∑ a ∈ m.support, (m a : ℚ) = 2 * weight m 1 := by
    have h1 := hb (-1) (isCoprime_one_left.neg_left)
    have h2 : weight m (-1) + weight m 1 = ∑ a ∈ m.support, (m a : ℚ) := by
      rw [weight, weight, Finsupp.sum, Finsupp.sum, ← sum_add_distrib]
      refine sum_congr rfl fun a ha => ?_
      have := fract_add_fract_neg (hfr a ha)
      push_cast
      rw [neg_one_mul, one_mul]
      linear_combination (m a : ℚ) * this
    linear_combination -h2 + h1
  set f : ZMod N → ℚ := fun r => ∑ a ∈ m.support, if cls a = r then (m a : ℚ) else 0
  have hsum : ∀ {W : Type} [AddCommGroup W] [Module ℚ W] (g : ZMod N → W),
      ∑ r, f r • g r = ∑ a ∈ m.support, (m a : ℚ) • g (cls a) := by
    intro W _ _ g
    simp only [f, sum_smul]
    rw [sum_comm]
    refine sum_congr rfl fun a _ => ?_
    rw [sum_eq_single (cls a)]
    · rw [if_pos rfl]
    · intro r _ hr; rw [if_neg hr.symm, zero_smul]
    · intro h; exact absurd (mem_univ _) h
  have hf : ∀ t : (ZMod N)ˣ, ∑ r, f r * OddDistribution.bernoulliOne ((t : ZMod N) * r) = 0 := by
    intro t
    have h1 := hsum fun r => OddDistribution.bernoulliOne ((t : ZMod N) * r)
    simp only [smul_eq_mul] at h1
    have ht : IsCoprime ((t : ZMod N).val : ℤ) (N : ℤ) :=
      Nat.isCoprime_iff_coprime.mpr (ZMod.val_coe_unit_coprime t)
    have h2 : (((t : ZMod N).val : ℤ) : ZMod N) = t := by
      rw [Int.cast_natCast, ZMod.natCast_zmod_val]
    rw [h1, sum_congr rfl fun a ha => by rw [← h2, hB _ ht a ha]]
    simp only [mul_sub, sum_sub_distrib, ← sum_mul, hdeg]
    have h3 := hb _ ht
    rw [weight, Finsupp.sum] at h3
    rw [h3]; ring
  -- the Bernoulli numbers of odd characters are nonzero, because `L(χ, 1) ≠ 0`
  have hcomp : ∀ χ : DirichletCharacter ℂ N, χ.Odd → OddDistribution.component χ
      (fun r => algebraMap ℚ ℂ (OddDistribution.bernoulliOne r))
      ((N / χ.conductor : ℕ) : ZMod N) ≠ 0 := by
    intro χ ho
    haveI : NeZero χ.conductor := ⟨χ.conductor_ne_zero (NeZero.ne N)⟩
    rw [OddDistribution.component_bernoulliOne]
    refine mul_ne_zero (Nat.cast_ne_zero.mpr (card_ne_zero_of_mem (a := 1) (by simp))) fun h => ?_
    have hψ := OddDistribution.isPrimitive_inv χ.primitiveCharacter_isPrimitive
    have h1 := OddDistribution.gaussSum_mul_LFunction_eq_bernoulli hψ
      (OddDistribution.odd_inv (OddDistribution.odd_primitiveCharacter ho))
    simp only [eq_ratCast] at h
    rw [h, mul_zero, inv_inv] at h1
    refine mul_ne_zero (OddDistribution.gaussSum_ne_zero hψ)
      (DirichletCharacter.LFunction_apply_one_ne_zero fun h2 => ?_) h1
    have h3 : χ.primitiveCharacter (-1) = -1 := OddDistribution.odd_primitiveCharacter ho
    rw [h2, MulChar.one_apply (IsUnit.neg isUnit_one)] at h3
    norm_num at h3
  have key := OddDistribution.sum_smul_eq_zero
    (R := ℂ) hcomp
    logGamma_neg logGamma_distribution hf
  rw [hsum] at key
  have hpos : ∀ a ∈ m.support, 0 < Real.Gamma ((Int.fract a : ℚ) : ℝ) := fun a ha =>
    Real.Gamma_pos_of_pos (by
      exact_mod_cast lt_of_le_of_ne (Int.fract_nonneg a) (hfr a ha).symm)
  have hlg : ∀ a ∈ m.support, (m a : ℚ) • logGamma (cls a) = algLog.mkQ
      ((m a : ℝ) * (Real.log (Real.Gamma ((Int.fract a : ℚ) : ℝ))
        - ((Int.fract a : ℚ) : ℝ) * Real.log Real.pi)) := fun a ha => by
    have h1 : ((cls a).val : ℝ) / N = ((Int.fract a : ℚ) : ℝ) := by
      rw [← hval a ha]; push_cast; rfl
    rw [logGamma, if_neg (hcls a ha), h1, ← map_smul, Rat.smul_def]
    push_cast; rfl
  rw [sum_congr rfl hlg, ← map_sum, Submodule.mkQ_apply, Submodule.Quotient.mk_eq_zero] at key
  have hmpos : 0 < gammaMonomial m := prod_pos fun a ha => zpow_pos (hpos a ha) _
  have hlogm : ∑ a ∈ m.support, ((m a : ℝ) * (Real.log (Real.Gamma ((Int.fract a : ℚ) : ℝ))
        - ((Int.fract a : ℚ) : ℝ) * Real.log Real.pi))
      = Real.log (gammaMonomial m / Real.pi ^ ((weight m 1 : ℚ) : ℝ)) := by
    rw [Real.log_div hmpos.ne' (Real.rpow_pos_of_pos Real.pi_pos _).ne', Real.log_rpow Real.pi_pos,
      gammaMonomial, Finsupp.prod, Real.log_prod _ _ fun a ha => (zpow_pos (hpos a ha) _).ne']
    simp only [mul_sub, sum_sub_distrib, Real.log_zpow, weight, Finsupp.sum, Int.cast_one, one_mul]
    push_cast
    rw [sum_mul]
    congr 1
    exact sum_congr rfl fun a _ => by ring
  rw [hlogm] at key
  have h5 : IsAlgebraic ℚ (gammaMonomial m / Real.pi ^ ((weight m 1 : ℚ) : ℝ)) := by
    have h6 : IsAlgebraic ℚ (Real.exp (Real.log (gammaMonomial m / Real.pi ^ ((weight m 1 : ℚ) : ℝ)))) := key
    rwa [Real.exp_log (div_pos hmpos (Real.rpow_pos_of_pos Real.pi_pos _))] at h6
  exact (isAlgebraic_algebraMap_iff (algebraMap ℝ ℂ).injective).mpr h5

end QOU.Transcendental.Zeta.GammaGaussSpectralDual
