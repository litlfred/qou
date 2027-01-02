import QOU.Transcendental.QCalculus.ModularLawObstruction.ZeroOrConstant
import QOU.Transcendental.QCalculus.ModularLawObstruction.ConstOfNorm

/-!
# No nonconstant Laurent polynomial obeys a modular law

Archimedean step: T3 laurent_law
-/

namespace QOU.Transcendental.QCalculus.ModularLaw

open Complex Filter Topology MathlibExt.ModularLaw

open LaurentPolynomial in
/-- **No Hecke coefficient obeys a modular law unless it is constant.**  If `P(q̃) = c(τ) Q(q)` for
Laurent polynomials `P`, `Q` with `|c(τ)| = |τ|^k`, then both vanish, or `k = 0` and both are
constants of the same absolute value. -/
theorem laurent_law {P Q : ℂ[T;T⁻¹]} {c : ℂ → ℂ} {k : ℝ}
    (hc : ∀ τ : ℂ, 0 < τ.im → ‖c τ‖ = ‖τ‖ ^ k)
    (law : ∀ τ : ℂ, 0 < τ.im → eval₂ (RingHom.id ℂ) (nomeUnit (-1 / τ)) P =
      c τ * eval₂ (RingHom.id ℂ) (nomeUnit τ) Q) :
    (P = 0 ∧ Q = 0) ∨ (k = 0 ∧ ∃ a b : ℂ, P = C a ∧ Q = C b ∧ ‖a‖ = ‖b‖) := by
  have mk {b : ℂ} (hQ : Q = C b) (hk : k = 0 ∨ b = 0) : ∃ a : ℂ, P = C a ∧ ‖a‖ = ‖b‖ := by
    have hn (τ : ℂ) (h : 0 < τ.im) : ‖eval₂ (RingHom.id ℂ) (nomeUnit τ) P‖ = ‖b‖ := by
      have := law (-1 / τ) (S_im_pos h)
      rw [S_S] at this
      rw [this, hQ, eval₂_C, norm_mul, hc _ (S_im_pos h)]
      rcases hk with rfl | rfl <;> simp
    obtain ⟨a, ha⟩ := const_of_norm P hn
    exact ⟨a, ha, by rw [← hn I (by simp), ha, eval₂_C]; rfl⟩
  obtain ⟨G, hG, hGv⟩ := exists_analytic P
  obtain ⟨H, -, hHv⟩ := exists_analytic Q
  have hQ : ∃ r : ℝ, (r = 0 ∨ k = 0) ∧
      ∀ τ : ℂ, 0 < τ.im → ‖eval₂ (RingHom.id ℂ) (nomeUnit τ) Q‖ = r := by
    rcases law_forces_zero_or_constant (G := G) (H := H) (hG 1 one_ne_zero).meromorphicAt hc
      (fun τ h => by
        have := law τ h
        rwa [← hGv, ← hHv] at this) with h0 | ⟨hk, r, hn⟩
    · exact ⟨0, Or.inl rfl, fun τ h => by rw [← hHv, norm_eq_zero]; exact h0 τ h⟩
    · exact ⟨r, Or.inr hk, fun τ h => by rw [← hHv]; exact hn τ h⟩
  obtain ⟨r, hr, hn⟩ := hQ
  obtain ⟨b, hb⟩ := const_of_norm Q hn
  have hbr : ‖b‖ = r := by rw [← hn I (by simp), hb, eval₂_C]; rfl
  rcases hr with rfl | hk
  · obtain ⟨a, ha, hab⟩ := mk hb (Or.inr (norm_eq_zero.mp hbr))
    rw [hbr, norm_eq_zero] at hab
    left; rw [ha, hb, hab, norm_eq_zero.mp hbr]; simp
  · obtain ⟨a, ha, hab⟩ := mk hb (Or.inl hk)
    exact Or.inr ⟨hk, a, b, ha, hb, hab⟩

end QOU.Transcendental.QCalculus.ModularLaw
