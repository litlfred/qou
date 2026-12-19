import Mathlib.Data.Fintype.Prod
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Positivity
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# A U(1) charge phase on the strands breaks Yang–Baxter for the Hecke braiding

Audit `docs/audits/2026-11-21-neutron-heavier-sign.md` §31. Put the most general strand-symmetric,
weight-diagonal phase on the Jimbo braiding of `V = ⟨u, d⟩`:
`Ř' = Ř · diag(a, b, b, c)` on the basis `uu, ud, du, dd`, with
`Ř = [[q,0,0,0],[0,0,1,0],[0,1,h,0],[0,0,0,q]]`, `h = q − q⁻¹`.

`ybe_entry` computes one diagonal entry of `Ř'₁₂Ř'₂₃Ř'₁₂ − Ř'₂₃Ř'₁₂Ř'₂₃` on three strands:
`−b(a − b)(q² − 1)(aq² + b) q⁻¹`. So Yang–Baxter forces `a = b` or `a q² = −b` whenever
`q² ≠ 1` and `b ≠ 0` (`ybe_forces`). The U(1)_em charge line coupling `t^{9QQ'}` with
`Q_u = 2/3`, `Q_d = −1/3` has `a = t⁴`, `b = t⁻²`; over the positive reals with `q > 1` this forces
`t = 1`, i.e. zero coupling (`charge_phase_trivial`).

The obstruction is the Hecke term `h`: it maps `du` to itself rather than swapping, which a braiding
between two different U(1) objects cannot do. So a continuous Coulomb coupling cannot sit on the
strands while the Hecke relation holds. No empirical input.
-/

namespace QOU.QBeta.ChargePhaseYangBaxterObstruction

section Ring

variable {K : Type*} [CommRing K]

/-- Two-site braiding `Ř · diag(a,b,b,c)`, entries `(out₁ out₂) (in₁ in₂)`; `0 = u`, `1 = d`. -/
def Rd (q : Kˣ) (a b c : K) : Fin 2 → Fin 2 → Fin 2 → Fin 2 → K
  | 0, 0, 0, 0 => (q : K) * a
  | 0, 1, 1, 0 => b
  | 1, 0, 0, 1 => b
  | 1, 0, 1, 0 => ((q : K) - (↑q⁻¹ : K)) * b
  | 1, 1, 1, 1 => (q : K) * c
  | _, _, _, _ => 0

/-- Three-strand index. -/
abbrev ι := Fin 2 × Fin 2 × Fin 2

/-- Composition of two three-strand kernels on `ι`. -/
def opMul (A B : ι → ι → K) : ι → ι → K :=
  fun i k => ∑ j : ι, A i j * B j k

/-- Difference of two three-strand kernels on `ι`. -/
def opSub (A B : ι → ι → K) : ι → ι → K :=
  fun i k => A i k - B i k

/-- `Ř'` on strands 1,2. -/
def R12 (q : Kˣ) (a b c : K) : ι → ι → K := fun i j =>
  Rd q a b c i.1 i.2.1 j.1 j.2.1 * (if i.2.2 = j.2.2 then 1 else 0)

/-- `Ř'` on strands 2,3. -/
def R23 (q : Kˣ) (a b c : K) : ι → ι → K := fun i j =>
  (if i.1 = j.1 then 1 else 0) * Rd q a b c i.2.1 i.2.2 j.2.1 j.2.2

/-- The `(duu, duu)` entry of the Yang–Baxter defect over `[CommRing K]`. -/
theorem ybe_entry (q : Kˣ) (a b c : K) :
    opSub (opMul (opMul (R12 q a b c) (R23 q a b c)) (R12 q a b c))
        (opMul (opMul (R23 q a b c) (R12 q a b c)) (R23 q a b c))
      (1, 0, 0) (1, 0, 0) =
      -b * (a - b) * ((q : K) ^ 2 - 1) * (a * (q : K) ^ 2 + b) * (↑q⁻¹ : K) := by
  simp only [opSub, opMul, Fintype.sum_prod_type, Fin.sum_univ_two, R12, R23, Rd]
  simp
  have hstep : (q : K) - (↑q⁻¹ : K) = ((q : K) ^ 2 - 1) * (↑q⁻¹ : K) := by
    linear_combination -(q : K) * q.mul_inv
  have hquad : (q : K) * ((q : K) - (↑q⁻¹ : K)) = (q : K) ^ 2 - 1 := by
    linear_combination -q.mul_inv
  have hfac :
      b * (((q : K) - (↑q⁻¹ : K)) * b) * b +
          ((q : K) - (↑q⁻¹ : K)) * b * ((q : K) * a) * (((q : K) - (↑q⁻¹ : K)) * b) -
        (q : K) * a * (((q : K) - (↑q⁻¹ : K)) * b) * ((q : K) * a) =
      ((q : K) - (↑q⁻¹ : K)) * b *
        (b ^ 2 + ((q : K) * ((q : K) - (↑q⁻¹ : K))) * a * b - (q : K) ^ 2 * a ^ 2) := by
    ring
  rw [hfac, hquad, hstep]
  ring

/-- Yang–Baxter forces `a = b` or `a·q² = −b` over any `[CommRing K] [NoZeroDivisors K]`. -/
theorem ybe_forces [NoZeroDivisors K] (q : Kˣ) (a b c : K)
    (hq2 : (q : K) ^ 2 ≠ 1) (hb : b ≠ 0)
    (hybe : opMul (opMul (R12 q a b c) (R23 q a b c)) (R12 q a b c) =
      opMul (opMul (R23 q a b c) (R12 q a b c)) (R23 q a b c)) :
    a = b ∨ a * (q : K) ^ 2 = -b := by
  have h := ybe_entry q a b c
  have hzero :
      opSub (opMul (opMul (R12 q a b c) (R23 q a b c)) (R12 q a b c))
        (opMul (opMul (R23 q a b c) (R12 q a b c)) (R23 q a b c)) (1, 0, 0) (1, 0, 0) = 0 := by
    simp [opSub, hybe]
  rw [hzero] at h
  have hmul := congrArg (fun x => x * (q : K)) h.symm
  simp only [zero_mul] at hmul
  have h1 : -b * (a - b) * ((q : K) ^ 2 - 1) * (a * (q : K) ^ 2 + b) = 0 := by
    calc -b * (a - b) * ((q : K) ^ 2 - 1) * (a * (q : K) ^ 2 + b)
        = -b * (a - b) * ((q : K) ^ 2 - 1) * (a * (q : K) ^ 2 + b) *
            ((↑q⁻¹ : K) * (q : K)) := by
            rw [q.inv_mul, mul_one]
      _ = (-b * (a - b) * ((q : K) ^ 2 - 1) * (a * (q : K) ^ 2 + b) * (↑q⁻¹ : K)) * (q : K) := by
            ring
      _ = 0 := hmul
  have hq2' : (q : K) ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr hq2
  have hfac : (-b * ((q : K) ^ 2 - 1)) * ((a - b) * (a * (q : K) ^ 2 + b)) = 0 := by
    linear_combination h1
  rcases mul_eq_zero.mp hfac with h0 | h0
  · exact absurd h0 (mul_ne_zero (neg_ne_zero.mpr hb) hq2')
  · rcases mul_eq_zero.mp h0 with h' | h'
    · exact Or.inl (sub_eq_zero.mp h')
    · exact Or.inr (eq_neg_of_add_eq_zero_left h')

end Ring

/-- Archimedean specialisation: the U(1)_em phase `a = t⁴`, `b = t⁻²`, `c = t` on the Hecke
braiding at `q > 1` satisfies Yang–Baxter only at `t = 1`, i.e. zero charge coupling. -/
theorem charge_phase_trivial (q : ℝˣ) (t : ℝ) (hq : (1 : ℝ) < (q : ℝ)) (ht : 0 < t)
    (hybe : opMul (opMul (R12 q (t ^ 4) (t ^ 2)⁻¹ t) (R23 q (t ^ 4) (t ^ 2)⁻¹ t))
        (R12 q (t ^ 4) (t ^ 2)⁻¹ t) =
      opMul (opMul (R23 q (t ^ 4) (t ^ 2)⁻¹ t) (R12 q (t ^ 4) (t ^ 2)⁻¹ t))
        (R23 q (t ^ 4) (t ^ 2)⁻¹ t)) :
    t = 1 := by
  have hq2 : (q : ℝ) ^ 2 ≠ 1 := by nlinarith
  have hb : (t ^ 2)⁻¹ ≠ 0 := by positivity
  rcases ybe_forces q _ _ _ hq2 hb hybe with h | h
  · have ht6 : t ^ 6 = 1 := by
      have h2 : t ^ 2 ≠ 0 := by positivity
      have hm := congrArg (fun x => x * t ^ 2) h
      try simp only at hm
      rw [inv_mul_cancel₀ h2] at hm
      linear_combination hm
    have : (t - 1) * (t ^ 5 + t ^ 4 + t ^ 3 + t ^ 2 + t + 1) = 0 := by linear_combination ht6
    rcases mul_eq_zero.mp this with h' | h'
    · linarith
    · nlinarith [pow_pos ht 5, pow_pos ht 4, pow_pos ht 3, pow_pos ht 2]
  · have : (0 : ℝ) < t ^ 4 * (q : ℝ) ^ 2 := by positivity
    have : (0 : ℝ) < (t ^ 2)⁻¹ := by positivity
    linarith

end QOU.QBeta.ChargePhaseYangBaxterObstruction
