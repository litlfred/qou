import QOU.Transcendental.MathlibExt.FigureEightGrowth.RectangleResidues.RectIntInvSub

/-!
# The residue theorem on a rectangle

For a function with finitely many simple poles inside the rectangle.

Source: H. Murakami, *The colored Jones polynomial, the Chern–Simons invariant, and the Reidemeister
torsion of the figure-eight knot* [murakami-h2011]. The proof here is not the one of the source,
which uses an integral of the quantum dilogarithm.

Archimedean step: T3 rectInt_eq_sum
-/

set_option autoImplicit false

open Complex Filter Topology Set MeasureTheory

namespace MathlibExt.FigureEightGrowth

/-- **Residue theorem** on a rectangle, for finitely many simple poles inside. -/
theorem rectInt_eq_sum {a b c d : ℝ} (hab : a < b) (hcd : c < d) {U : Set ℂ} (hU : IsOpen U)
    (hR : Icc a b ×ℂ Icc c d ⊆ U) (r : ℂ → ℂ) (S : Finset ℂ) :
    (∀ s ∈ S, s ∈ Ioo a b ×ℂ Ioo c d) → ∀ f : ℂ → ℂ, DifferentiableOn ℂ f (U \ S) →
    (∀ s ∈ S, Tendsto (fun z => (z - s) * f z) (𝓝[≠] s) (𝓝 (r s))) →
    rectInt f a b c d = 2 * Real.pi * I * ∑ s ∈ S, r s := by
  have hfr : rectFrame a b c d ⊆ Icc a b ×ℂ Icc c d := fun z hz => ⟨hz.1, hz.2.1⟩
  have hav : ∀ s ∈ Ioo a b ×ℂ Ioo c d, s ∉ rectFrame a b c d := by
    rintro s ⟨⟨h1, h2⟩, h3, h4⟩ ⟨-, -, h | h | h | h⟩ <;> simp_all
  induction S using Finset.induction_on with
  | empty =>
    intro _ f hf _
    simp only [Finset.coe_empty, diff_empty, Finset.sum_empty, mul_zero] at hf ⊢
    exact rectInt_eq_zero hab.le hcd.le (hf.mono hR)
  | insert s S hsS ih =>
    intro hS f hf hr
    have hsi := hS s (Finset.mem_insert_self _ _)
    have hsU : s ∈ U := hR ⟨⟨hsi.1.1.le, hsi.1.2.le⟩, hsi.2.1.le, hsi.2.2.le⟩
    set g : ℂ → ℂ := fun z => f z - r s * (z - s)⁻¹ with hg
    have hinv : DifferentiableOn ℂ (fun z => r s * (z - s)⁻¹) {s}ᶜ := by
      intro z hz
      exact ((differentiableAt_id.sub_const s).inv (sub_ne_zero.2 hz)).const_mul _
          |>.differentiableWithinAt
    have hV : (U \ S) ∈ 𝓝 s := (hU.sdiff S.finite_toSet.isClosed).mem_nhds ⟨hsU, by simpa using hsS⟩
    have hgd : DifferentiableOn ℂ g ((U \ S) \ {s}) := by
      refine (hf.mono ?_).sub (hinv.mono fun z hz => hz.2)
      rintro z ⟨⟨h1, h2⟩, h3⟩
      refine ⟨h1, ?_⟩
      simp only [Finset.coe_insert, mem_insert_iff, not_or]
      exact ⟨h3, h2⟩
    have ho : (fun z => g z - g s) =o[𝓝[≠] s] fun z => (z - s)⁻¹ := by
      have hne : ∀ᶠ z in 𝓝[≠] s, (z - s)⁻¹ ≠ 0 := by
        filter_upwards [self_mem_nhdsWithin] with z hz
        exact inv_ne_zero (sub_ne_zero.2 hz)
      rw [Asymptotics.isLittleO_iff_tendsto' (hne.mono fun z h1 h2 => absurd h2 h1)]
      have t1 : Tendsto (fun z => z - s) (𝓝[≠] s) (𝓝 0) := by
        have : Tendsto (fun z => z - s) (𝓝 s) (𝓝 (s - s)) := tendsto_id.sub_const s
        rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds
      have t2 := ((hr s (Finset.mem_insert_self _ _)).sub_const (r s)).sub (t1.mul_const (g s))
      rw [sub_self, zero_mul, sub_zero] at t2
      refine t2.congr' ?_
      filter_upwards [self_mem_nhdsWithin] with z hz
      have : z - s ≠ 0 := sub_ne_zero.2 hz
      rw [hg]; field_simp
    have hup := differentiableOn_update_limUnder_of_isLittleO hV hgd ho
    set G := Function.update g s (limUnder (𝓝[≠] s) g) with hG
    have hGg : ∀ z, z ≠ s → G z = g z := fun z hz => Function.update_of_ne hz _ _
    have key := ih (fun t ht => hS t (Finset.mem_insert_of_mem ht)) G hup (fun t ht => by
      have hts : t ≠ s := fun h => hsS (h ▸ ht)
      have t1 : Tendsto (fun z => z - t) (𝓝[≠] t) (𝓝 0) := by
        have : Tendsto (fun z => z - t) (𝓝 t) (𝓝 (t - t)) := tendsto_id.sub_const t
        rw [sub_self] at this; exact this.mono_left nhdsWithin_le_nhds
      have t2 : Tendsto (fun z => r s * (z - s)⁻¹) (𝓝[≠] t) (𝓝 (r s * (t - s)⁻¹)) :=
        ((hinv.differentiableAt
            (isOpen_compl_singleton.mem_nhds hts)).continuousAt.tendsto).mono_left
          nhdsWithin_le_nhds
      have t3 := (hr t (Finset.mem_insert_of_mem ht)).sub (t1.mul t2)
      rw [zero_mul, sub_zero] at t3
      refine t3.congr' ?_
      filter_upwards [nhdsWithin_le_nhds (isOpen_compl_singleton.mem_nhds hts)] with z hz
      rw [hGg z hz, hg]; ring)
    have hFs : rectFrame a b c d ⊆ {s}ᶜ := fun z hz h => hav s hsi (h ▸ hz)
    have hFS : rectFrame a b c d ⊆ U \ S := fun z hz =>
      ⟨hR (hfr hz), fun h => hav z (hS z (Finset.mem_insert_of_mem h)) hz⟩
    have e : EqOn f (fun z => G z + r s * (z - s)⁻¹) (rectFrame a b c d) := fun z hz => by
      simp only [hGg z (hFs hz), hg]; ring
    rw [rectInt_congr hab.le hcd.le e, rectInt_add hab.le hcd.le (hup.continuousOn.mono hFS)
      (hinv.continuousOn.mono hFs), key, rectInt_const_mul, rectInt_inv_sub hsi,
      Finset.sum_insert hsS]
    ring

end MathlibExt.FigureEightGrowth
