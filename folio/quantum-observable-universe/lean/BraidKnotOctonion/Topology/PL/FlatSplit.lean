import BraidKnotOctonion.Topology.PL.ClosureLinkingNumber
import BraidKnotOctonion.Topology.PL.ConnectedSum.Loosen
import BraidKnotOctonion.Topology.PL.ConnectedSum.Carry

/-!
# A link in a plane with at least two components is split

`isSplitLink_of_flat`: a polygonal link in the plane `x₂ = 0` with at least two components is split.
All components but one are lifted at constant speed; the projection to the plane does not change, so the
components stay disjoint.

`isSplitLink_closure_nil`: the closure of the trivial braid on `n ≥ 2` strands is split. It is a family of nested
rectangles in one plane.
-/

set_option autoImplicit false

namespace QOU.MathlibExt.PL

open Set

/-- **A plane link of at least two components is split.** -/
theorem isSplitLink_of_flat (L : PolygonalLink ℝ (Fin 3 → ℝ)) (hL : ∀ i a, (L.comp i).v a 2 = 0) (hk : 2 ≤ L.k) :
    IsSplitLink L := by
  let i₀ : Fin L.k := ⟨0, by omega⟩
  let h : Fin L.k → ℝ := fun i => if i = i₀ then 0 else 1
  let e : Fin 3 → ℝ := Pi.single 2 1
  have e0 : ∀ c : Fin 3, c ≠ 2 → e c = 0 := fun c hc => Pi.single_eq_of_ne hc _
  let I := Σ i : Fin L.k, Fin ((L.comp i).n + 1)
  let s : I → Fin 3 → ℝ := fun p => (L.comp p.1).v p.2
  let t : I → Fin 3 → ℝ := fun p => (L.comp p.1).v ((L.comp p.1).next p.2)
  have hs : Function.Injective s := by
    rintro ⟨i, a⟩ ⟨j, b⟩ hab
    by_cases hij : i = j
    · subst hij
      exact congrArg (Sigma.mk i) ((L.simple i).1 hab)
    · exact absurd (show (L.comp j).v b ∈ (L.comp i).carrier from (show (L.comp i).v a = (L.comp j).v b from hab) ▸ (L.comp i).vertex_mem_carrier a)
        fun hm => Set.disjoint_left.1 (L.disjoint hij) hm ((L.comp j).vertex_mem_carrier b)
  have base : EdgeSystem ℝ s t := edgeSystem_of_dedges L (fun p p' hp => hs (Prod.mk.inj hp).1) (by
    ext x
    constructor
    · rintro ⟨⟨i, a⟩, rfl⟩; exact ⟨i, a, rfl⟩
    · rintro ⟨i, a, rfl⟩; exact ⟨⟨i, a⟩, rfl⟩)
  -- all components except the first are lifted to the height `θ`
  have lift : ∀ θ : ℝ, EdgeSystem ℝ (fun p : I => s p + (θ * h p.1) • e) fun p => t p + (θ * h p.1) • e := by
    intro θ
    refine ⟨fun p p' u u' hu hu' H => base.inj p p' u u' hu hu' ?_, fun p => ?_, fun p => ?_⟩
    · funext c
      by_cases hc : c = 2
      · subst hc
        simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, s, t, hL, mul_zero]
      · have := congrFun H c
        simpa only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, e0 c hc, mul_zero, add_zero] using this
    · exact ⟨⟨p.1, (L.comp p.1).next p.2⟩, rfl⟩
    · exact ⟨⟨p.1, (finRotate _).symm p.2⟩, by simp [s, t, Polygon.next]⟩
  let C : Fin L.k → Polygon ℝ (Fin 3 → ℝ) := fun i =>
    { n := (L.comp i).n, two_le := (L.comp i).two_le, v := fun a => (L.comp i).v a + (1 * h i) • e }
  let L' : PolygonalLink ℝ (Fin 3 → ℝ) := PolygonalLink.ofPieceInjective L.k C
    (fun i j a b u u' hu hu' H => congrArg Sigma.fst ((lift 1).inj ⟨i, a⟩ ⟨j, b⟩ u u' hu hu' H).1)
    fun i a b u u' hu hu' H => by
      obtain ⟨h1, h2⟩ := (lift 1).inj ⟨i, a⟩ ⟨i, b⟩ u u' hu hu' H
      exact ⟨eq_of_heq (Sigma.mk.inj h1).2, h2⟩
  refine ⟨L', EdgeSystem.deltaEquiv_of_straight (fun (θ : unitInterval) (p : I) => s p + ((θ : ℝ) * h p.1) • e)
    (fun θ p => t p + ((θ : ℝ) * h p.1) • e) (fun p => ⟨s p, h p.1 • e, fun θ => ?_⟩)
    (fun p => ⟨t p, h p.1 • e, fun θ => ?_⟩) (fun θ => lift θ) ?_ ?_, {i₀}, ⟨i₀, Finset.mem_singleton_self _⟩,
    ⟨⟨1, by exact hk⟩, ?_⟩, 0, fun i hi a => ?_, fun i hi a => ?_⟩
  · exact congrArg (s p + ·) (mul_smul _ _ _)
  · exact congrArg (t p + ·) (mul_smul _ _ _)
  · ext x
    constructor
    · rintro ⟨i, a, rfl⟩; exact ⟨⟨i, a⟩, by simp [s, t]⟩
    · rintro ⟨⟨i, a⟩, rfl⟩; exact ⟨i, a, by simp [s, t]⟩
  · ext x
    constructor
    · rintro ⟨i, a, rfl⟩; exact ⟨⟨i, a⟩, rfl⟩
    · rintro ⟨⟨i, a⟩, rfl⟩; exact ⟨i, a, rfl⟩
  · refine Finset.mem_compl.2 fun H => ?_
    have H' : (⟨1, hk⟩ : Fin L.k) = i₀ := Finset.mem_singleton.1 H
    exact one_ne_zero (congrArg Fin.val H')
  · obtain rfl := Finset.mem_singleton.1 hi
    show ((L.comp i₀).v a + (1 * h i₀) • e) 2 ≤ 0
    simp [h]
    exact (hL i₀ a).le
  · have hi' : i ≠ i₀ := fun H => hi (Finset.mem_singleton.2 H)
    show 0 < ((L.comp i).v a + (1 * h i) • e) 2
    simp [h, hi', e]
    rw [hL i a]
    split_ifs with hii
    · exact absurd hii hi'
    · simp

namespace GeomBraid

open QOU.BraidKnot QOU.Knot.BraidClosure

/-- **The closure of the trivial braid on at least two strands is split.** -/
theorem isSplitLink_closure_nil (n : ℕ) : IsSplitLink (closureLink ([] : BraidWord (n + 2))) := by
  refine isSplitLink_of_flat _ (fun i a => ?_) ?_
  · change ((closureComp ([] : BraidWord (n + 2)) (repOf _ i)).v a) 2 = 0
    unfold closureComp
    simp [compVerts, pt]
  · show 2 ≤ (reps ([] : BraidWord (n + 2))).card
    have : reps ([] : BraidWord (n + 2)) = Finset.univ := by
      ext r
      simp only [reps, Finset.mem_filter, Finset.mem_univ, true_and, iff_true]
      intro s hs
      obtain ⟨k, hk⟩ := hs
      have h1 : endPerm ([] : BraidWord (n + 2)) = 1 := rfl
      rw [h1, one_zpow, Equiv.Perm.one_apply] at hk
      exact hk.le
    rw [this, Finset.card_fin]; omega

end GeomBraid

end QOU.MathlibExt.PL
