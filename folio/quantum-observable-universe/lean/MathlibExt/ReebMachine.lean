import MathlibExt.ReebReturnMap
import MathlibExt.TapeBlocks

/-!
# A Reeb flow on the 3-sphere that runs a machine

`exists_reeb_machine`: for a separated local machine with finitely many control and tape symbols there is a
contact form on the 3-sphere for which one step of the machine is the first-return map to a disc, on the
points of the configurations, and the orbit of a configuration enters one fixed open set exactly when the
machine halts.
-/

set_option autoImplicit false

open Set Turing

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

/-- Either the iteration of a partial map stops after finitely many steps, or it goes on for ever. -/
theorem dom_or {σ : Type*} (f : σ → Option σ) (x : σ) :
    (∃ (P : ℕ → σ) (n : ℕ), P 0 = x ∧ (∀ k < n, f (P k) = some (P (k + 1))) ∧ f (P n) = none ∧
      (Turing.eval f x).Dom) ∨
    ∃ P : ℕ → σ, P 0 = x ∧ (∀ k, f (P k) = some (P (k + 1))) ∧ ¬ (Turing.eval f x).Dom := by
  classical
  let P : ℕ → σ := fun k => (fun y => (f y).getD y)^[k] x
  have hs : ∀ k, f (P k) ≠ none → f (P k) = some (P (k + 1)) := fun k hk => by
    obtain ⟨y, hy⟩ := Option.ne_none_iff_exists'.1 hk
    simp only [P, Function.iterate_succ_apply'] at hy ⊢
    simp [hy]
  by_cases h : ∃ n, f (P n) = none
  · have hn : ∀ k < Nat.find h, f (P k) = some (P (k + 1)) := fun k hk => hs k (Nat.find_min h hk)
    refine Or.inl ⟨P, Nat.find h, rfl, hn, Nat.find_spec h, ?_⟩
    have : ∀ k ≤ Nat.find h, Reaches f x (P k) := fun k => by
      induction k with
      | zero => exact fun _ => Relation.ReflTransGen.refl
      | succ k ih => exact fun hk => (ih (by omega)).tail (hn k (by omega))
    exact Part.dom_iff_mem.2 ⟨P (Nat.find h), mem_eval.2 ⟨this _ le_rfl, Nat.find_spec h⟩⟩
  · push_neg at h
    refine Or.inr ⟨P, rfl, fun k => hs k (h k), fun hd => ?_⟩
    obtain ⟨b, hb⟩ := Part.dom_iff_mem.1 hd
    obtain ⟨h1, h2⟩ := mem_eval.1 hb
    have : ∃ k, P k = b := by
      clear h2 hb
      induction h1 with
      | refl => exact ⟨0, rfl⟩
      | tail _ h3 ih =>
        obtain ⟨k, rfl⟩ := ih
        exact ⟨k + 1, Option.some.inj ((hs k (h k)).symm.trans h3)⟩
    obtain ⟨k, rfl⟩ := this
    exact h k h2

/-- **A Reeb flow that runs a machine.** -/
theorem exists_reeb_machine {C A : Type*} [Finite C] [Finite A] {κ : C → ℕ} {d : A → ℕ} {m : ℕ}
    (hκ : Function.Injective κ) (hdi : Function.Injective d) (hd : ∀ a, d a < m)
    {r : C → A → A → Option (C × A × Move)} (hr : Separated r) :
    ∃ (N : ℕ) (K : Perturbation) (U : Set E), 0 < N ∧ IsOpen U ∧
      (∀ x, base N (pt κ d m x) ∈ disc) ∧
      ∀ (x : C × (ℤ → A)) (φ : ℝ → E), φ 0 = base N (pt κ d m x) → (∀ t, HasDerivAt φ (K.R (φ t)) t) →
        (∀ x', stepOf r x = some x' → ∃ T, 0 < T ∧ φ T = base N (pt κ d m x') ∧
          ∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (Turing.eval (stepOf r) x).Dom) := by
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
