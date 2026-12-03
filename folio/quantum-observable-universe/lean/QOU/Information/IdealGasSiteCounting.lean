import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.Pi
import Mathlib.RingTheory.DividedPowers.Basic
import Mathlib.Analysis.SpecialFunctions.Log.Deriv

/-!
# The leading quantum ideal gas law, derived by counting sites, in divided powers

`prop:quantum-ideal-gas-law` states `P_q V_q = N T_q`. The sibling theorems in
`quantum-ideal-gas-law.lean` take that equation of state as a hypothesis. This file
derives it, volume-free, from a sum over configurations. Following the owner rulings
(2026-11-29: divided powers first; 2026-12-03: divided powers until the archimedean layer),
the counting and the equation of state are stated over a commutative ring with a divided-power
structure, with no factorial inverted. Logarithms enter only in the archimedean section.

Setup. A finite set `S` of single-fibre knot states with weights `w s`, and `z = ∑ s, w s`.
A configuration of `N` knots on `U` sites assigns to each knot a site and a state; its weight
is the product of the state weights. The only size is the site count `U`.

Ring level (`[CommSemiring A]`, or `[CommRing A]` with `hI : DividedPowers I`):
* `partitionSum_eq` — the sum over all `(Fin U × S)^N` configurations equals `(U z)^N`.
* `dpPartition` — the partition function of indistinguishable knots, the divided power
  `γ_N(U z)` (Gibbs counting); `factorial_mul_dpPartition` — `N! · γ_N(U z)` is the
  configuration sum.
* `dpPartition_eq` — `γ_N(U z) = U^N γ_N(z)`.
* `dpPartition_scaling` — `U^N Z(U') = U'^N Z(U)`: the partition function is homogeneous of
  degree `N` in the site count. This is the ring-level content of `P V = N T`.

Archimedean level (`ℝ`, after the evaluation; `Real.log` needs it, AGENTS.md §7c):
* `freeEnergy_scaling` — with `F = -T log Z`, `F(U') - F(U) = -N T (log U' - log U)` exactly.
* `pV_eq_NT` — `-x F'(x) = N T` for the real extension, `x > 0`.
* `AnomalyCorrectedScaling`, `freeGas_anomaly_iff` — the corrected law `P V = N T (1 + c)`
  holds for this free gas only with `c = 0`, so the correction of `prop:quantum-ideal-gas-law`
  needs a site-count-dependent boundary term, which is not constructed here.

`T` is a free real parameter; nothing fixes `T = ℏ_q` or any numerical value. On `ℝ` the
divided-power structure on `⊤` is unique (`DividedPowers.RatAlgebra.dividedPowers_unique`),
so taking it as a parameter loses nothing.
-/

namespace QOU.Information.IdealGasSiteCounting

open Finset Real

variable {S : Type*} [Fintype S]

section Counting

variable {A : Type*} [CommSemiring A]

/-- Single-fibre partition function `z = ∑ s, w s`. -/
def onePart (w : S → A) : A := ∑ s, w s

/-- Partition sum of `N` labelled knots on `U` sites: every knot gets a site and a state. -/
def partitionSum (N U : ℕ) (w : S → A) : A :=
  ∑ c : Fin N → Fin U × S, ∏ i, w (c i).2

/-- **Counting.** The configuration sum factorises: `Z_lab = (U z)^N`. -/
theorem partitionSum_eq (N U : ℕ) (w : S → A) :
    partitionSum N U w = ((U : A) * onePart w) ^ N := by
  have hsite : ∑ p : Fin U × S, w p.2 = (U : A) * onePart w := by
    rw [Fintype.sum_prod_type]
    simp [onePart, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  rw [← hsite, Finset.sum_pow', Fintype.piFinset_univ]
  rfl

end Counting

section DividedPower

variable {A : Type*} [CommRing A] {I : Ideal A} (hI : DividedPowers I)

/-- Partition function of `N` indistinguishable knots on `U` sites: the divided power
`γ_N(U z)`. -/
def dpPartition (N U : ℕ) (z : A) : A := hI.dpow N ((U : A) * z)

/-- `N! · γ_N(U z)` is the configuration sum over labelled knots. -/
theorem factorial_mul_dpPartition (N U : ℕ) (w : S → A) (hz : onePart w ∈ I) :
    (N.factorial : A) * dpPartition hI N U (onePart w) = partitionSum N U w := by
  rw [partitionSum_eq, dpPartition, hI.factorial_mul_dpow_eq_pow (I.mul_mem_left _ hz)]

theorem dpPartition_eq (N U : ℕ) (z : A) (hz : z ∈ I) :
    dpPartition hI N U z = (U : A) ^ N * hI.dpow N z := by
  rw [dpPartition, hI.dpow_mul hz]

/-- **Ring-level equation of state.** The partition function is homogeneous of degree `N` in
the site count: `U^N Z(U') = U'^N Z(U)`. -/
theorem dpPartition_scaling (N U U' : ℕ) (z : A) (hz : z ∈ I) :
    (U : A) ^ N * dpPartition hI N U' z = (U' : A) ^ N * dpPartition hI N U z := by
  rw [dpPartition_eq hI N U' z hz, dpPartition_eq hI N U z hz]; ring

end DividedPower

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

end Archimedean

end QOU.Information.IdealGasSiteCounting
