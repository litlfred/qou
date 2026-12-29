import QOU.Transcendental.SimplexGluing.EdgeBump
import QOU.Transcendental.SimplexGluing.Unpinch

/-!
# SimplexGluing: opening a pinched edge that a folding exchanges with another edge

* `exists_open_pair`: a folded product over a surface may be pinched along an edge. If the folding of the bottom
  exchanges this edge with one where the height is positive, and the height is positive inside the triangles, then
  the height can be raised near the edge, and nowhere lowered, without changing the space.

Archimedean step: T3 `exists_open_pair`
-/

set_option autoImplicit false

open Topology

namespace QOU.Core.SimplexGluing

open Point

/-- **A pinched edge is opened across a folding.** -/
theorem exists_open_pair {S Z : Type*} [Finite S] [DecidableEq S] [TopologicalSpace Z] {E : Glue S (Fin 3)}
    (hS : E.IsSurf) {μ : S → Point (Fin 3) ℝ 2 → Z} (hμ : IsMarked μ) (hE : Respects ℝ E μ)
    (hp : ∀ s, IsProperMap (μ s)) {φ : S → S} {τ : S → Equiv.Perm (Fin 3)}
    (hφ : ∀ s, φ (φ s) = s ∧ τ (φ s) = (τ s)⁻¹) {s₀ s₁ : S} {k₀ : Fin 3} {σ : Equiv.Perm (Fin 3)}
    (h01 : s₀ ≠ s₁) (he : E s₀ k₀ s₁ σ) (hA : ∀ s, (φ s = s₀ ∨ φ s = s₁) ↔ ¬(s = s₀ ∨ s = s₁))
    (he' : E (φ s₀) (τ s₀ k₀) (φ s₁) (τ s₁ * σ * (τ s₀)⁻¹)) {h : Z → ℝ} (ch : Continuous h) (h0 : ∀ z, 0 ≤ h z)
    (hin : ∀ s a, (∀ i, 0 < a.coord i) → 0 < h (μ s a))
    (hpart : ∀ a, a.coord (τ s₀ k₀) = 0 → (∀ i, i ≠ τ s₀ k₀ → 0 < a.coord i) → 0 < h (μ (φ s₀) a))
    (r : Z → Z → Prop) :
    ∃ h' : Z → ℝ, Continuous h' ∧ (∀ z, h z ≤ h' z) ∧
      (∀ a, a.coord k₀ = 0 → (∀ i, i ≠ k₀ → 0 < a.coord i) → 0 < h' (μ s₀ a)) ∧
      ∃ e : Folded h (foldOf μ φ fun s a => a.map (τ s)) r ≃ Folded h' (foldOf μ φ fun s a => a.map (τ s)) r,
        Continuous e ∧ Continuous e.symm := by
  have hcoord : ∀ i, Continuous fun p : Point (Fin 3) ℝ 2 => p.coord i := fun i =>
    (continuous_apply i).comp continuous_induced_dom
  have hmap : ∀ σ : Equiv.Perm (Fin 3), Continuous fun p : Point (Fin 3) ℝ 2 => p.map σ := fun σ =>
    continuous_induced_rng.2 (continuous_pi fun i => hcoord (σ.symm i))
  have mapmap : ∀ (σ σ' : Equiv.Perm (Fin 3)) (a : Point (Fin 3) ℝ 2), (a.map σ).map σ' = a.map (σ' * σ) :=
    fun _ _ _ => rfl
  have h01' : φ s₀ ≠ φ s₁ := fun e => h01 (by rw [← (hφ s₀).1, e, (hφ s₁).1])
  -- The product of the coordinates other than `k`.
  let F : Fin 3 → Point (Fin 3) ℝ 2 → ℝ := fun k a => ∏ i ∈ Finset.univ.erase k, a.coord i
  have cF : ∀ k, Continuous (F k) := fun k => continuous_finset_prod _ fun i _ => hcoord i
  have F0 : ∀ k i a, i ≠ k → a.coord i = 0 → F k a = 0 := fun k i a hi ha =>
    Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hi, Finset.mem_univ _⟩) ha
  have Fσ : ∀ k (σ : Equiv.Perm (Fin 3)) a, F (σ k) (a.map σ) = F k a := fun k σ a => by
    refine (Finset.prod_bij (fun i _ => σ i) (fun i hi => ?_) (fun i _ j _ e => σ.injective e)
      (fun j hj => ?_) fun i _ => (map_coord σ a i).symm).symm
    · exact Finset.mem_erase.2 ⟨fun e => (Finset.mem_erase.1 hi).1 (σ.injective e), Finset.mem_univ _⟩
    · refine ⟨σ.symm j, Finset.mem_erase.2 ⟨fun e => (Finset.mem_erase.1 hj).1 ?_, Finset.mem_univ _⟩,
        σ.apply_symm_apply j⟩
      rw [← e]; exact (σ.apply_symm_apply j).symm
  have Fnn : ∀ k a, 0 ≤ F k a := fun k a => Finset.prod_nonneg fun i _ => a.nonneg i
  have Fpos : ∀ k a, 0 < F k a → ∀ i, i ≠ k → 0 < a.coord i := fun k a ha i hi =>
    (a.nonneg i).lt_of_ne fun e => ha.ne' (F0 k i a hi e.symm)
  have Fpos' : ∀ k (a : Point (Fin 3) ℝ 2), (∀ i, i ≠ k → 0 < a.coord i) → 0 < F k a := fun k a ha =>
    Finset.prod_pos fun i hi => ha i (Finset.mem_erase.1 hi).1
  obtain ⟨g, cg, hg⟩ := exists_bump hS hμ hE hp h01 he cF F0 Fσ
  obtain ⟨G, cG, hG⟩ := exists_bump hS hμ hE hp h01' he' cF F0 Fσ
  have ek : (τ s₁ * σ * (τ s₀)⁻¹) (τ s₀ k₀) = τ s₁ (σ k₀) :=
    congrArg (fun x => τ s₁ (σ x)) ((τ s₀).symm_apply_apply k₀)
  rw [ek] at hG
  have g0 : ∀ z, 0 ≤ g z := fun z => by
    obtain ⟨s, a, rfl⟩ := hμ.surj z
    rw [hg]; split_ifs <;> [exact Fnn _ _; exact Fnn _ _; exact le_rfl]
  have iφ : ∀ {s t}, φ s = t ↔ s = φ t := fun {s t} =>
    ⟨fun e => by rw [← e, (hφ s).1], fun e => by rw [e, (hφ t).1]⟩
  have hgn : ∀ s a, ¬(s = s₀ ∨ s = s₁) → g (μ s a) = 0 := fun s a hs => by
    rw [hg, if_neg fun h => hs (.inl h), if_neg fun h => hs (.inr h)]
  have hGn : ∀ s a, (s = s₀ ∨ s = s₁) → G (μ s a) = 0 := fun s a hs => by
    have h1 := fun e => (hA s).1 e hs
    rw [hG, if_neg fun h => h1 (.inl (iφ.2 h)), if_neg fun h => h1 (.inr (iφ.2 h))]
  have hGg : ∀ s a, G (μ s a) = g (μ (φ s) (a.map (τ s))) := fun s a => by
    rw [hG, hg]
    by_cases hs : s = φ s₀
    · have := Fσ (τ s₀ k₀) (τ s) a
      rw [show τ s (τ s₀ k₀) = k₀ by rw [hs, (hφ s₀).2]; exact (τ s₀).symm_apply_apply k₀] at this
      rw [if_pos hs, if_pos (iφ.2 hs), this]
    · by_cases hs' : s = φ s₁
      · have := Fσ (τ s₁ (σ k₀)) (τ s) a
        rw [show τ s (τ s₁ (σ k₀)) = σ k₀ by rw [hs', (hφ s₁).2]; exact (τ s₁).symm_apply_apply _] at this
        rw [if_neg hs, if_pos hs', if_neg fun h => hs (iφ.1 h), if_pos (iφ.2 hs'), this]
      · rw [if_neg hs, if_neg hs', if_neg fun h => hs (iφ.1 h), if_neg fun h => hs' (iφ.1 h)]
  -- The folding carries the two edges to each other.
  have sq : ∀ s a s' a', μ s a = μ s' a' → 0 < g (μ s a) + G (μ s a) →
      μ (φ s) (a.map (τ s)) = μ (φ s') (a'.map (τ s')) := by
    intro s a s' a' e hpos
    rcases hS.rel (hS.rel_of_eq hμ hE e) with e | ⟨k, ρ, h1, h2, h3⟩
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj e; rfl
    dsimp only at h1 h2 h3
    subst h3
    have key : E (φ s) (τ s k) (φ s') (τ s' * ρ * (τ s)⁻¹) → μ (φ s) (a.map (τ s)) =
        μ (φ s') ((a.map ρ).map (τ s')) := fun h4 => by
      rw [hE _ _ _ _ h4 _ ((map_coord _ _ _).trans h2), mapmap, mapmap]
      exact congrArg (fun x => μ (φ s') (a.map x)) (by group)
    have hk : ∀ j, 0 < F j a → k = j := fun j hj => by
      by_contra hne; exact hj.ne' (F0 j k a hne h2)
    refine key ?_
    have cases4 : (s = s₀ ∧ k = k₀) ∨ (s = s₁ ∧ k = σ k₀) ∨ (s = φ s₀ ∧ k = τ s₀ k₀) ∨
        (s = φ s₁ ∧ k = τ s₁ (σ k₀)) := by
      rcases (g0 (μ s a)).eq_or_lt with hz | hz
      · rw [← hz, zero_add, hG] at hpos
        split_ifs at hpos with c1 c2
        · exact .inr (.inr (.inl ⟨c1, hk _ hpos⟩))
        · exact .inr (.inr (.inr ⟨c2, hk _ hpos⟩))
        · exact absurd hpos (lt_irrefl _)
      · rw [hg] at hz
        split_ifs at hz with c1 c2
        · exact .inl ⟨c1, hk _ hz⟩
        · exact .inr (.inl ⟨c2, hk _ hz⟩)
        · exact absurd hz (lt_irrefl _)
    rcases cases4 with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · obtain ⟨rfl, rfl⟩ := hS.unique h1 he; exact he'
    · obtain ⟨rfl, rfl⟩ := hS.unique h1 (hS.symm he)
      have := hS.symm he'
      rw [ek] at this
      rwa [show τ s' * σ⁻¹ * (τ s)⁻¹ = (τ s * σ * (τ s')⁻¹)⁻¹ by group]
    · obtain ⟨rfl, rfl⟩ := hS.unique h1 he'
      rw [(hφ s₀).1, (hφ s₁).1, (hφ s₀).2, (hφ s₁).2,
        show (τ s₁)⁻¹ * (τ s₁ * σ * (τ s₀)⁻¹) * (τ s₀)⁻¹⁻¹ = σ by group,
        show (τ s₀)⁻¹ (τ s₀ k₀) = k₀ from (τ s₀).symm_apply_apply k₀]
      exact he
    · have h5 := hS.symm he'
      rw [ek] at h5
      obtain ⟨rfl, rfl⟩ := hS.unique h1 h5
      rw [(hφ s₀).1, (hφ s₁).1, (hφ s₀).2, (hφ s₁).2,
        show (τ s₀)⁻¹ * (τ s₁ * σ * (τ s₀)⁻¹)⁻¹ * (τ s₁)⁻¹⁻¹ = σ⁻¹ by group,
        show (τ s₁)⁻¹ (τ s₁ (σ k₀)) = σ k₀ from (τ s₁).symm_apply_apply _]
      exact hS.symm he
  -- The height is positive at the partners.
  have hpos : ∀ z, 0 < G z → 0 < h z := by
    have key : ∀ a, 0 < F (τ s₀ k₀) a → 0 < h (μ (φ s₀) a) := fun a ha => by
      by_cases hz : a.coord (τ s₀ k₀) = 0
      · exact hpart a hz (Fpos _ a ha)
      · refine hin _ a fun i => ?_
        by_cases hi : i = τ s₀ k₀
        · rw [hi]; exact (a.nonneg _).lt_of_ne (Ne.symm hz)
        · exact Fpos _ a ha i hi
    intro z hz
    obtain ⟨s, a, rfl⟩ := hμ.surj z
    rw [hG] at hz
    split_ifs at hz with c1 c2
    · rw [c1]; exact key a hz
    · rw [c2]
      by_cases ha : a.coord (τ s₁ (σ k₀)) = 0
      · have h5 := hS.symm he'
        rw [ek] at h5
        rw [hE _ _ _ _ h5 a ha]
        refine key _ ?_
        have := Fσ (τ s₁ (σ k₀)) (τ s₁ * σ * (τ s₀)⁻¹)⁻¹ a
        rw [← ek, show (τ s₁ * σ * (τ s₀)⁻¹)⁻¹ ((τ s₁ * σ * (τ s₀)⁻¹) (τ s₀ k₀)) = τ s₀ k₀ from
          (τ s₁ * σ * (τ s₀)⁻¹).symm_apply_apply _, ek] at this
        rw [this]; exact hz
      · refine hin _ a fun i => ?_
        by_cases hi : i = τ s₁ (σ k₀)
        · rw [hi]; exact (a.nonneg _).lt_of_ne (Ne.symm ha)
        · exact Fpos _ a hz i hi
    · exact absurd hz (lt_irrefl _)
  obtain ⟨e, ce, ce'⟩ := exists_unpinch (K := Point (Fin 3) ℝ 2) hp hμ.surj (φ := φ)
    (τ := fun s a => a.map (τ s)) (fun s => hmap _) (fun s => (hφ s).1) (fun s a => by
      (try dsimp only)
      rw [mapmap, (hφ s).2, inv_mul_cancel]; rfl) (A := fun s => s = s₀ ∨ s = s₁) hA ch cg cG h0 g0 hgn
    (fun s a _ => hGg s a) hGn hpos (fun s s' a a' e he => sq s a s' a' e he) r
  refine ⟨fun z => h z + g z, ch.add cg, fun z => le_add_of_nonneg_right (g0 z), fun a _ ha => ?_, e, ce, ce'⟩
  have : 0 < g (μ s₀ a) := by rw [hg, if_pos rfl]; exact Fpos' _ a ha
  have := h0 (μ s₀ a)
  dsimp only
  linarith

end QOU.Core.SimplexGluing
