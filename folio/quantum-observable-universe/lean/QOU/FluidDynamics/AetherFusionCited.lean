import Mathlib.Algebra.BigOperators.Intervals
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import QOU.FluidDynamics.AetherNetworkShunt

/-!
# Aether fusion: q-Clebsch–Gordan for quantum dimensions and Jones's trace in path form

Two facts that the aether-fusion block previously only cited, proved here over an arbitrary
commutative ring `K`. The inverse of `q` is written `t`, with the hypothesis `q * t = 1`.
There is no division, no fraction and no `Real`.

## Quantum dimensions

`qd q t n = Σ_{i ≤ n} q^(n-i) t^i` is the quantum integer `[n+1]_q`, the quantum dimension of
the spin-`n/2` module `V_n` of `U_q(sl₂)`.

* `qd_zero`, `qd_one`, `qd_rec`: `qd 0 = 1`, `qd 1 = q + t`,
  `qd (n+2) = (q+t)·qd (n+1) − qd n`.
* `qd_clebschGordan`: `Σ_{j ≤ min n k} qd (n+k−2j) = qd k · qd n`. This is the dimension form of
  the fusion rule `V_n ⊗ V_k = ⊕_j V_{n+k−2j}`.

The proof is an induction on `k` with the help of the splitting identity
`qd (a+b+1) = q^(b+1) qd a + t^(a+1) qd b` (`qd_add`). There is **no cancellation** of `q − t`,
so no non-zero-divisor hypothesis is needed. The only hypothesis is `q * t = 1`, and it cannot be
dropped: without it the right-hand side carries the weights `(q t)^j`.

## Jones's Markov trace in path form, at `x = 1`

`paths M j` counts the walks of `M` steps on the half-line `ℕ` from `0` to `j` (steps `±1`,
never below `0`). `halfLineStep` is one step of the half-line adjacency acting on a vector
`c : ℕ → K`.

* `halfLineStep_qd`: `qd` is an eigenvector of the adjacency with eigenvalue `q + t`. This is the
  fusion rule for `X = V_1`.
* `halfLineStep_symm`: the adjacency is symmetric for the finite pairing.
* `pairing_step`: if `c` vanishes beyond `N`, then
  `Σ_{j ≤ N+1} (step c)_j qd j = (q+t) Σ_{j ≤ N} c_j qd j`.
* `markov_paths`: `Σ_{j ≤ M} paths M j · qd j = (q+t)^M`. This is the Markov-trace formula
  evaluated on the unit. The coefficients `paths M j` are the multiplicities of `V_j` in
  `V_1^{⊗M}`, which are the Bratteli path counts of the Temperley–Lieb tower.

The corpus has a field-valued relative, `levelSum_eq_one` in `QOU/Nuclear/TwoRowNormalisation.lean`.
It uses `q⁻¹` and division, so it is not imported here. This file gives the ring-first statement.
-/

namespace QOU.FluidDynamics.AetherFusionCited

open Finset

variable {K : Type*} [CommRing K]

/-- The quantum dimension `qd q t n = Σ_{i ≤ n} q^(n-i) t^i`. When `q t = 1` this is `[n+1]_q`. -/
def qd (q t : K) (n : ℕ) : K := ∑ i ∈ range (n + 1), q ^ (n - i) * t ^ i

theorem qd_zero (q t : K) : qd q t 0 = 1 := by simp [qd]

/-- Peel the last term: `qd (n+1) = q · qd n + t^(n+1)`. No hypothesis on `q, t`. -/
theorem qd_succ (q t : K) (n : ℕ) : qd q t (n + 1) = q * qd q t n + t ^ (n + 1) := by
  unfold qd
  rw [sum_range_succ, Nat.sub_self, pow_zero, one_mul, mul_sum]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  have hi' : n + 1 - i = (n - i) + 1 := by have := mem_range.mp hi; omega
  rw [hi', pow_succ]
  ring

theorem qd_one (q t : K) : qd q t 1 = q + t := by
  rw [show (1 : ℕ) = 0 + 1 from rfl, qd_succ, qd_zero]
  ring

/-- **Splitting identity.** `qd (a+b+1) = q^(b+1) · qd a + t^(a+1) · qd b`. No hypothesis on
`q, t`. -/
theorem qd_add (q t : K) (a b : ℕ) :
    qd q t (a + b + 1) = q ^ (b + 1) * qd q t a + t ^ (a + 1) * qd q t b := by
  induction b with
  | zero => rw [qd_zero, add_zero, qd_succ]; ring
  | succ b ih =>
    rw [show a + (b + 1) + 1 = (a + b + 1) + 1 by ring, qd_succ, ih, qd_succ]
    ring

/-- **Three-term recursion.** `qd (n+2) = (q+t)·qd (n+1) − qd n`, given `q t = 1`. -/
theorem qd_rec {q t : K} (hqt : q * t = 1) (n : ℕ) :
    qd q t (n + 2) = (q + t) * qd q t (n + 1) - qd q t n := by
  have e1 := qd_succ q t (n + 1)
  have e2 := qd_succ q t n
  linear_combination e1 - t * e2 - qd q t n * hqt

/-- `t^(m+k+2) · qd k = Σ_{i ≤ k} t^(m+2i+2)`, given `q t = 1`. -/
theorem tpow_mul_qd {q t : K} (hqt : q * t = 1) (m k : ℕ) :
    t ^ (m + k + 2) * qd q t k = ∑ i ∈ range (k + 1), t ^ (m + 2 * i + 2) := by
  unfold qd
  rw [mul_sum]
  refine sum_congr rfl fun i hi => ?_
  obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.mp (mem_range.mp hi))
  rw [Nat.add_sub_cancel_left,
    show t ^ (m + (i + d) + 2) * (q ^ d * t ^ i) = t ^ (m + 2 * i + 2) * (q * t) ^ d by ring,
    hqt, one_pow, mul_one]

/-- Clebsch–Gordan in the `n = k + m` normalisation, summed in increasing order:
`Σ_{i ≤ k} qd (m + 2i) = qd k · qd (k + m)`. -/
theorem clebschGordan_aux {q t : K} (hqt : q * t = 1) (k : ℕ) :
    ∀ m, ∑ i ∈ range (k + 1), qd q t (m + 2 * i) = qd q t k * qd q t (k + m) := by
  induction k with
  | zero => intro m; simp [qd_zero]
  | succ k ih =>
    intro m
    rw [sum_range_succ']
    have h1 : ∀ i ∈ range (k + 1), qd q t (m + 2 * (i + 1))
        = q * qd q t ((m + 1) + 2 * i) + t ^ (m + 2 * i + 2) := by
      intro i _
      rw [show m + 2 * (i + 1) = (m + 1 + 2 * i) + 1 by ring, qd_succ,
        show m + 1 + 2 * i + 1 = m + 2 * i + 2 by ring]
    rw [sum_congr rfl h1, sum_add_distrib, ← mul_sum, ih (m + 1), ← tpow_mul_qd hqt m k,
      show k + (m + 1) = m + k + 1 by ring, show k + 1 + m = m + k + 1 by ring,
      show m + 2 * 0 = m by ring]
    have eA := qd_succ q t k
    have eB := qd_add q t m k
    have hp : q ^ (k + 1) * t ^ (k + 1) = 1 := by rw [← mul_pow, hqt, one_pow]
    linear_combination (-qd q t (m + k + 1)) * eA + (-t ^ (k + 1)) * eB - qd q t m * hp

/-- **q-Clebsch–Gordan for quantum dimensions.** For all `k n`,
`Σ_{j ≤ min n k} qd (n + k − 2j) = qd k · qd n`, given `q t = 1`.
This is the dimension form of the fusion rule `V_n ⊗ V_k = ⊕_{j ≤ min n k} V_{n+k−2j}`. The
natural-number subtraction `n + k − 2j` is exact because `j ≤ min n k`. -/
theorem qd_clebschGordan {q t : K} (hqt : q * t = 1) (k n : ℕ) :
    ∑ j ∈ range (min n k + 1), qd q t (n + k - 2 * j) = qd q t k * qd q t n := by
  rcases le_total k n with hkn | hnk
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hkn
    rw [min_eq_right hkn, ← clebschGordan_aux hqt k m,
      ← sum_range_reflect (fun i => qd q t (m + 2 * i)) (k + 1)]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.mp hj
    congr 1
    omega
  · obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_le hnk
    rw [min_eq_left hnk, mul_comm, ← clebschGordan_aux hqt n m,
      ← sum_range_reflect (fun i => qd q t (m + 2 * i)) (n + 1)]
    refine sum_congr rfl fun j hj => ?_
    have := mem_range.mp hj
    congr 1
    omega

/-! ## Jones's Markov trace in path form -/

/-- One step of the half-line adjacency: `(step c)_0 = c_1`, `(step c)_{j+1} = c_j + c_{j+2}`. -/
def halfLineStep (c : ℕ → K) : ℕ → K
  | 0 => c 1
  | j + 1 => c j + c (j + 2)

/-- The number of walks of `M` steps on the half-line `ℕ` from `0` to `j` (steps `±1`, never
below `0`). -/
def paths : ℕ → ℕ → ℕ
  | 0, j => if j = 0 then 1 else 0
  | M + 1, 0 => paths M 1
  | M + 1, j + 1 => paths M j + paths M (j + 2)

/-- **Fusion with `V_1`.** `qd` is an eigenvector of the half-line adjacency with eigenvalue
`q + t`: `(q+t)·qd 0 = qd 1` and `(q+t)·qd (j+1) = qd j + qd (j+2)`. -/
theorem halfLineStep_qd {q t : K} (hqt : q * t = 1) (j : ℕ) :
    halfLineStep (qd q t) j = (q + t) * qd q t j := by
  cases j with
  | zero => simp only [halfLineStep, qd_one, qd_zero, mul_one]
  | succ j => simp only [halfLineStep]; rw [qd_rec hqt j]; ring

/-- **Symmetry of the half-line adjacency** for the finite pairing: if `c` vanishes beyond `N`,
then `Σ_{j ≤ N+1} (step c)_j d_j = Σ_{j ≤ N} c_j (step d)_j`. -/
theorem halfLineStep_symm (c d : ℕ → K) (N : ℕ) (hc : ∀ j, N < j → c j = 0) :
    ∑ j ∈ range (N + 2), halfLineStep c j * d j
      = ∑ j ∈ range (N + 1), c j * halfLineStep d j := by
  rw [sum_range_succ', sum_range_succ' (fun j => c j * halfLineStep d j)]
  simp only [halfLineStep, add_mul, mul_add, sum_add_distrib]
  rw [sum_range_succ' (fun j => c j * d (j + 1))]
  have key : ∑ j ∈ range (N + 1), c (j + 2) * d (j + 1) + c 1 * d 0
      = ∑ j ∈ range N, c (j + 1) * d j := by
    cases N with
    | zero => simp [hc 1 (by omega), hc 2 (by omega)]
    | succ N =>
      rw [sum_range_succ' (fun j => c (j + 1) * d j), sum_range_succ, sum_range_succ,
        hc (N + 2) (by omega), hc (N + 3) (by omega)]
      simp
  linear_combination key

/-- **The pairing step.** If `c` vanishes beyond `N`, one step of the half-line adjacency
multiplies the `qd`-pairing by `q + t`:
`Σ_{j ≤ N+1} (step c)_j qd j = (q+t) Σ_{j ≤ N} c_j qd j`. This is the fusion rule for `X = V_1`. -/
theorem pairing_step {q t : K} (hqt : q * t = 1) (c : ℕ → K) (N : ℕ)
    (hc : ∀ j, N < j → c j = 0) :
    ∑ j ∈ range (N + 2), halfLineStep c j * qd q t j
      = (q + t) * ∑ j ∈ range (N + 1), c j * qd q t j := by
  rw [halfLineStep_symm c (qd q t) N hc, mul_sum]
  refine sum_congr rfl fun j _ => ?_
  rw [halfLineStep_qd hqt]
  ring

/-- The path counts evolve by the half-line adjacency. -/
theorem paths_succ (M j : ℕ) :
    ((paths (M + 1) j : ℕ) : K) = halfLineStep (fun i => (paths M i : K)) j := by
  cases j with
  | zero => simp [paths, halfLineStep]
  | succ j => simp [paths, halfLineStep]

/-- There is no walk of `M` steps from `0` to `j > M`. -/
theorem paths_eq_zero (M : ℕ) : ∀ j, M < j → paths M j = 0 := by
  induction M with
  | zero => intro j hj; simp [paths, Nat.pos_iff_ne_zero.mp hj]
  | succ M ih =>
    intro j hj
    cases j with
    | zero => omega
    | succ j => simp only [paths]; rw [ih j (by omega), ih (j + 2) (by omega)]

/-- **Jones's Markov-trace formula in path form, at `x = 1`.**
`Σ_{j ≤ M} paths M j · qd j = (q+t)^M`, given `q t = 1`: the quantum dimension of `V_1^{⊗M}`
equals the sum, over its simple summands `V_j`, of the multiplicity (the number of Bratteli
paths) times the quantum dimension. -/
theorem markov_paths {q t : K} (hqt : q * t = 1) (M : ℕ) :
    ∑ j ∈ range (M + 1), (paths M j : K) * qd q t j = (q + t) ^ M := by
  induction M with
  | zero => simp [paths, qd_zero]
  | succ M ih =>
    have hc : ∀ j, M < j → (paths M j : K) = 0 := fun j hj => by
      rw [paths_eq_zero M j hj, Nat.cast_zero]
    rw [show M + 1 + 1 = M + 2 by ring]
    simp only [paths_succ]
    rw [pairing_step hqt (fun i => (paths M i : K)) M hc, ih, pow_succ, mul_comm]

/-! ### Every generator `V_k`: the forced shunt is quantum dimension minus dimension

The fusion graph of `V_k` joins `V_n` to `V_{n+k−2j}` for `j ≤ min n k`. Its vertex `V_n` has
degree `min n k + 1`, which is `k + 1 = dim V_k` once `n ≥ k`. -/

/-- The shunted operator `L + m²` on the fusion graph of `V_k`, with unit weights. -/
def vkOp (k : ℕ) (m2 : K) (a : ℕ → K) (n : ℕ) : K :=
  (∑ j ∈ range (min n k + 1), (a n - a (n + k - 2 * j))) + m2 * a n

/-- **Defect law for `V_k`.** On the quantum dimensions, `L + m²` acts at `V_n` by the scalar
`deg V_n + m² − [k+1]`, with `deg V_n = min n k + 1`. -/
theorem vk_defect {q t : K} (hqt : q * t = 1) (k : ℕ) (m2 : K) (n : ℕ) :
    vkOp k m2 (qd q t) n = (((min n k + 1 : ℕ) : K) + m2 - qd q t k) * qd q t n := by
  unfold vkOp
  rw [Finset.sum_sub_distrib, qd_clebschGordan hqt k n, Finset.sum_const, Finset.card_range,
    nsmul_eq_mul]
  ring

/-- **The forced shunt of `V_k` is `[k+1] − (k+1)`.** In the bulk (`n ≥ k`), if `[n+1]` is not
a zero divisor, the quantum dimensions are source-free at `V_n` iff `m² = [k+1] − (k+1)`. -/
theorem vk_shunt_unique {q t : K} (hqt : q * t = 1) (k : ℕ) (m2 : K) (n : ℕ) (hn : k ≤ n)
    (hreg : ∀ x : K, x * qd q t n = 0 → x = 0) :
    vkOp k m2 (qd q t) n = 0 ↔ m2 = qd q t k - ((k + 1 : ℕ) : K) := by
  rw [vk_defect hqt k m2 n, min_eq_right hn]
  constructor
  · intro h
    have := hreg _ h
    linear_combination this
  · intro h
    rw [h]; ring

/-- **Wall sources of `V_k`.** With the forced shunt, `V_n` for `n < k` carries the charge
`−(k − n)·[n+1]`, and every `V_n` with `n ≥ k` is source-free. -/
theorem vk_wall_sources {q t : K} (hqt : q * t = 1) (k n : ℕ) :
    vkOp k (qd q t k - ((k + 1 : ℕ) : K)) (qd q t) n =
      -(((k - min n k : ℕ) : K)) * qd q t n := by
  rw [vk_defect hqt]
  have hle : min n k ≤ k := min_le_right n k
  have hcast : ((k - min n k : ℕ) : K) = (k : K) - (min n k : ℕ) := by
    rw [Nat.cast_sub hle]
  rw [hcast]
  push_cast
  ring

/-- **The shunt vanishes classically.** At `q = t = 1` the forced shunt `[k+1] − (k+1)` is `0`:
the quantum dimension is then the dimension. -/
theorem vk_shunt_classical (k : ℕ) : qd (1 : K) 1 k - ((k + 1 : ℕ) : K) = 0 := by
  simp [qd]

/-! ### Every item of the proposition in one statement -/

open QOU.FluidDynamics.AetherNetworkShunt in
/-- **Every item of `prop:aether-shunt-forced`**, over a commutative ring. (a) The defect law on a finite network. (b) The shunt that
makes the amplitude source-free at a vertex is unique, and one shunt serves two vertices only if they have the same degree. (c) On
the half-line of `V₁` the forced shunt is `[2] - 2 = t (q - 1)²`, and with it the unit object is the only source, of charge `-1`.
(d) The decaying solution of a unit source at `V₀`. (e) The pairing of the sources with the quantum dimensions, read from the field
outside. (f) For `V_k`: the fusion rule for the quantum dimensions, the defect law with degree `min n k + 1`, the forced shunt
`[k+1] - (k+1)` in the bulk, the charges at the wall, and that the shunt is `0` at `q = 1`. -/
theorem aether_shunt_forced_every_item :
    (∀ {V : Type*} [Fintype V] (κ : V → V → K) (m2 dX : K) (d : V → K) (A : V), ∑ B, κ A B * d B = dX * d A →
      shuntedOp κ m2 d A = (deg κ A + m2 - dX) * d A) ∧
    (∀ {V : Type*} [Fintype V] (κ : V → V → K) (m2 dX : K) (d : V → K) (A : V), ∑ B, κ A B * d B = dX * d A →
      (∀ x : K, x * d A = 0 → x = 0) →
      (shuntedOp κ m2 d A = 0 ↔ m2 = dX - deg κ A) ∧
      ∀ A' : V, ∑ B, κ A' B * d B = dX * d A' → (∀ x : K, x * d A' = 0 → x = 0) →
        shuntedOp κ m2 d A = 0 → shuntedOp κ m2 d A' = 0 → deg κ A = deg κ A') ∧
    ∀ {q t : K}, q * t = 1 →
      (∀ d : ℕ → K, d 0 = 1 → d 1 = q + t → (∀ n, d (n + 2) = (q + t) * d (n + 1) - d n) →
        ((q + t) - 2 = t * (q - 1) ^ 2 ∧
          (∀ (m2 : K) (n : ℕ), (∀ x : K, x * d (n + 1) = 0 → x = 0) → (halfLineOp m2 d (n + 1) = 0 ↔ m2 = (q + t) - 2)) ∧
          halfLineOp ((q + t) - 2) d 0 = -1 ∧ ∀ n, halfLineOp ((q + t) - 2) d (n + 1) = 0) ∧
        ∀ (P J : ℕ → K) (C : K) (N : ℕ), (∀ n, halfLineOp ((q + t) - 2) P n = J n) → P N = C * t ^ N →
          P (N + 1) = C * t ^ (N + 1) → ∑ n ∈ range (N + 1), d n * J n = q * C - P 0) ∧
      (∀ c : K, c * (q - 1) = 1 → halfLineOp ((q + t) - 2) (fun n => c * t ^ n) 0 = 1 ∧
        (∀ n, halfLineOp ((q + t) - 2) (fun n => c * t ^ n) (n + 1) = 0) ∧ ∀ n : ℕ, c * t ^ (n + 1) = t * (c * t ^ n)) ∧
      ∀ k : ℕ, (∀ n, ∑ j ∈ range (min n k + 1), qd q t (n + k - 2 * j) = qd q t k * qd q t n) ∧
        (∀ (m2 : K) (n : ℕ), vkOp k m2 (qd q t) n = (((min n k + 1 : ℕ) : K) + m2 - qd q t k) * qd q t n) ∧
        (∀ (m2 : K) (n : ℕ), k ≤ n → (∀ x : K, x * qd q t n = 0 → x = 0) →
          (vkOp k m2 (qd q t) n = 0 ↔ m2 = qd q t k - ((k + 1 : ℕ) : K))) ∧
        (∀ n, n < k → vkOp k (qd q t k - ((k + 1 : ℕ) : K)) (qd q t) n = -((k - n : ℕ) : K) * qd q t n) ∧
        (∀ n, k ≤ n → vkOp k (qd q t k - ((k + 1 : ℕ) : K)) (qd q t) n = 0) ∧
        qd (1 : K) 1 k - ((k + 1 : ℕ) : K) = 0 := by
  refine ⟨fun κ m2 dX d A h => fieldSum_fusion_defect κ m2 dX d A h, fun κ m2 dX d A h r =>
      ⟨shunt_unique κ m2 dX d A h r, fun A' h' r' z z' => shunt_not_uniform κ m2 dX d A A' h h' r r' z z'⟩,
    fun {q t} hqt => ⟨fun d h0 h1 hr => ⟨⟨sl2_shunt q t hqt, fun m2 n r => sl2_shunt_unique q t m2 d hr n r,
      sl2_quantumDim_source q t d h0 h1 hr⟩, fun P J C N hP hN hN' => ?_⟩, fun c hc => ?_, fun k => ⟨qd_clebschGordan hqt k,
      vk_defect hqt k, vk_shunt_unique hqt k, fun n hn => ?_, fun n hn => ?_, vk_shunt_classical k⟩⟩⟩
  · exact eq_sub_of_add_eq (source_pairing_far_field q t C hqt d P J h0 h1 hr hP N hN hN')
  · exact ⟨(sl2_vacuum_green q t c hqt hc).1, (sl2_vacuum_green q t c hqt hc).2, sl2_vacuum_green_step t c⟩
  · rw [vk_wall_sources hqt, min_eq_left hn.le]
  · rw [vk_wall_sources hqt, min_eq_right hn, Nat.sub_self, Nat.cast_zero, neg_zero, zero_mul]

end QOU.FluidDynamics.AetherFusionCited
