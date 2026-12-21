import Mathlib.LinearAlgebra.Prod
import QOU.Core.ModularSlotWeight
import QOU.Transcendental.MassTheory.FormCMasslessBoseLine.DeltaEqDeltaB3

/-!
# The Form C slot as a KMS trace, and its modular eigenvalue

Owner, 2026-12-13: "write the slot as a KMS trace in Lean, and then check whether it is a
modular eigenvalue".

Under the premise `DiracZeroModeLine` the slot is the line's Bose sum shifted by the Reeb gap
`2 log q`. This file shows the shift is the insertion of a modular weight:

* `kms_shift_eq_modular`: `exp(−N(E + 2 log q)) = λᴺ · exp(−N E)` with `λ = q⁻²`.
* `slot_kms_trace`: the slot is `(2π)⁻¹ Σₙ n⁻¹ (1 − λⁿ) ωₙ(1)` where
  `ωₙ(1) = w² ∫ exp(−n E)` is the Gibbs (KMS) weight of the `n`-fold winding sector. So each
  winding sector contributes its Gibbs trace times `1 − λⁿ`.
* `slot_modular_spectral`: `δ = Σₙ (1 − λⁿ)/n³ = Li₃(1) − Li₃(λ)`, and `λ` is the modular
  eigenvalue of one winding: `K F = λ F K` for `K = diag(q, q⁻¹)`, `F = E₂₁`
  (`quantumK_modular_end`; the
  weight relations are in `QOU.Core.ModularSlotWeight`).

* `fock_trace_modular`, `bose_logZ_modular`: for one Bose mode the `1/n` is the log-partition
  function: `Σₙ n⁻¹ (1 − λⁿ) e^{−nE} = log Z₁(E) − log Z_λ(E)`, with `Z_λ` the Fock trace of
  `Δᴺ e^{−EN}`. Swapping this sum with the plane integral is not done here.

* q-exact version (owner card 2026-12-13, option A, the q-oscillator Fock trace):
  `qOscillator_logTrace` proves `Σₙ xⁿ / (n (1 − pⁿ)) = Σₖ −log(1 − x pᵏ) = log 1/(x; p)_∞`, the
  log Fock trace of a q-oscillator with level ratio `p`; at `p = λ = q⁻²` its coefficients are the
  Li₂^q coefficients `qⁿ / ((q − q⁻¹) n [n]_q)` (`QOU.Core.ModularSlotWeight.modular_pow_eq_qInt`).
  `deltaB3_eq_second_difference` proves `δ = Λ(1) − 2Λ(λ) + Λ(λ²)` (terms `qTrilogTerm`) for the q-trilogarithm
  `Λ(t) = Σₙ tⁿ / (n³ (1 − λⁿ))`: the slot is the second modular difference of the q-oscillator
  line's trilog.

**Answer to the owner's question.** The per-winding weight `q⁻²` is a modular eigenvalue, and the
`n`-winding weight is its `n`-th power. The slot `δ` itself is not an eigenvalue: it is a spectral
sum over the winding eigenvalues `λⁿ`, the difference of `Li₃` at the eigenvalue `1` of the
diagonal units and at `λ`. This identifies the weight, not the premise: why the slot is a
thermal Bose sum at all stays the open part of `DiracZeroModeLine`; given one, the `1/n` is its
log-partition function.

Archimedean step: T2 slot_kms_trace
-/

set_option autoImplicit false

namespace QOU.Transcendental.Realisation.ModularSlotRealisation

open Real MeasureTheory
open QOU.Archimedean.FormCMasslessBoseLine
open QOU.Archimedean.AlphaEmFormCConditionalContent (deltaB3)
open QOU.Core.ModularSlotWeight

section EndForm

variable {R : Type*} [CommRing R]

/-- Gibbs density `D = diag(a, b)` on the fibre `R × R`, as an endomorphism. -/
def gibbsDensity (a b : R) : Module.End R (R × R) :=
  (a • LinearMap.fst R R R).prod (b • LinearMap.snd R R R)

/-- One winding `W`: `e₁ ↦ e₂`, `e₂ ↦ 0`. -/
def windUp : Module.End R (R × R) := (0 : R × R →ₗ[R] R).prod (LinearMap.fst R R R)

/-- The reverse winding `W*`: `e₂ ↦ e₁`, `e₁ ↦ 0`. -/
def windDown : Module.End R (R × R) := (LinearMap.snd R R R).prod (0 : R × R →ₗ[R] R)

/-- The Gibbs functional `ω(x) = tr(D x)`, read off the standard basis. -/
def gibbsTrace (a b : R) (x : Module.End R (R × R)) : R :=
  a * (x (1, 0)).1 + b * (x (0, 1)).2

/-- **Modular eigenvector.** Under the Markov condition, `D W = qi² (W D)`. -/
theorem markov_modular_eigen_end {q qi a b : R} (hq : q * qi = 1)
    (hs : a * q = b * q + a * (q - qi)) :
    gibbsDensity a b * windUp = qi ^ 2 • (windUp * gibbsDensity a b) := by
  have hb := markov_forces_modular_eigen hq hs
  ext <;> simp [gibbsDensity, windUp, hb]

/-- **KMS condition for the winding pair:** `ω(W W*) = qi² · ω(W* W)`. -/
theorem markov_kms_winding {q qi a b : R} (hq : q * qi = 1)
    (hs : a * q = b * q + a * (q - qi)) :
    gibbsTrace a b (windUp * windDown) = qi ^ 2 * gibbsTrace a b (windDown * windUp) := by
  have hb := markov_forces_modular_eigen hq hs
  simp [gibbsTrace, windUp, windDown, hb]

/-- **Option B:** `K F = qi² F K` for `K = diag(q, qi)`, `F = W`. -/
theorem quantumK_modular_end {q qi : R} (hq : q * qi = 1) :
    gibbsDensity q qi * windUp = qi ^ 2 • (windUp * gibbsDensity q qi) := by
  have hb := quantumK_modular hq
  ext <;> simp [gibbsDensity, windUp]
  linear_combination hb

end EndForm

/-- The modular eigenvalue of one winding, `λ = q⁻²`. -/
noncomputable def modularEigen (q : ℝ) : ℝ := (q ^ 2)⁻¹

/-- **The Reeb-gap shift is the modular weight.** -/
theorem kms_shift_eq_modular {q : ℝ} (hq : 0 < q) (N : ℕ) (E : ℝ) :
    exp (-((N : ℝ) * (E + 2 * Real.log q))) = modularEigen q ^ N * exp (-((N : ℝ) * E)) := by
  have h2 : exp (-(2 * Real.log q)) = modularEigen q := by
    rw [Real.exp_neg, show 2 * Real.log q = Real.log (q ^ 2) by
      rw [Real.log_pow]; push_cast; ring, Real.exp_log (by positivity), modularEigen]
  rw [← h2, ← Real.exp_nat_mul, ← Real.exp_add]
  congr 1; ring

/-- **The slot as a KMS trace over winding sectors.** -/
theorem slot_kms_trace {q delta w : ℝ} {energy : ℝ × ℝ → ℝ}
    [h : DiracZeroModeLine q delta w energy] :
    delta = (2 * π)⁻¹ * ∑' n : ℕ, (1 / ((n + 1 : ℕ) : ℝ)) *
      ((1 - modularEigen q ^ (n + 1)) *
        (w ^ 2 * ∫ p : ℝ × ℝ, exp (-(((n + 1 : ℕ) : ℝ) * energy p)))) := by
  rw [h.slot_eq]
  congr 2
  funext n
  congr 1
  have hpt : (fun p : ℝ × ℝ => exp (-(((n + 1 : ℕ) : ℝ) * energy p)) -
      exp (-(((n + 1 : ℕ) : ℝ) * (energy p + 2 * Real.log q)))) =
      fun p => (1 - modularEigen q ^ (n + 1)) * exp (-(((n + 1 : ℕ) : ℝ) * energy p)) := by
    funext p
    rw [kms_shift_eq_modular h.q_pos]
    ring
  rw [hpt, integral_const_mul]
  ring

/-- **The slot is a spectral sum over the modular eigenvalue of one winding.** -/
theorem slot_modular_spectral {q delta w : ℝ} {energy : ℝ × ℝ → ℝ}
    [h : DiracZeroModeLine q delta w energy] :
    delta = ∑' n : ℕ, (1 - modularEigen q ^ (n + 1)) / ((n + 1 : ℕ) : ℝ) ^ 3 ∧
      gibbsDensity q q⁻¹ * windUp = modularEigen q • (windUp * gibbsDensity q q⁻¹) := by
  have hq := h.q_pos
  refine ⟨delta_eq_deltaB3 (q := q) (w := w) (energy := energy), ?_⟩
  have hK := quantumK_modular_end (R := ℝ) (q := q) (qi := q⁻¹) (mul_inv_cancel₀ hq.ne')
  rwa [inv_pow] at hK

/-- **The Fock trace with the modular weight inserted.** For one Bose mode of energy `E > 0`,
`Σₖ (λ e^{−E})ᵏ = (1 − λ e^{−E})⁻¹`: the trace of `Δᴺ e^{−E N}` over the occupation number `N`,
with `λ = 1` the plain partition function. -/
theorem fock_trace_modular {E l : ℝ} (hE : 0 < E) (hl0 : 0 ≤ l) (hl1 : l ≤ 1) :
    HasSum (fun k : ℕ => (l * exp (-E)) ^ k) (1 - l * exp (-E))⁻¹ := by
  have hx : exp (-E) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hy : l * exp (-E) < 1 :=
    lt_of_le_of_lt (mul_le_of_le_one_left (exp_pos _).le hl1) hx
  exact hasSum_geometric_of_lt_one (mul_nonneg hl0 (exp_pos _).le) hy

/-- **The `1/n` is the Bose log-partition function.** For `E > 0` and `0 ≤ λ ≤ 1`,
`Σₙ n⁻¹ (e^{−nE} − λⁿ e^{−nE}) = log(1 − λ e^{−E}) − log(1 − e^{−E}) = log Z₁(E) − log Z_λ(E)`,
where `Z_λ(E) = (1 − λ e^{−E})⁻¹` is the Fock trace of `fock_trace_modular`. So each mode's slot
integrand is the difference of the log-traces without and with the modular weight. -/
theorem bose_logZ_modular {E l : ℝ} (hE : 0 < E) (hl0 : 0 ≤ l) (hl1 : l ≤ 1) :
    HasSum (fun n : ℕ => (1 / ((n + 1 : ℕ) : ℝ)) *
        (exp (-(((n + 1 : ℕ) : ℝ) * E)) - l ^ (n + 1) * exp (-(((n + 1 : ℕ) : ℝ) * E))))
      (Real.log (1 - l * exp (-E)) - Real.log (1 - exp (-E))) := by
  have hx0 : 0 < exp (-E) := exp_pos _
  have hx : exp (-E) < 1 := Real.exp_lt_one_iff.mpr (by linarith)
  have hy : l * exp (-E) < 1 := lt_of_le_of_lt (mul_le_of_le_one_left hx0.le hl1) hx
  have hxa : |exp (-E)| < 1 := by rw [abs_of_pos hx0]; exact hx
  have hya : |l * exp (-E)| < 1 := by
    rw [abs_of_nonneg (mul_nonneg hl0 hx0.le)]; exact hy
  have h := (Real.hasSum_pow_div_log_of_abs_lt_one hxa).sub
    (Real.hasSum_pow_div_log_of_abs_lt_one hya)
  convert h using 1
  · funext n
    have he : exp (-(((n + 1 : ℕ) : ℝ) * E)) = exp (-E) ^ (n + 1) := by
      rw [← Real.exp_nat_mul]; congr 1; ring
    rw [he, mul_pow]
    push_cast
    field_simp
  · ring

/-- The double series `(x pᵏ)ⁿ⁺¹/(n+1)` behind the q-oscillator Fock trace. -/
noncomputable def qOscTerm (x p : ℝ) (kn : ℕ × ℕ) : ℝ :=
  (x * p ^ kn.1) ^ (kn.2 + 1) / ((kn.2 : ℝ) + 1)

theorem qOscTerm_le {x p : ℝ} (hx0 : 0 ≤ x) (hp0 : 0 ≤ p) (hp1 : p < 1) (k n : ℕ) :
    qOscTerm x p (k, n) ≤ p ^ k * x ^ (n + 1) := by
  unfold qOscTerm
  have hpk1 : p ^ k ≤ 1 := pow_le_one₀ hp0 hp1.le
  have hpkn : (p ^ k) ^ n ≤ 1 := pow_le_one₀ (pow_nonneg hp0 k) hpk1
  have hpk' : (p ^ k) ^ (n + 1) ≤ p ^ k := by
    rw [pow_succ]
    exact mul_le_of_le_one_left (pow_nonneg hp0 k) hpkn
  have h1 : (1 : ℝ) ≤ (n : ℝ) + 1 := by
    have := (Nat.cast_nonneg n : (0 : ℝ) ≤ n); linarith
  have hx' : 0 ≤ x ^ (n + 1) := pow_nonneg hx0 _
  rw [div_le_iff₀ (by linarith), mul_pow]
  calc x ^ (n + 1) * (p ^ k) ^ (n + 1) ≤ x ^ (n + 1) * p ^ k :=
        mul_le_mul_of_nonneg_left hpk' hx'
    _ = p ^ k * x ^ (n + 1) * 1 := by ring
    _ ≤ p ^ k * x ^ (n + 1) * ((n : ℝ) + 1) :=
        mul_le_mul_of_nonneg_left h1 (mul_nonneg (pow_nonneg hp0 k) hx')

theorem qOscTerm_summable {x p : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (hp0 : 0 ≤ p) (hp1 : p < 1) :
    Summable (qOscTerm x p) := by
  have hgp : Summable fun k : ℕ => p ^ k := summable_geometric_of_lt_one hp0 hp1
  have hgx : Summable fun n : ℕ => x ^ (n + 1) := by
    have h := (summable_geometric_of_lt_one hx0 hx1).mul_left x
    refine h.congr (fun n => ?_)
    ring
  have hg : Summable fun kn : ℕ × ℕ => p ^ kn.1 * x ^ (kn.2 + 1) :=
    Summable.mul_of_nonneg (f := fun k : ℕ => p ^ k) (g := fun n : ℕ => x ^ (n + 1)) hgp hgx
      (fun k => pow_nonneg hp0 k) (fun n => pow_nonneg hx0 _)
  refine hg.of_nonneg_of_le (fun kn => ?_) (fun kn => qOscTerm_le hx0 hp0 hp1 kn.1 kn.2)
  unfold qOscTerm
  have : (0 : ℝ) ≤ (kn.2 : ℝ) + 1 := by positivity
  exact div_nonneg (pow_nonneg (mul_nonneg hx0 (pow_nonneg hp0 _)) _) this

/-- Fibre over `k`: one factor's log. -/
theorem qOscTerm_fibre_k {x p : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (hp0 : 0 ≤ p) (hp1 : p < 1)
    (k : ℕ) : HasSum (fun n : ℕ => qOscTerm x p (k, n)) (-Real.log (1 - x * p ^ k)) := by
  have hxp : 0 ≤ x * p ^ k := mul_nonneg hx0 (pow_nonneg hp0 k)
  have hxp1 : x * p ^ k < 1 :=
    lt_of_le_of_lt (mul_le_of_le_one_right hx0 (pow_le_one₀ hp0 hp1.le)) hx1
  have h := Real.hasSum_pow_div_log_of_abs_lt_one (x := x * p ^ k)
    (by rw [abs_of_nonneg hxp]; exact hxp1)
  show HasSum (fun n : ℕ => (x * p ^ k) ^ (n + 1) / ((n : ℝ) + 1)) _
  exact h

/-- Fibre over `n`: the geometric sum in `k`. -/
theorem qOscTerm_fibre_n {x p : ℝ} (hp0 : 0 ≤ p) (hp1 : p < 1) (n : ℕ) :
    HasSum (fun k : ℕ => qOscTerm x p (k, n))
      (x ^ (n + 1) / (((n + 1 : ℕ) : ℝ) * (1 - p ^ (n + 1)))) := by
  have hpn0 : 0 ≤ p ^ (n + 1) := pow_nonneg hp0 _
  have hpn1 : p ^ (n + 1) < 1 := pow_lt_one₀ hp0 hp1 (Nat.succ_ne_zero n)
  have hgeo := (hasSum_geometric_of_lt_one hpn0 hpn1).mul_left (x ^ (n + 1) / ((n : ℝ) + 1))
  have hne : (1 : ℝ) - p ^ (n + 1) ≠ 0 := by linarith
  have hn1 : (n : ℝ) + 1 ≠ 0 := by positivity
  convert hgeo using 1
  · funext k
    unfold qOscTerm
    rw [mul_pow, ← pow_mul, ← pow_mul, mul_comm k (n + 1)]
    ring
  · push_cast
    field_simp

/-- **The q-oscillator Fock trace is the q-dilogarithm.** For `0 ≤ x < 1` and `0 ≤ p < 1`,
`Σₙ xⁿ / (n (1 - pⁿ)) = Σₖ −log(1 − x pᵏ) = log (1/(x; p)_∞)`. With `p = λ = q⁻²` the modular
eigenvalue, the coefficients are the corpus Li₂^q coefficients (`modular_pow_eq_qInt`). -/
theorem qOscillator_logTrace {x p : ℝ} (hx0 : 0 ≤ x) (hx1 : x < 1) (hp0 : 0 ≤ p) (hp1 : p < 1) :
    HasSum (fun n : ℕ => x ^ (n + 1) / (((n + 1 : ℕ) : ℝ) * (1 - p ^ (n + 1))))
      (∑' k : ℕ, -Real.log (1 - x * p ^ k)) := by
  have hfs := qOscTerm_summable hx0 hx1 hp0 hp1
  have hsum_k := hfs.hasSum.prod_fiberwise (qOscTerm_fibre_k hx0 hx1 hp0 hp1)
  have hfs' : Summable (qOscTerm x p ∘ Prod.swap) := hfs.comp_injective Prod.swap_injective
  have hsum_n := hfs'.hasSum.prod_fiberwise (fun n => qOscTerm_fibre_n (x := x) hp0 hp1 n)
  have heq : ∑' kn : ℕ × ℕ, (qOscTerm x p ∘ Prod.swap) kn = ∑' kn, qOscTerm x p kn :=
    (Equiv.prodComm ℕ ℕ).tsum_eq (qOscTerm x p)
  rw [heq] at hsum_n
  rw [hsum_k.tsum_eq]
  exact hsum_n

/-- The `n`-th term of the q-trilogarithm of the q-oscillator line,
`Λ_λ(t) = Σₙ tⁿ / (n³ (1 − λⁿ))` (the sum is taken in the statements, as a convergent series). With `λ = q⁻²`
its coefficients are `qⁿ / ((q − q⁻¹) n² [n]_q)`, the Li₂^q coefficients divided by `n²`
(`modular_pow_eq_qInt`); the `1/n²` is the plane integral `∫ e^{−n w|p|} w² d²p/(2π)`. -/
noncomputable def qTrilogTerm (l t : ℝ) (n : ℕ) : ℝ :=
  t ^ (n + 1) / (((n + 1 : ℕ) : ℝ) ^ 3 * (1 - l ^ (n + 1)))

theorem qTrilog_summable {l t : ℝ} (hl0 : 0 ≤ l) (hl1 : l < 1) (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    Summable (qTrilogTerm l t) := by
  unfold qTrilogTerm
  have hs : Summable fun n : ℕ => (1 - l)⁻¹ * (1 / ((n + 1 : ℕ) : ℝ) ^ 3) :=
    ((summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num))).mul_left _
  refine hs.of_nonneg_of_le (fun n => ?_) (fun n => ?_)
  · have : 0 < 1 - l ^ (n + 1) := by
      have h : l ^ (n + 1) < 1 := pow_lt_one₀ hl0 hl1 (Nat.succ_ne_zero n); linarith
    positivity
  · have hln : l ^ (n + 1) ≤ l := pow_le_of_le_one hl0 hl1.le (Nat.succ_ne_zero n)
    have hd : 0 < 1 - l := by linarith
    have hd' : 1 - l ≤ 1 - l ^ (n + 1) := by linarith
    have hN : (0 : ℝ) < ((n + 1 : ℕ) : ℝ) ^ 3 := by positivity
    have htn : t ^ (n + 1) ≤ 1 := pow_le_one₀ ht0 ht1
    rw [div_le_iff₀ (mul_pos hN (by linarith))]
    have hk : (1 - l)⁻¹ * (1 / ((n + 1 : ℕ) : ℝ) ^ 3) * (((n + 1 : ℕ) : ℝ) ^ 3 * (1 - l ^ (n + 1)))
        = (1 - l ^ (n + 1)) / (1 - l) := by field_simp
    rw [hk, le_div_iff₀ hd]
    nlinarith [pow_nonneg ht0 (n + 1)]

/-- **The slot is the second modular difference of the q-trilogarithm.** For `q > 1`,
`λ = q⁻²`: `δ = Λ_λ(1) − 2 Λ_λ(λ) + Λ_λ(λ²)`. Termwise this is
`(1 − 2λⁿ + λ²ⁿ)/(1 − λⁿ) = 1 − λⁿ`. -/
theorem deltaB3_eq_second_difference {q : ℝ} (hq : 1 < q) :
    deltaB3 q = ∑' n, qTrilogTerm (modularEigen q) 1 n
      - 2 * ∑' n, qTrilogTerm (modularEigen q) (modularEigen q) n
      + ∑' n, qTrilogTerm (modularEigen q) (modularEigen q ^ 2) n := by
  set l := modularEigen q with hl
  have hl0 : 0 ≤ l := by rw [hl, modularEigen]; positivity
  have hl1 : l < 1 := by
    rw [hl, modularEigen]; apply inv_lt_one_of_one_lt₀; nlinarith
  have s1 := qTrilog_summable hl0 hl1 zero_le_one le_rfl
  have s2 := qTrilog_summable hl0 hl1 hl0 hl1.le
  have s3 := qTrilog_summable hl0 hl1 (pow_nonneg hl0 2) (pow_le_one₀ hl0 hl1.le)
  unfold deltaB3
  rw [← tsum_mul_left, ← s1.tsum_sub (s2.mul_left 2), ← (s1.sub (s2.mul_left 2)).tsum_add s3]
  congr 1
  funext n
  unfold qTrilogTerm
  have hne : 1 - l ^ (n + 1) ≠ 0 := by
    have h : l ^ (n + 1) < 1 := pow_lt_one₀ hl0 hl1 (Nat.succ_ne_zero n); linarith
  have hN : ((n + 1 : ℕ) : ℝ) ≠ 0 := by positivity
  have hsq : (l ^ 2) ^ (n + 1) = (l ^ (n + 1)) ^ 2 := by rw [← pow_mul, ← pow_mul, mul_comm]
  rw [show (q ^ 2)⁻¹ = l from rfl, one_pow, hsq]
  generalize l ^ (n + 1) = a at hne ⊢
  generalize ((n + 1 : ℕ) : ℝ) = N at hN ⊢
  have hN3 : N ^ 3 ≠ 0 := pow_ne_zero 3 hN
  field_simp
  ring

end QOU.Transcendental.Realisation.ModularSlotRealisation
