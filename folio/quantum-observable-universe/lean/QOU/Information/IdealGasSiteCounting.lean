import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# The leading quantum ideal gas law, derived by counting sites

`prop:quantum-ideal-gas-law` states `P_q V_q = N T_q`. The sibling theorems in
`quantum-ideal-gas-law.lean` take that equation of state as a hypothesis. This file
derives it, volume-free, from a sum over configurations.

Setup. A finite set `S` of single-fibre knot states with Boltzmann weights `w s > 0`,
`z = ∑ s, w s`. A configuration of `N` knots on `U` sites assigns to each knot a site and a
state; its weight is the product of the state weights. No volume appears: the only size is
the site count `U`.

* `partitionSum_eq` — the sum over all `(Fin U × S)^N` configurations equals `(U z)^N`.
* `freeEnergy_scaling` — with `F = -T log(Z / N!)`, changing the site count from `U` to `U'`
  changes `F` by exactly `-N T (log U' - log U)`. This is `P V = N T` in the form
  `-dF / d(log V) = N T`, as an exact finite difference in `log U`; no derivative is needed.
* `pV_eq_NT` — the same statement as a derivative of the real extension
  `x ↦ -T (N log(x z) - log N!)`: `-x F'(x) = N T` for every `x > 0`.
* `AnomalyCorrectedScaling`, `freeGas_anomaly_iff` — the anomaly-corrected law
  `P V = N T (1 + c)` stated as a scaling class; the free gas satisfies it only with
  `c = 0`. So the correction of `prop:quantum-ideal-gas-law` cannot come from this counting;
  it needs a site-count-dependent boundary term, which is not constructed here.

Ground ring: `ℝ`, because `Real.log` is used (AGENTS.md §7c). The temperature `T` is a free
real parameter; nothing here fixes `T = ℏ_q` or any numerical value.
-/

namespace QOU.Information.IdealGasSiteCounting

open Finset Real

variable {S : Type*} [Fintype S]

/-- Single-fibre partition function `z = ∑ s, w s`. -/
noncomputable def onePart (w : S → ℝ) : ℝ := ∑ s, w s

/-- Partition sum of `N` labelled knots on `U` sites: every knot gets a site and a state. -/
noncomputable def partitionSum (N U : ℕ) (w : S → ℝ) : ℝ :=
  ∑ c : Fin N → Fin U × S, ∏ i, w (c i).2

/-- **Counting.** The configuration sum factorises: `Z = (U z)^N`. -/
theorem partitionSum_eq (N U : ℕ) (w : S → ℝ) :
    partitionSum N U w = ((U : ℝ) * onePart w) ^ N := by
  have hsite : ∑ p : Fin U × S, w p.2 = (U : ℝ) * onePart w := by
    rw [Fintype.sum_prod_type]
    simp [onePart, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [← hsite, Finset.sum_pow', Fintype.piFinset_univ]
  rfl

/-- Free energy with the Gibbs factor `1/N!` for indistinguishable knots. -/
noncomputable def freeEnergy (T : ℝ) (N U : ℕ) (w : S → ℝ) : ℝ :=
  -T * Real.log (partitionSum N U w / (N.factorial : ℝ))

theorem freeEnergy_eq (T : ℝ) (N U : ℕ) (w : S → ℝ) (hU : 0 < U) (hz : 0 < onePart w) :
    freeEnergy T N U w
      = -T * ((N : ℝ) * (Real.log U + Real.log (onePart w)) - Real.log (N.factorial : ℝ)) := by
  have hUr : (0 : ℝ) < U := by exact_mod_cast hU
  have hfac : (0 : ℝ) < (N.factorial : ℝ) := by exact_mod_cast Nat.factorial_pos N
  unfold freeEnergy
  rw [partitionSum_eq, Real.log_div (pow_ne_zero _ (mul_pos hUr hz).ne') hfac.ne',
    Real.log_pow, Real.log_mul hUr.ne' hz.ne']

/-- **Leading ideal gas law, scaling form.** Changing the number of sites from `U` to `U'`
changes the free energy by `-N T (log U' - log U)`, exactly. -/
theorem freeEnergy_scaling (T : ℝ) (N U U' : ℕ) (w : S → ℝ) (hU : 0 < U) (hU' : 0 < U')
    (hz : 0 < onePart w) :
    freeEnergy T N U' w - freeEnergy T N U w
      = -((N : ℝ) * T) * (Real.log U' - Real.log U) := by
  rw [freeEnergy_eq T N U' w hU' hz, freeEnergy_eq T N U w hU hz]; ring

/-- Real extension of the free energy in the site count. It agrees with `freeEnergy` at
every positive integer (`freeEnergy_eq`). -/
noncomputable def freeEnergyExt (T : ℝ) (N : ℕ) (z : ℝ) (x : ℝ) : ℝ :=
  -T * ((N : ℝ) * (Real.log x + Real.log z) - Real.log (N.factorial : ℝ))

theorem hasDerivAt_freeEnergyExt (T : ℝ) (N : ℕ) (z x : ℝ) (hx : x ≠ 0) :
    HasDerivAt (freeEnergyExt T N z) (-T * ((N : ℝ) * x⁻¹)) x := by
  unfold freeEnergyExt
  exact ((((Real.hasDerivAt_log hx).add_const (Real.log z)).const_mul (N : ℝ)).sub_const
    (Real.log (N.factorial : ℝ))).const_mul (-T)

/-- **Leading ideal gas law, derivative form.** `P V := -x dF/dx = N T`. -/
theorem pV_eq_NT (T : ℝ) (N : ℕ) (z x : ℝ) (hx : 0 < x) :
    -x * deriv (freeEnergyExt T N z) x = (N : ℝ) * T := by
  rw [(hasDerivAt_freeEnergyExt T N z x hx.ne').deriv]
  field_simp

/-- The anomaly-corrected equation of state `P V = N T (1 + c)`, stated in scaling form on a
free energy indexed by the site count. -/
class AnomalyCorrectedScaling (F : ℕ → ℝ) (N : ℕ) (T c : ℝ) : Prop where
  scaling : ∀ U U' : ℕ, 0 < U → 0 < U' →
    F U' - F U = -((N : ℝ) * T * (1 + c)) * (Real.log U' - Real.log U)

/-- **The free gas carries no anomaly.** With `N T ≠ 0`, the counting free energy satisfies
the corrected scaling law exactly when `c = 0`. -/
theorem freeGas_anomaly_iff (T c : ℝ) (N : ℕ) (w : S → ℝ) (hz : 0 < onePart w)
    (hNT : (N : ℝ) * T ≠ 0) :
    AnomalyCorrectedScaling (fun U => freeEnergy T N U w) N T c ↔ c = 0 := by
  constructor
  · intro h
    have h12 := h.scaling 1 2 one_pos two_pos
    rw [freeEnergy_scaling T N 1 2 w one_pos two_pos hz] at h12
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
    exact ⟨fun U U' hU hU' => by rw [freeEnergy_scaling T N U U' w hU hU' hz]; ring⟩

end QOU.Information.IdealGasSiteCounting
