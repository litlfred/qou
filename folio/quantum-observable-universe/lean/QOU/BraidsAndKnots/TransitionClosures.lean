import QOU.BraidsAndKnots.LinkCarrierJones
import QOU.BraidsAndKnots.LinkCarrierComponents

/-!
# `QOU.BraidsAndKnots.TransitionClosures` — closures of the short braids on two and three strands

`rem:knot-operator-transition-closures` reads off the links closed by `σ₀`, `σ₁σ₀` and `σ₀σ₁σ₀`, and
by the operators' own words `σ₁⁻¹σ₀` and `σ₀σ₁⁻¹σ₀`. Here they are proved, up to the Markov moves:

* `close_stab`, `close_stab_inv`: the added crossing of a stabilisation can be removed;
* `close_pow_last`, `close_pow_last_inv`: for every `k`, `σ₀ᵏ σ₁^{±1}` on three strands closes to the
  link of `σ₀ᵏ` on two strands;
* `transition_closures`: `σ₀`, `σ₁σ₀` and `σ₁⁻¹σ₀` close to the unknot; `σ₀σ₁σ₀` and `σ₀σ₁⁻¹σ₀` close
  to the Hopf link, the closure of `σ₀²`; and the Hopf link is not the unknot.
-/

namespace QOU.LinkCarrier

theorem close_stab (m : ℕ) (b : Braid m) : close ⟨m + 1, stab m b * σlast m⟩ = close ⟨m, b⟩ :=
  Quot.sound (MarkovStep.stabPos m b)

theorem close_stab_inv (m : ℕ) (b : Braid m) :
    close ⟨m + 1, stab m b * (σlast m)⁻¹⟩ = close ⟨m, b⟩ :=
  Quot.sound (MarkovStep.stabNeg m b)

/-- The two factors of a braid can be exchanged. -/
theorem close_comm {m : ℕ} (b c : Braid m) : close ⟨m, b * c⟩ = close ⟨m, c * b⟩ := by
  have h := Quot.sound (MarkovStep.conj m b (c * b))
  rwa [← mul_assoc, mul_inv_cancel_right] at h

theorem close_pow_last (k : ℕ) :
    close ⟨2, (σ 0 : Braid 2) ^ k * σ 1⟩ = close ⟨1, (σ 0 : Braid 1) ^ k⟩ := by
  have h := close_stab 1 ((σ 0 : Braid 1) ^ k)
  rwa [map_pow, stab_σ] at h

theorem close_pow_last_inv (k : ℕ) :
    close ⟨2, (σ 0 : Braid 2) ^ k * (σ 1)⁻¹⟩ = close ⟨1, (σ 0 : Braid 1) ^ k⟩ := by
  have h := close_stab_inv 1 ((σ 0 : Braid 1) ^ k)
  rwa [map_pow, stab_σ] at h

/-- One crossing on two strands closes to the unknot. -/
theorem close_σ : close ⟨1, σ 0⟩ = close ⟨0, 1⟩ := by
  have h := close_stab 0 1
  rwa [map_one, one_mul] at h

/-- The Hopf link is not the unknot. -/
theorem close_hopf_ne_unknot : close ⟨1, hopfWord⟩ ≠ close ⟨0, 1⟩ := fun h => by
  have h1 := congrArg (jones A37) h
  rw [jones_unknot_mod37] at h1
  exact absurd (jones_hopf_mod37'.symm.trans h1) (by decide)

/-- **The closures of the short words.** -/
theorem transition_closures :
    close ⟨1, σ 0⟩ = close ⟨0, 1⟩ ∧
    close ⟨2, σ 1 * σ 0⟩ = close ⟨0, 1⟩ ∧
    close ⟨2, (σ 1)⁻¹ * σ 0⟩ = close ⟨0, 1⟩ ∧
    close ⟨2, σ 0 * σ 1 * σ 0⟩ = close ⟨1, hopfWord⟩ ∧
    close ⟨2, σ 0 * (σ 1)⁻¹ * σ 0⟩ = close ⟨1, hopfWord⟩ ∧
    close ⟨1, hopfWord⟩ ≠ close ⟨0, 1⟩ := by
  have h1 := close_pow_last 1
  have h2 := close_pow_last_inv 1
  have h3 := close_pow_last_inv 2
  rw [pow_one, pow_one] at h1 h2
  rw [pow_two, pow_two] at h3
  refine ⟨close_σ, ?_, ?_, (close_eq_iff _ _).2 electron_markovEquiv_hopf, ?_, close_hopf_ne_unknot⟩
  · rw [close_comm, h1, close_σ]
  · rw [close_comm, h2, close_σ]
  · rw [close_comm, ← mul_assoc]; exact h3

end QOU.LinkCarrier
