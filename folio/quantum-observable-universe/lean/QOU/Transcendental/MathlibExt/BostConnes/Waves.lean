import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
import Mathlib.FieldTheory.Fixed
import QOU.Transcendental.MathlibExt.BostConnes.Roots
import MathlibExt.BostConnes.HeckeQ

/-!
# The waves are a basis of the periodic functions

`wave γ`, `γ ∈ ℚ/ℤ`, is a basis of the space of periodic functions (`waveBasis`), so this space is the
group algebra of `ℚ/ℤ`. The shift by `n` averages over the solutions of `n δ = γ` (`shift_wave`), which is
relation (f) of the Hecke algebra.

## References
- [bost-connes1995] J.-B. Bost, A. Connes, Selecta Math. 1 (1995) 411–457
-/

set_option autoImplicit false

namespace BostConnes

open Per

theorem rt_injective : Function.Injective rt := by
  intro γ δ h
  obtain ⟨q, rfl⟩ := QuotientAddGroup.mk_surjective γ
  obtain ⟨r, rfl⟩ := QuotientAddGroup.mk_surjective δ
  rw [rt_mk, rt_mk, Complex.exp_eq_exp_iff_exists_int] at h
  obtain ⟨z, hz⟩ := h
  refine mk_eq_mk.2 ⟨-z, ?_⟩
  have h2 : (2 * Real.pi * Complex.I : ℂ) ≠ 0 := Complex.two_pi_I_ne_zero
  have h3 : (q : ℂ) = r + z := mul_left_cancel₀ h2 (by rw [hz]; ring)
  have h4 : q = r + z := by exact_mod_cast h3
  rw [h4]
  push_cast
  ring

theorem linearIndependent_wave : LinearIndependent ℂ wave := by
  refine LinearIndependent.of_comp Per.val.toLinearMap ?_
  let χ : QmodZ → (Multiplicative ℤ →* ℂ) := fun γ =>
    { toFun := fun x => rt γ ^ (Multiplicative.toAdd x)
      map_one' := zpow_zero _
      map_mul' := fun x y => zpow_add₀ (rt_ne_zero γ) _ _ }
  have hχ : Function.Injective χ := fun γ δ h => rt_injective (by
    have := DFunLike.congr_fun h (Multiplicative.ofAdd 1)
    simpa [χ] using this)
  exact (linearIndependent_monoidHom (Multiplicative ℤ) ℂ).comp χ hχ

/-- The sum of `rt δ ^ x` over the solutions of `n δ = γ`. -/
theorem sum_divs_zpow {n : ℕ} (hn : 0 < n) (γ : QmodZ) (x : ℤ) :
    ∑ δ ∈ divs n hn γ, rt δ ^ x = n * shift n hn (wave γ) x := by
  by_cases hx : (n : ℤ) ∣ x
  · obtain ⟨y, rfl⟩ := hx
    rw [shift_mul_apply, wave_apply, Finset.sum_congr rfl fun δ hδ => by
      rw [zpow_mul, zpow_natCast, ← rt_nsmul, mem_divs.1 hδ], Finset.sum_const, card_divs, nsmul_eq_mul]
  · -- translating by `1/n` multiplies the sum by a number that is not one
    rw [shift_of_not_dvd hn _ hx, mul_zero]
    set A := ∑ δ ∈ divs n hn γ, rt δ ^ x with hA
    have h1 : rt (unitFrac n) ^ x * A = A := by
      rw [hA, Finset.mul_sum]
      have h0 : n • unitFrac n = 0 := rt_injective (by
        rw [rt_nsmul, (isPrimitiveRoot_rt hn).pow_eq_one, rt_zero])
      refine Finset.sum_nbij' (fun δ => unitFrac n + δ) (fun δ => -unitFrac n + δ) ?_ ?_ ?_ ?_ ?_
      · intro δ hδ; rw [mem_divs] at hδ ⊢; rw [smul_add, h0, hδ, zero_add]
      · intro δ hδ; rw [mem_divs] at hδ ⊢; rw [smul_add, smul_neg, h0, hδ, neg_zero, zero_add]
      · intro δ _; exact neg_add_cancel_left _ _
      · intro δ _; exact add_neg_cancel_left _ _
      · intro δ _; rw [rt_add, mul_zpow]
    have h2 : rt (unitFrac n) ^ x ≠ 1 := fun h => hx
      ((isPrimitiveRoot_rt hn).zpow_eq_one_iff_dvd x |>.1 h)
    have h3 : (rt (unitFrac n) ^ x - 1) * A = 0 := by rw [sub_mul, h1, one_mul, sub_self]
    exact (mul_eq_zero.1 h3).resolve_left (sub_ne_zero.2 h2)

/-- **Relation (f)**: the shift of `wave γ` is the average of `wave δ` over `n δ = γ`. -/
theorem shift_wave {n : ℕ} (hn : 0 < n) (γ : QmodZ) :
    shift n hn (wave γ) = (n : ℂ)⁻¹ • ∑ δ ∈ divs n hn γ, wave δ := by
  ext x
  have : (n : ℂ) ≠ 0 := by exact_mod_cast hn.ne'
  rw [smul_apply, sum_apply]
  simp only [wave_apply]
  rw [sum_divs_zpow hn, inv_mul_cancel_left₀ this]

theorem span_wave : ⊤ ≤ Submodule.span ℂ (Set.range wave) := by
  rintro h -
  obtain ⟨N, hN, g, rfl⟩ := exists_eq_ofResidue h
  haveI : NeZero N := ⟨hN.ne'⟩
  have hNc : (N : ℂ) ≠ 0 := by exact_mod_cast hN.ne'
  -- the indicator of the residue class of `z` is a combination of waves
  have e : ofResidue N hN g = ∑ z : ZMod N, ∑ δ ∈ divs N hN 0,
      (g z * ((N : ℂ)⁻¹ * rt δ ^ (-(z.val : ℤ)))) • wave δ := by
    ext x
    rw [sum_apply, ofResidue_apply]
    have h1 : ∀ z : ZMod N, (∑ δ ∈ divs N hN 0, (g z * ((N : ℂ)⁻¹ * rt δ ^ (-(z.val : ℤ)))) • wave δ) x =
        if (x : ZMod N) = z then g z else 0 := by
      intro z
      rw [sum_apply]
      have h2 : ∀ δ ∈ divs N hN 0, ((g z * ((N : ℂ)⁻¹ * rt δ ^ (-(z.val : ℤ)))) • wave δ) x =
          g z * (N : ℂ)⁻¹ * rt δ ^ (x - z.val) := fun δ _ => by
        rw [smul_apply, wave_apply, sub_eq_neg_add, zpow_add₀ (rt_ne_zero δ)]; ring
      rw [Finset.sum_congr rfl h2, ← Finset.mul_sum, sum_divs_zpow hN, wave_zero, shift_apply]
      have h3 : (N : ℤ) ∣ x - z.val ↔ (x : ZMod N) = z := by
        rw [← ZMod.intCast_zmod_eq_zero_iff_dvd]
        push_cast
        rw [ZMod.natCast_zmod_val, sub_eq_zero]
      simp only [h3, one_apply]
      split_ifs
      · field_simp
      · ring
    rw [Finset.sum_congr rfl fun z _ => h1 z, Finset.sum_ite_eq, if_pos (Finset.mem_univ _)]
  rw [e]
  exact Submodule.sum_mem _ fun z _ => Submodule.sum_mem _ fun δ _ =>
    Submodule.smul_mem _ _ (Submodule.subset_span ⟨δ, rfl⟩)

/-- **The waves form a basis**: the periodic functions are the group algebra of `ℚ/ℤ`. -/
noncomputable def waveBasis : Module.Basis QmodZ ℂ Per := .mk linearIndependent_wave span_wave

@[simp] theorem waveBasis_apply (γ : QmodZ) : waveBasis γ = wave γ := Module.Basis.mk_apply _ _ γ

end BostConnes
