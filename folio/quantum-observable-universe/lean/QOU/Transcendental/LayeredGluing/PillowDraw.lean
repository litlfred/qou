import QOU.Core.LayeredGluing.Draw
import QOU.Transcendental.SimplexGluing.DrawnTriangle

/-!
# LayeredGluing: the surface between two layers is the pillowcase without its corners

* `exists_pillow_draw`: the surface that is glued by `base` is homeomorphic to the pillowcase without its corners. The homeomorphism draws the
  four triangles by the linear maps `draw s`.

Archimedean step: T3 `exists_pillow_draw`
-/

set_option autoImplicit false

open Set

namespace QOU.Core.LayeredGluing

open SimplexGluing SimplexGluing.Point

/-- **The surface below a layer is the pillowcase without its corners.** -/
theorem exists_pillow_draw : ∃ k : Glue.Space base ℝ 2 ≃ₜ OpenPillow, ∀ s (a : Point (Fin 3) ℝ 2),
    (k (Glue.pt base s a)).1 = Pillowcase.mk (draw s a.coord) := by
  have four : ∀ s : Fin 4, s = 0 ∨ s = 1 ∨ s = 2 ∨ s = 3 := by decide
  have cD : ∀ s, Continuous (draw (R := ℝ) s) := by
    have c1 : Continuous fun a : Fin 3 → ℝ => a 1 := continuous_apply 1
    have c2 : Continuous fun a : Fin 3 → ℝ => a 2 := continuous_apply 2
    intro s
    rcases four s with rfl | rfl | rfl | rfl
    · exact c1.prodMk (c1.add c2)
    · exact (c1.add c2).prodMk c1
    · exact (continuous_const.add c1).prodMk (c1.add c2)
    · exact ((continuous_const.add c1).add c2).prodMk c1
  have hv : ∀ s (a : Fin 3 → ℝ), (∃ i, a i = 1 ∧ ∀ j, j ≠ i → a j = 0) → (Pillowcase.mk (draw s a)).IsCorner := by
    rintro s a ⟨i, hi, h0⟩
    have int : ∀ j, ∃ m : ℤ, a j = m := fun j => by
      by_cases h : j = i
      · exact ⟨1, by rw [h, hi, Int.cast_one]⟩
      · exact ⟨0, by rw [h0 j h, Int.cast_zero]⟩
    obtain ⟨m, hm⟩ := int 1
    obtain ⟨n, hn⟩ := int 2
    rcases four s with rfl | rfl | rfl | rfl
    · exact ⟨m, m + n, congrArg _ (Prod.ext hm (by change a 1 + a 2 = ((m + n : ℤ) : ℝ); rw [hm, hn, Int.cast_add]))⟩
    · exact ⟨m + n, m, congrArg _ (Prod.ext (by change a 1 + a 2 = ((m + n : ℤ) : ℝ); rw [hm, hn, Int.cast_add]) hm)⟩
    · exact ⟨1 + m, m + n, congrArg _ (Prod.ext (by change 1 + a 1 = _; rw [hm, Int.cast_add, Int.cast_one])
        (by change a 1 + a 2 = ((m + n : ℤ) : ℝ); rw [hm, hn, Int.cast_add]))⟩
    · exact ⟨1 + m + n, m, congrArg _ (Prod.ext (by change 1 + a 1 + a 2 = _; rw [hm, hn, Int.cast_add, Int.cast_add, Int.cast_one]) hm)⟩
  choose ν pν dν using fun s => exists_drawn_triangle (cD s) (hv s) fun a hc => draw_not_corner s a (Pillowcase.isCorner_mk.1 hc)
  have rν : Respects ℝ base ν := fun s k s' σ h a ha => Subtype.ext (by
    rw [dν, dν]; exact Pillowcase.mk_eq_iff.2 (draw_rel h ha))
  let k₀ : Glue.Space base ℝ 2 → OpenPillow := Quot.lift (fun x : Total (Fin 4) (Fin 3) ℝ 2 => ν x.1 x.2) fun x y h =>
    rν.of_rel (u := (x.1, x.2)) (v := (y.1, y.2)) h
  have ck : Continuous k₀ := continuous_quot_lift _ (continuous_sigma fun s => (pν s).continuous)
  have ik : Function.Injective k₀ := by
    intro x y h
    obtain ⟨⟨s, a⟩, rfl⟩ := Quot.exists_rep x
    obtain ⟨⟨s', a'⟩, rfl⟩ := Quot.exists_rep y
    have h : ν s a = ν s' a' := h
    have h := congrArg Subtype.val h
    rw [dν, dν] at h
    exact Quot.sound (rel_of_draw (Pillowcase.mk_eq_iff.1 h))
  have sk : Function.Surjective k₀ := by
    rintro ⟨z, hz⟩
    obtain ⟨x, rfl⟩ := Quot.exists_rep z
    obtain ⟨s, a, h⟩ := exists_draw fun hc => hz (Pillowcase.isCorner_mk.2 hc)
    exact ⟨Glue.pt base s a, Subtype.ext ((dν s a).trans (Pillowcase.mk_eq_iff.2 h))⟩
  have clk : IsClosedMap k₀ := fun C hC => by
    have : k₀ '' C = ⋃ s, ν s '' (Glue.pt base s ⁻¹' C) := by
      ext z
      rw [mem_iUnion]
      constructor
      · rintro ⟨x, hx, rfl⟩
        obtain ⟨⟨s, a⟩, rfl⟩ := Quot.exists_rep x
        exact ⟨s, a, hx, rfl⟩
      · rintro ⟨s, a, ha, rfl⟩
        exact ⟨_, ha, rfl⟩
    rw [this]
    exact isClosed_iUnion_of_finite fun s => (pν s).isClosedMap _ (hC.preimage (continuous_quot_mk.comp continuous_sigmaMk))
  exact ⟨(Equiv.ofBijective k₀ ⟨ik, sk⟩).toHomeomorphOfContinuousClosed ck clk, fun s a => dν s a⟩

end QOU.Core.LayeredGluing
