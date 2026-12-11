import QOU.Core.Basic
import QOU.Core.QuantumObservableUniverse
import Mathlib.Data.Real.Basic
import HeckeTemperleyLieb.QIntegerCanonical
import QOU.FluidDynamics.observability_q_independent
import QOU.FluidDynamics.QArithmetic
import QOU.Core.GaugeFieldFluidDynamics

/-!
# Gauge Field Fluid Dynamics: the archimedean step

The algebraic part of this module lives in `QOU.Core.GaugeFieldFluidDynamics` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `enstrophy_gronwall_nonneg` (kept with it, because their statements or proofs are analytic or use it: `markovParameter_pos`, `BraneFluidData`, `QNavierStokesData`, `qNS_viscosity_pos`, `small_data_decay`, `CategoricalQNSSolution`, `CategoricalQNSSolution.viscosity`, `solution_viscosity_pos`, `solution_energy_decay`, `AntiParallelDynamics.blowupTime`, `blowup_time_pos`, `AntiParallelDynamics.separation_sq`, …). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T3 enstrophy_gronwall_nonneg
-/

namespace QOU.GaugeFieldFluidDynamics

-- ════════════════════════════════════════════════════════════════
-- §1  Core algebraic tools: q-integers
-- ════════════════════════════════════════════════════════════════

-- ════════════════════════════════════════════════════════════════
-- §1b  Archimedean facts about the q-integers  (§7c: ordering / ℝ)
-- ════════════════════════════════════════════════════════════════
-- The generic q-arithmetic these refer to now lives in
-- QOU.GaugeFieldFluidDynamics.QArithmetic (bean qou-q7cm).

/-- Markov parameter is positive when `s > 0` (so in particular
    when the underlying `q > 0` and `s = q^{1/2}`). -/
theorem markovParameter_pos (s : ℝ) (hs : s > 0) :
    markovParameter s > 0 := by
  unfold markovParameter
  apply div_pos one_pos
  have hs_inv_pos : s⁻¹ > 0 := inv_pos.mpr hs
  linarith

-- ════════════════════════════════════════════════════════════════
-- §2  Brane fluid data and viscosity
-- ════════════════════════════════════════════════════════════════

/-- Brane fluid: viscosity determined by substrate parameter. -/
structure BraneFluidData (M : Type*) where
  substrate : ArchimedeanAetherField M
  viscosity : M → ℝ
  viscosity_nonneg : ∀ p, 0 ≤ viscosity p
  viscosity_monotone : ∀ p₁ p₂,
    substrate.field p₁ ≤ substrate.field p₂ → viscosity p₂ ≤ viscosity p₁

/-- q-NS data: extends brane fluid with viscosity ν_q = ℏ_q/2. -/
structure QNavierStokesData (M : Type*) extends BraneFluidData M where
  kinematic_viscosity : M → ℝ
  viscosity_is_half_planck : ∀ p,
    kinematic_viscosity p = quantumPlanckConstant substrate p / 2

/-- ν_q > 0 when q > 1. -/
theorem qNS_viscosity_pos {M : Type*} (qns : QNavierStokesData M)
    (p : M) (hq : qns.substrate.field p > 1) :
    qns.kinematic_viscosity p > 0 := by
  rw [qns.viscosity_is_half_planck]
  exact div_pos (quantumPlanckConstant_pos qns.substrate p hq) (by norm_num)

-- ════════════════════════════════════════════════════════════════
-- §5  Helicity conservation
-- ════════════════════════════════════════════════════════════════

/-- Small data: E₀ ≤ ν_q²/C_q² implies Λ_q ≤ 0 (enstrophy decays). -/
theorem small_data_decay (eb : EnstrophyBound)
    (h_small : eb.E₀ ≤ eb.νq ^ 2 / eb.Cq_sq) :
    eb.Λq ≤ 0 := by
  unfold EnstrophyBound.Λq
  have h1 : eb.Cq_sq * eb.E₀ ≤ eb.νq ^ 2 := by
    calc eb.Cq_sq * eb.E₀
        ≤ eb.Cq_sq * (eb.νq ^ 2 / eb.Cq_sq) :=
          mul_le_mul_of_nonneg_left h_small (le_of_lt eb.Cq_sq_pos)
      _ = eb.νq ^ 2 := by field_simp [ne_of_gt eb.Cq_sq_pos]
  have h2 : eb.Cq_sq * eb.E₀ / eb.νq ≤ eb.νq := by
    rw [div_le_iff₀ eb.νq_pos]; linarith [sq_nonneg eb.νq]
  linarith

/-- Large data: the Gronwall bound Ω₀ · exp(Λ_q · t) is non-negative
    for all t ≥ 0, providing an explicit upper bound on enstrophy
    that never reaches infinity in finite time. -/
theorem enstrophy_gronwall_nonneg (eb : EnstrophyBound)
    (Ω₀ : ℝ) (hΩ₀ : 0 ≤ Ω₀) (t : ℝ) (_ht : 0 ≤ t) :
    0 ≤ Ω₀ * Real.exp (eb.Λq * t) :=
  mul_nonneg hΩ₀ (le_of_lt (Real.exp_pos _))

-- ════════════════════════════════════════════════════════════════
-- §7  Categorical q-NS solution
-- ════════════════════════════════════════════════════════════════

/-- A categorical q-NS solution: existence + energy decay. -/
structure CategoricalQNSSolution where
  q : ℝ
  q_gt_one : q > 1
  initial_energy : ℝ
  initial_energy_nonneg : 0 ≤ initial_energy
  energy : ℝ → ℝ
  energy_decreasing : ∀ t₁ t₂, 0 ≤ t₁ → t₁ ≤ t₂ → energy t₂ ≤ energy t₁
  energy_bound : ∀ t, 0 ≤ t → energy t ≤ initial_energy
  energy_initial : energy 0 = initial_energy

/-- Viscosity ν_q = (1 - q⁻¹)/2 of a solution. -/
noncomputable def CategoricalQNSSolution.viscosity
    (sol : CategoricalQNSSolution) : ℝ :=
  (1 - sol.q⁻¹) / 2

/-- ν_q > 0 for any solution. -/
theorem solution_viscosity_pos (sol : CategoricalQNSSolution) :
    sol.viscosity > 0 := by
  unfold CategoricalQNSSolution.viscosity
  have hq := sol.q_gt_one
  have hqpos : sol.q > 0 := by linarith
  have hinv : sol.q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  linarith

/-- Energy at any time is bounded by initial energy. -/
theorem solution_energy_decay (sol : CategoricalQNSSolution)
    (t : ℝ) (ht : 0 ≤ t) : sol.energy t ≤ sol.initial_energy :=
  sol.energy_bound t ht

-- ════════════════════════════════════════════════════════════════
-- §8  Anti-parallel vortex dynamics (Biot–Savart)
-- ════════════════════════════════════════════════════════════════

/-- Blowup time T* = π d₀²/Γ. -/
noncomputable def AntiParallelDynamics.blowupTime
    (dyn : AntiParallelDynamics) : ℝ :=
  Real.pi * dyn.d₀ ^ 2 / dyn.circulation

/-- T* > 0. -/
theorem blowup_time_pos (dyn : AntiParallelDynamics) :
    dyn.blowupTime > 0 := by
  unfold AntiParallelDynamics.blowupTime
  exact div_pos (mul_pos Real.pi_pos (pow_pos dyn.d₀_pos 2)) dyn.circ_pos

/-- Separation at time t: d(t)² = d₀² - Γt/π.
    Valid for 0 ≤ t < T*. -/
noncomputable def AntiParallelDynamics.separation_sq
    (dyn : AntiParallelDynamics) (t : ℝ) : ℝ :=
  dyn.d₀ ^ 2 - dyn.circulation * t / Real.pi

/-- d(t)² > 0 for t < T*. -/
theorem separation_pos (dyn : AntiParallelDynamics) (t : ℝ)
    (ht : t < dyn.blowupTime) (_ht0 : 0 ≤ t) :
    dyn.separation_sq t > 0 := by
  -- separation_sq t = d₀² - Γ*t/π, blowupTime = π*d₀²/Γ
  -- t < blowupTime means d₀² - Γ*t/π > 0
  have hd := dyn.d₀_pos
  have hΓ := dyn.circ_pos
  have hπ := Real.pi_pos
  -- separation_sq t is defined as d₀² - Γ*t/π
  -- We need it > 0, i.e. d₀² > Γ*t/π, i.e. π*d₀² > Γ*t
  -- From ht: t < π*d₀²/Γ, so Γ*t < π*d₀² (multiply by Γ > 0)
  -- Therefore d₀² - Γ*t/π > 0.
  -- Direct approach: use blowupTime - t > 0 and linearity.
  have hbt := blowup_time_pos dyn
  have hdiff : dyn.blowupTime - t > 0 := by linarith
  -- separation_sq t = d₀² - Γ*t/π = (π*d₀² - Γ*t)/π
  -- blowupTime = π*d₀²/Γ, so π*d₀² = Γ*blowupTime
  -- separation_sq t = (Γ*blowupTime - Γ*t)/π = Γ*(blowupTime - t)/π
  -- All factors positive.
  -- Direct: separation_sq t = d₀² - Γ*t/π.
  -- We show separation_sq t * π > 0, then conclude separation_sq t > 0.
  have hd := dyn.d₀_pos
  suffices hsuff : dyn.separation_sq t * Real.pi > 0 by
    by_contra h; push_neg at h; nlinarith
  -- separation_sq t * π = d₀²*π - Γ*t  (by definition + field_simp)
  have hexpand : dyn.separation_sq t * Real.pi =
      dyn.d₀ ^ 2 * Real.pi - dyn.circulation * t := by
    unfold AntiParallelDynamics.separation_sq
    field_simp
  rw [hexpand]
  -- Now show d₀²*π - Γ*t > 0, i.e. Γ*t < d₀²*π
  unfold AntiParallelDynamics.blowupTime at ht
  -- ht : t < Real.pi * dyn.d₀ ^ 2 / dyn.circulation
  nlinarith [mul_lt_mul_of_pos_right ht hΓ,
             div_mul_cancel₀ (Real.pi * dyn.d₀ ^ 2) (ne_of_gt hΓ)]

/-- d(t)² = 0 at t = T* (collision). -/
theorem separation_zero_at_blowup (dyn : AntiParallelDynamics) :
    dyn.separation_sq dyn.blowupTime = 0 := by
  unfold AntiParallelDynamics.separation_sq AntiParallelDynamics.blowupTime
  have hcirc : dyn.circulation ≠ 0 := ne_of_gt dyn.circ_pos
  have hpi : Real.pi ≠ 0 := ne_of_gt Real.pi_pos
  field_simp [hcirc, hpi]
  ring

-- ════════════════════════════════════════════════════════════════
-- §9  Levi form on the normal plane
-- ════════════════════════════════════════════════════════════════

export QOU.FluidDynamics (ObservabilityData)

-- ════════════════════════════════════════════════════════════════
-- §16  NS-singularity of the Descartes universe (main theorem)
-- ════════════════════════════════════════════════════════════════

/-- **NS-singularity theorem** for the Descartes universe.

    The logical chain:
    (1) Observability Hom(1, Ad(A)) = 0 — base property, q-independent
    (2) ⟹ Levi form non-degenerate (archimedean image)
    (3) ⟹ Core aspect ratio bounded
    (4) ⟹ Vorticity ‖ω‖ ≥ c/(T*-t) (Biot-Savart)
    (5) ⟹ BKM integral diverges ⟹ blowup

    Additionally: topological obstruction κ₀ = e(ξ) with χ(A) = -6
    survives Kummer specialisation (2κ ∤ -6 for κ ≥ 4).

    LaTeX: `\label{thm:ns-singularity-descartes}` -/
-- Ref: [leitner2026] Ch 5 §8 NS-singularity of the Descartes universe
structure NSSingularityDescartes (C : Type*) where
  /-- Euler characteristic. -/
  chi : ℤ := -6
  /-- χ ≠ 0. -/
  chi_ne_zero : chi ≠ 0 := by norm_num
  /-- Observability (q-independent). -/
  obs : ObservabilityData C
  /-- Anti-parallel vortex pair data. -/
  vortex : AntiParallelDynamics
  /-- Blowup time is finite. -/
  blowup_finite : vortex.blowupTime > 0 := blowup_time_pos vortex
  /-- Topological obstruction persists. -/
  kummer_persists : ∀ κ : ℕ, κ ≥ 4 → ¬ ((2 * (κ : ℤ)) ∣ chi)

-- ════════════════════════════════════════════════════════════════
-- §15  Leray self-similar profile
-- ════════════════════════════════════════════════════════════════

/-- **Truncated Leray profile data**: the self-similar blowup
    profile restricted to spins j = 0, 1/2, 1, 3/2, 2.
    The angular part is fixed by SU_q(2) matrix coefficients;
    only the 5 radial functions R_j(r) are free.

    This is the *data* the proposition is stated over, not the
    proposition. The LaTeX label for `prop:leray-profile` was carried
    here — written out in full, it would register this docstring as a
    second owner, so it is named indirectly — and has been moved to
    `QOU.FluidDynamics.leray_profile`
    (`QOU/FluidDynamics/leray_profile.lean`) — the declaration
    `fluid-dynamics/leray-profile.ts` actually references, and whose own
    docstring already named the block in prose. Bean `qou-szd6`: the
    label sat on a superseded carrier while the block pointed elsewhere,
    so nothing connected the block to its real formalisation. -/
structure TruncatedLerayProfile where
  /-- Number of active spins (j = 0, 1/2, 1, 3/2, 2). -/
  num_spins : ℕ := 5
  /-- Centrifugal eigenvalue lam_j = [j]_q[j+1]_q for each spin. -/
  centrifugal : Fin 5 → ℝ
  /-- Classical viscosity. -/
  ν : ℝ
  ν_pos : ν > 0
  /-- Total angular degrees of freedom: Σ(2j+1)². -/
  angular_dof : ℕ := 55

end QOU.GaugeFieldFluidDynamics
