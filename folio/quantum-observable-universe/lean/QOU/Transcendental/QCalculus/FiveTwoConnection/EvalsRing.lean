import QOU.Transcendental.QCalculus.FiveTwoConnection.EvalsSmul

/-!
# The convergent series form a ring

One step of the chain in `FiveTwoConnection.lean`.

Archimedean step: T3 evals_ring
-/

set_option autoImplicit false

namespace QOU.QCalculus.FiveTwoConnection

open Complex Set Filter Topology

open ConvergentSeries

/-- The power series that converge at `κ`, with a majorant at `ρ`, form a ring, and the value at `κ` is a ring
homomorphism. -/
theorem evals_ring {ρ : ℝ} {κ : ℂ} (hρ : 0 ≤ ρ) (hκ : ‖κ‖ ≤ ρ) : ∃ (S : Subring (PowerSeries ℂ)) (φ : S →+* ℂ),
    (∀ p M v, Evals ρ κ p M v → ∃ h : p ∈ S, φ ⟨p, h⟩ = v) ∧
      ∀ p : S, HasSum (fun n => PowerSeries.coeff n p.1 * κ ^ n) (φ p) := by
  have one : Evals ρ κ 1 1 1 := by simpa using evals_monomial ρ κ 1 0
  have zero : Evals ρ κ 0 0 0 := by simpa using evals_monomial ρ κ 0 0
  let S : Subring (PowerSeries ℂ) :=
    { carrier := {p | ∃ M v, Evals ρ κ p M v}
      mul_mem' := fun ⟨_, _, a⟩ ⟨_, _, b⟩ => ⟨_, _, evals_mul hρ hκ a b⟩
      one_mem' := ⟨_, _, one⟩
      add_mem' := fun ⟨_, _, a⟩ ⟨_, _, b⟩ => ⟨_, _, evals_add hρ a b⟩
      zero_mem' := ⟨_, _, zero⟩
      neg_mem' := fun ⟨_, _, a⟩ => ⟨_, _, by simpa using evals_smul hρ hκ a a (-1) 0⟩ }
  have V : ∀ p : S, HasSum (fun n => PowerSeries.coeff n p.1 * κ ^ n) (∑' n, PowerSeries.coeff n p.1 * κ ^ n) := fun p => by
    obtain ⟨M, v, h⟩ := p.2
    exact h.2.summable.hasSum
  have E : ∀ p : S, ∃ M, Evals ρ κ p.1 M (∑' n, PowerSeries.coeff n p.1 * κ ^ n) := fun p => by
    obtain ⟨M, v, h⟩ := p.2
    exact ⟨M, by rwa [h.2.tsum_eq]⟩
  let φ : S →+* ℂ :=
    { toFun := fun p => ∑' n, PowerSeries.coeff n p.1 * κ ^ n
      map_one' := one.2.tsum_eq
      map_zero' := zero.2.tsum_eq
      map_mul' := fun p q => by
        obtain ⟨M, a⟩ := E p
        obtain ⟨N, b⟩ := E q
        exact (evals_mul hρ hκ a b).2.tsum_eq
      map_add' := fun p q => by
        obtain ⟨M, a⟩ := E p
        obtain ⟨N, b⟩ := E q
        exact (evals_add hρ a b).2.tsum_eq }
  exact ⟨S, φ, fun p M v h => ⟨⟨M, v, h⟩, h.2.tsum_eq⟩, V⟩

end QOU.QCalculus.FiveTwoConnection
