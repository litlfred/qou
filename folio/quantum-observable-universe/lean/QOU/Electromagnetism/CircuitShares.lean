import QOU.BringsSurface.ChainResponse
import QOU.Electromagnetism.ChainShare

/-!
# What the circuit says: parallel wires, the chain, and a sheet between two vacua

Algebra for `docs/audits/2027-01-02-what-the-circuit-says.md`, over a commutative ring. The quantum
integer is `ChainResponse.qnum q q' n = q^{n-1} + q^{n-3} + … + q'^{n-1}` (with `q * q' = 1` where needed).

* `qnum_succ_left`, `qnum_succ_right`: the two ways to add one wire.
* `wires_sum`: `n` parallel wires with conductances `q^{n-1-i} q'^i` have the total `qnum n`.
* `share_product`, `share_difference`, `share_difference_eq_product`: with `p₁(n) = q^{n-1}/[n]` and
  `p_{n+1}(n+1) = q'^n/[n+1]`, `p₁(n+1) - p₁(n+2) = p₁(n+1) p_{n+2}(n+2) = q'/([n+1][n+2])`, cleared.
* `chain_response_is_share`: the response at the free end of a chain of `n` curves (`q[n+1] R = [n]`)
  is `1 - p₁(n+1)`: the share of all wires but the strongest of `n + 1` parallel wires.
* `loop_ratio_invariant`: rescaling the potentials does not change the product of the directed
  conductance ratios round a loop.
* `sheet_reflection`: an ordinary sheet of conductance `g` (in units `1/Z₀`) between two vacua
  reflects `-g/(2+g)` and transmits `2/(2+g)`; for `g = 2a` that is `-a/(1+a)` and `1/(1+a)`.
* `hall_sheet`: a Hall sheet of conductance `g` rotates the transmitted field by `θ` with
  `2 sin θ = -g cos θ` (so `tan θ = -a` for `g = 2a`, cleared by 2) and scales its square length by `4/(4+g²)`.
* `share_iff_cable`: the chain `V + q²Vᵀ` and the cable `q·K` (`K`: `[2]` on the diagonal, `-1` beside
  it, both ends grounded) have the same equations after the potentials are rescaled by `q'^i`; the
  corner value is the same (`y 0 = x 0`). Stated on the equations, for every `n`.
* `all_ways`, `mirror_landing`, `mirror_leaving`: the `n(n+1)` ways from a row of `n` to a row of
  `n + 1` weigh `[n][n+1]` in all; the ways to the mirror place in the row of `n + 1` each weigh `q'`,
  and those to the mirror place in the row of `n` each weigh `q`.
-/

open Finset

namespace QOU.Electromagnetism.CircuitShares

open QOU.BringsSurface.ChainResponse

variable {R : Type*} [CommRing R]

/-- One more wire at the strong end: `[n+1] = q^n + q' [n]`. -/
theorem qnum_succ_left (q q' : R) (n : ℕ) :
    qnum q q' (n + 1) = q ^ n + q' * qnum q q' n := by
  unfold qnum
  rw [sum_range_succ, Nat.add_sub_cancel, Nat.sub_self, pow_zero, mul_one, add_comm, mul_sum]
  congr 1
  refine sum_congr rfl fun k hk => ?_
  have hk' : k < n := mem_range.1 hk
  have : n - k = (n - 1 - k) + 1 := by omega
  rw [this, pow_succ]; ring

/-- One more wire at the weak end: `[n+1] = q [n] + q'^n`. -/
theorem qnum_succ_right (q q' : R) (n : ℕ) :
    qnum q q' (n + 1) = q * qnum q q' n + q' ^ n := by
  unfold qnum
  rw [sum_range_succ', pow_zero, one_mul, Nat.add_sub_cancel, Nat.sub_zero, mul_sum]
  congr 1
  refine sum_congr rfl fun k hk => ?_
  have hk' : k < n := mem_range.1 hk
  have : n - (k + 1) = n - 1 - k := by omega
  rw [this, pow_succ]; ring

/-- **Parallel wires.** `n` wires with conductances `q^{n-1-i} q'^i` (`i = 0, …, n-1`; at `q q' = 1`
this is `q^{n+1-2(i+1)}`) have the total conductance `[n]`. -/
theorem wires_sum (q q' : R) (n : ℕ) :
    ∑ i ∈ range n, q ^ (n - 1 - i) * q' ^ i = qnum q q' n := by
  unfold qnum
  rw [← sum_range_reflect]
  refine sum_congr rfl fun k hk => ?_
  have hk' : k < n := mem_range.1 hk
  have : n - 1 - (n - 1 - k) = k := by omega
  rw [this, mul_comm]

/-- The numerators of `p₁(n+1) = q^n/[n+1]` and `p_{n+2}(n+2) = q'^{n+1}/[n+2]` multiply to `q'`. -/
theorem share_product (q q' : R) (h : q * q' = 1) (n : ℕ) : q ^ n * q' ^ (n + 1) = q' := by
  rw [pow_succ, ← mul_assoc, ← mul_pow, h, one_pow, one_mul]

/-- **The strongest share falls by `q'/([n+1][n+2])`**, cleared: `q^n [n+2] - q^{n+1} [n+1] = q'`. -/
theorem share_difference (q q' : R) (h : q * q' = 1) (n : ℕ) :
    q ^ n * qnum q q' (n + 2) - q ^ (n + 1) * qnum q q' (n + 1) = q' := by
  rw [qnum_succ_right q q' (n + 1)]
  have := share_product q q' h n
  linear_combination this

/-- **Quotient form, without division.** If `x [n+1] = q^n`, `y [n+2] = q^{n+1}` and
`z [n+2] = q'^{n+1}` (the shares `p₁(n+1)`, `p₁(n+2)`, `p_{n+2}(n+2)`), then
`(x - y) [n+1][n+2] = q'` and `x z [n+1][n+2] = q'`. -/
theorem share_difference_eq_product (q q' : R) (h : q * q' = 1) (n : ℕ) (x y z : R)
    (hx : x * qnum q q' (n + 1) = q ^ n) (hy : y * qnum q q' (n + 2) = q ^ (n + 1))
    (hz : z * qnum q q' (n + 2) = q' ^ (n + 1)) :
    (x - y) * qnum q q' (n + 1) * qnum q q' (n + 2) = q' ∧
      x * z * qnum q q' (n + 1) * qnum q q' (n + 2) = q' := by
  have d := share_difference q q' h n
  have p := share_product q q' h n
  constructor
  · linear_combination qnum q q' (n + 2) * hx - qnum q q' (n + 1) * hy + d
  · linear_combination z * qnum q q' (n + 2) * hx + q ^ n * hz + p

/-- **The chain is a share of parallel wires.** If `x [n+1] = q^n` (the share `p₁(n+1)` of the
strongest of `n + 1` wires), then `R = 1 - x` solves the response equation `q [n+1] R = [n]` of the
chain of `n` curves at `t = q²` (`ChainResponse.response_q`, there for `n + 1` curves). -/
theorem chain_response_is_share (q q' : R) (h : q * q' = 1) (n : ℕ) (x : R)
    (hx : x * qnum q q' (n + 1) = q ^ n) :
    q * qnum q q' (n + 1) * (1 - x) = qnum q q' n := by
  have e := qnum_succ_left q q' n
  linear_combination q * e - q * hx + qnum q q' n * h

/-- **Directed conductances round a loop.** Let `ρᵢⱼ` be the ratio of the conductance seen from `j` to
the one seen from `i`. Rescaling the potential at `i` by a unit `uᵢ` multiplies `ρᵢⱼ` by `uᵢ uⱼ'`
(`uⱼ uⱼ' = 1`). The product round a triangle does not change. -/
theorem loop_ratio_invariant (r12 r23 r31 u1 u2 u3 u1' u2' u3' : R)
    (h1 : u1 * u1' = 1) (h2 : u2 * u2' = 1) (h3 : u3 * u3' = 1) :
    (r12 * (u1 * u2')) * (r23 * (u2 * u3')) * (r31 * (u3 * u1')) = r12 * r23 * r31 := by
  linear_combination (r12 * r23 * r31) *
    (u2 * u2' * u3 * u3' * h1 + u3 * u3' * h2 + h3)

/-- **An ordinary sheet between two vacua.** Incident amplitude 1, reflected `r`, transmitted `t`;
the field is continuous (`t = 1 + r`) and the magnetic field jumps by the sheet current
(`(1 - r) - t = g t`, with `g` the conductance in units `1/Z₀`). Then `(2 + g) t = 2` and
`(2 + g) r = -g`. -/
theorem sheet_reflection (g r t : R) (hE : t = 1 + r) (hH : (1 - r) - t = g * t) :
    (2 + g) * t = 2 ∧ (2 + g) * r = -g := by
  subst hE
  constructor
  · linear_combination -hH
  · linear_combination -hH

/-- **A Hall sheet between two vacua.** Incident field `(x, y)`, transmitted `(u, v)`. Continuity and
the jump by the Hall current `g J E` (`J (u, v) = (-v, u)`) give `2x = 2u - g v`, `2y = 2v + g u`.
Then the turn from incident to transmitted has `4 · cross = -g · 2 · dot` (so `tan θ = -g/2`), the same for every
polarization, and `(4 + g²)(u² + v²) = 4 (x² + y²)`. -/
theorem hall_sheet (g x y u v : R) (hx : 2 * x = 2 * u - g * v) (hy : 2 * y = 2 * v + g * u) :
    4 * (x * v - y * u) = -g * (2 * (x * u + y * v)) ∧
      (4 + g ^ 2) * (u ^ 2 + v ^ 2) = 4 * (x ^ 2 + y ^ 2) ∧
      (4 + g ^ 2) * u = 4 * x + 2 * g * y ∧ (4 + g ^ 2) * v = 4 * y - 2 * g * x := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination (2 * v + g * u) * hx + (-2 * u + g * v) * hy
  · linear_combination (-(2 * x + 2 * u - g * v)) * hx + (-(2 * y + 2 * v + g * u)) * hy
  · linear_combination (-2) * hx - g * hy
  · linear_combination g * hx - 2 * hy

open QOU.Electromagnetism.ChainShare in
/-- The cable `q·K`: `[2] = q + q'` on the diagonal, `-1` beside it, a unit current in at the first node,
and the far end grounded. -/
structure IsCable (q q' : R) (n : ℕ) (y : ℕ → R) : Prop where
  first : q * ((q + q') * y 0 - y 1) = 1
  rows : ∀ i, i < n → (q + q') * y (i + 1) - y (i + 2) - y i = 0
  last : y (n + 1) = 0

theorem pow_mul_pow_eq_one (q q' : R) (h : q * q' = 1) (k : ℕ) : q ^ k * q' ^ k = 1 := by
  rw [← mul_pow, h, one_pow]

open QOU.Electromagnetism.ChainShare in
/-- **The chain is the two-way cable, rescaled.** `x` solves the equations of `A = V + q²Vᵀ` for `n + 1`
curves (the first column of `A⁻¹V`) exactly when `yᵢ = q'^i xᵢ` solves those of `q·K`. The corner
value does not change. -/
theorem share_iff_cable (q q' : R) (h : q * q' = 1) (n : ℕ) (x : ℕ → R) :
    IsShare 1 (q ^ 2) n x ↔ IsCable q q' n (fun i => q' ^ i * x i) := by
  constructor
  · intro hx
    refine ⟨?_, fun i hi => ?_, ?_⟩
    · have := hx.first
      simp only [pow_zero, one_mul, pow_one]
      linear_combination this + (x 0 - x 1) * h
    · have hr := hx.rows i hi
      have e1 : q' ^ (i + 2) * q ^ 2 = q' ^ i := by
        have := pow_mul_pow_eq_one q q' h 2
        calc q' ^ (i + 2) * q ^ 2 = q' ^ i * (q ^ 2 * q' ^ 2) := by ring
          _ = q' ^ i := by rw [this, mul_one]
      have e2 : q * q' ^ (i + 1) = q' ^ i := by
        calc q * q' ^ (i + 1) = q' ^ i * (q * q') := by ring
          _ = q' ^ i := by rw [h, mul_one]
      linear_combination q' ^ (i + 2) * hr + x (i + 1) * e2 - x (i + 1) * e1 + x i * e1
    · simp [hx.last]
  · intro hy
    refine ⟨?_, fun i hi => ?_, ?_⟩
    · have := hy.first
      simp only [pow_zero, one_mul, pow_one] at this
      linear_combination this - (x 0 - x 1) * h
    · have hr := hy.rows i hi
      beta_reduce at hr
      have f1 : q ^ (i + 2) * q' ^ (i + 1) = q := by
        calc q ^ (i + 2) * q' ^ (i + 1) = q * (q ^ (i + 1) * q' ^ (i + 1)) := by ring
          _ = q := by rw [pow_mul_pow_eq_one q q' h, mul_one]
      have f2 : q ^ (i + 2) * q' ^ (i + 2) = 1 := pow_mul_pow_eq_one q q' h _
      have f3 : q ^ (i + 2) * q' ^ i = q ^ 2 := by
        calc q ^ (i + 2) * q' ^ i = q ^ 2 * (q ^ i * q' ^ i) := by ring
          _ = q ^ 2 := by rw [pow_mul_pow_eq_one q q' h, mul_one]
      linear_combination q ^ (i + 2) * hr - (q + q') * x (i + 1) * f1 + x (i + 2) * f2
        + x i * f3 - x (i + 1) * h
    · have := hy.last
      beta_reduce at this
      have f : q ^ (n + 1) * q' ^ (n + 1) = 1 := pow_mul_pow_eq_one q q' h _
      linear_combination q ^ (n + 1) * this - x (n + 1) * f

/-- **All ways.** From a row of `n` places (weights `q^{n-1-i} q'^i`) to a row of `n + 1`
(weights `q^{n-j} q'^j`): the `n(n+1)` products add to `[n][n+1]`. -/
theorem all_ways (q q' : R) (n : ℕ) :
    ∑ i ∈ range n, ∑ j ∈ range (n + 1), (q ^ (n - 1 - i) * q' ^ i) * (q ^ (n + 1 - 1 - j) * q' ^ j) =
      qnum q q' n * qnum q q' (n + 1) := by
  rw [← wires_sum q q' n, ← wires_sum q q' (n + 1), sum_mul_sum]

/-- **Mirror in the row where the charge lands.** Place `i` of the row of `n` to place `n - i` of the
row of `n + 1` (in words: `i ↦ n + 2 - i`, counted from 1): weight `q'`, for every `i`. -/
theorem mirror_landing (q q' : R) (h : q * q' = 1) (n i : ℕ) (hi : i < n) :
    (q ^ (n - 1 - i) * q' ^ i) * (q ^ (n + 1 - 1 - (n - i)) * q' ^ (n - i)) = q' := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hi
  have e1 : i + k + 1 - 1 - i = k := by omega
  have e2 : i + k + 1 + 1 - 1 - (i + k + 1 - i) = i := by omega
  have e3 : i + k + 1 - i = k + 1 := by omega
  rw [e1, e2, e3]
  calc q ^ k * q' ^ i * (q ^ i * q' ^ (k + 1)) = (q ^ k * q' ^ k) * (q ^ i * q' ^ i) * q' := by ring
    _ = q' := by rw [pow_mul_pow_eq_one q q' h, pow_mul_pow_eq_one q q' h, one_mul, one_mul]

/-- **Mirror in the row the charge leaves.** Place `i` to place `n - 1 - i` (in words `i ↦ n + 1 - i`):
weight `q`, for every `i`. -/
theorem mirror_leaving (q q' : R) (h : q * q' = 1) (n i : ℕ) (hi : i < n) :
    (q ^ (n - 1 - i) * q' ^ i) * (q ^ (n + 1 - 1 - (n - 1 - i)) * q' ^ (n - 1 - i)) = q := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hi
  have e1 : i + k + 1 - 1 - i = k := by omega
  have e2 : i + k + 1 + 1 - 1 - k = i + 1 := by omega
  rw [e1, e2]
  calc q ^ k * q' ^ i * (q ^ (i + 1) * q' ^ k) = (q ^ k * q' ^ k) * (q ^ i * q' ^ i) * q := by ring
    _ = q := by rw [pow_mul_pow_eq_one q q' h, pow_mul_pow_eq_one q q' h, one_mul, one_mul]

end QOU.Electromagnetism.CircuitShares
