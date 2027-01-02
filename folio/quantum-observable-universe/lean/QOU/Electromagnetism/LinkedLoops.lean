import QOU.BringsSurface.ChainResponse
import QOU.PreTranscription.T2VacuumAetherHypothesisStrata
import Mathlib.Tactic.LinearCombination

/-!
# Linked loops in a general model: `Σ_{k=1}^{n} [mk]`

Algebra for `docs/audits/2027-01-02-linked-loops-general.md`, over a commutative ring with a half
step `s`, `s s' = 1` and `q = s²` (the half-step ring of `em-coupling-ring-levels`). No division.
The bracket at half steps is `{x} = s^x − s'^x`; the quantum integer is `[j] = ChainResponse.qnum q q' j`.

* `bracket_gap`: `{m(n+2)} − {mn} = (s^{m(n+1)} + s'^{m(n+1)}) {m}`.
* `bracket_sum`: `{m} · Σ_{k<n} {2m(k+1)} = {mn} {m(n+1)}`, every `m`, `n`.
* `bracket_qnum`: `{2} [j] = {2j}` at `q = s²`, `q' = s'²`.
* `linked_loop_sum`: `{m}{2} · Σ_{k=1}^{n} [mk] = {mn}{m(n+1)}`, every `m`, `n`: the manager's
  `Σ [mk] = {mn}{m(n+1)}/({m}{2})` without division.
* `linked_loop_sum_two`: at `m = 2`, `{2}² Σ [2k] = {2n}{2n+2} = {2}² [n][n+1]`.
* `vacuum_step`, `vacuum_sum`: in the vacuum ring itself, with `[n] = chebU δ n` as in
  `CoulombVacuumRing`: `u_{2(n+1)} = u_{n+1} u_{n+2} − u_n u_{n+1}` and
  `u_2 + u_4 + … + u_{2n} = u_n u_{n+1}`. So the left side `[9][10]` of `CoulombChargeVacuum` is a sum
  of nine vacuum scalars.
* `pair_hopf`: a pair whose two states each turn once around a loop with `k` states by `q^k` and
  `q'^k` gives `[k](q^k + q'^k) = [2k]`.
-/

open Finset

namespace QOU.Electromagnetism.LinkedLoops

open QOU.BringsSurface.ChainResponse

variable {R : Type*} [CommRing R]

/-- The bracket at half steps, `{x} = s^x − s'^x`. -/
def br (s s' : R) (x : ℕ) : R := s ^ x - s' ^ x

theorem pow_mul_pow_one (s s' : R) (h : s * s' = 1) (k : ℕ) : s ^ k * s' ^ k = 1 := by
  rw [← mul_pow, h, one_pow]

/-- `{m(n+2)} − {mn} = (s^{m(n+1)} + s'^{m(n+1)}) {m}`. -/
theorem bracket_gap (s s' : R) (h : s * s' = 1) (m n : ℕ) :
    br s s' (m * (n + 2)) - br s s' (m * n) =
      (s ^ (m * (n + 1)) + s' ^ (m * (n + 1))) * br s s' m := by
  unfold br
  have e1 : m * (n + 2) = m * (n + 1) + m := by ring
  have e2 : m * (n + 1) = m * n + m := by ring
  have hm : s ^ m * s' ^ m = 1 := pow_mul_pow_one s s' h m
  rw [e1, pow_add, pow_add, e2, pow_add, pow_add]
  linear_combination (s ^ (m * n) - s' ^ (m * n)) * hm

/-- **The sum of brackets.** `{m} · Σ_{k<n} {2m(k+1)} = {mn}{m(n+1)}`. -/
theorem bracket_sum (s s' : R) (h : s * s' = 1) (m n : ℕ) :
    br s s' m * ∑ k ∈ range n, br s s' (2 * m * (k + 1)) = br s s' (m * n) * br s s' (m * (n + 1)) := by
  induction n with
  | zero => simp [br]
  | succ n ih =>
    rw [sum_range_succ, mul_add, ih]
    have g := bracket_gap s s' h m n
    have e : 2 * m * (n + 1) = m * (n + 1) + m * (n + 1) := by ring
    have f : br s s' (2 * m * (n + 1)) =
        (s ^ (m * (n + 1)) + s' ^ (m * (n + 1))) * br s s' (m * (n + 1)) := by
      unfold br; rw [e, pow_add, pow_add]; ring
    rw [f, show n + 1 + 1 = n + 2 by ring]
    linear_combination -(br s s' (m * (n + 1))) * g

/-- `{2} [j] = {2j}` with `q = s²`, `q' = s'²`. -/
theorem bracket_qnum (s s' : R) (j : ℕ) :
    br s s' 2 * qnum (s ^ 2) (s' ^ 2) j = br s s' (2 * j) := by
  have hc : Commute (s ^ 2) (s' ^ 2) := Commute.all _ _
  unfold br qnum
  rw [mul_comm, hc.geom_sum₂_mul j, ← pow_mul, ← pow_mul, mul_comm 2 j]

/-- **The linked-loop sum, every `m` and `n`:** `{m}{2} · Σ_{k=1}^{n} [mk] = {mn}{m(n+1)}`. -/
theorem linked_loop_sum (s s' : R) (h : s * s' = 1) (m n : ℕ) :
    br s s' m * br s s' 2 * ∑ k ∈ range n, qnum (s ^ 2) (s' ^ 2) (m * (k + 1)) =
      br s s' (m * n) * br s s' (m * (n + 1)) := by
  rw [mul_assoc, mul_sum]
  have : ∀ k ∈ range n, br s s' 2 * qnum (s ^ 2) (s' ^ 2) (m * (k + 1)) = br s s' (2 * m * (k + 1)) := by
    intro k _; rw [bracket_qnum s s', mul_assoc]
  rw [sum_congr rfl this]
  exact bracket_sum s s' h m n

/-- At `m = 2`: `{2}² Σ [2k] = {2n}{2n+2}`, and `{2n} = {2}[n]`, `{2n+2} = {2}[n+1]`. -/
theorem linked_loop_sum_two (s s' : R) (h : s * s' = 1) (n : ℕ) :
    br s s' 2 * br s s' 2 * ∑ k ∈ range n, qnum (s ^ 2) (s' ^ 2) (2 * (k + 1)) =
      (br s s' 2 * qnum (s ^ 2) (s' ^ 2) n) * (br s s' 2 * qnum (s ^ 2) (s' ^ 2) (n + 1)) := by
  rw [linked_loop_sum s s' h 2 n, bracket_qnum s s', bracket_qnum s s']

open QOU.PreTranscription.T2VacuumAetherHypothesisStrata

/-- The addition rule of the Chebyshev values, `u_{n+m+1} = u_{m+1} u_{n+1} − u_m u_n`, and the next
one, proved together by induction on `m`. -/
theorem chebU_add (δ : R) (n : ℕ) : ∀ m : ℕ,
    chebU δ (n + m + 1) = chebU δ (m + 1) * chebU δ (n + 1) - chebU δ m * chebU δ n ∧
    chebU δ (n + m + 2) = chebU δ (m + 2) * chebU δ (n + 1) - chebU δ (m + 1) * chebU δ n
  | 0 => by
    refine ⟨by simp [chebU], ?_⟩
    show chebU δ (n + 2) = (δ * chebU δ 1 - chebU δ 0) * chebU δ (n + 1) - chebU δ 1 * chebU δ n
    simp only [chebU]; ring
  | m + 1 => by
    obtain ⟨a, b⟩ := chebU_add δ n m
    refine ⟨by rw [show n + (m + 1) + 1 = n + m + 2 by ring]; exact b, ?_⟩
    have e : chebU δ (n + (m + 1) + 2) = δ * chebU δ (n + m + 2) - chebU δ (n + m + 1) := by
      rw [show n + (m + 1) + 2 = (n + m + 1) + 2 by ring]; rfl
    have f : chebU δ (m + 1 + 2) = δ * chebU δ (m + 2) - chebU δ (m + 1) := rfl
    have g : chebU δ (m + 2) = δ * chebU δ (m + 1) - chebU δ m := rfl
    rw [e, f, a, b]; linear_combination (chebU δ n) * g

/-- **The telescoping step in the vacuum ring.** `u_{2(n+1)} = u_{n+1} u_{n+2} − u_n u_{n+1}`. -/
theorem vacuum_step (δ : R) (n : ℕ) :
    chebU δ (2 * (n + 1)) = chebU δ (n + 1) * chebU δ (n + 2) - chebU δ n * chebU δ (n + 1) := by
  have := (chebU_add δ (n + 1) n).1
  rw [show 2 * (n + 1) = n + 1 + n + 1 by ring, this]

/-- **The sum in the vacuum ring.** `u_2 + u_4 + … + u_{2n} = u_n u_{n+1}`. -/
theorem vacuum_sum (δ : R) (n : ℕ) :
    ∑ k ∈ range n, chebU δ (2 * (k + 1)) = chebU δ n * chebU δ (n + 1) := by
  induction n with
  | zero => simp [chebU]
  | succ n ih => rw [sum_range_succ, ih, vacuum_step]; ring

/-- **A pair of states turning by `q^k` and `q'^k`.** `[k] (q^k + q'^k) = [2k]` (with `q q' = 1` not even
needed): the first `k` terms of `[2k]` carry `q'^k`, the last `k` carry `q^k`. -/
theorem pair_hopf (q q' : R) (k : ℕ) : qnum q q' k * (q ^ k + q' ^ k) = qnum q q' (k + k) := by
  unfold qnum
  rw [sum_range_add, mul_add, mul_comm (∑ i ∈ range k, _) (q ^ k), mul_comm (∑ i ∈ range k, _) (q' ^ k),
    mul_sum, mul_sum, add_comm]
  congr 1
  · refine sum_congr rfl fun i hi => ?_
    have hi' : i < k := mem_range.1 hi
    have : k + k - 1 - i = (k - 1 - i) + k := by omega
    rw [this, pow_add]; ring
  · refine sum_congr rfl fun i hi => ?_
    have hi' : i < k := mem_range.1 hi
    have : k + k - 1 - (k + i) = k - 1 - i := by omega
    rw [this, pow_add]; ring

end QOU.Electromagnetism.LinkedLoops
