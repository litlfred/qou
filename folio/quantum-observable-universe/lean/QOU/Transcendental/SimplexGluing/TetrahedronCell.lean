import QOU.Transcendental.SimplexGluing.Space
import QOU.Core.TetrahedronLayer
import Mathlib.Topology.Instances.Real.Lemmas

/-!
# SimplexGluing: a tetrahedron without its vertices is a layer over a square without its corners

* `exists_tetrahedron_cell`: the points `(v, s)` with `v` in the square, not a corner, and
  `0 ≤ s ≤ height v` are homeomorphic to the tetrahedron without its vertices, by the coordinates of
  `QOU.Core.TetrahedronLayer`.

Archimedean step: T3 `exists_tetrahedron_cell`
-/

set_option autoImplicit false

namespace QOU.Core.SimplexGluing

open TetrahedronLayer Finset

/-- The unit square without its corners. -/
def Square : Type := {v : ℝ × ℝ // (0 ≤ v.1 ∧ v.1 ≤ 1) ∧ (0 ≤ v.2 ∧ v.2 ≤ 1) ∧
  ¬((v.1 = 0 ∨ v.1 = 1) ∧ (v.2 = 0 ∨ v.2 = 1))}

instance : TopologicalSpace Square := instTopologicalSpaceSubtype

/-- **A tetrahedron without its vertices is a layer over a square without its corners.** -/
theorem exists_tetrahedron_cell :
    ∃ f : {x : Square × ℝ // 0 ≤ x.2 ∧ x.2 ≤ height x.1.1.1 x.1.1.2} ≃ Point (Fin 4) ℝ 2,
      Continuous f ∧ Continuous f.symm ∧
        (∀ x, (f x).coord = point x.1.1.1.1 x.1.1.1.2 x.1.2) ∧
        ∀ p, (f.symm p).1.1.1 = (p.coord 1 + p.coord 2, p.coord 1 + p.coord 3) ∧
          (f.symm p).1.2 = min (p.coord 2) (p.coord 3) := by
  -- A point with at most one nonzero coordinate lies over a corner.
  have hcard : ∀ {x y h : ℝ}, 0 ≤ h → h ≤ height x y →
      ¬((x = 0 ∨ x = 1) ∧ (y = 0 ∨ y = 1)) →
        2 ≤ (univ.filter fun i => point x y h i ≠ 0).card := by
    intro x y h h0 h1 hn
    obtain ⟨-, hs⟩ := point_mem h0 h1
    obtain ⟨e1, e2, -⟩ := coords_point x y h
    by_contra hc
    have hc' := card_le_one.1 (Nat.lt_succ_iff.1 (not_le.1 hc))
    have hk : ∃ k, ∀ i, i ≠ k → point x y h i = 0 := by
      by_cases hh : ∃ k, point x y h k ≠ 0
      · obtain ⟨k, hk⟩ := hh
        refine ⟨k, fun i hi => by_contra fun h' => hi (hc' i ?_ k ?_)⟩
        · exact mem_filter.2 ⟨mem_univ _, h'⟩
        · exact mem_filter.2 ⟨mem_univ _, hk⟩
      · exact ⟨0, fun i _ => by_contra fun h' => hh ⟨i, h'⟩⟩
    obtain ⟨k, hk⟩ := hk
    rw [Fin.sum_univ_four] at hs
    refine hn ?_
    generalize point x y h = p at hs hk e1 e2
    rw [← e1, ← e2]
    have h4 : ∀ k : Fin 4, k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by decide
    obtain rfl | rfl | rfl | rfl := h4 k
    · rw [hk 1 (by decide), hk 2 (by decide), hk 3 (by decide)]
      exact ⟨.inl (add_zero 0), .inl (add_zero 0)⟩
    · rw [hk 0 (by decide), hk 2 (by decide), hk 3 (by decide)] at hs
      rw [hk 2 (by decide), hk 3 (by decide)]
      exact ⟨.inr (by linarith), .inr (by linarith)⟩
    · rw [hk 0 (by decide), hk 1 (by decide), hk 3 (by decide)] at hs
      rw [hk 1 (by decide), hk 3 (by decide)]
      exact ⟨.inr (by linarith), .inl (add_zero 0)⟩
    · rw [hk 0 (by decide), hk 1 (by decide), hk 2 (by decide)] at hs
      rw [hk 1 (by decide), hk 2 (by decide)]
      exact ⟨.inl (add_zero 0), .inr (by linarith)⟩
  have hcorner : ∀ p : Point (Fin 4) ℝ 2, ¬((p.coord 1 + p.coord 2 = 0 ∨ p.coord 1 + p.coord 2 = 1) ∧
      (p.coord 1 + p.coord 3 = 0 ∨ p.coord 1 + p.coord 3 = 1)) := by
    intro p hp
    have hs := p.sum_eq
    rw [Fin.sum_univ_four] at hs
    have n0 := p.nonneg 0
    have n1 := p.nonneg 1
    have n2 := p.nonneg 2
    have n3 := p.nonneg 3
    have h4 : ∀ k : Fin 4, k = 0 ∨ k = 1 ∨ k = 2 ∨ k = 3 := by decide
    have : ∃ k, ∀ i, i ≠ k → p.coord i = 0 := by
      rcases hp with ⟨h | h, h' | h'⟩
      · have z1 : p.coord 1 = 0 := by linarith
        have z2 : p.coord 2 = 0 := by linarith
        have z3 : p.coord 3 = 0 := by linarith
        refine ⟨0, fun i hi => ?_⟩
        rcases h4 i with rfl | rfl | rfl | rfl <;> first | exact absurd rfl hi | assumption
      · have z0 : p.coord 0 = 0 := by linarith
        have z1 : p.coord 1 = 0 := by linarith
        have z2 : p.coord 2 = 0 := by linarith
        refine ⟨3, fun i hi => ?_⟩
        rcases h4 i with rfl | rfl | rfl | rfl <;> first | exact absurd rfl hi | assumption
      · have z0 : p.coord 0 = 0 := by linarith
        have z1 : p.coord 1 = 0 := by linarith
        have z3 : p.coord 3 = 0 := by linarith
        refine ⟨2, fun i hi => ?_⟩
        rcases h4 i with rfl | rfl | rfl | rfl <;> first | exact absurd rfl hi | assumption
      · have z0 : p.coord 0 = 0 := by linarith
        have z2 : p.coord 2 = 0 := by linarith
        have z3 : p.coord 3 = 0 := by linarith
        refine ⟨1, fun i hi => ?_⟩
        rcases h4 i with rfl | rfl | rfl | rfl <;> first | exact absurd rfl hi | assumption
    obtain ⟨k, hk⟩ := this
    refine absurd p.card (not_le.2 (Nat.lt_succ_of_le (card_le_one.2 fun i hi j hj => ?_)))
    have hi' : i = k := by_contra fun h => (mem_filter.1 hi).2 (hk i h)
    have hj' : j = k := by_contra fun h => (mem_filter.1 hj).2 (hk j h)
    rw [hi', hj']
  have hco : ∀ i, Continuous fun p : Point (Fin 4) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  let F : {x : Square × ℝ // 0 ≤ x.2 ∧ x.2 ≤ height x.1.1.1 x.1.1.2} → Point (Fin 4) ℝ 2 := fun x =>
    ⟨point x.1.1.1.1 x.1.1.1.2 x.1.2, (point_mem x.2.1 x.2.2).1, (point_mem x.2.1 x.2.2).2,
      hcard x.2.1 x.2.2 x.1.1.2.2.2⟩
  let S : Point (Fin 4) ℝ 2 → Square := fun p =>
    ⟨(p.coord 1 + p.coord 2, p.coord 1 + p.coord 3), by
      have hs := p.sum_eq
      rw [Fin.sum_univ_four] at hs
      have n0 := p.nonneg 0
      have n1 := p.nonneg 1
      have n2 := p.nonneg 2
      have n3 := p.nonneg 3
      exact ⟨⟨by dsimp only; linarith, by dsimp only; linarith⟩,
        ⟨by dsimp only; linarith, by dsimp only; linarith⟩, hcorner p⟩⟩
  let G : Point (Fin 4) ℝ 2 → {x : Square × ℝ // 0 ≤ x.2 ∧ x.2 ≤ height x.1.1.1 x.1.1.2} := fun p =>
    ⟨(S p, min (p.coord 2) (p.coord 3)), (point_coords p.nonneg p.sum_eq).2.1,
      (point_coords p.nonneg p.sum_eq).2.2.1⟩
  refine ⟨⟨F, G, fun x => ?_, fun p => ?_⟩, ?_, ?_, fun _ => rfl, fun _ => ⟨rfl, rfl⟩⟩
  · obtain ⟨h1, h2, h3⟩ := coords_point x.1.1.1.1 x.1.1.1.2 x.1.2
    exact Subtype.ext (Prod.ext (Subtype.ext (Prod.ext h1 h2)) h3)
  · exact Point.ext (point_coords p.nonneg p.sum_eq).1
  · have c1 : Continuous fun x : {x : Square × ℝ // 0 ≤ x.2 ∧ x.2 ≤ height x.1.1.1 x.1.1.2} =>
        x.1.1.1 := continuous_subtype_val.comp (continuous_fst.comp continuous_subtype_val)
    have cx := continuous_fst.comp c1
    have cy := continuous_snd.comp c1
    have cs : Continuous fun x : {x : Square × ℝ // 0 ≤ x.2 ∧ x.2 ≤ height x.1.1.1 x.1.1.2} =>
        x.1.2 := continuous_snd.comp continuous_subtype_val
    refine continuous_induced_rng.2 (continuous_pi fun i => ?_)
    fin_cases i
    · exact (continuous_const.sub (cx.max cy)).sub cs
    · exact (cx.min cy).sub cs
    · exact cs.add (cx.sub (cx.min cy))
    · exact cs.add (cy.sub (cx.min cy))
  · exact ((((hco 1).add (hco 2)).prodMk ((hco 1).add (hco 3))).subtype_mk _ |>.prodMk
      ((hco 2).min (hco 3))).subtype_mk _

end QOU.Core.SimplexGluing
