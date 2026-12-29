import QOU.Transcendental.MathlibExt.BringSchottkyZeros.Forms.IsForm5SlThree

/-!
# Forms for `Γ₀(5)`: `isForm_nrm`

One step towards the zeros of the Schottky relation on Bring's half-plane; see
`BringSchottkyZeros.lean`.

Archimedean step: T2 `isForm_nrm`
-/

set_option autoImplicit false
open Complex hiding I
open Complex (I)
open Filter Topology Asymptotics
open MathlibExt.BringSchottkyZeros MathlibExt.SingularModuli MathlibExt.ModularInvariantOrbits
open scoped Real

namespace MathlibExt.BringSchottkyZeros

noncomputable section

variable {k : ℕ} {G : ℂ → ℂ}

theorem isForm_nrm (hk : Even k) (hG : IsForm5 k G) : IsForm (k * 6) (nrm k G) where
  diff τ h := by
    have hs : ∀ z : ℂ, 0 < z.im → DifferentiableAt ℂ (sl k G) z := fun z hz => by
      have hz0 : z ≠ 0 := fun e => by simp [e] at hz
      exact ((hG.diff _ (im_neg_inv hz)).comp z (f := fun z => -1 / z)
        ((differentiableAt_const _).div differentiableAt_id hz0)).div (by fun_prop)
        (pow_ne_zero k hz0)
    have h1 : DifferentiableAt ℂ (fun τ => G τ * ∏ j ∈ Finset.range 5, sl k G (τ + j)) τ := by
      refine (hG.diff τ h).mul (DifferentiableAt.fun_finset_prod fun j _ => ?_)
      exact (hs (τ + j) (by simpa using h)).comp τ (f := fun τ : ℂ => τ + j) (by fun_prop)
    refine h1.congr_of_eventuallyEq ?_
    filter_upwards [(isOpen_lt continuous_const continuous_im).mem_nhds h] with z hz
    exact if_pos hz
  add_one τ := by
    simp only [nrm, add_im, one_im, add_zero]
    split_ifs with h
    · rw [hG.add_one τ h]
      congr 1
      have h5 := hG.sl_add_five h
      simp only [Finset.prod_range_succ, Finset.prod_range_zero, one_mul, Nat.cast_zero, add_zero,
        Nat.cast_one, Nat.cast_ofNat, add_assoc]
      norm_num [h5]
      ring
    · rfl
  inv τ h := by
    have h0 : τ ≠ 0 := fun e => by simp [e] at h
    have e0 : sl k G (-1 / τ) = τ ^ k * G τ := by
      rw [sl, show -1 / (-1 / τ) = τ by field_simp, div_pow, hk.neg_one_pow]; field_simp
    have e1 : G (-1 / τ) = τ ^ k * sl k G τ := by
      rw [sl, mul_div_cancel₀ _ (pow_ne_zero k h0)]
    rw [nrm, nrm, if_pos h, if_pos (im_neg_inv h), e1]
    simp only [Finset.prod_range_succ, Finset.prod_range_zero, one_mul, Nat.cast_zero, add_zero,
      Nat.cast_one, Nat.cast_ofNat]
    rw [e0, hG.sl_one h, hG.sl_two h, hG.sl_three hk h, hG.sl_four hk h, pow_mul]
    ring
  bdd := by
    have h1 : ∀ j : ℕ, (fun τ => sl k G (τ + j)) =O[comap Complex.im atTop] fun _ => (1 : ℝ) :=
      fun j => hG.bdd_zero.comp_tendsto (k := fun τ : ℂ => τ + j) (tendsto_comap_iff.2 (by
        simpa [Function.comp_def] using tendsto_comap (f := Complex.im) (x := atTop)))
    have h2 := hG.bdd.mul (IsBigO.finsetProd (s := Finset.range 5) fun j _ => h1 j)
    refine h2.congr' ?_ (by simp)
    filter_upwards [eventually_im_pos] with τ h using (if_pos h).symm

end

end MathlibExt.BringSchottkyZeros
