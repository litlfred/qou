import Mathlib.Tactic

/-!
# Growth of the quantum-pressure radius with the number of sites

Issue #11005; audit `docs/audits/2026-12-03-coulomb-cell-radius-routes.md` §6; numbers in
PR #10975 §E8 (Coulomb thread).

E8 replaces the volume law `A^{1/3}` by the pressure radius `R_Q(S) = 1/√λ₀(S)`, where `λ₀(S)` is
the lowest mode of the graph Laplacian on the site set `S`, with every bond leaving `S` grounded.
For a stationary amplitude the quantum pressure is the constant `λ₀`
(`QOU.FluidDynamics.DiscreteQuantumPressure.qp_eq_of_stationary`). Only adjacency enters.

Here `λ₀` is the infimum of the Rayleigh quotient over amplitudes that vanish off `S`. That is
the variational form of the lowest grounded mode. It needs no metric, no volume and no `q`.

**Proved, unconditional** (any finite graph, any nonnegative bond weights):
* `lam0_anti`: adding sites never raises `λ₀`, so `R_Q` never shrinks as `A` grows.
* `lam0_le_boundary`: `λ₀(S) ≤ ∂(S)/|S|`, where `∂(S)` is the grounded boundary weight.
* `card_div_boundary_le_inv_lam0`: hence `R_Q(S)² ≥ |S|/∂(S)`, a surface-to-volume lower bound
  on the pressure radius.

**Conjecture `PressureCellRadius` (no instance).** The absolute radius is the bond length times
`R_Q`, and one bond is the cell of `CoulombCellFibreSteps` (two divisor steps), `ℓ = q²·λ̄_π`.
From it, `radius_mono`: the Coulomb radius grows with the site set, and the Coulomb energy
`K/R` falls. Not blind: E8's numbers were seen before this class was written.

**Comparison (PR #10975 §E10, scope (a)):** the absolute radius `q²·λ̄_π·R_Q` is about 4.6× too
small (`R_Q(3) = 1/√10` bond units), so this class is NOT a wiring candidate as stated. Only the
growth statements (`radius_mono`, `coulomb_anti`) survive. The missing piece is a derived anchor
between the lowest-mode radius `R_Q` and an rms radius.

**Convention.** `energy` sums over ordered pairs. When every neighbour of `S` lies in `V`, `lam0`
is therefore twice the lowest eigenvalue of `12 I − Adj` grounded off `S` (the probe's `λ₀`): at
`A = 3`, `lam0 = 20` while the probe's `λ₀ = 10`. The monotonicity and the surface bound are
unaffected, because `boundary` also counts ordered pairs. In `PressureCellRadius`, read `lam0` with
this factor; `FccContinuumPressureRadius.FccBallBand` divides by 2 explicitly.

Real numbers are used because `λ₀` is an infimum (archimedean side). No measured value appears.
-/

set_option linter.unusedSectionVars false

namespace QOU.Nuclear.PressureRadiusGrowth

open Finset

variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Dirichlet energy over ordered pairs, `Σᵢ Σⱼ wᵢⱼ (xᵢ − xⱼ)²`. -/
def energy (w : V → V → ℝ) (x : V → ℝ) : ℝ := ∑ i, ∑ j, w i j * (x i - x j) ^ 2

/-- Squared norm `Σᵢ xᵢ²`. -/
def norm2 (x : V → ℝ) : ℝ := ∑ i, x i ^ 2

/-- Rayleigh quotients of nonzero amplitudes grounded off `S`. -/
def rayleighSet (w : V → V → ℝ) (S : Finset V) : Set ℝ :=
  {r | ∃ x : V → ℝ, (∀ i, i ∉ S → x i = 0) ∧ x ≠ 0 ∧ r = energy w x / norm2 x}

/-- Lowest grounded mode `λ₀(S)` (the constant quantum pressure of the ground amplitude). -/
noncomputable def lam0 (w : V → V → ℝ) (S : Finset V) : ℝ := sInf (rayleighSet w S)

/-- Grounded boundary weight: total weight of ordered pairs with exactly one end in `S`. -/
def boundary (w : V → V → ℝ) (S : Finset V) : ℝ :=
  ∑ i, ∑ j, if (i ∈ S ↔ j ∈ S) then 0 else w i j

/-- Indicator amplitude of `S`. -/
def ind (S : Finset V) : V → ℝ := fun i => if i ∈ S then 1 else 0

theorem energy_nonneg (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (x : V → ℝ) :
    0 ≤ energy w x :=
  Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    mul_nonneg (hw i j) (sq_nonneg _)

theorem norm2_nonneg (x : V → ℝ) : 0 ≤ norm2 x :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem bddBelow_rayleighSet (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) (S : Finset V) :
    BddBelow (rayleighSet w S) := by
  refine ⟨0, ?_⟩
  rintro r ⟨x, -, -, rfl⟩
  exact div_nonneg (energy_nonneg w hw x) (norm2_nonneg x)

theorem rayleighSet_mono (w : V → V → ℝ) {S T : Finset V} (h : S ⊆ T) :
    rayleighSet w S ⊆ rayleighSet w T := by
  rintro r ⟨x, hx, hx0, rfl⟩
  exact ⟨x, fun i hi => hx i (fun hs => hi (h hs)), hx0, rfl⟩

theorem norm2_ind (S : Finset V) : norm2 (ind S) = S.card := by
  unfold norm2 ind
  have : ∀ i : V, (if i ∈ S then (1 : ℝ) else 0) ^ 2 = if i ∈ S then 1 else 0 := by
    intro _; split_ifs <;> norm_num
  simp only [this]
  rw [Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const, nsmul_eq_mul, mul_one]

theorem energy_ind (w : V → V → ℝ) (S : Finset V) : energy w (ind S) = boundary w S := by
  unfold energy boundary ind
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj]

theorem ind_ne_zero {S : Finset V} (hS : S.Nonempty) : ind S ≠ 0 := by
  obtain ⟨i, hi⟩ := hS
  intro h
  have := congrFun h i
  simp [ind, hi] at this

theorem mem_rayleighSet_ind (w : V → V → ℝ) {S : Finset V} (hS : S.Nonempty) :
    boundary w S / S.card ∈ rayleighSet w S :=
  ⟨ind S, fun i hi => by simp [ind, hi], ind_ne_zero hS, by rw [energy_ind, norm2_ind]⟩

/-- **Domain monotonicity.** Adding sites never raises the lowest grounded mode. -/
theorem lam0_anti (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S T : Finset V}
    (hS : S.Nonempty) (h : S ⊆ T) : lam0 w T ≤ lam0 w S :=
  csInf_le_csInf (bddBelow_rayleighSet w hw T) ⟨_, mem_rayleighSet_ind w hS⟩
    (rayleighSet_mono w h)

/-- **Test-vector bound.** `λ₀(S) ≤ ∂(S)/|S|`. -/
theorem lam0_le_boundary (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j) {S : Finset V}
    (hS : S.Nonempty) : lam0 w S ≤ boundary w S / S.card :=
  csInf_le (bddBelow_rayleighSet w hw S) (mem_rayleighSet_ind w hS)

/-- **Surface-to-volume bound on the pressure radius.** `R_Q² = 1/λ₀ ≥ |S|/∂(S)`. -/
theorem card_div_boundary_le_inv_lam0 (w : V → V → ℝ) (hw : ∀ i j, 0 ≤ w i j)
    {S : Finset V} (hS : S.Nonempty) (hpos : 0 < lam0 w S) :
    (S.card : ℝ) / boundary w S ≤ 1 / lam0 w S := by
  have h := one_div_le_one_div_of_le hpos (lam0_le_boundary w hw hS)
  rwa [one_div_div] at h

/-- **Conjecture (no instance).** The absolute Coulomb radius of the site set is one bond length
times the pressure radius, and one bond is the cell of two divisor steps, `ℓ = q²·λ̄_π`. -/
class PressureCellRadius (V : Type*) [Fintype V] [DecidableEq V] where
  w : V → V → ℝ
  w_nonneg : ∀ i j, 0 ≤ w i j
  q : ℝ
  lpi : ℝ
  lpi_pos : 0 < lpi
  radius : Finset V → ℝ
  radius_eq : ∀ S, radius S = q ^ 2 * lpi / Real.sqrt (lam0 w S)

/-- Conditional on `PressureCellRadius`: the Coulomb radius grows with the site set. -/
theorem radius_mono [h : PressureCellRadius V] {S T : Finset V} (hS : S.Nonempty) (hST : S ⊆ T)
    (hT : 0 < lam0 h.w T) : h.radius S ≤ h.radius T := by
  rw [h.radius_eq, h.radius_eq]
  have hle := lam0_anti h.w h.w_nonneg hS hST
  have hsT : 0 < Real.sqrt (lam0 h.w T) := Real.sqrt_pos.mpr hT
  have hsle : Real.sqrt (lam0 h.w T) ≤ Real.sqrt (lam0 h.w S) := Real.sqrt_le_sqrt hle
  have hc : 0 ≤ h.q ^ 2 * h.lpi := mul_nonneg (sq_nonneg _) h.lpi_pos.le
  exact div_le_div_of_nonneg_left hc hsT hsle

/-- Conditional on `PressureCellRadius`: a Coulomb energy `K/R` with `K ≥ 0` falls as sites are
added. -/
theorem coulomb_anti [h : PressureCellRadius V] {S T : Finset V} (hS : S.Nonempty) (hST : S ⊆ T)
    (hT : 0 < lam0 h.w T) (hq : h.q ≠ 0) (K : ℝ) (hK : 0 ≤ K) :
    K / h.radius T ≤ K / h.radius S := by
  have hRS : 0 < h.radius S := by
    rw [h.radius_eq]
    have hS0 : 0 < lam0 h.w S := lt_of_lt_of_le hT (lam0_anti h.w h.w_nonneg hS hST)
    have hq2 : 0 < h.q ^ 2 := by positivity
    exact div_pos (mul_pos hq2 h.lpi_pos) (Real.sqrt_pos.mpr hS0)
  exact div_le_div_of_nonneg_left hK hRS (radius_mono hS hST hT)

end QOU.Nuclear.PressureRadiusGrowth
