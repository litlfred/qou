import QOU.Transcendental.HyperbolicVolume.Cusped.CuspCore
import QOU.Transcendental.HyperbolicVolume.Cusped.CuspSystem
import QOU.Transcendental.MathlibExt.CuspSmearing.CuspMap

/-!
# A map from hyperbolic space to the cusps

A group `Γ` that acts freely on `H³` with cusps has a map from `H³` to the cusps that commutes with `Γ` and takes each
horoball to its cusp.

Archimedean step: T3 CuspSystem.exists_cuspMap
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Set QOU.FluidDynamics MathlibExt.CuspChains

/-- **The equivariant map from the points to the cusps.** -/
theorem CuspSystem.exists_cuspMap {Γ S M : Type} [Group Γ] [MulAction Γ S] [Nonempty S] [MulAction Γ H3]
    [TopologicalSpace M] {φ : Γ → SL2} {pt : S → Option ℂ} {κ : S → ℝ} (h : CuspSystem φ pt κ)
    (hfree : ∀ (γ : Γ) (y : H3), γ • y = y → γ = 1) {p : C(H3, M)} (hc : IsCoveringMap p)
    (hp : ∀ y y', p y = p y' ↔ ∃ γ : Γ, γ • y = y') :
    ∃ k : H3 → S, (∀ (γ : Γ) y, k (γ • y) = γ • k y) ∧ ∀ c y, horo (cuspVec pt κ c) y < 0 → k y = c := by
  haveI : IsIsometricSMul Γ H3 := ⟨fun γ => Isometry.of_dist_eq fun y y' => by
    rw [← h.act, ← h.act, dist_smulH]⟩
  have hinv : ∀ (γ : Γ) y, p (γ • y) = p y := fun γ y => ((hp y _).2 ⟨γ, rfl⟩).symm
  have hH := h.toHoro.1
  have hcont : ∀ c, Continuous (horo (cuspVec pt κ c)) := fun c =>
    (LipschitzWith.of_le_add fun y y' => hH.lip c y y').continuous
  have hinj : ∀ y, ∃ r > 0, InjOn p (Metric.ball y r) := fun y => by
    obtain ⟨e, hy, he⟩ := hc.isLocalHomeomorph y
    obtain ⟨r, hr, hsub⟩ := Metric.isOpen_iff.1 e.open_source y hy
    exact ⟨r, hr, by rw [he]; exact e.injOn.mono hsub⟩
  have hd := MathlibExt.Smearing.finite_dist_le hinj hinv hfree basePt
  haveI : Countable Γ := by
    refine countable_univ_iff.1 ((countable_iUnion fun n : ℕ => (hd n).countable).mono fun γ _ => ?_)
    obtain ⟨n, hn⟩ := exists_nat_ge (dist basePt (γ • basePt))
    exact mem_iUnion.2 ⟨n, hn⟩
  haveI : Countable S := by
    refine countable_univ_iff.1 ((countable_iUnion fun n : ℕ =>
      (hH.finite_of_isCompact (isCompact_closedBall basePt n)).countable).mono fun c _ => ?_)
    obtain ⟨y, -, hy⟩ := hH.ray c basePt (-1 - horo (cuspVec pt κ c) basePt)
    obtain ⟨n, hn⟩ := exists_nat_ge (dist y basePt)
    exact mem_iUnion.2 ⟨n, y, hn, by rw [hy]; linarith⟩
  haveI : Nonempty H3 := ⟨basePt⟩
  obtain ⟨k, hk, hkB, -⟩ := hH.exists_cuspMap hinj hinv hfree fun c => (hcont c).measurable
  exact ⟨k, hk, hkB⟩

end QOU.HyperbolicVolume

end
