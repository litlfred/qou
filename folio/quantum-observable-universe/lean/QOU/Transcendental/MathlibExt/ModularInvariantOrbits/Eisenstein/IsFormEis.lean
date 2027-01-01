import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Eisenstein.IsLatticePer

/-!
# `G₄` and `G₆` in theta nullvalues: `isForm_eis`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `isForm_eis`
-/

set_option autoImplicit false
open MathlibExt.SingularModuli
open Complex hiding I
open Complex (I)
open Filter Topology Set Asymptotics EisensteinSeries
open scoped Real

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

/-- A modular form of weight `k` for `SL₂(ℤ)`, as a function on the plane. -/
structure IsForm (k : ℕ) (f : ℂ → ℂ) : Prop where
  diff : ∀ τ : ℂ, 0 < τ.im → DifferentiableAt ℂ f τ
  add_one : ∀ τ : ℂ, f (τ + 1) = f τ
  inv : ∀ τ : ℂ, 0 < τ.im → f (-1 / τ) = τ ^ k * f τ
  bdd : f =O[comap Complex.im atTop] fun _ => (1 : ℝ)

/-- The Eisenstein sums are modular forms. -/
theorem isForm_eis {k : ℕ} (hk : 3 ≤ k) : IsForm k fun τ => eis (per τ) k := by
  have h1 : ∀ τ : ℂ, eis (per (τ + 1)) k = eis (per τ) k := fun τ => by
    let e : (Fin 2 → ℤ) ≃ (Fin 2 → ℤ) :=
      { toFun := fun v => ![v 0, v 1 + v 0]
        invFun := fun v => ![v 0, v 1 - v 0]
        left_inv := fun v => by funext i; fin_cases i <;> simp
        right_inv := fun v => by funext i; fin_cases i <;> simp }
    rw [eis, eis, ← e.tsum_eq fun v => (per τ v ^ k)⁻¹]
    refine tsum_congr fun v => ?_
    congr 2
    rw [show per τ (e v) = v 0 * τ + ((v 1 + v 0 : ℤ) : ℂ) from rfl, per_apply]
    push_cast; ring
  refine ⟨fun τ h => ?_, h1, fun τ h => ?_, ?_⟩
  · obtain ⟨C, hC⟩ := norm_per_inv_le (|τ.re| + 1) (half_pos h)
    set U : Set ℂ := {z | |z.re| < |τ.re| + 1 ∧ τ.im / 2 < z.im}
    have hU : IsOpen U := by
      simp only [U, Set.setOf_and]
      exact (isOpen_lt (by fun_prop) continuous_const).inter
        (isOpen_lt continuous_const (by fun_prop))
    have hd : DifferentiableOn ℂ (fun z => ∑' v, (per z v ^ k)⁻¹) U := by
      refine differentiableOn_tsum_of_summable_norm ((summable_norm_rpow hk).mul_left (C ^ k))
        (fun v z hz => ?_) hU fun v z hz => hC z hz.1.le hz.2.le k v
      by_cases hv : v = 0
      · subst hv; simp only [map_zero]; exact differentiableWithinAt_const _
      · have hz0 : 0 < z.im := (half_pos h).trans hz.2
        have : per z v ≠ 0 := fun e => hv ((isLattice_per hz0).inj (e.trans (map_zero _).symm))
        have hd' : DifferentiableAt ℂ (fun z => per z v) z := by
          simp only [per_apply]; fun_prop
        exact ((hd'.pow k).inv (pow_ne_zero k this)).differentiableWithinAt
    exact hd.differentiableAt (hU.mem_nhds ⟨by linarith, half_lt_self h⟩)
  · have h0 : τ ≠ 0 := fun e => by simp [e] at h
    let e : (Fin 2 → ℤ) ≃ (Fin 2 → ℤ) :=
      { toFun := fun v => ![v 1, -v 0]
        invFun := fun v => ![-v 1, v 0]
        left_inv := fun v => by funext i; fin_cases i <;> simp
        right_inv := fun v => by funext i; fin_cases i <;> simp }
    simp only [eis]
    rw [← e.tsum_eq (fun v => (per τ v ^ k)⁻¹), ← tsum_mul_left]
    refine tsum_congr fun v => ?_
    rw [show per τ (e v) = v 1 * τ + ((-v 0 : ℤ) : ℂ) from rfl, per_apply,
      show (v 0 : ℂ) * (-1 / τ) + v 1 = (v 1 * τ + ((-v 0 : ℤ) : ℂ)) / τ by
      push_cast; field_simp; ring, div_pow, inv_div, div_eq_mul_inv]
  · obtain ⟨C, hC⟩ := norm_per_inv_le 1 one_pos
    refine IsBigO.of_bound (∑' v : Fin 2 → ℤ, C ^ k * ‖v‖ ^ (-(k : ℝ))) ?_
    filter_upwards [(tendsto_comap (f := Complex.im)).eventually (eventually_ge_atTop 1)] with τ h
    have hp : Function.Periodic (fun τ => eis (per τ) k) 1 := h1
    have e : eis (per τ) k = eis (per (τ - ⌊τ.re⌋)) k := by
      have := hp.sub_zsmul_eq ⌊τ.re⌋ (x := τ)
      simpa using this.symm
    rw [e, norm_one, mul_one]
    refine tsum_of_norm_bounded ((summable_norm_rpow hk).mul_left _).hasSum fun v =>
      hC _ ?_ (by simpa using h) k v
    have : (τ - ⌊τ.re⌋).re = Int.fract τ.re := by
      rw [sub_re, intCast_re, Int.self_sub_floor]
    rw [this, abs_of_nonneg (Int.fract_nonneg _)]
    exact (Int.fract_lt_one _).le

end

end MathlibExt.ModularInvariantOrbits
