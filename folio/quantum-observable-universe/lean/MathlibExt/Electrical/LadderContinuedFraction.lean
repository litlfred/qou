import MathlibExt.Electrical.StarMesh

/-!
# Three-term recurrences, continued fractions and ladder networks

A sequence with a three-term recurrence `J (k+2) = A k · J (k+1) − B k · J k` has ratios
`r k = J (k+1) / J k` that obey the continued-fraction step `r (k+1) = A k − B k / r k`
(`ratio_step`). This step is the effective-resistance recursion of a ladder network: one rung
adds a series resistance `s` and a shunt resistance `p` to ground, and the input resistance
changes as `R ↦ s + p R/(p + R)` (`ladder_step`). The rung is a single Kron (star–mesh)
elimination of the rung's internal vertex (`ladder_step_starMesh`, using `starMesh` from
`MathlibExt.Electrical.StarMesh`). In the shifted variable `r = p + R` it is the Möbius map
`r ↦ (s + 2p) − p²/r` (`ladder_mobius`), so `A = s + 2p` and `B = p²`.

The balanced `q`-integers satisfy `[k+2] = [2]·[k+1] − [k]` (`qIntBal_three_term`), the
recurrence of the Jones–Wenzl traces `Δ_k = [k+1]`. Their ladder has `p = 1` and
`s = [2] − 2 = (q − 1)²/q ≥ 0` for `q > 0` (`unknot_series_nonneg`), so it is a passive network,
and `q` is a fixed point of its step (`q_fixed_point`).

Probe: `computations/probes/mtower/f6b_colour_tower_probe.py` (epic qou-mtwr, front F6b). For the
nucleon colour towers the order of the recurrence is not determined here; the ladder reading is
proved for order-two recurrences only.
-/

namespace MathlibExt.Electrical.Ladder

variable {K : Type*} [Field K]

/-- **Continued-fraction step.** A three-term recurrence makes the ratio a continued fraction. -/
theorem ratio_step (J A B : ℕ → K) (k : ℕ)
    (hrec : J (k + 2) = A k * J (k + 1) - B k * J k)
    (h0 : J k ≠ 0) (h1 : J (k + 1) ≠ 0) :
    J (k + 2) / J (k + 1) = A k - B k / (J (k + 1) / J k) := by
  rw [hrec]
  field_simp

/-- **Ladder rung, resistance form.** Series `s`, shunt `p`, load `R`. -/
def ladderStep (s p R : K) : K := s + p * R / (p + R)

/-- **The rung is one star–mesh (Kron) elimination.** The internal vertex `u` of the rung joins
the input `a` (conductance `cs = 1/s`) and ground `b` (conductance `gt = 1/p + 1/R`, the shunt in
parallel with the load). Eliminating `u` leaves the conductance `cs·gt/(cs + gt)` between `a` and
`b`, whose resistance is `ladderStep s p R`. -/
theorem ladder_step_starMesh {V : Type*} (c : V → V → K) (u a b : V) (s p R : K)
    (hs : s ≠ 0) (hp : p ≠ 0) (hR : R ≠ 0) (hpR : p + R ≠ 0)
    (hab : c a b = 0) (hau : c a u = s⁻¹) (hub : c u b = p⁻¹ + R⁻¹)
    (hden : s⁻¹ + (p⁻¹ + R⁻¹) ≠ 0) :
    (starMesh c u (s⁻¹ + (p⁻¹ + R⁻¹))⁻¹ a b)⁻¹ = ladderStep s p R := by
  unfold starMesh ladderStep
  rw [hab, hau, hub, zero_add, mul_inv, mul_inv, inv_inv, inv_inv]
  have hT : p⁻¹ + R⁻¹ ≠ 0 := by
    intro h; apply hpR
    have e : p + R = p * R * (p⁻¹ + R⁻¹) := by
      rw [mul_add, mul_assoc, mul_inv_cancel₀ hR, mul_comm p R, mul_assoc, mul_inv_cancel₀ hp]
      ring
    rw [e, h, mul_zero]
  have hs' : s * s⁻¹ = 1 := mul_inv_cancel₀ hs
  have hT' : (p⁻¹ + R⁻¹) * (p⁻¹ + R⁻¹)⁻¹ = 1 := mul_inv_cancel₀ hT
  have e2 : (p⁻¹ + R⁻¹)⁻¹ = p * R / (p + R) := by
    rw [eq_div_iff hpR]
    calc (p⁻¹ + R⁻¹)⁻¹ * (p + R) = (p⁻¹ + R⁻¹)⁻¹ * (p * R * (p⁻¹ + R⁻¹)) := by
          congr 1
          rw [mul_add, mul_assoc, mul_inv_cancel₀ hR, mul_comm p R, mul_assoc, mul_inv_cancel₀ hp]
          ring
      _ = p * R := by linear_combination p * R * hT'
  linear_combination (p⁻¹ + R⁻¹)⁻¹ * hs' + s * hT' + e2

/-- **Möbius form.** With `r = p + R`, one rung is `r ↦ (s + 2p) − p²/r`. -/
theorem ladder_mobius (s p R : K) (hpR : p + R ≠ 0) :
    p + ladderStep s p R = (s + 2 * p) - p ^ 2 / (p + R) := by
  unfold ladderStep
  field_simp
  ring

/-- Balanced `q`-integer over a field, `[n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹)`. -/
noncomputable def qIntBal (q : K) (n : ℕ) : K := (q ^ n - q⁻¹ ^ n) / (q - q⁻¹)

/-- **The Jones–Wenzl / unknot recurrence** `[k+2] = [2]·[k+1] − [k]`. -/
theorem qIntBal_three_term (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) (k : ℕ) :
    qIntBal q (k + 2) = (q + q⁻¹) * qIntBal q (k + 1) - 1 * qIntBal q k := by
  unfold qIntBal
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ hq
  linear_combination (q⁻¹ ^ k - q ^ k) * (q - q⁻¹)⁻¹ * h

/-- `[2] = q + q⁻¹`. -/
theorem qIntBal_two (q : K) (hq : q ≠ 0) (hq1 : q - q⁻¹ ≠ 0) : qIntBal q 2 = q + q⁻¹ := by
  unfold qIntBal
  rw [div_eq_iff hq1]
  ring

/-- **The unknot ladder is passive:** `p = 1`, `s = [2] − 2 = (q − 1)²/q ≥ 0` for `q > 0`. -/
theorem unknot_series_nonneg {q : ℝ} (hq : 0 < q) : 0 ≤ q + q⁻¹ - 2 := by
  have h : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by
    field_simp
    ring
  rw [h]
  positivity

/-- The unknot ladder parameters reproduce the recurrence coefficients: `A = s + 2p = [2]`, `B = p² = 1`. -/
theorem unknot_ladder_params (q : K) : (q + q⁻¹ - 2) + 2 * 1 = q + q⁻¹ ∧ (1 : K) ^ 2 = 1 := by
  constructor <;> ring

/-- **Fixed point.** `q` solves `x = [2] − 1/x`, the limit of `[k+1]/[k]` for `q > 1`. -/
theorem q_fixed_point (q : K) (hq : q ≠ 0) : q = (q + q⁻¹) - 1 / q := by
  field_simp
  ring

end MathlibExt.Electrical.Ladder
