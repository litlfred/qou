import MathlibExt.ReebMachine
import QOU.Transcendental.MathlibExt.ReebFlow.ReturnMap.ExistsReeb
import QOU.Transcendental.MathlibExt.ReebFlow.TapeBlocks.ExistsFlows

/-!
# A Reeb flow on the 3-sphere that runs a machine

`exists_reeb_machine`: for a separated local machine with finitely many control and tape symbols there is a
contact form on the 3-sphere for which one step of the machine is the first-return map to a disc, on the
points of the configurations, and the orbit of a configuration enters one fixed open set exactly when the
machine halts.

Step 1 of 1 of `QOU.Transcendental.MathlibExt.ReebFlow.Machine`: one archimedean step per module.

Archimedean step: T3 exists_reeb_machine
-/

set_option autoImplicit false

open Set Turing StateTransition

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

/-- **A Reeb flow that runs a machine.** -/
theorem exists_reeb_machine {C A : Type*} [Finite C] [Finite A] {κ : C → ℕ} {d : A → ℕ} {m : ℕ}
    (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)
    {r : C → A → A → Option (C × A × Move)} (hr : Separated r) :
    ∃ (N : ℕ) (K : Perturbation) (U : Set E), 0 < N ∧ IsOpen U ∧
      (∀ x, base N (pt κ d m x) ∈ disc) ∧
      ∀ (x : C × (ℤ → A)) (φ : ℝ → E), φ 0 = base N (pt κ d m x) → (∀ t, HasDerivAt φ (K.R (φ t)) t) →
        (∀ x', stepOf r x = some x' → ∃ T, 0 < T ∧ φ T = base N (pt κ d m x') ∧
          ∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (StateTransition.eval (stepOf r) x).Dom) := by
  obtain ⟨M, L, O, hL, hO, hM, hOx, hstep⟩ := exists_flows hκ hdi hd hr
  obtain ⟨N, K, hN, hb, H⟩ := exists_reeb L hL M
  refine ⟨N, K, window N O, hN, isOpen_window N hO, fun x => hb _ (hM x), fun x φ h0 hφ => ?_⟩
  obtain ⟨H1, H2⟩ := H _ φ h0 hφ
  refine ⟨fun x' hx' => H1 _ (hM x) (hstep _ _ hx'), ?_⟩
  rcases dom_or (stepOf r) x with ⟨P, n, hP0, hP, hn, hdom⟩ | ⟨P, hP0, hP, hdom⟩
  · exact iff_of_true ((H2 O (fun k => pt κ d m (P k)) (by simp only [hP0]) fun k => hM _).1 n
      (fun k hk => hstep _ _ (hP k hk)) ((hOx _).2 hn)) hdom
  · refine iff_of_false ?_ hdom
    rintro ⟨t, ht, h⟩
    exact (H2 O (fun k => pt κ d m (P k)) (by simp only [hP0]) fun k => hM _).2 (fun k => hstep _ _ (hP k))
      (fun k hk => by simp [hOx, hP k] at hk) t ht h

end MathlibExt.SliceFlow

end
