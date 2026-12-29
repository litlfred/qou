import QOU.Transcendental.MathlibExt.ModularInvariantOrbits.Lattice.HasDerivAtTerm

/-!
# The Weierstrass function of a lattice: `IsLattice.hasSum_deriv`

One step towards the theorem that `j` separates the orbits of `SL₂(ℤ)`; see
`ModularInvariantOrbits.lean`.

Archimedean step: T2 `IsLattice.hasSum_deriv`
-/

set_option autoImplicit false
open Filter Topology Set

namespace MathlibExt.ModularInvariantOrbits

noncomputable section

variable {G : Type*} [AddCommGroup G] {ω : G →+ ℂ}

/-- The derivative of the Weierstrass function as a series. -/
theorem IsLattice.hasSum_deriv (h : IsLattice ω) {z : ℂ} (hz : z ∈ off ω) :
    HasSum (fun g => -2 * ((z - ω g) ^ 3)⁻¹) (deriv (wp ω) z) := by
  have hne : ∀ g, z ≠ ω g := fun g e => hz ⟨g, e.symm⟩
  obtain ⟨-, -, s, -, hs, -, h3⟩ := h.tail 0 (R := ‖z‖ + 1) (by positivity)
  have hzb : z ∈ Metric.ball (0 : ℂ) (‖z‖ + 1) := by simp
  have hd := (h3.differentiableAt (Metric.isOpen_ball.mem_nhds hzb)).hasDerivAt
  have h1 : HasDerivAt (wp ω) (∑ g ∈ s, -2 * ((z - ω g) ^ 3)⁻¹ +
      deriv (fun z => ∑' g : {g // g ∉ s}, term ω g z) z) z := by
    rw [show wp ω = _ from funext (h.wp_eq s)]
    exact (HasDerivAt.fun_sum fun g _ => hasDerivAt_term (hne g)).add hd
  rw [h1.deriv, add_comm]
  refine s.hasSum_compl_iff.1 ?_
  have h4 : HasSum (fun g : {g // g ∉ s} => deriv (term ω g) z)
      (deriv (fun z => ∑' g : {g // g ∉ s}, term ω g z) z) := by
    refine Complex.hasSum_deriv_of_summable_norm (U := Metric.ball 0 (‖z‖ + 1))
      (u := fun g : {g // g ∉ s} => 10 * (‖z‖ + 1) * (‖ω g‖ ^ 3)⁻¹)
      ((h.summable.subtype _).mul_left _) (fun g w hw => ?_) Metric.isOpen_ball
      (fun g w hw => ?_) hzb
    · refine (differentiableAt_term fun e => ?_).differentiableWithinAt
      have h1 := hs g g.2
      rw [← e] at h1
      have := mem_ball_zero_iff.1 hw
      have := norm_nonneg z
      linarith
    · exact norm_term_le (by positivity) (mem_ball_zero_iff.1 hw).le (hs g g.2)
  exact h4.congr_fun fun g => ((hasDerivAt_term (hne g)).deriv).symm

end

end MathlibExt.ModularInvariantOrbits
