import Mathlib.Tactic.LinearCombination
import Mathlib.NumberTheory.Zsqrtd.GaussianInt
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Do regularity conditions fix the q-NS viscosity? (bean `qou-gd5s`)

Ref: [bredberg2011] Bredberg–Keeler–Lysov–Strominger, arXiv:1101.2451, §4 (pp. 5–7):
in their setting, smoothness of the dual geometry at the cutoff forces the
viscosity `η = r_c`. [bhattacharyya2008] arXiv:0712.2456 §4.5: horizon regularity
fixes `η/s = 1/4π`. [habiro2004cyclotomic] Habiro, *Cyclotomic completions of polynomial
rings*: an element of the Habiro ring evaluates at a primitive `n`-th root of
unity `ζ` into `ℤ[ζ]`.

The QOU question (owner, 2026-11-25: *"can we generalize and make use?"*): does a
regularity or convergence condition on the q-step force
`ν_q = ½(1 − q⁻¹)`? Three candidate conditions are tested. They were **not**
chosen because they give `ℏ_q/2` (anti-fit), and none of them does.

1. **Positivity of dissipation.** `DEC.Complex2.energy_nonincreasing`
   (`DECNavierStokes.lean`) holds for every `ν ≥ 0`. This condition is a
   half-line, so it leaves `ν` free. No new lemma is needed.
2. **Stability of the explicit q-step on the full ladder.** A mode with
   eigenvalue `λ ≥ 0` under the explicit step `v ↦ (1 − δνλ) v` is non-expansive
   iff `δνλ ≤ 2` (`explicit_mode_stable_iff`). On the q-ladder the eigenvalues
   `[k]_q²` are unbounded, so stability of **every** rung with a fixed step
   `δ > 0` forces `ν = 0` (`nu_eq_zero_of_stable_on_unbounded_ladder`). That
   condition selects a value, but the value is `0` (Euler), not `ℏ_q/2`. An
   implicit step is unconditionally stable and leaves `ν` free.
3. **Habiro integrality.** At the primitive 4th root of unity `q = i`,
   `ν_q = (1 + i)/2`, and `2z ≠ 1 + i` for every Gaussian integer `z`
   (`two_mul_ne_one_add_I`). So, *given* Habiro's evaluation property (cited,
   not proved here), `ν_q` is **not** in the Habiro ring, whereas `ℏ_q = 1 − q⁻¹`
   is (it is a Laurent polynomial over `ℤ` in the unit `q`). A Habiro-integrality
   condition would therefore exclude the factor `½`.

Net: of the three conditions, none forces `ν_q = ℏ_q/2`. One leaves `ν` free,
one forces `ν = 0`, and one excludes the corpus value. Scope (a) for each: these
three conditions alone do not fix `ν_q`. That is not a claim that no condition does.
-/

namespace QOU.FluidDynamics.ViscosityRoutes

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Explicit q-step on one mode: `|1 − δνλ| ≤ 1 ↔ δνλ ≤ 2` when `δνλ ≥ 0`. -/
theorem explicit_mode_stable_iff (δ ν lam : K) (h : 0 ≤ δ * ν * lam) :
    |1 - δ * ν * lam| ≤ 1 ↔ δ * ν * lam ≤ 2 := by
  rw [abs_le]
  constructor
  · rintro ⟨h1, -⟩; linarith
  · intro h2; constructor <;> linarith

/-- Stability of the explicit step on every rung of an **unbounded** ladder of
nonnegative eigenvalues, with a fixed step `δ > 0` and `ν ≥ 0`, forces `ν = 0`. -/
theorem nu_eq_zero_of_stable_on_unbounded_ladder [Archimedean K]
    (δ ν : K) (hδ : 0 < δ) (hν : 0 ≤ ν) (lam : ℕ → K) (hlam : ∀ k, 0 ≤ lam k)
    (hunb : ∀ M : K, ∃ k, M < lam k)
    (hstab : ∀ k, |1 - δ * ν * lam k| ≤ 1) : ν = 0 := by
  by_contra hne
  have hνpos : 0 < ν := lt_of_le_of_ne hν (Ne.symm hne)
  have hdn : 0 < δ * ν := mul_pos hδ hνpos
  obtain ⟨n, hn⟩ := Archimedean.arch (2 : K) hdn
  obtain ⟨k, hk⟩ := hunb (n : K)
  have hle := (explicit_mode_stable_iff δ ν (lam k)
    (mul_nonneg hdn.le (hlam k))).1 (hstab k)
  have hnsmul : n • (δ * ν) = δ * ν * (n : K) := by rw [nsmul_eq_mul, mul_comm]
  rw [hnsmul] at hn
  have hgt : δ * ν * (n : K) < δ * ν * lam k := mul_lt_mul_of_pos_left hk hdn
  linarith

end Ordered

/-- At `q = i`, `ν_q = (1 − i⁻¹)/2 = (1 + i)/2`, and `1 + i` is not twice a
Gaussian integer. With Habiro's evaluation property this excludes `ν_q` from
the Habiro ring. -/
theorem two_mul_ne_one_add_I (z : GaussianInt) : 2 * z ≠ ⟨1, 1⟩ := by
  intro h
  have hre := congrArg Zsqrtd.re h
  simp at hre
  omega

/-- **Backward differences.** `∑_{k<n} (1 - h)^k = n - (n choose 2) h + h² r` for some `r`. -/
theorem backward_difference_sum {K : Type*} [CommRing K] (h : K) (n : ℕ) :
    ∃ r, ∑ k ∈ Finset.range n, (1 - h) ^ k = n - (n.choose 2 : K) * h + h ^ 2 * r := by
  have hp : ∀ k : ℕ, ∃ s, (1 - h) ^ k = 1 - k * h + h ^ 2 * s := by
    intro k
    induction k with
    | zero => exact ⟨0, by simp⟩
    | succ k ih =>
      obtain ⟨s, hs⟩ := ih
      refine ⟨k + s * (1 - h), ?_⟩
      rw [pow_succ, hs]; push_cast; ring
  induction n with
  | zero => exact ⟨0, by simp⟩
  | succ n ih =>
    obtain ⟨r, hr⟩ := ih
    obtain ⟨s, hs⟩ := hp n
    refine ⟨r + s, ?_⟩
    rw [Finset.sum_range_succ, hr, hs, Nat.choose_succ_succ' n 1, Nat.choose_one_right]
    push_cast; ring

/-- **Nelson's constant.** With `2κ = ħ_q`, `ħ = c ħ_q`, `2κm = ħ²` and `2mD = ħ`, where `2`, `m` and
`ħ_q` are not zero divisors, `2cD = 1`. So `2D = ħ_q` exactly when `c ħ_q = 1`, and `2D = 1` when
`c = 1`. -/
theorem nelson_constant {K : Type*} [CommRing K] (hq c κ hb m D : K) (h1 : 2 * κ = hq)
    (h2 : hb = c * hq) (h3 : 2 * κ * m = hb ^ 2) (h4 : 2 * m * D = hb)
    (n2 : (2 : K) ∈ nonZeroDivisors K) (nm : m ∈ nonZeroDivisors K)
    (nq : hq ∈ nonZeroDivisors K) :
    2 * c * D = 1 ∧ (2 * D = hq ↔ c * hq = 1) ∧ (D = κ ↔ c * hq = 1) ∧ (c = 1 → 2 * D = 1) := by
  have hm : m = c ^ 2 * hq := by
    refine (mul_cancel_left_mem_nonZeroDivisors nq).mp ?_
    rw [h1, h2] at h3
    linear_combination h3
  have hc : c ∈ nonZeroDivisors K := by
    have : m = c * (c * hq) := by rw [hm]; ring
    rw [this] at nm
    exact (mul_mem_nonZeroDivisors.mp nm).1
  have key : 2 * c * D = 1 := by
    refine (mul_cancel_left_mem_nonZeroDivisors (mul_mem hc nq)).mp ?_
    rw [hm, h2] at h4
    linear_combination h4
  have hiff : 2 * D = hq ↔ c * hq = 1 := by
    constructor
    · intro h; rw [← h]; linear_combination key
    · intro h
      refine (mul_cancel_left_mem_nonZeroDivisors hc).mp ?_
      rw [h]; linear_combination key
  refine ⟨key, hiff, ?_, fun h => by rw [h] at key; linear_combination key⟩
  rw [← hiff, ← h1, mul_cancel_left_mem_nonZeroDivisors n2]

/-- **No regularity condition forces the viscosity `ħ_q/2`.**
1. An explicit step on one mode is stable exactly when `δνλ ≤ 2`; over an Archimedean ring,
   stability on an unbounded ladder forces `ν = 0`.
2. At `q = i`, `1 - q⁻¹` is not twice a Gaussian integer.
3. The backward difference quotient has `-(n choose 2) h` as its first-order term.
4. Nelson's constant satisfies `2cD = 1`.
5. For `q > 1` the values `ħ_q/(1 + q²)` and `ħ_q/2` differ, by the stated amount. -/
theorem viscosity_half_not_forced :
    (∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K],
      (∀ δ ν lam : K, 0 ≤ δ * ν * lam → (|1 - δ * ν * lam| ≤ 1 ↔ δ * ν * lam ≤ 2)) ∧
      (Archimedean K → ∀ (δ ν : K) (lam : ℕ → K), 0 < δ → 0 ≤ ν → (∀ k, 0 ≤ lam k) →
        (∀ M : K, ∃ k, M < lam k) → (∀ k, |1 - δ * ν * lam k| ≤ 1) → ν = 0)) ∧
    (∀ z j : GaussianInt, ⟨0, 1⟩ * j = 1 → 2 * z ≠ 1 - j) ∧
    (∀ {K : Type*} [CommRing K] (h : K) (n : ℕ),
      ∃ r, ∑ k ∈ Finset.range n, (1 - h) ^ k = n - (n.choose 2 : K) * h + h ^ 2 * r) ∧
    (∀ {K : Type*} [CommRing K] (hq c κ hb m D : K), 2 * κ = hq → hb = c * hq →
      2 * κ * m = hb ^ 2 → 2 * m * D = hb → (2 : K) ∈ nonZeroDivisors K →
      m ∈ nonZeroDivisors K → hq ∈ nonZeroDivisors K →
      2 * c * D = 1 ∧ (2 * D = hq ↔ c * hq = 1) ∧ (D = κ ↔ c * hq = 1) ∧
        (c = 1 → 2 * D = 1)) ∧
    ∀ {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] (q u v w : K), 1 < q →
      q * u = 1 → (1 + q ^ 2) * v = 1 → 2 * w = 1 →
      (1 - u) * v - (1 - u) * w = -((q - 1) ^ 2 * (q + 1) * (w * u * v)) ∧
      (1 - u) * v - (1 - u) * w ≠ 0 := by
  refine ⟨⟨explicit_mode_stable_iff, fun _ δ ν lam hδ hν hl hu hs =>
    nu_eq_zero_of_stable_on_unbounded_ladder δ ν hδ hν lam hl hu hs⟩, fun z j hj h => ?_,
    backward_difference_sum, nelson_constant, fun q u v w h1 hu hv hw => ?_⟩
  · refine two_mul_ne_one_add_I z (h.trans ?_)
    have hj' : j = ⟨0, -1⟩ := by
      calc j = (⟨0, -1⟩ * ⟨0, 1⟩) * j := by
            rw [show (⟨0, -1⟩ : GaussianInt) * ⟨0, 1⟩ = 1 by decide, one_mul]
        _ = ⟨0, -1⟩ := by rw [mul_assoc, hj, mul_one]
    rw [hj']; decide
  · have e : (1 - u) * v - (1 - u) * w = -((q - 1) ^ 2 * (q + 1) * (w * u * v)) := by
      linear_combination (v * w * (q ^ 2 - 1)) * hu + (1 - u) * w * hv - (1 - u) * v * hw
    refine ⟨e, ?_⟩
    have hq0 : 0 < q := lt_trans one_pos h1
    have pu : 0 < u := (mul_pos_iff_of_pos_left hq0).mp (by rw [hu]; exact one_pos)
    have pv : 0 < v := (mul_pos_iff_of_pos_left (show 0 < 1 + q ^ 2 by positivity)).mp (by rw [hv]; exact one_pos)
    have pw : 0 < w := (mul_pos_iff_of_pos_left two_pos).mp (by rw [hw]; exact one_pos)
    rw [e]
    exact neg_ne_zero.mpr (ne_of_gt (mul_pos (mul_pos (pow_pos (sub_pos.mpr h1) 2)
      (by linarith)) (mul_pos (mul_pos pw pu) pv)))

end QOU.FluidDynamics.ViscosityRoutes
