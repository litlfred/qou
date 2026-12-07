import QOU.Information.IdealGasSiteCounting
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# The quantum ideal gas law at the archimedean layer

Archimedean half of `QOU.Information.IdealGasSiteCounting`, kept behind the transcendental
boundary (owner ruling 2026-11-27). The ring-level file proves that the divided-power partition
function `γ_N(U z)` is homogeneous of degree `N` in the site count. Here, over `ℝ`, the free
energy `F = -T log γ_N(U z)` turns that into `P V = N T`:

* `freeEnergy_scaling` — `F(U') - F(U) = -N T (log U' - log U)` exactly.
* `pV_eq_NT` — `-x F'(x) = N T` for the real extension, `x > 0`.
* `AnomalyCorrectedScaling`, `freeGas_anomaly_iff` — `P V = N T (1 + c)` holds for this free gas
  only with `c = 0`.

`T` is a free real parameter. On `ℝ` the divided-power structure on `⊤` is unique, so taking it
as a parameter loses nothing.
-/

namespace QOU.Information.IdealGasSiteCounting

open Real

section Archimedean

variable (hI : DividedPowers (⊤ : Ideal ℝ))

theorem dpow_pos (N : ℕ) {z : ℝ} (hz : 0 < z) : 0 < hI.dpow N z := by
  have h := hI.factorial_mul_dpow_eq_pow (n := N) (Submodule.mem_top (x := z))
  have hpos : 0 < (N.factorial : ℝ) * hI.dpow N z := by
    rw [h]; exact pow_pos hz N
  exact pos_of_mul_pos_right hpos (Nat.cast_nonneg _)

/-- Free energy `F = -T log Z`, evaluated after the archimedean step. -/
noncomputable def freeEnergy (T : ℝ) (N U : ℕ) (z : ℝ) : ℝ :=
  -T * Real.log (dpPartition hI N U z)

theorem freeEnergy_eq (T : ℝ) (N U : ℕ) (z : ℝ) (hU : 0 < U) (hz : 0 < z) :
    freeEnergy hI T N U z = -T * ((N : ℝ) * Real.log U + Real.log (hI.dpow N z)) := by
  have hUr : (0 : ℝ) < U := by exact_mod_cast hU
  unfold freeEnergy
  rw [dpPartition_eq hI N U z Submodule.mem_top,
    Real.log_mul (pow_pos hUr N).ne' (dpow_pos hI N hz).ne', Real.log_pow]

/-- **Leading ideal gas law, scaling form.** Changing the number of sites from `U` to `U'`
changes the free energy by `-N T (log U' - log U)`, exactly. -/
theorem freeEnergy_scaling (T : ℝ) (N U U' : ℕ) (z : ℝ) (hU : 0 < U) (hU' : 0 < U')
    (hz : 0 < z) :
    freeEnergy hI T N U' z - freeEnergy hI T N U z
      = -((N : ℝ) * T) * (Real.log U' - Real.log U) := by
  rw [freeEnergy_eq hI T N U' z hU' hz, freeEnergy_eq hI T N U z hU hz]; ring

/-- Real extension of the free energy in the site count, with `c = log γ_N(z)`. It agrees
with `freeEnergy` at every positive integer (`freeEnergy_eq`). -/
noncomputable def freeEnergyExt (T : ℝ) (N : ℕ) (c : ℝ) (x : ℝ) : ℝ :=
  -T * ((N : ℝ) * Real.log x + c)

omit hI in
theorem hasDerivAt_freeEnergyExt (T : ℝ) (N : ℕ) (c x : ℝ) (hx : x ≠ 0) :
    HasDerivAt (freeEnergyExt T N c) (-T * ((N : ℝ) * x⁻¹)) x := by
  unfold freeEnergyExt
  exact (((Real.hasDerivAt_log hx).const_mul (N : ℝ)).add_const c).const_mul (-T)

omit hI in
/-- **Leading ideal gas law, derivative form.** `P V := -x dF/dx = N T`. -/
theorem pV_eq_NT (T : ℝ) (N : ℕ) (c x : ℝ) (hx : 0 < x) :
    -x * deriv (freeEnergyExt T N c) x = (N : ℝ) * T := by
  rw [(hasDerivAt_freeEnergyExt T N c x hx.ne').deriv]
  field_simp

/-- The anomaly-corrected equation of state `P V = N T (1 + c)`, stated in scaling form on a
free energy indexed by the site count. -/
class AnomalyCorrectedScaling (F : ℕ → ℝ) (N : ℕ) (T c : ℝ) : Prop where
  scaling : ∀ U U' : ℕ, 0 < U → 0 < U' →
    F U' - F U = -((N : ℝ) * T * (1 + c)) * (Real.log U' - Real.log U)

/-- **The free gas carries no anomaly.** With `N T ≠ 0`, the counting free energy satisfies
the corrected scaling law exactly when `c = 0`. -/
theorem freeGas_anomaly_iff (T c : ℝ) (N : ℕ) (z : ℝ) (hz : 0 < z)
    (hNT : (N : ℝ) * T ≠ 0) :
    AnomalyCorrectedScaling (fun U => freeEnergy hI T N U z) N T c ↔ c = 0 := by
  constructor
  · intro h
    have h12 := h.scaling 1 2 one_pos two_pos
    rw [freeEnergy_scaling hI T N 1 2 z one_pos two_pos hz] at h12
    have hlog : Real.log (2 : ℕ) - Real.log (1 : ℕ) ≠ 0 := by
      simp only [Nat.cast_ofNat, Nat.cast_one, Real.log_one, sub_zero]
      exact (Real.log_pos one_lt_two).ne'
    have : (N : ℝ) * T * c * (Real.log (2 : ℕ) - Real.log (1 : ℕ)) = 0 := by
      linear_combination h12
    rcases mul_eq_zero.1 this with h0 | h0
    · rcases mul_eq_zero.1 h0 with h1 | h1
      · exact absurd h1 hNT
      · exact h1
    · exact absurd h0 hlog
  · rintro rfl
    exact ⟨fun U U' hU hU' => by rw [freeEnergy_scaling hI T N U U' z hU hU' hz]; ring⟩

/-- **The quantum ideal gas law** (`prop:quantum-ideal-gas-law`), collected. For `N` non-interacting
knots on `U` sites with single-site weight `z > 0` (the divided-power partition function
`γ_N(U z) = U^N γ_N(z)`, the `1/N!` of indistinguishability built in):

* the free energy `F = −T log Z` is `−T (N log U + log γ_N(z))`, so it depends on the site count only
  through `N log U`;
* hence `F(U') − F(U) = −N T (log U' − log U)`, and for the real extension `P V := −x F'(x) = N T`;
* the anomaly-corrected law `P V = N T (1 + c)` holds for this free gas exactly when `c = 0` (when
  `N T ≠ 0`): a `V`-independent shift of `log z` produces no correction. -/
theorem quantum_ideal_gas_law (T : ℝ) (N : ℕ) (z : ℝ) (hz : 0 < z) :
    (∀ U : ℕ, 0 < U →
      freeEnergy hI T N U z = -T * ((N : ℝ) * Real.log U + Real.log (hI.dpow N z))) ∧
    (∀ U U' : ℕ, 0 < U → 0 < U' →
      freeEnergy hI T N U' z - freeEnergy hI T N U z = -((N : ℝ) * T) * (Real.log U' - Real.log U)) ∧
    (∀ x : ℝ, 0 < x →
      -x * deriv (freeEnergyExt T N (Real.log (hI.dpow N z))) x = (N : ℝ) * T) ∧
    (∀ c : ℝ, (N : ℝ) * T ≠ 0 →
      (AnomalyCorrectedScaling (fun U => freeEnergy hI T N U z) N T c ↔ c = 0)) :=
  ⟨fun U hU => freeEnergy_eq hI T N U z hU hz,
   fun U U' hU hU' => freeEnergy_scaling hI T N U U' z hU hU' hz,
   fun x hx => pV_eq_NT T N _ x hx,
   fun c hNT => freeGas_anomaly_iff hI T c N z hz hNT⟩

end Archimedean

end QOU.Information.IdealGasSiteCounting
