import Mathlib.Tactic

/-!
# QOU.BraidsAndKnots.BraidMechanics — spring, damping, resonance and friction in the braid letters

Exact identities behind `prop:braid-stiffness-damping` and its mechanical reading
`rem:braid-mechanics-reading` (owner request 2026-12-03: "are we making use of mechanical
notions like spring as restoring force … need q-resonance and q-damping … heat/friction energy").

The yardstick is the damped oscillator `s² + γ s + k` and the spring chain
`x_{n+1} + x_{n-1} - 2 x_n = -k x_n`.  One stiffness family carries every case:

    V(x) := (x - x⁻¹)²        (x = q^c,  V = 4 sinh²(c ln q) at real q > 0).

1. **Stiffness family.**
   * `fusion_stiffness`: the fusion step (tensoring with `V₁`, Chebyshev-`U` at `2x = [2]_q`)
     has `k = 2 - [2]_q = -q (1 - q⁻¹)² = -V(q^{1/2})`.
   * `sigmaSq_stiffness`: the pure-braid letter `σ²` (eigenvalues `q^{±2}`, see
     `BraidDispersion.sq_letter_eigenvalues`) has `k = 2 - (q² + q⁻²) = -(q - q⁻¹)² = -V(q)`.
   * `jm_second_difference`: for a Jucys–Murphy eigenvalue `L = x²`,
     `L + L⁻¹ - 2 = V(x)` — a multiplicative second difference.  Summed over cells this is the
     block eigenvalue `g_λ` of the central element in `QHeatKernelRate.lean`.
2. **Damping in the Hecke relation.** `hecke_char_damped`: `(s - q)(s + q⁻¹) = s² + γ s + k` with
   `γ = -(q - q⁻¹)` and `k = -1`.  `hecke_char_bar`: the bar involution `q ↦ q⁻¹` sends `γ` to
   `+(q - q⁻¹)` (time reversal: pumping ↔ friction).  `critical_damping_sq`: the critical damping
   `γ_c = 2(x - x⁻¹)` of the stiffness `V(x)` satisfies `γ_c² = 4 V(x)`.
3. **Open Temperley–Lieb chain, one flip.** `tlOneFlip` is `Σ e_i` restricted to one flipped spin
   on `N` sites (each bond contributes `q·v_i - v_{i+1}` on its left site and `q⁻¹·v_{i+1} - v_i`
   on its right site).  `tlOneFlip_zero_mode`: `v_j = q^j` is annihilated (the `U_q(sl₂)`
   descendant of the all-up state; it is the evanescent solution of the fusion recurrence).
   `tlOneFlip_plane_wave`: at an interior site a plane wave `ω^j` has eigenvalue
   `[2]_q - (ω + ω⁻¹)`.
4. **Archimedean (`ℝ`, after the wall, §7c).**
   * `gap_pos`: `0 < q (1 - q⁻¹)²` for `0 < q ≠ 1` — the on-site stiffness (mass gap) is positive,
     so the fusion stiffness `-q(1-q⁻¹)²` is negative: an anti-spring.
   * `no_resonance`: for every `c ∈ [-1, 1]`, `q(1 - q⁻¹)² ≤ [2]_q - 2c`; so the driven chain's
     response `1/(2c - [2]_q)` is finite and bounded by `1/(q(1 - q⁻¹)²)`.  Resonance needs
     `[2]_q / 2 ∈ [-1, 1]`, which real `q ≠ 1` never gives.
   * `resolvent_dissipation`: a resolvent (q-heat) step `u ↦ u/(1+x)` with `x ≥ 0` dissipates the
     energy fraction `1 - (1+x)⁻² = x(2+x)/(1+x)²`, which lies in `[0, 1)`.
   * `qHermite_spring_neg` / `qHermite_spring_pos_bar`: the continuous `q`-Hermite spring constants
     `1 - q^n` are negative for every `n ≥ 1` at `q > 1` and positive after `q ↦ q⁻¹`.

Base ring: items 1–3 over a generic `[CommRing R]` (`x⁻¹ = Ring.inverse x`, `x ≠ 0` as `IsUnit x`); item 4 over `ℝ` (order needed).
No measured value enters any statement.

-- Ref: [koekoek-lesky-swarttouw2010] https://doi.org/10.1007/978-3-642-05014-5 (§14.26, continuous q-Hermite)
-/

namespace QOU.BraidsAndKnots.BraidMechanics

section Archimedean

/-! Statements below need the order on `ℝ` and sit after the substrate→archimedean wall (§7c). -/

/-- **The on-site stiffness is positive** (mass gap of the open TL chain), so the fusion
stiffness `-q (1 - q⁻¹)²` is negative: an anti-spring. -/
theorem gap_pos {q : ℝ} (hq : 0 < q) (h1 : q ≠ 1) : 0 < q * (1 - q⁻¹) ^ 2 := by
  have hne : 1 - q⁻¹ ≠ 0 := by
    intro h
    apply h1
    have : q⁻¹ = 1 := by linarith
    simpa using congrArg (·⁻¹) this
  positivity

/-- **No resonance at real `q`.** For every `c ∈ [-1, 1]` the drive denominator
`[2]_q - 2c` is at least the gap `q (1 - q⁻¹)²`. -/
theorem no_resonance {q c : ℝ} (hq : 0 < q) (hc : c ≤ 1) :
    q * (1 - q⁻¹) ^ 2 ≤ (q + q⁻¹) - 2 * c := by
  have h : q * q⁻¹ = 1 := mul_inv_cancel₀ (ne_of_gt hq)
  have e : q * (1 - q⁻¹) ^ 2 = (q + q⁻¹) - 2 := by linear_combination (q⁻¹ - 2) * h
  rw [e]
  linarith

/-- The driven response is bounded by the inverse gap. -/
theorem response_le {q c : ℝ} (hq : 0 < q) (h1 : q ≠ 1) (hc : c ≤ 1) :
    ((q + q⁻¹) - 2 * c)⁻¹ ≤ (q * (1 - q⁻¹) ^ 2)⁻¹ :=
  inv_anti₀ (gap_pos hq h1) (no_resonance hq hc)

/-- **Friction energy of one resolvent step.** `u ↦ u/(1+x)` dissipates the fraction
`1 - (1+x)⁻² = x(2+x)/(1+x)²`, which lies in `[0, 1)`. -/
theorem resolvent_dissipation {x : ℝ} (hx : 0 ≤ x) :
    1 - ((1 + x)⁻¹) ^ 2 = x * (2 + x) / (1 + x) ^ 2 ∧
      0 ≤ 1 - ((1 + x)⁻¹) ^ 2 ∧ 1 - ((1 + x)⁻¹) ^ 2 < 1 := by
  have hp : 0 < 1 + x := by linarith
  have hid : 1 - ((1 + x)⁻¹) ^ 2 = x * (2 + x) / (1 + x) ^ 2 := by
    have e : (1 + x) * (1 + x)⁻¹ = 1 := mul_inv_cancel₀ hp.ne'
    rw [div_eq_mul_inv, ← inv_pow]
    linear_combination (-(1 + (1 + x) * (1 + x)⁻¹)) * e
  refine ⟨hid, ?_, ?_⟩
  · rw [hid]
    positivity
  · have : 0 < ((1 + x)⁻¹) ^ 2 := by positivity
    linarith

/-- **Continuous `q`-Hermite springs are negative at `q > 1`.** -/
theorem qHermite_spring_neg {q : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) : 1 - q ^ n < 0 := by
  have : 1 < q ^ n := one_lt_pow₀ hq (by omega)
  linarith

/-- **… and positive after the bar involution `q ↦ q⁻¹`.** -/
theorem qHermite_spring_pos_bar {q : ℝ} (hq : 1 < q) {n : ℕ} (hn : 1 ≤ n) :
    0 < 1 - q⁻¹ ^ n := by
  have h0 : 0 < q⁻¹ := inv_pos.mpr (by linarith)
  have h1 : q⁻¹ < 1 := inv_lt_one_of_one_lt₀ hq
  have : q⁻¹ ^ n < 1 := pow_lt_one₀ h0.le h1 (by omega)
  linarith

end Archimedean

section Generic

variable {R : Type*} [CommRing R]

/-- The stiffness family `V(x) = (x - Ring.inverse x)²`. -/
noncomputable def stiffness (x : R) : R := (x - Ring.inverse x) ^ 2

/-- **Fusion step.** `2 - [2]_q = -q (1 - Ring.inverse q)²`: the Chebyshev-`U` chain at `2x = q + Ring.inverse q`
is a spring chain with stiffness `k = -q (1 - Ring.inverse q)²`. -/
theorem fusion_stiffness (q : R) (hq : IsUnit q) :
    2 - (q + Ring.inverse q) = -(q * (1 - Ring.inverse q) ^ 2) := by
  have h : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (Ring.inverse q - 2) * h

/-- The same stiffness through a square root `t² = q`: `q (1 - Ring.inverse q)² = V(t)`. -/
theorem fusion_stiffness_sqrt (t : R) (ht : IsUnit t) :
    t ^ 2 * (1 - Ring.inverse (t ^ 2)) ^ 2 = stiffness t := by
  unfold stiffness
  have e := Ring.mul_inverse_cancel _ ht
  rw [← Ring.inverse_pow]
  · linear_combination (Ring.inverse t*(t*Ring.inverse t^2 - 2*t + Ring.inverse t)) * e

/-- **Pure-braid letter.** `2 - (q² + q⁻²) = -(q - Ring.inverse q)² = -V(q)`. -/
theorem sigmaSq_stiffness (q : R) (hq : IsUnit q) :
    2 - (q ^ 2 + Ring.inverse q ^ 2) = -stiffness q := by
  unfold stiffness
  have h : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (-2 : R) * h

/-- **Jucys–Murphy second difference.** For `L = x²`, `L + L⁻¹ - 2 = V(x)`. -/
theorem jm_second_difference (x : R) (hx : IsUnit x) :
    x ^ 2 + Ring.inverse (x ^ 2) - 2 = stiffness x := by
  unfold stiffness
  have h : x * Ring.inverse x = 1 := Ring.mul_inverse_cancel _ hx
  rw [← Ring.inverse_pow]
  linear_combination (2 : R) * h

/-- **Hecke relation as a damped oscillator.** `(s - q)(s + Ring.inverse q) = s² + γ s + k` with damping
`γ = -(q - Ring.inverse q)` and stiffness `k = -1`. -/
theorem hecke_char_damped (q s : R) (hq : IsUnit q) :
    (s - q) * (s + Ring.inverse q) = s ^ 2 + (-(q - Ring.inverse q)) * s + (-1) := by
  have h : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (-1 : R) * h

/-- **Bar involution reverses the damping.** At `q ↦ Ring.inverse q` the damping is `+(q - Ring.inverse q)`. -/
theorem hecke_char_bar (q s : R) (hq : IsUnit q) :
    (s - Ring.inverse q) * (s + Ring.inverse (Ring.inverse q)) = s ^ 2 + (q - Ring.inverse q) * s + (-1) := by
  have hii : Ring.inverse (Ring.inverse q) = q := by
    rw [← hq.unit_spec, Ring.inverse_unit, Ring.inverse_unit, inv_inv]
  rw [hii]
  have h : q * Ring.inverse q = 1 := Ring.mul_inverse_cancel _ hq
  linear_combination (-1 : R) * h

/-- **Critical damping.** `γ_c = 2(x - Ring.inverse x)` satisfies `γ_c² = 4 V(x)`. -/
theorem critical_damping_sq (x : R) : (2 * (x - Ring.inverse x)) ^ 2 = 4 * stiffness x := by
  unfold stiffness
  ring

/-- **Open Temperley–Lieb chain, one flipped spin, `N` sites.**  Bond `(i, i+1)` acts on the
two-dimensional span of "flip at `i`" and "flip at `i+1`" by `[[q, -1], [-1, Ring.inverse q]]`
(eigenvalues `0` and `[2]_q`).  Sites are `0, …, N-1`. -/
noncomputable def tlOneFlip (q : R) (N : ℕ) (v : ℕ → R) (i : ℕ) : R :=
  (if i + 1 < N then q * v i - v (i + 1) else 0) +
    (if 0 < i then Ring.inverse q * v i - v (i - 1) else 0)

/-- **Zero mode.** `v_j = q^j` is annihilated by every bond, hence by the chain. -/
theorem tlOneFlip_zero_mode (q : R) (hq : IsUnit q) (N i : ℕ) :
    tlOneFlip q N (fun j => q ^ j) i = 0 := by
  unfold tlOneFlip
  have h1 : q * q ^ i - q ^ (i + 1) = 0 := by ring
  have h2 : 0 < i → Ring.inverse q * q ^ i - q ^ (i - 1) = 0 := by
    intro hi
    obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
    simp only [Nat.add_sub_cancel, pow_succ]
    have e := Ring.mul_inverse_cancel _ hq
    linear_combination q ^ k * e
  split_ifs with ha hb hb
  · rw [h1, h2 hb]; ring
  · rw [h1]; ring
  · rw [h2 hb]; ring
  · ring

/-- **Interior plane wave.** At a site with both neighbours, `ω^j` has eigenvalue
`[2]_q - (ω + Ring.inverse ω)`. -/
theorem tlOneFlip_plane_wave (q ω : R) (hq : IsUnit q) (hω : IsUnit ω) (N i : ℕ) (h0 : 0 < i) (hN : i + 1 < N) :
    tlOneFlip q N (fun j => ω ^ j) i = ((q + Ring.inverse q) - (ω + Ring.inverse ω)) * ω ^ i := by
  unfold tlOneFlip
  rw [if_pos hN, if_pos h0]
  obtain ⟨k, rfl⟩ : ∃ k, i = k + 1 := ⟨i - 1, by omega⟩
  simp only [Nat.add_sub_cancel, pow_succ]
  have e := Ring.mul_inverse_cancel _ hω
  generalize ω ^ k = w
  linear_combination w * e

/-- **`prop:braid-stiffness-damping`, items 1–4.** Over a field `R` with `q ≠ 0`:
(1) the stiffness family, (2) the Hecke damped oscillator, its bar image and critical damping,
(3) the open Temperley–Lieb chain's zero mode and interior plane waves; and over `ℝ` with
`q > 0`, `q ≠ 1` (4): positive gap, no resonance, bounded response, dissipation of a resolvent
step, and the signs of the `q`-Hermite springs for `q > 1`. -/
theorem braid_stiffness_damping (q : R) (hq : IsUnit q) :
    (2 - (q + Ring.inverse q) = -(q * (1 - Ring.inverse q) ^ 2) ∧ 2 - (q ^ 2 + Ring.inverse q ^ 2) = -stiffness q ∧
      (∀ x : R, IsUnit x → x ^ 2 + Ring.inverse (x ^ 2) - 2 = stiffness x) ∧
      (∀ t : R, IsUnit t → t ^ 2 * (1 - Ring.inverse (t ^ 2)) ^ 2 = stiffness t)) ∧
    (∀ s : R, (s - q) * (s + Ring.inverse q) = s ^ 2 + (-(q - Ring.inverse q)) * s + (-1) ∧
      (s - Ring.inverse q) * (s + Ring.inverse (Ring.inverse q)) = s ^ 2 + (q - Ring.inverse q) * s + (-1)) ∧
    (∀ x : R, (2 * (x - Ring.inverse x)) ^ 2 = 4 * stiffness x) ∧
    (∀ N i : ℕ, tlOneFlip q N (fun j => q ^ j) i = 0) ∧
    (∀ (ω : R), IsUnit ω → ∀ N i : ℕ, 0 < i → i + 1 < N →
      tlOneFlip q N (fun j => ω ^ j) i = ((q + Ring.inverse q) - (ω + Ring.inverse ω)) * ω ^ i) ∧
    (∀ r : ℝ, 0 < r → r ≠ 1 →
      0 < r * (1 - r⁻¹) ^ 2 ∧
      (∀ c : ℝ, c ≤ 1 → r * (1 - r⁻¹) ^ 2 ≤ (r + r⁻¹) - 2 * c ∧
        ((r + r⁻¹) - 2 * c)⁻¹ ≤ (r * (1 - r⁻¹) ^ 2)⁻¹) ∧
      (1 < r → ∀ n : ℕ, 1 ≤ n → 1 - r ^ n < 0 ∧ 0 < 1 - r⁻¹ ^ n)) ∧
    (∀ x : ℝ, 0 ≤ x → 1 - ((1 + x)⁻¹) ^ 2 = x * (2 + x) / (1 + x) ^ 2 ∧
      0 ≤ 1 - ((1 + x)⁻¹) ^ 2 ∧ 1 - ((1 + x)⁻¹) ^ 2 < 1) :=
  ⟨⟨fusion_stiffness q hq, sigmaSq_stiffness q hq, jm_second_difference,
      fusion_stiffness_sqrt⟩,
    fun s => ⟨hecke_char_damped q s hq, hecke_char_bar q s hq⟩,
    critical_damping_sq,
    fun N i => tlOneFlip_zero_mode q hq N i,
    fun ω hω N i h0 hN => tlOneFlip_plane_wave q ω hq hω N i h0 hN,
    fun _ hr h1 => ⟨gap_pos hr h1, fun _ hc => ⟨no_resonance hr hc, response_le hr h1 hc⟩,
      fun h _ hn => ⟨qHermite_spring_neg h hn, qHermite_spring_pos_bar h hn⟩⟩,
    fun _ hx => resolvent_dissipation hx⟩

end Generic

end QOU.BraidsAndKnots.BraidMechanics
