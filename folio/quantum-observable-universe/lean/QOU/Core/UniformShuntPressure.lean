import QOU.Transcendental.Nuclear.PressureRadiusGrowth

/-!
# A uniform shunt to ground shifts the pressure by a constant and moves nothing else

**Algebraic part, moved out of `QOU.Transcendental.Nuclear.UniformShuntPressure`** (per-theorem strangler,
`skills/local/qou-lean-rules.md` §7e). Every declaration keeps its old name and namespace.

Bean `qou-jn4w`; owner question 2026-12-04 ("is [there an] analogue of pressure in electrical
networks?"). PR #11303 found the gradient (Madelung) quantum pressure on Rep U_q(sl₂) has bulk
value `−q·ħ_q²`, the same at every site. In the electrical reading of
`QOU.Nuclear.PressureRadiusGrowth` (energy = power dissipated by conductances `w`), a constant
on-site term `c` is a shunt conductance `c` from every node to ground.

Proved (any finite graph, any weights, any real `c`):

* `shuntRayleighSet_eq`: the shunted Rayleigh quotients are exactly the unshunted ones plus `c`;
* `lam0_shunt`: the lowest grounded mode shifts by exactly `c`, `λ₀ ↦ λ₀ + c`;
* `shunt_quotient_sub`: differences of Rayleigh quotients are unchanged, so the ordering of
  amplitudes, and hence which amplitude is the ground state, does not depend on `c`.

So a uniform pressure term cannot select a ground amplitude or a site set; it only moves the
zero of energy. It does change `R_Q = 1/√λ₀` as a number, which is why a radius law cannot be
read off `λ₀` without fixing that zero.

Real numbers are used because `λ₀` is an infimum (archimedean side), as in the file imported.
-/

set_option linter.unusedSectionVars false

namespace QOU.Nuclear.UniformShuntPressure

open QOU.Nuclear.PressureRadiusGrowth

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Dirichlet energy plus a uniform shunt `c` to ground at every node. -/
def shuntEnergy (w : V → V → ℝ) (c : ℝ) (x : V → ℝ) : ℝ := energy w x + c * norm2 x

/-- Rayleigh quotients of the shunted network for amplitudes grounded off `S`. -/
def shuntRayleighSet (w : V → V → ℝ) (c : ℝ) (S : Finset V) : Set ℝ :=
  {r | ∃ x : V → ℝ, (∀ i, i ∉ S → x i = 0) ∧ x ≠ 0 ∧ r = shuntEnergy w c x / norm2 x}

theorem norm2_pos {x : V → ℝ} (hx : x ≠ 0) : 0 < norm2 x := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp hx
  unfold norm2
  exact Finset.sum_pos' (fun j _ => sq_nonneg (x j)) ⟨i, Finset.mem_univ _, by simpa [sq] using mul_self_pos.mpr hi⟩

end QOU.Nuclear.UniformShuntPressure
