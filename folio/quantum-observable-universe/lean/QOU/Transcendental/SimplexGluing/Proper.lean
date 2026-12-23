import QOU.Transcendental.SimplexGluing.Space
import QOU.Core.SimplexGluingSupport

/-!
# SimplexGluing: a simplex maps properly to the glued space

* `Glue.isClosedMap_pt`: the map from one simplex to the glued space is continuous, closed, and has finite
  fibres. So it is proper. There may be infinitely many simplices, glued in any way.

Archimedean step: T3 `Glue.isClosedMap_pt`
-/

set_option autoImplicit false

open Topology Set

namespace QOU.Core.SimplexGluing.Glue

open Point

/-- **A simplex maps to the glued space by a closed map with finite fibres.** -/
theorem isClosedMap_pt {T I : Type*} [Fintype I] [DecidableEq I] {c : ℕ} (G : Glue T I) (t : T) :
    Continuous (pt G t : Point I ℝ c → Space G ℝ c) ∧
      IsClosedMap (pt G t : Point I ℝ c → Space G ℝ c) ∧
        ∀ y : Space G ℝ c, (pt G t ⁻¹' {y}).Finite := by
  have heq := (isOpen_nbhdSet (G := G) (R := ℝ) (c := c)).1
  have hco : ∀ i, Continuous fun p : Point I ℝ c => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have hmap : ∀ σ : Equiv.Perm I, Continuous fun p : Point I ℝ c => p.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => hco (σ.symm i))
  have hinv : ∀ (τ : Equiv.Perm I) (p : Point I ℝ c), (p.map τ).map τ⁻¹ = p := fun τ p =>
    Point.ext (funext fun i => congrArg p.coord (τ.symm_apply_apply i))
  have hinv' : ∀ (τ : Equiv.Perm I) (p : Point I ℝ c), (p.map τ⁻¹).map τ = p := fun τ p =>
    Point.ext (funext fun i => congrArg p.coord (τ.apply_symm_apply i))
  have hc : Continuous (pt G t : Point I ℝ c → Space G ℝ c) :=
    continuous_quot_mk.comp (@continuous_sigmaMk T (fun _ => Point I ℝ c) _ t)
  -- The points of `s` that are glued to `t` by a given bijection, with all points of smaller support.
  let N : T → Equiv.Perm I → Set (Point I ℝ c) := fun s τ =>
    {q | ∀ p : Point I ℝ c, p.supp ⊆ q.supp → Rel G (t, p.map τ⁻¹) (s, p)}
  have hN : ∀ s τ, IsClosed (N s τ) := by
    intro s τ
    have e : N s τ = ⋃ A ∈ {A : Finset I | ∀ p : Point I ℝ c, p.supp ⊆ A →
        Rel G (t, p.map τ⁻¹) (s, p)}, {q : Point I ℝ c | ∀ i, i ∉ A → q.coord i = 0} := by
      ext q
      rw [mem_iUnion₂]
      constructor
      · exact fun h => ⟨q.supp, h, fun i hi => by_contra fun h' => hi (mem_supp.2 h')⟩
      · rintro ⟨A, hA, hq⟩ p hp
        exact hA p fun i hi => by_contra fun h' => mem_supp.1 (hp hi) (hq i h')
    rw [e]
    refine (toFinite _).isClosed_biUnion fun A _ => ?_
    simp only [setOf_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ => isClosed_eq (hco i) continuous_const
  have hrel : ∀ s p q, Rel G (t, p) (s, q) → ∃ τ : Equiv.Perm I, q.map τ⁻¹ = p ∧ q ∈ N s τ := by
    intro s p q h
    obtain ⟨τ, h1, h2⟩ := h.exists_perm_support
    change q = p.map τ at h1
    refine ⟨τ, by rw [h1, hinv], fun p' hp' => ?_⟩
    have h3 := h2 (p'.map τ⁻¹) fun i hi => ?_
    · rwa [hinv'] at h3
    · have h4 : τ i ∈ q.supp := hp' (mem_supp.2 (show p'.coord (τ i) ≠ 0 from (mem_supp (p := p'.map τ⁻¹)).1 hi))
      rw [h1] at h4
      exact mem_supp.2 (by have := mem_supp.1 h4; rwa [map_coord] at this)
  refine ⟨hc, fun C hC => ?_, fun y => ?_⟩
  · -- Closed: test in every simplex.
    refine isOpen_compl_iff.1 ?_
    change IsOpen (Quot.mk _ ⁻¹' (pt G t '' C)ᶜ)
    refine isOpen_sigma_iff.2 fun s => ?_
    have e : Sigma.mk s ⁻¹' (Quot.mk _ ⁻¹' (pt G t '' C)ᶜ) =
        (⋃ τ : Equiv.Perm I, N s τ ∩ (fun q => q.map τ⁻¹) ⁻¹' C)ᶜ := by
      ext q
      refine not_congr ?_
      rw [mem_iUnion]
      constructor
      · rintro ⟨p, hp, h⟩
        obtain ⟨τ, h1, h2⟩ := hrel s p q ((heq _ _ _ _).1 h)
        exact ⟨τ, h2, by rw [mem_preimage, h1]; exact hp⟩
      · rintro ⟨τ, h1, h2⟩
        exact ⟨_, h2, (heq _ _ _ _).2 (h1 q subset_rfl)⟩
    rw [e]
    exact (isClosed_iUnion_of_finite fun τ => (hN s τ).inter (hC.preimage (hmap _))).isOpen_compl
  · -- Finite fibres.
    obtain ⟨⟨s, q⟩, rfl⟩ := Quot.exists_rep y
    refine (finite_range fun τ : Equiv.Perm I => q.map τ⁻¹).subset fun p hp => ?_
    obtain ⟨τ, h1, -⟩ := hrel s p q ((heq _ _ _ _).1 hp)
    exact ⟨τ, h1⟩

end QOU.Core.SimplexGluing.Glue
