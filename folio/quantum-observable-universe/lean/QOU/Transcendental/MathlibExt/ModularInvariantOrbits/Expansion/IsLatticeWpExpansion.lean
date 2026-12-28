import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Expansion.NormTermSubLe

/-!
# The expansion of the Weierstrass function at `0`: `IsLattice.wp_expansion`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.wp_expansion`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- **The expansion of the Weierstrass function at `0`** up to order `4`. -/
theorem IsLattice.wp_expansion (h : IsLattice ω) :
    (fun z => wp ω z - (z ^ 2)⁻¹ - (3 * eis ω 4 * z ^ 2 + 5 * eis ω 6 * z ^ 4))
      =O[𝓝 0] fun z => z ^ 5 := by
  obtain ⟨t, h0, s, rfl, hs, -, -⟩ := h.tail 0 (R := 1) one_pos
  let r : G → ℂ → ℂ := fun g z => term ω g z - (2 * z * ((ω g) ^ 3)⁻¹ + 3 * z ^ 2 * ((ω g) ^ 4)⁻¹ +
    4 * z ^ 3 * ((ω g) ^ 5)⁻¹ + 5 * z ^ 4 * ((ω g) ^ 6)⁻¹)
  have hT : ∀ z : ℂ, HasSum (fun g => 2 * z * ((ω g) ^ 3)⁻¹ + 3 * z ^ 2 * ((ω g) ^ 4)⁻¹ +
      4 * z ^ 3 * ((ω g) ^ 5)⁻¹ + 5 * z ^ 4 * ((ω g) ^ 6)⁻¹)
      (3 * eis ω 4 * z ^ 2 + 5 * eis ω 6 * z ^ 4) := fun z => by
    have e := ((((h.summable_eis (k := 3) le_rfl).hasSum.mul_left (2 * z)).add
      ((h.summable_eis (k := 4) (by norm_num)).hasSum.mul_left (3 * z ^ 2))).add
      ((h.summable_eis (k := 5) (by norm_num)).hasSum.mul_left (4 * z ^ 3))).add
      ((h.summable_eis (k := 6) (by norm_num)).hasSum.mul_left (5 * z ^ 4))
    have h3 : ∑' g, ((ω g) ^ 3)⁻¹ = 0 := eis_odd ω (by decide)
    have h5 : ∑' g, ((ω g) ^ 5)⁻¹ = 0 := eis_odd ω (by decide)
    rw [h3, h5] at e
    convert e using 1
    rw [eis, eis]; ring
  have hr : ∀ z : ℂ, HasSum (fun g => r g z)
      (wp ω z - (3 * eis ω 4 * z ^ 2 + 5 * eis ω 6 * z ^ 4)) := fun z =>
    (h.summable_term z).hasSum.sub (hT z)
  have e : (fun z => wp ω z - (z ^ 2)⁻¹ - (3 * eis ω 4 * z ^ 2 + 5 * eis ω 6 * z ^ 4)) =
      fun z => ∑ g ∈ t, r g z + ∑' g : {g // g ∉ t.cons 0 h0}, r g z := by
    funext z
    have h1 := (hr z).summable.sum_add_tsum_subtype_compl (t.cons 0 h0)
    rw [(hr z).tsum_eq, Finset.sum_cons] at h1
    have h2 : r 0 z = (z ^ 2)⁻¹ := by simp [r, term]
    rw [h2] at h1
    linear_combination -h1
  rw [e]
  refine (Asymptotics.IsBigO.sum fun g hg => ?_).add ?_
  · have hw : ω g ≠ 0 := fun e => h0 (h.inj (e.trans (map_zero ω).symm) ▸ hg)
    have hc : ContinuousAt (fun z => (6 * ω g - 5 * z) / ((z - ω g) ^ 2 * (ω g) ^ 6)) 0 := by
      have : ((0 : ℂ) - ω g) ^ 2 * (ω g) ^ 6 ≠ 0 := by simp [hw]
      fun_prop (disch := assumption)
    have h1 := (Asymptotics.isBigO_refl (fun z : ℂ => z ^ 5) (𝓝 0)).mul (hc.isBigO_one ℂ)
    simp only [mul_one] at h1
    refine h1.congr' ?_ .rfl
    filter_upwards [isOpen_ne.mem_nhds hw.symm] with z hz
    have : z - ω g ≠ 0 := sub_ne_zero.2 hz
    simp only [r, term]
    field_simp; ring
  · refine Asymptotics.IsBigO.of_bound (44 * ∑' g : {g // g ∉ t.cons 0 h0}, (‖ω g‖ ^ 3)⁻¹) ?_
    filter_upwards [Metric.closedBall_mem_nhds (0 : ℂ) one_pos] with z hz
    have hb : ∀ g : {g // g ∉ t.cons 0 h0}, ‖r g z‖ ≤ 44 * ‖z‖ ^ 5 * (‖ω g‖ ^ 3)⁻¹ := fun g =>
      norm_term_sub_le (by simpa using hz) (by simpa using hs g g.2)
    have hsm := (h.summable.subtype fun g => g ∉ t.cons 0 h0).mul_left (44 * ‖z‖ ^ 5)
    refine (tsum_of_norm_bounded hsm.hasSum hb).trans (le_of_eq ?_)
    rw [tsum_mul_left, norm_pow, mul_right_comm]; rfl

end

end MathlibExt.ModularInvariantOrbits
