import QOU.Core.TwoThreeMove
import QOU.Transcendental.SimplexGluing.InequalityPieces
import QOU.Transcendental.SimplexGluing.Space

/-!
# SimplexGluing: a 2–3 move does not change the space

* `Glue.IsMove.exists_homeomorph`: if the gluing `G` has three tetrahedra around an edge, and `G'` has the two tetrahedra with a common face instead
  (`Glue.IsMove`), then the glued spaces are homeomorphic: there is a bijection that is continuous in both directions. It sends a point of the bipyramid to the same
  point, under its name in the other cut (`Glue.Rep`), and it does not move the other tetrahedra.

**Why.** The names agree with the gluing in both directions (`QOU.Core.TwoThreeMove`), so they give a bijection. It is continuous on each of the closed pieces of a tetrahedron
that are given by the order of two coordinates.

Archimedean step: T3 `Glue.IsMove.exists_homeomorph`

-- Ref: [neumann-zagier1985] Neumann, Zagier, Volumes of hyperbolic three-manifolds, Topology 24 (1985) 307-332.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

namespace Glue

variable {T : Type*} {G : Glue (T ⊕ Fin 3) (Fin 4)} {G' : Glue (T ⊕ Fin 2) (Fin 4)}

/-- **A 2–3 move does not change the space.** -/
theorem IsMove.exists_homeomorph (hm : IsMove G G') {θ : ℝ} (hθ : 3 * θ = 2) :
    ∃ f : Space G ℝ 2 ≃ Space G' ℝ 2, Continuous f ∧ Continuous f.symm ∧
      ∀ x y, Rep hθ x y → f (pt G x.1 x.2) = pt G' y.1 y.2 := by
  have hη : 2 * (3 / 2 : ℝ) = 3 := by norm_num
  have hco : ∀ i, Continuous fun p : Point (Fin 4) ℝ 2 => p.coord i := fun i => (continuous_apply i).comp continuous_induced_dom
  have hmap : ∀ σ : Equiv.Perm (Fin 4), Continuous fun p : Point (Fin 4) ℝ 2 => p.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => hco (σ.symm i))
  have hdown : ∀ s, Continuous fun p : Point (Fin 4) ℝ 2 => p.down hθ s := fun s => continuous_induced_rng.2 (continuous_pi fun i => by
    have h0 := hco 0
    have h1 := hco 1
    have h2 := hco 2
    have h3 := hco 3
    change Continuous fun p : Point (Fin 4) ℝ 2 => Point.downFun θ s p.coord i
    fin_cases s <;> fin_cases i <;> simp only [Point.downFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;> fun_prop)
  have hup : ∀ s, Continuous fun p : Point (Fin 4) ℝ 2 => p.up hη s := fun s => continuous_induced_rng.2 (continuous_pi fun i => by
    have h0 := hco 0
    have h1 := hco 1
    have h2 := hco 2
    have h3 := hco 3
    change Continuous fun p : Point (Fin 4) ℝ 2 => Point.upFun (3 / 2) s p.coord i
    fin_cases s <;> fin_cases i <;> simp only [Point.upFun, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Matrix.cons_val] <;> fun_prop)
  have hpt : ∀ t, Continuous (pt (R := ℝ) (c := 2) G t) := fun t => continuous_quot_mk.comp continuous_sigmaMk
  have hpt' : ∀ t, Continuous (pt (R := ℝ) (c := 2) G' t) := fun t => continuous_quot_mk.comp continuous_sigmaMk
  -- A name in the other cut, for every point.
  choose f hf using Rep.exists_right (T := T) hθ
  choose g hg using Rep.exists_left (T := T) hθ hη
  let F : Space G ℝ 2 → Space G' ℝ 2 := Quot.lift (fun a => pt G' (f (a.1, a.2)).1 (f (a.1, a.2)).2) fun _ _ h => Quot.sound (hm.rel_right hθ hη h (hf _) (hf _))
  let F' : Space G' ℝ 2 → Space G ℝ 2 := Quot.lift (fun a => pt G (g (a.1, a.2)).1 (g (a.1, a.2)).2) fun _ _ h => Quot.sound (hm.rel_left hθ hη h (hg _) (hg _))
  have eF : ∀ x y, Rep hθ x y → F (pt G x.1 x.2) = pt G' y.1 y.2 := fun _ _ h => Quot.sound (hm.agree_right hθ (hf _) h)
  have eF' : ∀ x y, Rep hθ x y → F' (pt G' y.1 y.2) = pt G x.1 x.2 := fun _ _ h => Quot.sound (hm.agree_left hθ hη (hg _) h)
  have hF : Continuous F := by
    refine continuous_quot_lift _ (continuous_sigma fun t => ?_)
    change Continuous fun p => F (pt G t p)
    rcases t with t | k
    · exact (hpt' (.inl t)).congr fun p => (eF _ _ (.other t p)).symm
    · rw [← continuousOn_univ]
      refine continuousOn_pieces (hco 1) (hco 0) ?_ ?_
      · exact ((hpt' (.inr 0)).comp ((hmap (bip 0 k)).comp (hdown 0))).continuousOn.congr fun p hp => eF _ _ (.near 0 k p hp.2)
      · exact ((hpt' (.inr 1)).comp ((hmap (bip 1 k)).comp (hdown 1))).continuousOn.congr fun p hp => eF _ _ (.near 1 k p hp.2)
  have hF' : Continuous F' := by
    refine continuous_quot_lift _ (continuous_sigma fun t => ?_)
    change Continuous fun p => F' (pt G' t p)
    rcases t with t | s
    · exact (hpt (.inl t)).congr fun p => (eF' _ _ (.other t p)).symm
    · have piece : ∀ (k : Fin 3) (A : Set (Point (Fin 4) ℝ 2)), (∀ q ∈ A, ∀ i, q.coord (vert s k) ≤ q.coord (vert s i)) →
          ContinuousOn (fun p => F' (pt G' (.inr s) p)) A := fun k A hA =>
        ((hpt (.inr k)).comp ((hup s).comp (hmap (bip s k)⁻¹))).continuousOn.congr fun q hq =>
          eF' _ _ ((rep_iff hθ hη s k _ q).2 ⟨hA q hq, rfl⟩)
      rw [← continuousOn_univ]
      refine continuousOn_pieces (hco (vert s 0)) (hco (vert s 1)) ?_ ?_
      · refine continuousOn_pieces (hco (vert s 0)) (hco (vert s 2)) (piece 0 _ ?_) (piece 2 _ ?_)
        · rintro q ⟨⟨-, a⟩, b⟩ i
          fin_cases i
          exacts [le_rfl, a, b]
        · rintro q ⟨⟨-, a⟩, b⟩ i
          fin_cases i
          exacts [b, le_trans b a, le_rfl]
      · refine continuousOn_pieces (hco (vert s 1)) (hco (vert s 2)) (piece 1 _ ?_) (piece 2 _ ?_)
        · rintro q ⟨⟨-, a⟩, b⟩ i
          fin_cases i
          exacts [a, le_rfl, b]
        · rintro q ⟨⟨-, a⟩, b⟩ i
          fin_cases i
          exacts [le_trans b a, b, le_rfl]
  refine ⟨⟨F, F', ?_, ?_⟩, hF, hF', eF⟩
  · rintro ⟨⟨t, p⟩⟩
    exact (congrArg F' (eF _ _ (hf (t, p)))).trans (eF' _ _ (hf (t, p)))
  · rintro ⟨⟨t, p⟩⟩
    exact (congrArg F (eF' _ _ (hg (t, p)))).trans (eF _ _ (hg (t, p)))

end Glue

end QOU.Core.SimplexGluing
