/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.AmenableCollapse.SingularNorm
import MathlibExt.CuspChains.StraightPrism

/-!
# The relative simplicial norm of any relative cycle

Let `M` be the quotient of `Y` by `Γ`, whose cusps carry invariant means, and let the complement of
`K ⊆ M` be the image of the horoballs. Let `u` be a singular chain of `M` with boundary off `K`. Choose a
lift of each simplex, and let `z` be the chain of the cusps of the vertices of the lifts. Then the relative
simplicial norm of `u` in `(M, M - K)` is the norm of `z` modulo relations and boundaries
(`isGLB_relative_iff_lifts`).

**Why.** `u` is a straight chain up to a boundary and a chain off `K` (`Cusps.Quot.straighten`), and for
straight chains this is `isGLB_relative_iff`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.AmenableCollapse

open Finsupp OrbitChains CuspChains GromovNorm Smearing LinearSimplices SingularSubdivision
  SingularAffine LocalHomology MayerVietorisChains ManifoldLocalHomology SingularNaturality

variable {Γ S Y M : Type} [Group Γ] [MulAction Γ S] [MulAction Γ Y] [TopologicalSpace Y]
  [TopologicalSpace M] {H : Cusps Γ S Y} {st : Straight Γ Y} {p : C(Y, M)} {K : Set M}

/-- **The relative simplicial norm of a relative cycle is the norm of the cusps of its lift.** The
boundary of the chain of cusps consists of relations. -/
theorem isGLB_relative_iff_lifts (Q : H.Quot st p K H.B) (P : Paths Γ H.B) (m : CuspMeans H) {n : ℕ}
    {l : C(Δ (n + 1), M) → C(Δ (n + 1), Y)} (hl : ∀ σ, p.comp (l σ) = σ)
    {u : SC (singular M) ℝ (n + 1)} (hu : sbd n u ∈ (onSetCpx ℝ (inS Kᶜ)).N n) :
    (1 ≤ n → d ℝ S (n + 1) (push ℝ H.κ (n + 2) (lvts ℝ l u)) ∈ rel ℝ Γ S (n + 1)) ∧
      ∀ b : ℝ, IsGLB (l1 '' {v : SC (singular M) ℝ (n + 1) | v - u ∈ relBd K (n + 1)}) b ↔
        IsGLB (l1 '' {c : C ℝ S (n + 2) | c - push ℝ H.κ (n + 2) (lvts ℝ l u) ∈ bd ℝ Γ S (n + 2)}) b := by
  choose l' hl' using fun (n : ℕ) (σ : C(Δ n, M)) => LinearSimplices.exists_lift Q.cov Q.surj σ
  obtain ⟨L, hL, rfl⟩ : ∃ L : ∀ n, C(Δ n, M) → C(Δ n, Y), (∀ n σ, p.comp (L n σ) = σ) ∧ L (n + 1) = l := by
    refine ⟨Function.update l' (n + 1) l, fun k σ => ?_, Function.update_self _ _ _⟩
    by_cases h : k = n + 1
    · subst h; rw [Function.update_self]; exact hl σ
    · rw [Function.update_of_ne h]; exact hl' k σ
  obtain ⟨h1, h2⟩ := Q.straighten P hL hu
  refine ⟨fun hn => ?_, fun b => ?_⟩
  · have h3 : trans ℝ Y Γ (n + 1) ⊔ H.on ℝ (n + 1) ≤ (rel ℝ Γ S (n + 1)).comap (push ℝ H.κ (n + 1)) := by
      refine sup_le (trans_le_comap _ _ fun s g => ?_) fun c hc =>
        mem_of_single (push ℝ H.κ (n + 1)) (rel ℝ Γ S (n + 1)) (fun s hs => ?_) hc
      · rw [push_single, push_single, show H.κ ∘ (g • s) = g • (H.κ ∘ s) from
          funext fun i => H.κ_smul g _]
        exact smul_mem_rel _ g
      · obtain ⟨c, hc⟩ := hs
        rw [push_single]
        refine single_mem_rel fun hi => ?_
        have := @hi ⟨0, by omega⟩ ⟨1, by omega⟩ ((H.κ_B c _ (hc _)).trans (H.κ_B c _ (hc _)).symm)
        simp at this
    have h4 := h3 h1
    rwa [Submodule.mem_comap, push_d] at h4
  · rw [← isGLB_relative_iff Q m h1]
    have : {v : SC (singular M) ℝ (n + 1) | v - u ∈ relBd K (n + 1)} =
        {v | v - str ℝ st p (n + 1) (lvts ℝ (L (n + 1)) u) ∈ relBd K (n + 1)} := by
      ext v
      rw [Set.mem_setOf_eq, Set.mem_setOf_eq,
        ← sub_add_sub_cancel v u (str ℝ st p (n + 1) (lvts ℝ (L (n + 1)) u))]
      exact (Submodule.add_mem_iff_left _ h2).symm
    rw [this]

end MathlibExt.AmenableCollapse
