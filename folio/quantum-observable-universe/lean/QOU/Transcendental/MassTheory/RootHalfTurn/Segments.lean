import QOU.Transcendental.MassTheory.RootHalfTurn.Monodromy
import QOU.Transcendental.MathlibExt.PathLebesgue.MemOfLocally
import QOU.Transcendental.MathlibExt.LocalCocycleGenerated

/-!
# A subgroupoid that contains the straight segments contains every path of configurations

Every path of configurations is, up to homotopy, a composition of straight segments that lie in
small balls of configurations. So a property of arrows of the fundamental groupoid that passes to
compositions and inverses holds for all arrows once it holds for segments.

Archimedean step: T3 mem_of_segments
-/

set_option autoImplicit false

namespace QOU.Mass.RootHalfTurn

open Set Metric CategoryTheory _root_.KZHolonomy _root_.MathlibExt

theorem mem_of_segments {n : ℕ} (S : Subgroupoid (FundamentalGroupoid (confSet n)))
    (h : ∀ {x y : confSet n} (γ : Path x y),
      (∀ t : unitInterval, (γ t : Fin n → ℂ) = (1 - (t : ℝ)) • (x : Fin n → ℂ) + (t : ℝ) • y.1) →
      (⟦γ⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈ S.arrows _ _)
    {x y : confSet n} (γ : Path x y) :
    (⟦γ⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) ∈ S.arrows _ _ := by
  refine Subgroupoid.mem_of_locally S
    (fun i : {i : (Fin n → ℂ) × ℝ // ball i.1 i.2 ⊆ confSet n} =>
      (Subtype.val ⁻¹' ball i.1.1 i.1.2 : Set (confSet n)))
    (fun i => isOpen_ball.preimage continuous_subtype_val) ?_ γ fun t => ?_
  · rintro ⟨⟨c, r⟩, hi⟩ x y p hp
    have hx : x.1 ∈ ball c r := by simpa using hp 0
    have hy : y.1 ∈ ball c r := by simpa using hp 1
    have hs : ∀ t : unitInterval, (1 - (t : ℝ)) • x.1 + (t : ℝ) • y.1 ∈ ball c r := fun t =>
      convex_ball c r hx hy (by linarith [t.2.2]) t.2.1 (by ring)
    let s : Path x y :=
      { toFun := fun t => ⟨_, hi (hs t)⟩
        continuous_toFun := by refine Continuous.subtype_mk ?_ _; fun_prop
        source' := by ext1; simp
        target' := by ext1; simp }
    have e : (⟦p⟧ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) = ⟦s⟧ := by
      have : ContractibleSpace (ball c r) := (convex_ball c r).contractibleSpace ⟨_, hx⟩
      let j : C(ball c r, confSet n) := ⟨fun u => ⟨u.1, hi u.2⟩, by fun_prop⟩
      let p' : Path (⟨x.1, hx⟩ : ball c r) ⟨y.1, hy⟩ :=
        { toFun := fun t => ⟨(p t).1, hp t⟩
          continuous_toFun := by fun_prop
          source' := by ext1; simp
          target' := by ext1; simp }
      let s' : Path (⟨x.1, hx⟩ : ball c r) ⟨y.1, hy⟩ :=
        { toFun := fun t => ⟨(s t).1, hs t⟩
          continuous_toFun := by fun_prop
          source' := by ext1; simp
          target' := by ext1; simp }
      exact Quotient.sound ((SimplyConnectedSpace.paths_homotopic p' s').map j)
    rw [e]
    exact h s fun t => rfl
  · obtain ⟨r, hr, hb⟩ := Metric.isOpen_iff.mp (isOpen_confSet n) _ (γ t).2
    exact ⟨⟨⟨(γ t).1, r⟩, hb⟩, mem_ball_self hr⟩

end QOU.Mass.RootHalfTurn
