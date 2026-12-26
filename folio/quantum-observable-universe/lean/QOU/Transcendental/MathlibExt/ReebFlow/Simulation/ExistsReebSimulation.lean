import QOU.Transcendental.MathlibExt.ReebFlow.Simulation.StartEq

/-!
# Simulation, step 8 of 8: `exists_reeb_simulation`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.Simulation.CodeInjective`.

Archimedean step: T3 exists_reeb_simulation
-/

set_option autoImplicit false

open Set Turing Complex

open scoped ContDiff

noncomputable section

namespace MathlibExt.SliceFlow

open MathlibExt.ReebSphere MathlibExt.ReversibleTape MathlibExt.TapeBlocks

variable {Γ Λ : Type*} [Inhabited Γ] [Inhabited Λ]

/-- **Reeb flows simulate Turing machines.** For every Post–Turing machine `M` with finitely many states and
symbols there are a smooth contact form `α` on the 3-sphere with Reeb field `R`, an open set `U`, and an
injective map `place` from the configurations of a reversible machine that simulates `M` into a disc in the
sphere, such that

* the first return to the disc of the orbit of `place x` is at `place x'` when `x'` is the next
  configuration;
* the orbit of `place x` enters `U` exactly when the machine halts from `x`;
* the orbit of the starting point of a word enters `U` exactly when `M` halts on that word;
* the starting points are explicit: their coordinates are fractions computed from the word. -/
theorem exists_reeb_simulation [Finite Γ] [Finite Λ] (M : TM0.Machine Γ Λ) :
    ∃ (α : E → E →L[ℝ] ℝ) (R : E → E) (U : Set E) (place : Conf Γ Λ → E),
      ContDiff ℝ ∞ α ∧ IsContact α ∧ ContDiff ℝ ∞ R ∧ HasCompactSupport R ∧ (∀ p, Tangent p (R p)) ∧
      IsReeb α R ∧ IsOpen U ∧ Function.Injective place ∧ (∀ x, place x ∈ disc) ∧
      (∀ (x : Conf Γ Λ) (φ : ℝ → E), φ 0 = place x → (∀ t, HasDerivAt φ (R (φ t)) t) →
        (∀ x', step M x = some x' → ∃ T, 0 < T ∧ φ T = place x' ∧ ∀ t ∈ Ioo 0 T, φ t ∉ disc) ∧
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (StateTransition.eval (step M) x).Dom)) ∧
      (∀ (l : List Γ) (φ : ℝ → E), φ 0 = place (start l) → (∀ t, HasDerivAt φ (R (φ t)) t) →
        ((∃ t, 0 ≤ t ∧ φ t ∈ U) ↔ (TM0.eval M l).Dom)) ∧
      ∃ (N κ₀ m : ℕ) (d : Cell Γ Λ → ℕ) (c : ℚ), 0 < N ∧ 0 < m ∧
        ∀ l, place (start l) = over (num κ₀ d m l / den N d m l) c := by
  obtain ⟨n, ⟨e⟩⟩ := Finite.exists_equiv_fin (Cell Γ Λ)
  haveI : Finite (Control Γ Λ) := by
    cases nonempty_fintype Γ; cases nonempty_fintype Λ; infer_instance
  obtain ⟨n', ⟨e'⟩⟩ := Finite.exists_equiv_fin (Control Γ Λ)
  have hn : 0 < n := (e (filler Γ Λ)).pos
  let z : Fin n := ⟨0, hn⟩
  let d : Cell Γ Λ → ℕ := fun x => Equiv.swap (e (filler Γ Λ)) z (e x)
  let κ : Control Γ Λ → ℕ := fun x => e' x
  have hκ : Function.Injective κ := Fin.val_injective.comp e'.injective
  have hdi : Function.Injective d :=
    Fin.val_injective.comp ((Equiv.injective _).comp e.injective)
  have hd : ∀ a, d a < n := fun a => Fin.isLt _
  have h0 : d (filler Γ Λ) = 0 := by simp [d, z]
  obtain ⟨N, K, U, hN, hU, hdisc, H⟩ := exists_reeb_machine hκ hdi hd (rule_separated M)
  refine ⟨K.α, K.R, U, fun x => base N (pt κ d n x), contDiff_form K.contDiff_m, K.isContact.2, K.contDiff_R,
    K.hasCompactSupport_R, K.tangent_R, K.isReeb.2, hU, fun x y h => ?_, hdisc, H, fun l φ h1 h2 => ?_,
    N, κ (.main default .stay), n, d, 2 * d (default, none, false) / (2 * n - 1) / N, hN, hn, fun l => ?_⟩
  · simp only [base_eq] at h
    obtain ⟨h1, h2⟩ := over_injective h
    have hN' : (N : ℝ) ≠ 0 := by exact_mod_cast hN.ne'
    rw [div_left_inj' hN'] at h1 h2
    exact pair_injective hκ (code_injective hdi hd) (code_mem hd) h1 h2
  · exact ((H _ φ h1 h2).2).trans (eval_dom_iff M l)
  · change base N (pt κ d n (start l)) = _
    rw [start_eq hd h0 hN]; push_cast; rfl

end MathlibExt.SliceFlow

end
