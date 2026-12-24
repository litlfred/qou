import QOU.Transcendental.SimplexGluing.AttachCell
import QOU.Transcendental.SimplexGluing.TetrahedronCell

/-!
# SimplexGluing: gluing on a tetrahedron along two faces does not change the space

`Y` is a space with a collar `c` of its boundary `Z`. A tetrahedron without its vertices is glued to `Z` along
its faces opposite `2` and `3`. These two faces, unfolded, are a square without its corners, and
`q : Square → Z` says where they go. Sides of the square may be identified in `Z`.

* `exists_attach_tetrahedron`: the result is homeomorphic to `Y`. A point of the other two faces goes to the
  boundary point under it, and boundary points not under the inside of the square stay where they are.

So on the boundary surface the diagonal `01` of the square is replaced by the diagonal `23`: a flip.

Archimedean step: T3 `exists_attach_tetrahedron`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing

open TetrahedronLayer

/-- **Gluing on a tetrahedron along two adjacent faces does not change the space.** -/
theorem exists_attach_tetrahedron {W Y Z : Type*} [TopologicalSpace W] [TopologicalSpace Y]
    [TopologicalSpace Z] {q : Square → Z} (hq : IsProperMap q)
    (hqq : ∀ v v', q v = q v' → v = v' ∨ (height v.1.1 v.1.2 = 0 ∧ height v'.1.1 v'.1.2 = 0))
    (hqo : IsOpen (q '' {v | 0 < height v.1.1 v.1.2}))
    {c : {x : Z × ℝ // -1 ≤ x.2 ∧ x.2 ≤ 0} → Y} (hc : IsClosedEmbedding c)
    (ho : IsOpen (c '' {x | -1 < x.1.2})) {i : Y → W} (hi : IsClosedEmbedding i)
    {t : Point (Fin 4) ℝ 2 → W} (ht : Continuous t) (htc : IsClosedMap t)
    (hW : ∀ w, w ∈ range i ∨ w ∈ range t)
    (htt : ∀ p p' v v', v.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) →
      v'.1 = (p'.coord 1 + p'.coord 2, p'.coord 1 + p'.coord 3) →
        (t p = t p' ↔ q v = q v' ∧ min (p.coord 2) (p.coord 3) = min (p'.coord 2) (p'.coord 3)))
    (hit : ∀ y p v, v.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) →
      (i y = t p ↔ min (p.coord 2) (p.coord 3) = 0 ∧ y = c ⟨(q v, 0), by norm_num, le_rfl⟩)) :
    ∃ h : W ≃ Y, Continuous h ∧ Continuous h.symm ∧ (∀ y, y ∉ range c → h (i y) = y) ∧
      (∀ p v, v.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) →
        min (p.coord 0) (p.coord 1) = 0 → h (t p) = c ⟨(q v, 0), by norm_num, le_rfl⟩) ∧
        ∀ z, z ∉ q '' {v | 0 < height v.1.1 v.1.2} →
          h (i (c ⟨(z, 0), by norm_num, le_rfl⟩)) = c ⟨(z, 0), by norm_num, le_rfl⟩ := by
  obtain ⟨f, hf, hf', -, hf2⟩ := exists_tetrahedron_cell
  have hv : Continuous fun v : Square => v.1 := continuous_subtype_val
  have hH : Continuous fun v : Square => height v.1.1 v.1.2 :=
    ((continuous_fst.comp hv).min (continuous_snd.comp hv)).min
      (continuous_const.sub ((continuous_fst.comp hv).max (continuous_snd.comp hv)))
  have hH0 : ∀ v : Square, 0 ≤ height v.1.1 v.1.2 := fun v =>
    le_min (le_min v.2.1.1 v.2.2.1.1) (sub_nonneg.2 (max_le v.2.1.2 v.2.2.1.2))
  have hp : ∀ x, x.1.1.1 = ((f x).coord 1 + (f x).coord 2, (f x).coord 1 + (f x).coord 3) ∧
      x.1.2 = min ((f x).coord 2) ((f x).coord 3) := fun x => by
    have := hf2 (f x)
    rwa [f.symm_apply_apply] at this
  have fc : IsClosedMap f := (Homeomorph.mk f hf hf').isClosedMap
  obtain ⟨h, h1, h2, h3, h4, h5⟩ := exists_attach_cell hH hH0 hq hqq hqo hc ho hi
    (t := t ∘ f) (ht.comp hf) (htc.comp fc)
    (fun w => (hW w).imp_right fun ⟨p, hp⟩ => ⟨f.symm p, by
      rw [Function.comp_apply, f.apply_symm_apply, hp]⟩)
    (fun x x' => by
      rw [(hp x).2, (hp x').2]
      exact htt _ _ _ _ (hp x).1 (hp x').1)
    fun y x => by rw [(hp x).2]; exact hit _ _ _ (hp x).1
  refine ⟨h, h1, h2, h3, fun p v hpv h0 => ?_, h5⟩
  rw [← h4 v]
  refine congrArg h (congrArg t (f.symm_apply_eq.1 ?_))
  have e := point_coords p.nonneg p.sum_eq
  refine Subtype.ext (Prod.ext (Subtype.ext ((hf2 p).1.trans hpv.symm)) ((hf2 p).2.trans ?_))
  change _ = height v.1.1 v.1.2
  rw [hpv]
  have := e.2.2.2
  rw [h0] at this
  exact (sub_eq_zero.1 this).symm

end QOU.Core.SimplexGluing
