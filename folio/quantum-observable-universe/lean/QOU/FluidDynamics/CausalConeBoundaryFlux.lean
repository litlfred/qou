import QOU.FluidDynamics.RelationalQuantumPressureGradient

/-!
# Interior quantum-pressure pairs cancel; the net rebound is the boundary flux

Bean qou-ar1m, part 1. Let `κ` be a symmetric coupling on a finite set of fibres and `Φ` any
potential (for the quantum pressure, `Φ = qp κ a`). The flux along a directed pair is
`κ A B · (Φ B − Φ A)`. Over any commutative ring:

* `interior_flux_eq_zero`: summed over all ordered pairs inside a finite set `s` (for instance a
  causal cone `𝒦_{N,k}`), the flux is zero. The pair `(A, B)` and the pair `(B, A)` carry
  opposite fluxes because `κ` is symmetric, so they cancel. No division by `2` is used: the proof
  swaps the order of summation.
* `net_flux_eq_boundary_flux`: the net outward flux from `s` equals the flux across the boundary,
  the sum over pairs with `A ∈ s` and `B ∉ s`. This is the discrete divergence theorem.
* `net_qpGrad_flux_eq_boundary_flux`: the same for the relational quantum-pressure gradient
  `qpGrad κ a`.

This is the standard discrete Gauss–Green identity for a graph Laplacian (Lyons–Peres,
*Probability on Trees and Networks*, CUP 2016, §2.1; Chung, *Spectral Graph Theory*, AMS 1997,
§1.2). Nothing measured enters.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.CausalConeBoundaryFlux

open Finset QOU.FluidDynamics.DiscreteQuantumPressure
  QOU.FluidDynamics.RelationalQuantumPressureGradient

variable {K : Type*} [CommRing K] {V : Type*} [Fintype V] [DecidableEq V]

omit [Fintype V] [DecidableEq V] in
/-- **Interior pairs cancel.** For a symmetric coupling, the flux summed over ordered pairs
inside `s` is zero. -/
theorem interior_flux_eq_zero (κ : V → V → K) (hκ : ∀ A B, κ A B = κ B A) (Φ : V → K)
    (s : Finset V) :
    ∑ A ∈ s, ∑ B ∈ s, κ A B * (Φ B - Φ A) = 0 := by
  simp only [mul_sub, sum_sub_distrib]
  rw [sub_eq_zero, sum_comm]
  refine sum_congr rfl fun A _ => sum_congr rfl fun B _ => ?_
  rw [hκ]

/-- **Discrete divergence theorem.** The net outward flux from `s` is the flux across its
boundary. -/
theorem net_flux_eq_boundary_flux (κ : V → V → K) (hκ : ∀ A B, κ A B = κ B A) (Φ : V → K)
    (s : Finset V) :
    ∑ A ∈ s, ∑ B, κ A B * (Φ B - Φ A) = ∑ A ∈ s, ∑ B ∈ sᶜ, κ A B * (Φ B - Φ A) := by
  have hsplit : ∀ A, ∑ B, κ A B * (Φ B - Φ A)
      = ∑ B ∈ s, κ A B * (Φ B - Φ A) + ∑ B ∈ sᶜ, κ A B * (Φ B - Φ A) := fun A =>
    (sum_add_sum_compl s _).symm
  simp only [hsplit, sum_add_distrib, interior_flux_eq_zero κ hκ Φ s, zero_add]

/-- **Net quantum-pressure rebound is the boundary flux.** -/
theorem net_qpGrad_flux_eq_boundary_flux (κ : V → V → K) (hκ : ∀ A B, κ A B = κ B A)
    (a : V → K) (s : Finset V) :
    ∑ A ∈ s, ∑ B, κ A B * qpGrad κ a A B = ∑ A ∈ s, ∑ B ∈ sᶜ, κ A B * qpGrad κ a A B :=
  net_flux_eq_boundary_flux κ hκ (qp κ a) s

/-- **Every item of the page.** For symmetric weights the forces between two vertices of `U`
cancel, and the total force on `U` is read off its boundary; in particular for the
quantum-pressure gradient `Q_B - Q_A` of an amplitude with unit values. -/
theorem boundary_flux_every_item (κ : V → V → K) (hκ : ∀ A B, κ A B = κ B A) (U : Finset V) :
    (∀ Φ : V → K, ∑ A ∈ U, ∑ B ∈ U, κ A B * (Φ B - Φ A) = 0 ∧
      ∑ A ∈ U, ∑ B, κ A B * (Φ B - Φ A) = ∑ A ∈ U, ∑ B ∈ Uᶜ, κ A B * (Φ B - Φ A)) ∧
    ∀ a : V → Kˣ, (∀ A B, qpGrad κ (fun x => (a x : K)) A B =
        qp κ (fun x => (a x : K)) B - qp κ (fun x => (a x : K)) A) ∧
      ∑ A ∈ U, ∑ B ∈ U, κ A B * qpGrad κ (fun x => (a x : K)) A B = 0 ∧
      ∑ A ∈ U, ∑ B, κ A B * qpGrad κ (fun x => (a x : K)) A B =
        ∑ A ∈ U, ∑ B ∈ Uᶜ, κ A B * qpGrad κ (fun x => (a x : K)) A B :=
  ⟨fun Φ => ⟨interior_flux_eq_zero κ hκ Φ U, net_flux_eq_boundary_flux κ hκ Φ U⟩, fun a =>
    ⟨fun _ _ => rfl, interior_flux_eq_zero κ hκ (qp κ fun x => (a x : K)) U,
      net_qpGrad_flux_eq_boundary_flux κ hκ (fun x => (a x : K)) U⟩⟩

end QOU.FluidDynamics.CausalConeBoundaryFlux
