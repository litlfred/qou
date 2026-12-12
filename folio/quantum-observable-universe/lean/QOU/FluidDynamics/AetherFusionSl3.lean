import QOU.FluidDynamics.AetherFusionCited

/-!
# Aether fusion for `U_q(sl₃)`: fusion with the fundamental `V(1,0)` on q-Weyl dimensions

Ring-first, over an arbitrary commutative ring `K`. The inverse of `q` is written `t`, with the
hypothesis `q * t = 1`. There is no division, no fraction and no `Real`.

## Quantum dimensions of `U_q(sl₃)` in multiplied-out form

The q-Weyl dimension of the simple module `V(a,b)` is `[a+1][b+1][a+b+2] / [2]`. Multiplying
by `[2]` removes the division:

`D a b = qd a · qd b · qd (a+b+1) = [a+1][b+1][a+b+2]`,

where `qd n = [n+1]_q` is the `sl₂` quantum dimension of `AetherFusionCited`. We also write
`qint n = [n]_q`, with `qint 0 = 0` and `qint (n+1) = qd n`.

## Fusion with `V(1,0)`

`V(1,0) ⊗ V(a,b) = V(a+1,b) ⊕ V(a−1,b+1) ⊕ V(a,b−1)`, the last two present only when `a ≥ 1`,
resp. `b ≥ 1`. In D-form the three neighbours are

* `V(a+1,b)`:   `D (a+1) b`;
* `V(a−1,b+1)`: `[a][b+2][a+b+2] = qint a · qd (b+1) · qd (a+b+1)`;
* `V(a,b−1)`:   `[a+1][b][a+b+1] = qd a · qint b · qint (a+b+1)`;

so a missing neighbour at a wall is multiplied by `qint 0 = 0`.

* `sl3_fund_fusion`: the three neighbours sum to `[3] · D a b`, with `[3] = q² + 1 + t²`.
* `sl3_fund_defect`: the shunted graph operator `Σ_nb (D − D_nb) + m² D` acts on `D` by the
  scalar `deg + m² − [3]`.
* `sl3_fund_wall_sources`: with the shunt `m² = [3] − 3`, the source at `(a,b)` is
  `(deg − 3) · D a b`: zero in the bulk, `−D` on a wall, `−2D` at the corner.

The proof of `sl3_fund_fusion` is **hypothesis-free apart from `q t = 1`**: there is no
cancellation of `q − t`. Writing `P = qd a`, `R = qd b`, every term is a polynomial in
`P, R, q^(b+1), t^(a+1), t^(b+1)` by the splitting identity `qd_add` and the peeling identities;
the difference `LHS − RHS` is then the explicit combination
`(P² R q^(b+1) + P R² t^(a+1)) · (q t − 1) + t^(a+1) t^(b+1) P · ((q − t) R − (q^(b+1) − t^(b+1)))`,
and the second bracket vanishes by the closed form `(q − t)·qd n = q^(n+1) − t^(n+1)`
(`sub_mul_qd`), which is proved as an identity, not used as a division.
-/

namespace QOU.FluidDynamics.AetherFusionSl3

open QOU.FluidDynamics.AetherFusionCited

variable {K : Type*} [CommRing K]

/-! ## Auxiliary `sl₂` identities (no hypothesis on `q, t` unless stated) -/

/-- Peel the first term: `qd (n+1) = q^(n+1) + t · qd n`. No hypothesis on `q, t`. -/
theorem qd_succ' (q t : K) (n : ℕ) : qd q t (n + 1) = q ^ (n + 1) + t * qd q t n := by
  induction n with
  | zero => rw [qd_one, qd_zero]; ring
  | succ n ih =>
    have e1 := qd_succ q t (n + 1)
    have e2 := qd_succ q t n
    linear_combination e1 + q * ih - t * e2

/-- **Closed form without division.** `(q − t) · qd n = q^(n+1) − t^(n+1)`. No hypothesis on
`q, t`. -/
theorem sub_mul_qd (q t : K) (n : ℕ) : (q - t) * qd q t n = q ^ (n + 1) - t ^ (n + 1) := by
  have h1 := qd_succ q t n
  have h2 := qd_succ' q t n
  linear_combination h2 - h1

/-- The quantum integer `qint n = [n]_q`: `qint 0 = 0`, `qint (n+1) = qd n = [n+1]_q`. -/
def qint (q t : K) : ℕ → K
  | 0 => 0
  | n + 1 => qd q t n

@[simp] theorem qint_zero (q t : K) : qint q t 0 = 0 := rfl

@[simp] theorem qint_succ (q t : K) (n : ℕ) : qint q t (n + 1) = qd q t n := rfl

/-- `qint n = t · qd n − t^(n+1)`, given `q t = 1`. -/
theorem qint_eq {q t : K} (hqt : q * t = 1) (n : ℕ) :
    qint q t n = t * qd q t n - t ^ (n + 1) := by
  cases n with
  | zero => rw [qint_zero, qd_zero]; ring
  | succ n =>
    rw [qint_succ, qd_succ q t n]
    linear_combination (-qd q t n) * hqt

/-! ## The `sl₃` quantum dimensions and the fusion rule of `V(1,0)` -/

/-- `D a b = qd a · qd b · qd (a+b+1) = [a+1][b+1][a+b+2]`: `[2]` times the q-Weyl quantum
dimension of the `U_q(sl₃)`-module `V(a,b)`, multiplied out so that no division is needed. -/
def D (q t : K) (a b : ℕ) : K := qd q t a * qd q t b * qd q t (a + b + 1)

/-- **Fusion with the fundamental `V(1,0)` of `U_q(sl₃)`.** Given `q t = 1`, for all `a b`:

`D (a+1) b + [a][b+2][a+b+2] + [a+1][b][a+b+1] = [3] · D a b`, with `[3] = q² + 1 + t²`.

The three terms are the neighbours `V(a+1,b)`, `V(a−1,b+1)`, `V(a,b−1)`; at a wall the missing
neighbour carries the factor `qint 0 = 0`. The only hypothesis is `q t = 1`. -/
theorem sl3_fund_fusion {q t : K} (hqt : q * t = 1) (a b : ℕ) :
    D q t (a + 1) b + qint q t a * qd q t (b + 1) * qd q t (a + b + 1)
        + qd q t a * qint q t b * qint q t (a + b + 1)
      = (q ^ 2 + 1 + t ^ 2) * D q t a b := by
  unfold D
  have hcl := sub_mul_qd q t b
  rw [show a + 1 + b + 1 = (a + b + 1) + 1 by ring, qd_succ q t (a + b + 1),
    qint_eq hqt a, qint_eq hqt b, qint_eq hqt (a + b + 1), qd_succ q t a, qd_succ q t b,
    qd_add q t a b,
    show t ^ (a + b + 1 + 1) = t ^ (a + 1) * t ^ (b + 1) by ring]
  linear_combination
    (qd q t a ^ 2 * qd q t b * q ^ (b + 1) + qd q t a * qd q t b ^ 2 * t ^ (a + 1)) * hqt
      + t ^ (a + 1) * t ^ (b + 1) * qd q t a * hcl

/-! ## The shunted graph operator and its defect -/

/-- Degree of `V(a,b)` in the fusion graph of `V(1,0)`: the number of summands of
`V(1,0) ⊗ V(a,b)`, i.e. `1 + [a ≥ 1] + [b ≥ 1]`. -/
def deg (a b : ℕ) : ℕ := 1 + (if a = 0 then 0 else 1) + (if b = 0 then 0 else 1)

/-- The shunted operator `L + m²` on the fusion graph of `V(1,0)` with unit weights, applied to
the vector `D`: `Σ_{neighbours} (D a b − D_nb) + m² · D a b`, where the neighbours are
`V(a+1,b)` always, `V(a−1,b+1)` when `a ≥ 1` and `V(a,b−1)` when `b ≥ 1`. -/
def sl3Op (q t m2 : K) (a b : ℕ) : K :=
  (D q t a b - D q t (a + 1) b)
    + (if a = 0 then 0 else D q t a b - D q t (a - 1) (b + 1))
    + (if b = 0 then 0 else D q t a b - D q t a (b - 1))
    + m2 * D q t a b

/-- **Defect law for `V(1,0)`.** On the quantum dimensions, `L + m²` acts at `V(a,b)` by the
scalar `deg + m² − [3]`, given `q t = 1`. Proved from `sl3_fund_fusion`. -/
theorem sl3_fund_defect {q t : K} (hqt : q * t = 1) (m2 : K) (a b : ℕ) :
    sl3Op q t m2 a b = ((deg a b : K) + m2 - (q ^ 2 + 1 + t ^ 2)) * D q t a b := by
  have hf := sl3_fund_fusion hqt a b
  unfold sl3Op deg
  cases a <;> cases b <;>
    simp only [D, qint_zero, qint_succ, zero_mul, mul_zero, add_zero, if_true,
      Nat.succ_ne_zero, if_false, Nat.add_sub_cancel] at hf ⊢ <;>
    push_cast <;> ring_nf at hf ⊢ <;> linear_combination (-1 : K) * hf

/-! ## The forced shunt `[3] − 3` and the wall sources -/

/-- **Wall sources of `V(1,0)`.** With the shunt `m² = [3] − 3 = q² − 2 + t²`, the source at
`V(a,b)` is `(deg − 3) · D a b`. -/
theorem sl3_fund_wall_sources {q t : K} (hqt : q * t = 1) (a b : ℕ) :
    sl3Op q t (q ^ 2 - 2 + t ^ 2) a b = ((deg a b : K) - 3) * D q t a b := by
  rw [sl3_fund_defect hqt]
  ring

/-- The bulk (`a, b ≥ 1`) is source-free under the shunt `[3] − 3`. -/
theorem sl3_fund_bulk {q t : K} (hqt : q * t = 1) (a b : ℕ) :
    sl3Op q t (q ^ 2 - 2 + t ^ 2) (a + 1) (b + 1) = 0 := by
  rw [sl3_fund_wall_sources hqt]
  norm_num [deg]

/-- A vertex on the wall `b = 0` with `a ≥ 1` carries `−D`. -/
theorem sl3_fund_wall_a {q t : K} (hqt : q * t = 1) (a : ℕ) :
    sl3Op q t (q ^ 2 - 2 + t ^ 2) (a + 1) 0 = -D q t (a + 1) 0 := by
  rw [sl3_fund_wall_sources hqt]
  norm_num [deg]

/-- A vertex on the wall `a = 0` with `b ≥ 1` carries `−D`. -/
theorem sl3_fund_wall_b {q t : K} (hqt : q * t = 1) (b : ℕ) :
    sl3Op q t (q ^ 2 - 2 + t ^ 2) 0 (b + 1) = -D q t 0 (b + 1) := by
  rw [sl3_fund_wall_sources hqt]
  norm_num [deg]

/-- The corner `V(0,0)` carries `−2D`. -/
theorem sl3_fund_corner {q t : K} (hqt : q * t = 1) :
    sl3Op q t (q ^ 2 - 2 + t ^ 2) 0 0 = -2 * D q t 0 0 := by
  rw [sl3_fund_wall_sources hqt]
  norm_num [deg]

end QOU.FluidDynamics.AetherFusionSl3
