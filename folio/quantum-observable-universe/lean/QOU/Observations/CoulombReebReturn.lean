import QOU.Observations.AetherQuadraticExtension
import QOU.Core.ReebStepReadings

/-!
# QOU.Observations.CoulombReebReturn — the Reeb and the Wick return of the Coulomb coupling

The round trip of the Coulomb coupling can return by the bar map `q ↦ q⁻¹` (the backscatter,
which is complex conjugation only on the unit circle, the Wick-rotated side) or by the Reeb
conjugation, which fixes a real `q`.  The two are related by the thermal step of
`def:reeb-thermal-circle`, the imaginary-time continuation of the Reeb flow:

1. `alpha_bar_eq`: if `[9][10] α = q⁻¹` and `[9][10] ᾱ = q`, then `[9][10] (ᾱ − q² α) = 0`;
   so `ᾱ = q² α` wherever `[9][10]` is a non-zero-divisor.
2. `thermalStep_weight_neg_one`: on thermal weight `−1` the thermal step `σ_q = φ_{q⁻²}` multiplies
   by `q²`.  So the bar (Wick) return is the Reeb return followed by one thermal step at
   weight `−1`: `wick_return_eq_thermal`.  The thermal weight is the grading of
   `def:reeb-thermal-circle`, half the sum `(ℓ + r)/2` of the left and right torus weights.  It is
   not the weight on the time loop, which is the right weight `r` alone (`def:reeb-time-loop`).
3. `bar_ne_reeb_at_real_q`: at a real evaluation `q > 1` the bar map moves `α` (`ᾱ ≠ α`), so the
   bar return is not the conjugation of the evaluated coupling; the Reeb return fixes it, and
   the Reeb round trip of `κ = α ħ c` is `α² (ħ c)²` with no `q²` (`reeb_round_trip`).

No measured value; the evaluation is any ring map to an ordered commutative ring.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombReebReturn

open QOU.Observations.AetherQuadraticExtension QOU.Core.ReebStepReadings
open QStep (qIntSym)

variable {k : Type*} [CommRing k] (δ : k)

/-- `ᾱ = q² α` after clearing `[9][10]`. -/
theorem alpha_bar_eq {L : Type*} [CommRing L] [Algebra (Ks δ) L] (α αbar : L)
    (hα : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hαbar : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * αbar = algebraMap (Ks δ) L (q δ)) :
    algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * (αbar - algebraMap (Ks δ) L (q δ) ^ 2 * α) = 0 := by
  have hqq : algebraMap (Ks δ) L (q δ) * algebraMap (Ks δ) L (qinv δ) = 1 := by
    rw [← map_mul, q_mul_qinv, map_one]
  linear_combination hαbar - algebraMap (Ks δ) L (q δ) ^ 2 * hα
    - algebraMap (Ks δ) L (q δ) * hqq

/-- At a real evaluation with `q > 1`, the bar map moves `α`: `ev ᾱ ≠ ev α` when `ev α ≠ 0`. -/
theorem bar_ne_reeb_at_real_q {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (ev : Ks δ →+* K) (hq : 1 < ev (q δ)) (a abar : K) (ha : a ≠ 0)
    (hbar : abar = ev (q δ) ^ 2 * a) : abar ≠ a := by
  intro h
  have h1 : (ev (q δ) ^ 2 - 1) * a = 0 := by linear_combination hbar.symm.trans h
  rcases mul_eq_zero.mp h1 with h2 | h2
  · have : ev (q δ) ^ 2 = 1 := by linear_combination h2
    nlinarith
  · exact ha h2

/-- **The Reeb round trip has no `q²`.**  For `κ = α ħ c` evaluated in a commutative ring, the
round trip by the Reeb conjugation, which fixes the evaluated coupling, is `α² (ħ c)²`, while the
bar round trip is `q² α² (ħ c)²`. -/
theorem reeb_round_trip {K : Type*} [CommRing K] (κ α hbarc qv : K) (hκ : κ = α * hbarc) :
    κ * κ = α ^ 2 * hbarc ^ 2 ∧ κ * ((qv ^ 2 * α) * hbarc) = qv ^ 2 * (α ^ 2 * hbarc ^ 2) := by
  subst hκ; constructor <;> ring

/-! ### The Wick step goes down the `q^k` tower in sub-Planck steps

`def:q-step`: `ħ_q = Δ₋ = 1 − q⁻¹` (the backward step, `t_P = 1/Δ₋`) and `Δ₊ = q − 1 = q Δ₋`.
The thermal (Wick) step is the Reeb step at `q⁻²`; its `k`-th iterate is the Reeb step at
`q^{-2k}`, the inverse of `k` Reeb steps up at `q²` (`thermalStep_iterate`,
`thermalStep_up_cancel`).  Its unit is two backward Planck steps, `q⁻² = (1 − ħ_q)²`
(`thermal_unit_eq`).  Going down the tower from `q^{-j}` to `q^{-(j+1)}` moves by `q^{-j} ħ_q`, which
is below the Planck step `ħ_q` for every `j ≥ 1` when `q > 1` (`down_step_sub_planck`); going up
from `q^j` to `q^{j+1}` moves by `q^{j+1} ħ_q ≥ q ħ_q = Δ₊ > ħ_q` (`up_step_super_planck`). -/

/-- The thermal unit is two backward Planck steps: with `q q⁻¹ = 1` and `ħ_q = 1 − q⁻¹`,
`q⁻² = (1 − ħ_q)²`. -/
theorem thermal_unit_eq {K : Type*} [CommRing K] (qi : K) : qi ^ 2 = (1 - (1 - qi)) ^ 2 := by
  ring

/-- Going down the tower: the step from `q^{-j}` to `q^{-(j+1)}` is `q^{-j} ħ_q`, below the
Planck step `ħ_q = 1 − q⁻¹` for `j ≥ 1` and `q > 1`. -/
theorem down_step_sub_planck {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (qv qi : K) (hqi : qv * qi = 1) (hq : 1 < qv) (j : ℕ) (hj : 1 ≤ j) :
    qi ^ j - qi ^ (j + 1) = qi ^ j * (1 - qi) ∧ qi ^ j * (1 - qi) < 1 - qi := by
  have hq0 : 0 < qv := by linarith
  have hi0 : 0 < qi := by
    by_contra hn
    push_neg at hn
    nlinarith
  have hi : qi < 1 := by
    by_contra hn
    push_neg at hn
    nlinarith
  refine ⟨by ring, ?_⟩
  have hpow : qi ^ j < 1 := pow_lt_one₀ hi0.le hi (by omega)
  have hh : 0 < 1 - qi := by linarith
  nlinarith

/-- Going up the tower: the step from `q^j` to `q^{j+1}` is `q^{j+1} ħ_q`, at least the forward
step `Δ₊ = q ħ_q`, which exceeds `ħ_q` for `q > 1`. -/
theorem up_step_super_planck {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (qv qi : K) (hqi : qv * qi = 1) (hq : 1 < qv) (j : ℕ) :
    qv ^ (j + 1) - qv ^ j = qv ^ (j + 1) * (1 - qi) ∧
      qv * (1 - qi) ≤ qv ^ (j + 1) * (1 - qi) ∧ 1 - qi < qv * (1 - qi) := by
  have hq0 : 0 < qv := by linarith
  have hi : qi < 1 := by
    by_contra hn
    push_neg at hn
    nlinarith
  have hh : 0 < 1 - qi := by linarith
  refine ⟨?_, ?_, ?_⟩
  · linear_combination (qv ^ j) * hqi
  · have : qv ≤ qv ^ (j + 1) := by
      calc qv = qv ^ 1 := (pow_one qv).symm
        _ ≤ qv ^ (j + 1) := pow_le_pow_right₀ hq.le (by omega)
    exact mul_le_mul_of_nonneg_right this hh.le
  · nlinarith

/-! ### Route 2: the `q⁻¹` of `α` is two same-direction crossings on the singlet

Let `T` be the braiding on `A ⊗ A` in the half-power Hecke normalisation,
`T² = (s − s̄) T + 1`, in any `k_s`-algebra `B`.  The singlet vector `v₋ = s − T` (which is
`δ e₋`) is an eigenvector of `T` with eigenvalue `−s̄ = −s⁻¹` (`singlet_eigen`).  Two crossings
in the same direction, `T²`, act on it by `s̄² = q⁻¹` (`singlet_full_twist`), the chiral
numerator of `α`; a crossing followed by its inverse `T⁻¹ = T − (s − s̄)` acts by `1`
(`singlet_round_trip`), the observable round trip. -/

section Singlet

variable {B : Type*} [Ring B] [Algebra (Ks δ) B]

local notation "σ" => algebraMap (Ks δ) B (s δ)
local notation "σbar" => algebraMap (Ks δ) B (sbar δ)

theorem singlet_eigen (T : B) (hT : T * T = (σ - σbar) * T + 1) :
    T * (σ - T) = -σbar * (σ - T) := by
  have hc : σ * σbar = 1 := by rw [← map_mul, s_mul_sbar, map_one]
  have hcomm : T * σ = σ * T := (Algebra.commutes (s δ) T).symm
  have hcomm' : T * σbar = σbar * T := (Algebra.commutes (sbar δ) T).symm
  calc T * (σ - T) = T * σ - T * T := by rw [mul_sub]
    _ = σ * T - ((σ - σbar) * T + 1) := by rw [hcomm, hT]
    _ = σbar * T - σ * σbar := by rw [hc]; noncomm_ring
    _ = -σbar * (σ - T) := by
        have : σbar * σ = σ * σbar := by
          rw [← map_mul, ← map_mul, mul_comm]
        rw [mul_sub, neg_mul, neg_mul, this]; noncomm_ring

theorem singlet_full_twist (T : B) (hT : T * T = (σ - σbar) * T + 1) :
    (T * T) * (σ - T) = algebraMap (Ks δ) B (qinv δ) * (σ - T) := by
  have hcomm' : T * σbar = σbar * T := (Algebra.commutes (sbar δ) T).symm
  have h1 := singlet_eigen δ T hT
  have hq : algebraMap (Ks δ) B (qinv δ) = σbar * σbar := by
    rw [qinv, pow_two, map_mul]
  calc (T * T) * (σ - T) = T * (T * (σ - T)) := mul_assoc _ _ _
    _ = T * (-σbar * (σ - T)) := by rw [h1]
    _ = -σbar * (T * (σ - T)) := by
        simp only [neg_mul, mul_neg, ← mul_assoc, hcomm']
    _ = -σbar * (-σbar * (σ - T)) := by rw [h1]
    _ = algebraMap (Ks δ) B (qinv δ) * (σ - T) := by rw [hq]; noncomm_ring

theorem singlet_round_trip (T : B) (hT : T * T = (σ - σbar) * T + 1) :
    (T - (σ - σbar)) * (T * (σ - T)) = σ - T := by
  have hinv : (T - (σ - σbar)) * T = 1 := by
    rw [sub_mul, hT]; noncomm_ring
  rw [← mul_assoc, hinv, one_mul]

end Singlet

/-! ### The chart coordinate has the weight the Wick return needs

The chart coordinate is `Z = y x⁻¹` with `x = a` and `y = c` (`prop:reeb-u1-chart-swap`).  Their
left and right torus weights `(ℓ, r)` are `(1, 1)` and `(−1, 1)`, so `Z` has `(ℓ, r) = (−2, 0)`:
its thermal weight `(ℓ + r)/2` is `−1` and its charge `r` is `0`.

The weights `x : +½`, `y : −½` of the chart are the halves `ℓ/2`, not thermal weights: the thermal
weight of `x` is `1` and that of `y` is `0`.  Because `r = 0` on `Z`, the two gradings agree there.
`chart_coordinate_thermal` is stated in the left weight `ℓ` (`x` weight `1`, `y` and `x⁻¹` weight
`−1`, `Z` weight `−2`), where the thermal step acts on `Z` as the step at `q⁻¹`.  So `σ_q Z = q² Z`:
the chart coordinate is an exchange element of the kind `wick_return_eq_thermal` needs.  The left
weights are derived in `QOU.Core.QuantumTorusWeights`.  What stays a premise: that the Coulomb
exchange is carried by `Z`. -/

/-! ### Colour bar parities (`RESULTS-colour`, C4 and C5) -/

/-- C4: the colour Markov parameter `z`, `z (q² + 1) = q³`, and its bar image
`z̄ (q⁻² + 1) = q⁻³` have round trip `z z̄ (q + q⁻¹)² = 1`. -/
theorem markov_round_trip {L : Type*} [CommRing L] [Algebra (Ks δ) L] (z zbar : L)
    (hz : z * (algebraMap (Ks δ) L (q δ) ^ 2 + 1) = algebraMap (Ks δ) L (q δ) ^ 3)
    (hzbar : zbar * (algebraMap (Ks δ) L (qinv δ) ^ 2 + 1) = algebraMap (Ks δ) L (qinv δ) ^ 3) :
    z * zbar * (algebraMap (Ks δ) L (q δ) + algebraMap (Ks δ) L (qinv δ)) ^ 2 = 1 := by
  set Q := algebraMap (Ks δ) L (q δ)
  set P := algebraMap (Ks δ) L (qinv δ)
  have hQP : Q * P = 1 := by simp only [Q, P, ← map_mul, q_mul_qinv, map_one]
  have e : (Q + P) ^ 2 = (Q ^ 2 + 1) * (P ^ 2 + 1) := by
    linear_combination (1 - Q * P) * hQP
  rw [e]
  calc z * zbar * ((Q ^ 2 + 1) * (P ^ 2 + 1))
      = (z * (Q ^ 2 + 1)) * (zbar * (P ^ 2 + 1)) := by ring
    _ = Q ^ 3 * P ^ 3 := by rw [hz, hzbar]
    _ = 1 := by rw [← mul_pow, hQP, one_pow]

/-- C5: the half-twist eigenvalues `s` and `−s̄` on `3 ⊗ 3` multiply to `−1`, and their sum
`s − s̄` is bar-odd. -/
theorem half_twist_eigen_parity :
    s δ * (-sbar δ) = -1 ∧ bar δ (s δ - sbar δ) = -(s δ - sbar δ) := by
  refine ⟨by rw [mul_neg, s_mul_sbar], ?_⟩
  rw [map_sub, bar_root, bar_sbar]; ring

/-- Round trip of `α` (`RESULTS-roundtrip`, T1 and T2): `([9][10])² α ᾱ = 1` and
`[9][10] (α + ᾱ) = δ² − 2`, both in the vacuum ring. -/
theorem alpha_norm_trace {L : Type*} [CommRing L] [Algebra (Ks δ) L] (α αbar : L)
    (hα : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hαbar : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * αbar = algebraMap (Ks δ) L (q δ)) :
    algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) ^ 2 * (α * αbar) = 1 ∧
      algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * (α + αbar)
        = algebraMap (Ks δ) L (ι δ (δ ^ 2 - 2)) := by
  set d := algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10)
  constructor
  · calc d ^ 2 * (α * αbar) = (d * α) * (d * αbar) := by ring
      _ = 1 := by rw [hα, hαbar, ← map_mul, mul_comm, q_mul_qinv, map_one]
  · rw [mul_add, hα, hαbar, ← map_add, add_comm, q_add_qinv]

/-! ### The `q⁻¹` of `α` is the `q`-deformed `ħ c`, and ev/coev fix only gauge-invariant ratios

`def:q-step`: `ħ_q = Δ₋ = 1 − q⁻¹` and `c_q = 1/Δ₊` with `Δ₊ = q − 1 = q Δ₋`.  Then
`ħ_q c_q = q⁻¹` (`hbar_q_mul_c_q`): the `q`-deformed `ħ c` is the chiral element `q⁻¹`, and
`[9][10] α = q⁻¹ = ħ_q c_q` (`alpha_eq_vacuum_mul_hbar_c_q`), so
`α = α₀ · ħ_q c_q` with `α₀ = 1/([9][10])` in the vacuum ring.  The chirality of `α` sits entirely
in `ħ_q c_q`, consistent with `coulomb_vacuum_forces`, which forbids `ħ c` in the vacuum ring.

Rescaling `coev` by `λ` forces `ev` to scale by `μ` with `λ μ = 1` (the zigzag identity), so a
diagram with one `ev` and one `coev` is unchanged (`zigzag_gauge`): the loop `δ`, the ratio
`Δ₊ / Δ₋ = q` and `ħ_q c_q` are gauge invariants, while a lone emission is not. -/

theorem hbar_q_mul_c_q {K : Type*} [CommRing K] (qv qi c : K) (hqi : qv * qi = 1)
    (hc : c * (qv - 1) = 1) : (1 - qi) * c = qi := by
  linear_combination (-c) * hqi + qi * hc

theorem alpha_eq_vacuum_mul_hbar_c_q {L : Type*} [CommRing L] [Algebra (Ks δ) L] (α α₀ c : L)
    (hα : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hα₀ : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * α₀ = 1)
    (hc : c * (algebraMap (Ks δ) L (q δ) - 1) = 1) :
    algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) *
      (α - α₀ * ((1 - algebraMap (Ks δ) L (qinv δ)) * c)) = 0 := by
  have hqi : algebraMap (Ks δ) L (q δ) * algebraMap (Ks δ) L (qinv δ) = 1 := by
    rw [← map_mul, q_mul_qinv, map_one]
  have h := hbar_q_mul_c_q _ _ c hqi hc
  rw [mul_sub, hα, ← mul_assoc, hα₀, one_mul, h, sub_self]

theorem zigzag_gauge {K : Type*} [CommRing K] (lam mu e c : K) (h : lam * mu = 1) :
    (mu * e) * (lam * c) = e * c := by
  linear_combination (e * c) * h

/-! ### The Coulomb gap as a charge premise (owner card 2026-12-22)

Under the pressure–Green reading (`QOU.Observations.RydbergPressureGreen`, completing the square),
the Coulomb coefficient is the squared source charge: `κ = e²`.  The Green function fixes the
shape `1/r` and the quadratic dependence on the charge, not the size of `e²`.  The remaining open
fact is the size: `e² = α₀ ħ_q c_q ħc`.  Under `κ = e²`, the Coulomb gap is equivalent to it. -/

/-- **Open (the charge premise).**  The squared charge of the Green-function source is
`α₀ ħ_q c_q ħc`, with `α₀ = ([9]_q[10]_q)⁻¹`, `ħ_q = 1 − q⁻¹` and `c_q = 1/(q − 1)`. -/
def ChargeNormalisation {L : Type*} [CommRing L] [Algebra (Ks δ) L] (e2 α₀ c : L) (hbarc : k) :
    Prop :=
  e2 = α₀ * ((1 - algebraMap (Ks δ) L (qinv δ)) * c) * algebraMap (Ks δ) L (ι δ hbarc)

/-- **The Coulomb gap is the charge premise.**  If the Coulomb coefficient is the squared source
charge, `κ = e²`, and `[9]_q[10]_q` is not a zero divisor, then `CoulombScaleGap` for
`α = q⁻¹/([9][10])` holds exactly when `e² = α₀ ħ_q c_q ħc`. -/
theorem coulombScaleGap_iff_chargeNormalisation {L : Type*} [CommRing L] [Algebra (Ks δ) L]
    (D : CoulombData δ) (e2 α α₀ c : L) (hκ : algebraMap (Ks δ) L D.κ = e2)
    (hα : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * α = algebraMap (Ks δ) L (qinv δ))
    (hα₀ : algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * α₀ = 1)
    (hc : c * (algebraMap (Ks δ) L (q δ) - 1) = 1)
    (hreg : ∀ x : L, algebraMap (Ks δ) L (qIntSym (q δ) (qinv δ) 9 * qIntSym (q δ) (qinv δ) 10) * x = 0 → x = 0) :
    CoulombScaleGap δ D α ↔ ChargeNormalisation δ e2 α₀ c D.hbarc := by
  have hαeq : α = α₀ * ((1 - algebraMap (Ks δ) L (qinv δ)) * c) :=
    sub_eq_zero.mp (hreg _ (alpha_eq_vacuum_mul_hbar_c_q δ α α₀ c hα hα₀ hc))
  unfold CoulombScaleGap ChargeNormalisation
  rw [hκ, hαeq]

end QOU.Observations.CoulombReebReturn
