import QOU.Transcendental.SimplexGluing.Connected
import QOU.Transcendental.SimplexGluing.FundamentalGroup
import QOU.Core.TwoBridgeSpaceGlue

/-!
# SimplexGluing: the fundamental group of the glued tetrahedra of a 2-bridge diagram is the knot group

Let `X` be the space glued from the tetrahedra of the collapsed triangulation of a 2-bridge word, with
the vertices removed.

* `Word.fundamentalGroup_equiv_dehnGroup`: the tetrahedra map continuously to `X`, `X` is a path connected
  Hausdorff space, and its fundamental group is isomorphic to the group of the diagram in Dehn's
  presentation.

Both groups carry the universal flat cocycle on the triangulation (`Word.exists_universal`,
`Glue.exists_universal_cocycle`), so they are isomorphic. That `X` is homeomorphic to the complement of
the knot is a separate statement and is not claimed here.

Archimedean step: T3 `Word.fundamentalGroup_equiv_dehnGroup`
-/

set_option autoImplicit false

namespace QOU.Core.OctahedralGluing

open QOU.Core.SimplexGluing Glue Diagram

namespace Word

variable {n : ℕ} {w : Word n} {one p : Fin (n + 1)}

/-- **The fundamental group of the glued tetrahedra is the knot group.** -/
theorem fundamentalGroup_equiv_dehnGroup [∀ x a b, Decidable (w.diagram.CrushedEdge cut x a b)]
    (h : w.Mixed one p) :
    (∀ t, Continuous (pt w.tetGlue t : Point (Fin 4) ℝ 2 → Space w.tetGlue ℝ 2)) ∧
      T2Space (Space w.tetGlue ℝ 2) ∧ PathConnectedSpace (Space w.tetGlue ℝ 2) ∧
      ∀ b : Space w.tetGlue ℝ 2, Nonempty
        (FundamentalGroup (Space w.tetGlue ℝ 2) b ≃* w.diagram.DehnGroup (w.O one)) := by
  have hS : ¬ w.Removed (w.S one) :=
    (isTet_iff h _).1 (.inr (.inl ⟨one, le_rfl, h.one_lt, rfl⟩))
  let t₀ : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} := ⟨w.S one, hS⟩
  obtain ⟨hpt, hconn⟩ : _ ∧ PathConnectedSpace (Space w.tetGlue ℝ 2) :=
    pathConnectedSpace (by norm_num) (by simp) t₀ fun t => eqvGen_linked h hS t
  refine ⟨hpt, t2Space.1, hconn, fun b' => ?_⟩
  obtain ⟨b, κ, ⟨κpot, hκpot⟩, hκ⟩ := exists_universal_cocycle (G := w.tetGlue) (c := 2) (by norm_num)
    (by simp) (fun t k t' t'' σ τ h1 h2 => tetGlue_unique h t k t' t'' σ τ h1 h2) t₀
  obtain ⟨c, hc, -⟩ := exists_universal.{_, 0} h
  let el : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x} → Fin 4 → w.diagram.DehnGroup (w.O one) :=
    fun x f => c.el x.1 f
  obtain ⟨cpot, hcpot⟩ := exists_isPotential_tetGlue h c
  obtain ⟨k, hk⟩ := exists_flat_of_isPotential h κ hκpot
  -- The two homomorphisms.
  obtain ⟨φ, ⟨γ, hγ1, hγ⟩, -⟩ := hc k
  obtain ⟨ψ, ⟨δ, hδ1, hδ⟩, -⟩ := hκ el ⟨cpot, hcpot⟩
  -- The relation for `φ` on all glued faces, not only on the rows of the table.
  have hγ' : ∀ (x : {x : Fin (n + 1) × Fin 4 // ¬ w.Removed x}) f y σ, w.tetGlue x f y σ →
      κ x f = (γ x.1)⁻¹ * φ (el x f) * γ y.1 := by
    intro x f y σ ht
    rw [← hk x f]
    rcases table_of_through h x.2 y.2 ht with t | ⟨τ, t, -⟩
    · exact hγ _ _ _ _ _ t
    · have h1 := hγ _ _ _ _ _ t
      have h2 := FlatCocycle.el_back h k t
      have h3 := FlatCocycle.el_back h c t
      change k.el x.1 f = (γ x.1)⁻¹ * φ (c.el x.1 f) * γ y.1
      rw [h2, h3, h1, map_inv]
      group
  -- Both composites are the identity, by uniqueness.
  have h1 : φ.comp ψ = MonoidHom.id _ := by
    refine (hκ κ ⟨κpot, hκpot⟩).unique ⟨fun x => φ (δ x) * γ x.1, ?_, fun x f y σ ht => ?_⟩
      ⟨fun _ => 1, rfl, fun x f y σ _ => ?_⟩
    · change φ (δ t₀) * γ (w.S one) = 1
      rw [hδ1, hγ1, map_one, one_mul]
    · refine (hγ' x f y σ ht).trans ?_
      rw [hδ x f y σ ht]
      simp only [map_mul, map_inv, MonoidHom.comp_apply]
      group
    · rw [inv_one, one_mul, mul_one]; rfl
  have h2 : ψ.comp φ = MonoidHom.id _ := by
    have hall : ∀ x : Fin (n + 1) × Fin 4, ∃ g, ∀ hx : ¬ w.Removed x, g = ψ (γ x) * δ ⟨x, hx⟩ :=
      fun x => by
        by_cases hx : w.Removed x
        · exact ⟨1, fun hx' => absurd hx hx'⟩
        · exact ⟨ψ (γ x) * δ ⟨x, hx⟩, fun _ => rfl⟩
    choose ε hε using hall
    refine (hc c).unique ⟨ε, ?_, fun x y f g σ t => ?_⟩ ⟨fun _ => 1, rfl, fun x y f g σ _ => ?_⟩
    · rw [hε _ hS, hγ1, map_one, one_mul]; exact hδ1
    · have hx := (isTet_iff h x).1 (t.row h).1
      have hy := (isTet_iff h y).1 (t.row h).2.1
      obtain ⟨τ, -, hτ⟩ := (t.row h).2.2.1.symm
      have hb : Function.Bijective σ :=
        Finite.injective_iff_bijective.1 (Function.LeftInverse.injective hτ)
      have hG : w.tetGlue ⟨x, hx⟩ f ⟨y, hy⟩ (Equiv.ofBijective σ hb) := by
        change w.diagram.Through cut (x, f) (y, σ f) σ
        rw [t.map_face]; exact (t.row h).2.2.1
      have e1 := hδ _ _ _ _ hG
      rw [hγ' _ _ _ _ hG] at e1
      rw [hε x hx, hε y hy]
      change c.el x f = (δ ⟨x, hx⟩)⁻¹ * ψ ((γ x)⁻¹ * φ (c.el x f) * γ y) * δ ⟨y, hy⟩ at e1
      refine e1.trans ?_
      simp only [map_mul, map_inv, MonoidHom.comp_apply]
      group
    · rw [inv_one, one_mul, mul_one]; rfl
  exact ⟨(FundamentalGroup.fundamentalGroupMulEquivOfPathConnected b' b).trans
    (MonoidHom.toMulEquiv ψ φ h1 h2)⟩

end Word

end QOU.Core.OctahedralGluing
