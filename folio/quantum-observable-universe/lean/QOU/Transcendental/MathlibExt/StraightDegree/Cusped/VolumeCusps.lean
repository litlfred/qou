/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.StraightDegree.Cusped.VolumeCocycle
import MathlibExt.CuspChains.AltHomotopy

/-!
# Moving the vertices of a chain to the cusps does not change the volume off the horoballs

Let `y` be a chain of tuples of points of `Y` whose boundary consists of translates and of tuples in one
horoball. Move each vertex to its cusp. Over an invariant set `B` that does not meet the simplices with
vertices in one horoball or at its cusp, the signed volume does not change (`Geom.Ideal.vol_push`).

**Why.** The prism between the vertices and the cusps gives a chain homotopy. The volume is a cocycle, so the
two volumes differ by the volume of the prism over the boundary of `y`. The translates cancel, and the prism
over a tuple in a horoball does not meet `B`.

Archimedean step: T3 Geom.Ideal.vol_push
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set MeasureTheory MathlibExt.OrderedConeCocycle MathlibExt.OrbitChains MathlibExt.CuspChains
  Finsupp

/-- **Moving the vertices to the cusps keeps the volume off the horoballs.** -/
theorem Geom.Ideal.vol_push {n : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {Y : Type}
    [TopologicalSpace Y] [MeasurableSpace Y] [BorelSpace Y] {Γ S : Type} [Group Γ] [MulAction Γ S]
    [MulAction Γ Y] {g : Geom (n + 1) V Y} {ν : Measure Y} (J : g.Ideal ν Γ S) (hν : g.NullPlanes ν)
    (H : Cusps Γ S Y) {B : Set Y} (hB : ∀ γ : Γ, ∀ y, γ • y ∈ B ↔ y ∈ B)
    (hH : ∀ c (w : Fin (n + 2) → Y ⊕ S), (∀ i, w i ∈ Sum.inl '' H.B c ∪ {Sum.inr c}) →
      ∀ y ∈ B, g.L y ∉ cone (K := ℝ) (Sum.elim g.L J.b ∘ w))
    {y : C ℝ Y (n + 2)} (hy : d ℝ Y (n + 1) y ∈ trans ℝ Y Γ (n + 1) ⊔ H.on ℝ (n + 1)) :
    linearCombination ℝ (fun s : Fin (n + 2) → S => J.vol B (Sum.inr ∘ s)) (OrbitChains.push ℝ H.κ (n + 2) y) =
      linearCombination ℝ (fun v : Fin (n + 2) → Y => g.svol ν B v) y := by
  obtain ⟨-, h⟩ := J.vol_cocycle hν
  obtain ⟨-, h2, -, h4⟩ := h hB
  let F : C ℝ (Y ⊕ S) (n + 2) →ₗ[ℝ] ℝ := linearCombination ℝ (J.vol B)
  have hF : ∀ w, F (single w 1) = J.vol B w := fun w => by simp [F]
  let r : Y ⊕ S → Y ⊕ S := Sum.elim (Sum.inr ∘ H.κ) Sum.inr
  have hd : ∀ c, F (d ℝ (Y ⊕ S) (n + 2) c) = 0 := fun c => by
    have : F ∘ₗ d ℝ (Y ⊕ S) (n + 2) = 0 := chain_ext fun u => by
      simpa [dS, hF, F] using h4 u
    exact LinearMap.congr_fun this c
  have hr : ∀ (γ : Γ) x, r (γ • x) = γ • r x := by
    rintro γ (y | c)
    · exact congrArg Sum.inr (H.κ_smul γ y)
    · rfl
  have hFt : ∀ (γ : Γ) c, F (tr ℝ γ (n + 2) c) = F c := fun γ c => by
    have : F ∘ₗ tr ℝ γ (n + 2) = F := chain_ext fun w => by
      rw [LinearMap.comp_apply, push_single, hF, hF]; exact h2 γ w
    exact LinearMap.congr_fun this c
  -- the prism over the boundary has volume zero
  have key : trans ℝ Y Γ (n + 1) ⊔ H.on ℝ (n + 1) ≤ (⊥ : Submodule ℝ ℝ).comap
      (F ∘ₗ prism ℝ r (n + 1) ∘ₗ OrbitChains.push ℝ Sum.inl (n + 1)) := by
    refine sup_le (trans_le_comap _ _ fun s γ => ?_) fun c hc =>
      mem_of_single (F ∘ₗ prism ℝ r (n + 1) ∘ₗ OrbitChains.push ℝ Sum.inl (n + 1)) ⊥ (fun s hs => ?_) hc
    · rw [Submodule.mem_bot, sub_eq_zero]
      have e : OrbitChains.push ℝ Sum.inl (n + 1) (single (γ • s) (1 : ℝ)) =
          tr ℝ γ (n + 1) (OrbitChains.push ℝ (Sum.inl : Y → Y ⊕ S) (n + 1) (single s 1)) := by
        simp only [push_single]; rfl
      rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.comp_apply, e,
        ← tr_prism hr, hFt]
    · obtain ⟨c, hc⟩ := hs
      have h5 : OrbitChains.push ℝ (Sum.inl : Y → Y ⊕ S) (n + 1) (single s (1 : ℝ)) ∈
          onSet ℝ (Sum.inl '' H.B c ∪ {Sum.inr c}) (n + 1) := by
        rw [push_single]
        exact single_mem (P := {s | ∀ i, s i ∈ Sum.inl '' H.B c ∪ {Sum.inr c}})
          (fun i => Or.inl ⟨_, hc i, rfl⟩) 1
      have h6 := prism_mem_on r (B := Sum.inl '' H.B c ∪ {Sum.inr c}) (by
        rintro _ (⟨y, hy, rfl⟩ | rfl)
        · exact Or.inr (congrArg Sum.inr (H.κ_B c y hy))
        · exact Or.inr rfl) h5
      refine mem_of_single F ⊥ (fun w hw => ?_) h6
      rw [Submodule.mem_bot, hF]
      refine setIntegral_eq_zero_of_forall_eq_zero fun y hy => ?_
      rw [Geom.Ideal.dg, deg_of_notMem (hH c w hw y hy), Int.cast_zero]
  have h7 := congrArg F (d_prism r (OrbitChains.push ℝ (Sum.inl : Y → Y ⊕ S) (n + 2) y))
  rw [map_add, hd, zero_add, map_sub, ← CuspChains.push_d] at h7
  have h8 : F (prism ℝ r (n + 1) (OrbitChains.push ℝ (Sum.inl : Y → Y ⊕ S) (n + 1) (d ℝ Y (n + 1) y))) = 0 := key hy
  rw [h8] at h7
  have e1 : ∀ y, linearCombination ℝ (fun s : Fin (n + 2) → S => J.vol B (Sum.inr ∘ s))
      (OrbitChains.push ℝ H.κ (n + 2) y) = F (OrbitChains.push ℝ r (n + 2) (OrbitChains.push ℝ Sum.inl (n + 2) y)) := fun y => by
    refine LinearMap.congr_fun (f := linearCombination ℝ (fun s : Fin (n + 2) → S =>
      J.vol B (Sum.inr ∘ s)) ∘ₗ OrbitChains.push ℝ H.κ (n + 2))
      (g := F ∘ₗ OrbitChains.push ℝ r (n + 2) ∘ₗ OrbitChains.push ℝ Sum.inl (n + 2)) (chain_ext fun s => ?_) y
    simp only [LinearMap.comp_apply, push_single, hF, linearCombination_single, one_smul]
    rfl
  have e2 : ∀ y, linearCombination ℝ (fun v : Fin (n + 2) → Y => g.svol ν B v) y =
      F (OrbitChains.push ℝ Sum.inl (n + 2) y) := fun y => by
    refine LinearMap.congr_fun (f := linearCombination ℝ fun v : Fin (n + 2) → Y => g.svol ν B v)
      (g := F ∘ₗ OrbitChains.push ℝ Sum.inl (n + 2)) (chain_ext fun s => ?_) y
    simp only [LinearMap.comp_apply, push_single, hF, linearCombination_single, one_smul]
    rfl
  rw [e1, e2]
  exact (sub_eq_zero.1 h7.symm)

end MathlibExt.StraightDegree
