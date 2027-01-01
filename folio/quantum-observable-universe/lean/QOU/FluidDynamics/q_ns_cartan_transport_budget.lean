import QOU.FluidDynamics.q_ns_twisted_transport
import CompactQuantumMetrics.OqSU2BudgetSign

/-!
# QOU.FluidDynamics.q_ns_cartan_transport_budget

Bean `qou-q3dc` (q-NS Part A, `conj:regularity-breakdown`), point 1: is the Cartan budget
integrand `h(X a · X a)` of `CompactQuantumMetrics.OqSU2BudgetSign` the energy budget of a
transport equation?

## Results (sorry-free)

Let `X = (id ⊗ c⁻¹(ε − χ_{s²}))Δ` be the Cartan left-invariant field and `h` the Haar state.

* `haarState_cartan_div_free`: `h(X f) = 0` for every `f`.
* `haarState_cartan_transport_energy`: for a unit `c⁻¹` and every `u`,
  `h(X u · u) + h(u · X u) = c · h(X u · X u)`.
  The left side is the rate of change of the quadratic energy `h(u²)` along `u̇ = X u`.
  So the budget integrand is that energy rate, up to the step `c`.
* `haarState_cartan_transport_dissipates`: over an ordered field, for `0 < q`, `q ≠ 1`,
  `0 < c⁻¹` and self-adjoint `u`, the energy rate is `≤ 0`.

The proof reuses `twisted_energy_budget` (`q_ns_twisted_transport.lean`) with the twist
`T_{s², s⁻²}` that `cartanField` gives the field.

## Not established here

* That `u̇ = X u` along the Cartan field is the q-NS transport. The corpus names the 3D
  calculus but does not define `∇_q` on `O_q(SU(2))` (see `q_ns_twisted_transport.lean`).
  So this identifies the integrand with the energy rate of *one* transport term, not of
  the q-NS equation.
* The off-diagonal pair `h(X₊ a · X₋ a)`. It is not the energy rate of a single transport
  along `X₊` or `X₋`: `twisted_energy_budget` gives `h(X₊ u · (u − θ u))`, a mixed
  `X₊`/Cartan term. How the pair enters the q-NS budget is not built here.
* Any statement about the limit `q → 1`, or about Part A (bean `qou-pa7n`).

No empirical value enters any proof.

## References

- [woronowicz1987-twisted-su2] S. L. Woronowicz, Twisted SU(2) group. An example of a
  non-commutative differential calculus, Publ. RIMS 23 (1987), 117–181, §4.
- [leitner2026] quantum-observable-universes/connection-su2.md (`ex:connection-su2`).
-/

namespace QOU.FluidDynamics.ModalTriad

open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

section CommRing

variable {K : Type*} [CommRing K] (q : Kˣ)

/-- The Cartan left-invariant field `(id ⊗ c⁻¹(ε − χ_{s²}))Δ`. -/
noncomputable abbrev cartanX (s : Kˣ) (cinv : K) : OqSU2 K q →ₗ[K] OqSU2 K q :=
  leftInvOp q (cinv • ((counit q).toLinearMap - (diagCharAlgHom q (s ^ 2)).toLinearMap))

/-- The Cartan field is divergence-free for the Haar state. -/
theorem haarState_cartan_div_free (s : Kˣ) (cinv : K) (f : OqSU2 K q) :
    haarState q (cartanX q s cinv f) = 0 := by
  rw [(cartanField q (s ^ 2) cinv f f).1 f, map_smul, map_sub, haarState_torus, sub_self,
    smul_zero]

/-- **The Cartan budget integrand is the transport energy rate.** Along `u̇ = X u`,
    `h(X u · u) + h(u · X u) = c · h(X u · X u)`, with `c = (c⁻¹)⁻¹`. -/
theorem haarState_cartan_transport_energy (s : Kˣ) (cinv : Kˣ)
    (u : OqSU2 K q) :
    haarState q (cartanX q s cinv u * u) + haarState q (u * cartanX q s cinv u) =
      (↑cinv⁻¹ : K) * haarState q (cartanX q s cinv u * cartanX q s cinv u) := by
  rw [twisted_energy_budget (cartanX q s cinv)
      (torusScaleAlgHom q (s ^ 2) (s ^ 2)⁻¹).toLinearMap
      (fun f g => (cartanField q (s ^ 2) cinv f g).2) (haarState q)
      (haarState_cartan_div_free q s cinv) u]
  have hu : u - (torusScaleAlgHom q (s ^ 2) (s ^ 2)⁻¹).toLinearMap u =
      (↑cinv⁻¹ : K) • cartanX q s cinv u := by
    rw [(cartanField q (s ^ 2) cinv u u).1 u, smul_smul, Units.inv_mul, one_smul,
      AlgHom.toLinearMap_apply]
  rw [hu, mul_smul_comm, map_smul, smul_eq_mul]

end CommRing

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q : Kˣ)

/-- **Transport along the Cartan field dissipates the Haar energy** of a self-adjoint
    state, over any strictly ordered commutative ring where `0 < q`, every `q^n - 1` (`n > 0`)
    is a unit, and `cinv` is a positive unit. -/
theorem haarState_cartan_transport_dissipates (hq0 : 0 < (q : K))
    (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1))
    (s : Kˣ) (cinv : Kˣ) (hc : 0 < ((cinv⁻¹ : Kˣ) : K)) (u : OqSU2 K q)
    (hu : compactStar q u = u) :
    haarState q (cartanX q s cinv u * u) + haarState q (u * cartanX q s cinv u) ≤ 0 := by
  refine (haarState_cartan_transport_energy q s cinv u).trans_le ?_
  exact mul_nonpos_of_nonneg_of_nonpos hc.le (haarState_cartan_nonpos q hq0 hq s cinv u hu)

/-- **The energy budget of a twisted transport**, every item of `prop:twisted-transport-energy-budget`.
(a) The exact budget. (b) The one-sided difference `c⁻¹(θ - 1)`. (c) The balanced difference. (d) On
`O_q(SU(2))` with the Haar functional, the field `c⁻¹(1 - θ)` loses energy on self-adjoint elements. -/
theorem twisted_transport_energy_budget {k A : Type*} [CommRing k] [Ring A] [Algebra k A]
    (φ : A →ₗ[k] k) :
    (∀ X θ : A →ₗ[k] A, (∀ f g, X (f * g) = X f * θ g + f * X g) → (∀ f, φ (X f) = 0) →
      ∀ u, φ (X u * u) + φ (u * X u) = φ (X u * (u - θ u))) ∧
    (∀ θ : A →ₐ[k] A, (∀ f, φ (θ f) = φ f) → ∀ c : kˣ, ∃ D : A →ₗ[k] A,
      (∀ f, D f = ((c⁻¹ : kˣ) : k) • (θ f - f)) ∧ (∀ f g, D (f * g) = D f * θ g + f * D g) ∧
      (∀ f, φ (D f) = 0) ∧ ∀ u, φ (D u * u) + φ (u * D u) = -(c : k) * φ (D u * D u)) ∧
    (∀ θ : A ≃ₐ[k] A, (∀ f, φ (θ f) = φ f) → ∀ c : kˣ, ∃ C : A →ₗ[k] A,
      (∀ f, C f = ((c⁻¹ : kˣ) : k) • (θ f - θ.symm f)) ∧ ∀ u, φ (C u * u) + φ (u * C u) = 0) ∧
    (0 < (q : K) → (∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) → ∀ (s : Kˣ) (c : Kˣ), 0 < (c : K) →
      ∃ X : OqSU2 K q →ₗ[K] OqSU2 K q,
      (∀ f, X f = ((c⁻¹ : Kˣ) : K) • (f - torusScaleAlgHom q (s ^ 2) (s ^ 2)⁻¹ f)) ∧
      (∀ f, haarState q (X f) = 0) ∧
      (∀ u, haarState q (X u * u) + haarState q (u * X u) = (c : K) * haarState q (X u * X u)) ∧
      ∀ u, compactStar q u = u → haarState q (X u * u) + haarState q (u * X u) ≤ 0) := by
  refine ⟨fun X θ hl hd u => twisted_energy_budget X θ hl φ hd u, fun θ hθ c => ⟨qDiff θ c,
    qDiff_apply θ c, qDiff_leibniz θ c, qDiff_div_free θ c φ hθ, qDiff_energy_budget θ c φ hθ⟩,
    fun θ hθ c => ⟨qCen θ c, qCen_apply θ c, qCen_energy_conserving θ c φ hθ⟩,
    fun hq0 hq s c hc => ⟨cartanX q s ((c⁻¹ : Kˣ) : K), (cartanField q (s ^ 2) ((c⁻¹ : Kˣ) : K) 0 0).1,
      haarState_cartan_div_free q s ((c⁻¹ : Kˣ) : K), fun u => ?_, fun u hu =>
      haarState_cartan_transport_dissipates q hq0 hq s c⁻¹ (by simpa using hc) u hu⟩⟩
  simpa using haarState_cartan_transport_energy q s c⁻¹ u

end Ordered

end QOU.FluidDynamics.ModalTriad
