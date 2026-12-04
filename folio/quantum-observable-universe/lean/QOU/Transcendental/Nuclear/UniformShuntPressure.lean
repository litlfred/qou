import QOU.Transcendental.Nuclear.PressureRadiusGrowth

/-!
# A uniform shunt to ground shifts the pressure by a constant and moves nothing else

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

theorem shunt_quotient (w : V → V → ℝ) (c : ℝ) {x : V → ℝ} (hx : x ≠ 0) :
    shuntEnergy w c x / norm2 x = energy w x / norm2 x + c := by
  have hN := (norm2_pos hx).ne'
  unfold shuntEnergy
  field_simp

theorem shuntRayleighSet_eq (w : V → V → ℝ) (c : ℝ) (S : Finset V) :
    shuntRayleighSet w c S = (fun r => r + c) '' rayleighSet w S := by
  ext r
  constructor
  · rintro ⟨x, hS, hx, rfl⟩
    exact ⟨energy w x / norm2 x, ⟨x, hS, hx, rfl⟩, (shunt_quotient w c hx).symm⟩
  · rintro ⟨s, ⟨x, hS, hx, rfl⟩, rfl⟩
    exact ⟨x, hS, hx, (shunt_quotient w c hx).symm⟩

/-- The lowest grounded mode of the shunted network is `λ₀ + c`. -/
theorem lam0_shunt (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (c : ℝ) {S : Finset V}
    (hS : S.Nonempty) : sInf (shuntRayleighSet w c S) = lam0 w S + c := by
  rw [shuntRayleighSet_eq]
  have hne : (rayleighSet w S).Nonempty := ⟨_, mem_rayleighSet_ind w hS⟩
  have hbdd := bddBelow_rayleighSet w hw S
  unfold lam0
  exact ((OrderIso.addRight c).map_csInf' hne hbdd).symm

/-- Differences of Rayleigh quotients do not see the shunt. -/
theorem shunt_quotient_sub (w : V → V → ℝ) (c : ℝ) {x y : V → ℝ} (hx : x ≠ 0) (hy : y ≠ 0) :
    shuntEnergy w c x / norm2 x - shuntEnergy w c y / norm2 y =
      energy w x / norm2 x - energy w y / norm2 y := by
  rw [shunt_quotient w c hx, shunt_quotient w c hy]
  ring

end QOU.Nuclear.UniformShuntPressure
