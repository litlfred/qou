import Mathlib.Tactic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Data.Rat.Defs

/-!
# The Frobenius Casimir of `H_3(q)` and its Markov trace

Standalone file (namespace `QOU.MassCore.H3FrobeniusCasimir`).

Conventions (repo `jones-markov-trace.md`):
* `σ_i² = h σ_i + 1` with `h = q - q⁻¹` (eigenvalues `q`, `-q⁻¹`);
* Ocneanu / Markov trace `tr^z`: `tr 1 = 1`, `tr (x σ_2) = z tr x` for `x ∈ H_2`;
* convention D: `z_D = q³/(q²+1)`.

`H_3(q)` over a commutative ring `K`, with `q` a unit, is modelled by its left regular representation on
`K⁶` with basis `T_w`, `w ∈ S_3`, ordered
`[1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁]`.  Left multiplication by `σ₁`, `σ₂` is the
standard rule `T_s T_w = T_{sw}` (if `ℓ(sw) > ℓ(w)`), `= h T_w + T_{sw}` (else).

Main results:
* `sigma1_quad`, `sigma2_quad`, `braid`: the Hecke relations hold for the maps.
* `tr_comm`, `tr_markov`: `tr^z` is a trace with the Markov property.
* `casimir_coords`: the Casimir (handle) element of the canonical symmetrising
  form `τ₀(T_w) = δ_{w,1}`, `C₀ = Σ_w T_w T_{w⁻¹}`, in coordinates.
* `casimir_central`: `C₀` commutes with `σ₁, σ₂`.
* `tr_casimir`: `tr^z(C₀)` as an explicit Laurent polynomial in `(q, z)`.
* `tr_casimir_D`: `tr^{z_D}(C₀) = [3]-type closed form`.
* `tr_casimir_D_ne`: it is **not** `2 + 1/[2]_q` (at `q = 1`, `K = ℚ`).
* `markov_weights`: `tr^z = Σ_λ y_λ(z) χ_λ` with explicit `y_λ`, and
  `y_{(1,1,1)}(z_D) = 0`.
* `inv_qdim_sum_three`: `Σ_{λ ⊢ 3} 1/dim_q λ = 2 + 1/[2]_q` (q-hook dims
  `1, [2]_q, 1`), and the D-surviving sum is `1 + 1/[2]_q`.

## Base ring (§7c)

`K` is any commutative ring and every `1/x` is `inv x := Ring.inverse x`, the inverse of a unit.
The hypotheses say which of `q`, `q² + 1`, `q⁴ + q² + 1` are units, and each theorem asks only for
those that it inverts; over a field they say that these elements are not zero. The one statement
over `ℚ` is the value at `q = 1` that refutes `tr^z(C₀) = 2 + 1/[2]_q`.
-/

namespace QOU.MassCore.H3FrobeniusCasimir

set_option maxHeartbeats 1000000

variable {K : Type*} [CommRing K]

/-- The inverse of a unit of a ring (`0` when the element is not a unit). -/
local notation "inv" => Ring.inverse

/-- coordinates of an element of `H_3(q)` in the basis
`[1, σ₁, σ₂, σ₁σ₂, σ₂σ₁, σ₁σ₂σ₁]`. -/
abbrev V (K : Type*) := Fin 6 → K

/-- `h = q - q⁻¹`. -/
noncomputable def hh (q : K) : K := q - inv q

/-- left multiplication by `σ₁`. -/
noncomputable def L1 (q : K) (x : V K) : V K :=
  ![x 1, x 0 + hh q * x 1, x 3, x 2 + hh q * x 3, x 5, x 4 + hh q * x 5]

/-- left multiplication by `σ₂`. -/
noncomputable def L2 (q : K) (x : V K) : V K :=
  ![x 2, x 4, x 0 + hh q * x 2, x 5, x 1 + hh q * x 4, x 3 + hh q * x 5]

/-- left multiplication by the basis element `T_w`, `w` indexed by `Fin 6`. -/
noncomputable def LT (q : K) : Fin 6 → V K → V K
  | 0 => id
  | 1 => L1 q
  | 2 => L2 q
  | 3 => fun x => L1 q (L2 q x)
  | 4 => fun x => L2 q (L1 q x)
  | 5 => fun x => L1 q (L2 q (L1 q x))

theorem inv_two {q : K} (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    IsUnit (q + inv q) ∧ inv (q + inv q) = q * inv (q ^ 2 + 1) := by
  have h := Ring.mul_inverse_cancel q hq
  have h' := Ring.mul_inverse_cancel _ h2
  have key : (q + inv q) * (q * inv (q ^ 2 + 1)) = 1 := by grind
  have hu : IsUnit (q + inv q) := isUnit_iff_exists_inv.2 ⟨_, key⟩
  refine ⟨hu, ?_⟩
  have h'' := Ring.mul_inverse_cancel _ hu
  calc inv (q + inv q) = inv (q + inv q) * ((q + inv q) * (q * inv (q ^ 2 + 1))) := by
        rw [key, mul_one]
    _ = q * inv (q ^ 2 + 1) := by rw [← mul_assoc, mul_comm (inv _), h'', one_mul]

/-- basis vector. -/
def b (i : Fin 6) : V K := Pi.single i 1

/-- the algebra product `x * y = Σ_w x_w T_w y`. -/
noncomputable def mul (q : K) (x y : V K) : V K := ∑ i : Fin 6, x i • LT q i y

/-- index of `w⁻¹`. -/
def invIdx : Fin 6 → Fin 6
  | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 4 | 4 => 3 | 5 => 5

/-- values `tr^z(T_w)` of the Ocneanu trace. -/
noncomputable def tval (q z : K) : Fin 6 → K := ![1, z, z, z ^ 2, z ^ 2, hh q * z ^ 2 + z]

/-- the Ocneanu/Markov trace with parameter `z`. -/
noncomputable def tr (q z : K) (x : V K) : K := ∑ i : Fin 6, x i * tval q z i

/-- convention D. -/
noncomputable def zD (q : K) : K := q ^ 3 * inv (q ^ 2 + 1)

/-! ### Hecke relations -/

theorem sigma1_quad (q : K) (x : V K) :
    L1 q (L1 q x) = hh q • L1 q x + x := by
  funext i; fin_cases i <;> simp [L1] <;> ring

theorem sigma2_quad (q : K) (x : V K) :
    L2 q (L2 q x) = hh q • L2 q x + x := by
  funext i; fin_cases i <;> simp [L2] <;> ring

theorem braid (q : K) (x : V K) :
    L1 q (L2 q (L1 q x)) = L2 q (L1 q (L2 q x)) := by
  funext i; fin_cases i <;> simp [L1, L2] <;> ring

/-- the basis vectors multiply as expected: `T_w · 1 = T_w` (sanity check). -/
theorem LT_one (q : K) (i : Fin 6) : LT q i (b 0) = b i := by
  fin_cases i <;> funext j <;> fin_cases j <;> simp [LT, L1, L2, b]

/-! ### The trace -/

theorem mul_b (q : K) (i : Fin 6) (y : V K) : mul q (b i) y = LT q i y := by
  unfold mul b
  rw [Finset.sum_eq_single i]
  · simp
  · intro j _ hj; simp [hj]
  · simp

/-- `tr^z` is a trace on basis elements: `tr(T_v T_w) = tr(T_w T_v)`. -/
theorem tr_comm (q z : K) (i j : Fin 6) :
    tr q z (mul q (b i) (b j)) = tr q z (mul q (b j) (b i)) := by
  rw [mul_b, mul_b]
  fin_cases i <;> fin_cases j <;>
    simp [tr, b, Fin.sum_univ_succ, LT, L1, L2, tval, Pi.single_apply] <;> ring

/-- Markov property: `tr(x σ₂) = z tr(x)` for `x ∈ H_2 = span{1, σ₁}`. -/
theorem tr_markov (q z a c : K) :
    tr q z (mul q (a • b 0 + c • b 1) (b 2)) = z * tr q z (a • b 0 + c • b 1) := by
  simp [tr, mul, b, Fin.sum_univ_succ, LT, L1, L2, tval, Pi.single_apply]; ring

/-- `T_{w⁻¹}` is the `τ₀`-dual basis: `τ₀(T_v T_{w⁻¹}) = δ_{v,w}`
(`τ₀` = coefficient of `T_1`). -/
theorem tau0_dual (q : K) (i j : Fin 6) :
    (mul q (b i) (b (invIdx j))) 0 = if i = j then 1 else 0 := by
  rw [mul_b]
  fin_cases i <;> fin_cases j <;>
    simp [b, LT, L1, L2, invIdx, hh]

/-! ### The Casimir element of `(H_3, τ₀)` -/

/-- `C₀ = Σ_w T_w T_{w⁻¹}`. -/
noncomputable def C0 (q : K) : V K := ∑ i : Fin 6, mul q (b i) (b (invIdx i))

theorem casimir_coords (q : K) :
    C0 q = ![6, 3 * hh q, 3 * hh q, hh q ^ 2, hh q ^ 2, hh q ^ 3 + 3 * hh q] := by
  funext j; fin_cases j <;>
    simp [C0, mul, b, Fin.sum_univ_succ, LT, L1, L2, invIdx, Pi.single_apply] <;> ring

theorem casimir_central (q : K) :
    mul q (b 1) (C0 q) = mul q (C0 q) (b 1) ∧
    mul q (b 2) (C0 q) = mul q (C0 q) (b 2) := by
  rw [casimir_coords]
  constructor <;> funext j <;> fin_cases j <;>
    simp [mul, b, Fin.sum_univ_succ, LT, L1, L2, Pi.single_apply] <;> ring

/-- **Markov trace of the Frobenius Casimir, generic `z`.** -/
theorem tr_casimir (q z : K) (hq : IsUnit q) :
    tr q z (C0 q) =
      (q ^ 8 * z ^ 2 + q ^ 7 * z + q ^ 6 * z ^ 2 + 6 * q ^ 5 * z - 4 * q ^ 4 * z ^ 2
        + 6 * q ^ 4 - 6 * q ^ 3 * z + q ^ 2 * z ^ 2 - q * z + z ^ 2) * inv q ^ 4 := by
  have h := Ring.mul_inverse_cancel q hq
  rw [casimir_coords]
  simp [tr, Fin.sum_univ_succ, tval, hh]
  grind

/-- **Markov trace of the Frobenius Casimir, convention D.** -/
theorem tr_casimir_D (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tr q (zD q) (C0 q) =
      (q ^ 4 + q ^ 2 + 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 5) * inv (q ^ 2 + 1) ^ 2 := by
  have h := Ring.mul_inverse_cancel q hq
  have h2' := Ring.mul_inverse_cancel _ h2
  rw [tr_casimir q _ hq, zD]
  grind

/-- Difference from the claimed value `2 + 1/[2]_q`, as a rational function. -/
theorem tr_casimir_D_sub (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    tr q (zD q) (C0 q) - (2 + inv (q + inv q)) =
      (q ^ 10 + 2 * q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 - q ^ 3 + 2 * q ^ 2 - q + 3)
        * inv (q ^ 2 + 1) ^ 2 := by
  have h2' := Ring.mul_inverse_cancel _ h2
  rw [tr_casimir_D q hq h2, (inv_two hq h2).2]
  grind

/-- The identity `tr_M(C_Frob) = 2 + 1/[2]_q` fails for the Frobenius Casimir:
at `q = 1` over `ℚ` the trace is `6` for every `z` (group algebra `ℚ[S₃]`,
where `C₀ = 6·1`), while `2 + 1/[2]_1 = 5/2`. -/
theorem tr_casimir_q1 (z : ℚ) : tr 1 z (C0 1) = 6 := by
  rw [tr_casimir 1 z isUnit_one, Ring.inverse_one]; ring

theorem tr_casimir_D_ne :
    tr (1 : ℚ) (zD 1) (C0 1) ≠ 2 + inv ((1 : ℚ) + inv (1 : ℚ)) := by
  rw [tr_casimir_q1, Ring.inverse_one, Ring.inverse_eq_inv']; norm_num

/-! ### Markov weights and the convention-D row cap -/

/-- characters of the three irreducibles on the basis `T_w`. -/
def chiTriv (q : K) : Fin 6 → K := ![1, q, q, q ^ 2, q ^ 2, q ^ 3]
noncomputable def chiSign (q : K) : Fin 6 → K := ![1, -inv q, -inv q, inv q ^ 2, inv q ^ 2, -inv q ^ 3]
noncomputable def chiRefl (q : K) : Fin 6 → K := ![2, hh q, hh q, -1, -1, 0]

/-- `[3]_q`-type denominator `(q²+q+1)(q²-q+1) = q⁴+q²+1`. -/
def d3 (q : K) : K := q ^ 4 + q ^ 2 + 1

noncomputable def yTriv (q z : K) : K := (q * z + 1) * (q ^ 3 * z + q * z + 1) * (inv (q ^ 2 + 1) * inv (d3 q))
noncomputable def yRefl (q z : K) : K := q * (q - z) * (q * z + 1) * inv (d3 q)
noncomputable def ySign (q z : K) : K :=
  q ^ 2 * (z - q) * (q ^ 2 * z + z - q ^ 3) * (inv (q ^ 2 + 1) * inv (d3 q))

/-- `tr^z = y_(3) χ_(3) + y_(2,1) χ_(2,1) + y_(1,1,1) χ_(1,1,1)` on every basis element. -/
theorem markov_weights (q z : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q))
    (i : Fin 6) :
    tval q z i = yTriv q z * chiTriv q i + yRefl q z * chiRefl q i + ySign q z * chiSign q i := by
  have h := Ring.mul_inverse_cancel q hq
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' : (q ^ 4 + q ^ 2 + 1) * inv (d3 q) = 1 := Ring.mul_inverse_cancel _ h3
  fin_cases i <;>
    simp [tval, yTriv, yRefl, ySign, chiTriv, chiRefl, chiSign, hh] <;> grind

/-- Convention D kills the sign block: `y_(1,1,1)(z_D) = 0`. -/
theorem ySign_D (q : K) (h2 : IsUnit (q ^ 2 + 1)) : ySign q (zD q) = 0 := by
  have h2' := Ring.mul_inverse_cancel _ h2
  have : q ^ 2 * zD q + zD q - q ^ 3 = 0 := by
    unfold zD; linear_combination q ^ 3 * h2'
  simp [ySign, this]

theorem yTriv_D (q : K) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) :
    yTriv q (zD q) = (q ^ 4 + 1) * inv (q ^ 2 + 1) ^ 2 := by
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' : (q ^ 4 + q ^ 2 + 1) * inv (d3 q) = 1 := Ring.mul_inverse_cancel _ h3
  simp only [yTriv, zD]; grind

theorem yRefl_D (q : K) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) :
    yRefl q (zD q) = q ^ 2 * inv (q ^ 2 + 1) ^ 2 := by
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' : (q ^ 4 + q ^ 2 + 1) * inv (d3 q) = 1 := Ring.mul_inverse_cancel _ h3
  simp only [yRefl, zD]; grind

/-- Consistency: `tr^z(C₀) = Σ_λ c_λ d_λ · d_λ y_λ(z)` with Schur elements
`c_(3) = (q²+1)d3`, `c_(2,1) = d3/q²`, `c_(1,1,1) = (q²+1)d3/q⁶` (so `C₀` acts on
the block `λ` by `c_λ d_λ`). -/
theorem tr_casimir_blocks (q z : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (d3 q)) :
    tr q z (C0 q) =
      (q ^ 2 + 1) * d3 q * yTriv q z + (d3 q * inv q ^ 2) * 4 * yRefl q z
        + ((q ^ 2 + 1) * d3 q * inv q ^ 6) * ySign q z := by
  have h := Ring.mul_inverse_cancel q hq
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' := Ring.mul_inverse_cancel _ h3
  have e1 : (q ^ 2 + 1) * d3 q * yTriv q z = (q * z + 1) * (q ^ 3 * z + q * z + 1) := by
    unfold yTriv
    linear_combination (q * z + 1) * (q ^ 3 * z + q * z + 1) * (d3 q * inv (d3 q) * h2' + h3')
  have e2 : d3 q * yRefl q z = q * (q - z) * (q * z + 1) := by
    unfold yRefl; linear_combination q * (q - z) * (q * z + 1) * h3'
  have e3 : (q ^ 2 + 1) * d3 q * ySign q z = q ^ 2 * (z - q) * (q ^ 2 * z + z - q ^ 3) := by
    unfold ySign
    linear_combination q ^ 2 * (z - q) * (q ^ 2 * z + z - q ^ 3) * (d3 q * inv (d3 q) * h2' + h3')
  rw [tr_casimir q z hq, e1, show d3 q * inv q ^ 2 * 4 * yRefl q z
      = inv q ^ 2 * 4 * (d3 q * yRefl q z) by ring, e2,
    show (q ^ 2 + 1) * d3 q * inv q ^ 6 * ySign q z
      = inv q ^ 6 * ((q ^ 2 + 1) * d3 q * ySign q z) by ring, e3]
  clear e1 e2 e3 h2' h3' h2 h3
  grind

/-! ### Schur elements of the canonical form and the inverse-q-dimension sum -/

/-- `τ₀(T_w) = δ_{w,1}`. -/
def tau0val : Fin 6 → K := ![1, 0, 0, 0, 0, 0]

/-- Schur elements of `τ₀`: `τ₀ = Σ_λ χ_λ / c_λ` with
`c_(3) = (q²+1)d3 = q³[3]_q!`, `c_(2,1) = d3/q² = [3]_q`, `c_(1,1,1) = (q²+1)d3/q⁶ = q⁻³[3]_q!`,
i.e. `c_λ = q^{κ(λ)} ∏_{hooks} [h]_q` (`κ` = content sum). -/
theorem tau0_schur (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) (i : Fin 6) :
    tau0val i = chiTriv q i * (inv (q ^ 2 + 1) * inv (d3 q)) + chiRefl q i * q ^ 2 * inv (d3 q)
      + chiSign q i * q ^ 6 * (inv (q ^ 2 + 1) * inv (d3 q)) := by
  have h := Ring.mul_inverse_cancel q hq
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' : (q ^ 4 + q ^ 2 + 1) * inv (d3 q) = 1 := Ring.mul_inverse_cancel _ h3
  fin_cases i <;>
    simp [tau0val, chiTriv, chiRefl, chiSign, hh] <;> grind

/-- The honest Frobenius reading of `Σ_{λ ⊢ 3} 1/dim_q λ`: it is
`Σ_λ q^{-κ(λ)} c_λ / [3]_q!`, the sum of the bar-symmetrised Schur elements of
the canonical form divided by `[3]_q! = [2]_q [3]_q`; equivalently
`dim_q λ = [3]_q! / (q^{-κ(λ)} c_λ)` is the balanced generic degree.  Stated with
`[2]_q = q + q⁻¹`, `[3]_q = d3/q²`. -/
theorem inv_qdim_eq_schur_sum (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (d3 q)) :
    (inv q ^ 3 * ((q ^ 2 + 1) * d3 q) + d3 q * inv q ^ 2 + q ^ 3 * ((q ^ 2 + 1) * d3 q * inv q ^ 6))
        * (inv (q + inv q) * (q ^ 2 * inv (d3 q)))
      = 2 + inv (q + inv q) := by
  have h := Ring.mul_inverse_cancel q hq
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' := Ring.mul_inverse_cancel _ h3
  rw [(inv_two hq h2).2]
  grind

/-! ### The inverse-q-dimension sum -/

/-- `Σ_{λ ⊢ 3} 1/dim_q λ` with q-hook dimensions `dim_q(3) = dim_q(1,1,1) = 1`,
`dim_q(2,1) = [2]_q = q + q⁻¹`. -/
theorem inv_qdim_sum_three (q : K) :
    inv 1 + inv (q + inv q) + inv 1 = 2 + inv (q + inv q) := by
  rw [Ring.inverse_one]; ring

/-- Under convention D only `(3)` and `(2,1)` survive. -/
theorem inv_qdim_sum_three_D (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) :
    inv 1 + inv (q + inv q) = (q ^ 2 + q + 1) * inv (q ^ 2 + 1) := by
  have h2' := Ring.mul_inverse_cancel _ h2
  rw [(inv_two hq h2).2, Ring.inverse_one]; grind

/-- The tautology behind the repo's `C_{dim_q}`: whatever the invertible block
traces `t_λ`, the central element `Σ_λ e_λ / (dim_q λ · t_λ)` has trace
`Σ_λ 1/dim_q λ`.  No property of the Frobenius structure is used. -/
theorem cdimq_tautology {ι : Type*} [Fintype ι] (dq t : ι → K) (ht : ∀ i, IsUnit (t i)) :
    ∑ i, inv (dq i * t i) * t i = ∑ i, inv (dq i) := by
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Ring.mul_inverse_rev, mul_right_comm, Ring.inverse_mul_cancel _ (ht i), one_mul]

/-! ### The model is an associative algebra, and the blocks

`(K⁶, mul)` is associative with unit `b 0`, so with the relations above it is the algebra
`H_3(q)`. The three blocks are given by the two characters `σᵢ ↦ q`, `σᵢ ↦ -q⁻¹` and by the
two-dimensional representation `r₁(x, y) = (-q⁻¹ x + y, q y)`, `r₂(x, y) = (q x, x - q⁻¹ y)`. -/

theorem mul_L1 (q : K) (x y : V K) : mul q (L1 q x) y = L1 q (mul q x y) := by
  funext j; fin_cases j <;>
    simp [mul, Fin.sum_univ_succ, LT, L1, L2] <;> ring

theorem mul_L2 (q : K) (x y : V K) : mul q (L2 q x) y = L2 q (mul q x y) := by
  funext j; fin_cases j <;>
    simp [mul, Fin.sum_univ_succ, LT, L1, L2] <;> ring

theorem mul_LT (q : K) (i : Fin 6) (x y : V K) : mul q (LT q i x) y = LT q i (mul q x y) := by
  fin_cases i <;> simp [LT, mul_L1, mul_L2]

/-- **The product is associative.** -/
theorem mul_assoc' (q : K) (x y w : V K) : mul q (mul q x y) w = mul q x (mul q y w) := by
  have hadd : ∀ (f : Fin 6 → V K), mul q (∑ i, f i) w = ∑ i, mul q (f i) w := fun f => by
    simp only [mul, Finset.sum_apply, Finset.sum_smul]; exact Finset.sum_comm
  have hsmul : ∀ (c : K) (a : V K), mul q (c • a) w = c • mul q a w := fun c a => by
    simp only [mul, Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum]
  conv_lhs => rw [show mul q x y = ∑ i : Fin 6, x i • LT q i y from rfl, hadd]
  simp only [hsmul, mul_LT]
  rfl

theorem one_mul' (q : K) (x : V K) : mul q (b 0) x = x := by rw [mul_b]; rfl

theorem mul_one' (q : K) (x : V K) : mul q x (b 0) = x := by
  funext j; fin_cases j <;> simp [mul, b, Fin.sum_univ_succ, LT, L1, L2, Pi.single_apply]

/-- The first generator on the two-dimensional block. -/
noncomputable def r1 (q : K) (v : K × K) : K × K := (-inv q * v.1 + v.2, q * v.2)
/-- The second generator on the two-dimensional block. -/
noncomputable def r2 (q : K) (v : K × K) : K × K := (q * v.1, v.1 - inv q * v.2)

/-- `T_w` on the two-dimensional block. -/
noncomputable def rT (q : K) : Fin 6 → K × K → K × K
  | 0 => id
  | 1 => r1 q
  | 2 => r2 q
  | 3 => fun v => r1 q (r2 q v)
  | 4 => fun v => r2 q (r1 q v)
  | 5 => fun v => r1 q (r2 q (r1 q v))

/-- The action of an element of `H_3(q)` on the block `(2,1)`. -/
noncomputable def actRefl (q : K) (x : V K) (v : K × K) : K × K := ∑ i : Fin 6, x i • rT q i v

/-- The action on a one-dimensional block with values `χ` on the basis. -/
def evalChar (χ : Fin 6 → K) (x : V K) : K := ∑ i : Fin 6, x i * χ i

theorem actRefl_L1 (q : K) (hq : IsUnit q) (x : V K) (v : K × K) :
    actRefl q (L1 q x) v = r1 q (actRefl q x v) := by
  have h := Ring.mul_inverse_cancel q hq
  ext <;> simp [actRefl, Fin.sum_univ_succ, rT, r1, r2, L1, hh]
  · linear_combination (-(x 1 * v.1) + v.1 * x 5 * q * inv q - v.1 * q * x 3 - q * v.2 * x 5) * h
  · linear_combination (-(x 1 * v.2) + x 5 * v.2 * (q * inv q - 1) + v.2 * inv q * x 3 - x 3 * v.1
      + inv q * v.1 * x 5) * h

theorem actRefl_L2 (q : K) (hq : IsUnit q) (x : V K) (v : K × K) :
    actRefl q (L2 q x) v = r2 q (actRefl q x v) := by
  have h := Ring.mul_inverse_cancel q hq
  ext <;> simp [actRefl, Fin.sum_univ_succ, rT, r1, r2, L2, hh]
  · linear_combination (-(x 2 * v.1) + v.1 * x 4 * inv q - v.1 * x 5 + v.1 * x 3 * (inv q + q)
      - v.1 * x 5 * inv q ^ 2 - x 4 * v.2 - v.2 * x 3 + 2 * v.2 * x 5 * inv q) * h
  · linear_combination (-(x 2 * v.2) - v.2 * x 4 * q + v.2 * x 5 - v.2 * x 3 * (inv q + q)
      - v.2 * x 5 * q ^ 2 + v.1 * x 3 - v.1 * x 5 * inv q - v.1 * x 5 * q) * h

theorem actRefl_LT (q : K) (hq : IsUnit q) (i : Fin 6) (x : V K) (v : K × K) :
    actRefl q (LT q i x) v = rT q i (actRefl q x v) := by
  fin_cases i <;> simp [LT, rT, actRefl_L1 q hq, actRefl_L2 q hq]

/-- **The block `(2,1)` is a module**: `(xy)·v = x·(y·v)`. -/
theorem actRefl_mul (q : K) (hq : IsUnit q) (x y : V K) (v : K × K) :
    actRefl q (mul q x y) v = actRefl q x (actRefl q y v) := by
  have hadd : ∀ (f : Fin 6 → V K), actRefl q (∑ i, f i) v = ∑ i, actRefl q (f i) v := fun f => by
    simp only [actRefl, Finset.sum_apply, Finset.sum_smul]; exact Finset.sum_comm
  have hsmul : ∀ (c : K) (a : V K), actRefl q (c • a) v = c • actRefl q a v := fun c a => by
    simp only [actRefl, Pi.smul_apply, smul_eq_mul, mul_smul, Finset.smul_sum]
  conv_lhs => rw [show mul q x y = ∑ i : Fin 6, x i • LT q i y from rfl, hadd]
  simp only [hsmul, actRefl_LT q hq]
  rfl

/-- **The Casimir on the block `(3)`** is `c_(3) d_(3) = (q²+1)(q⁴+q²+1) = q³[3]_q!`. -/
theorem casimir_triv (q : K) (hq : IsUnit q) :
    evalChar (chiTriv q) (C0 q) = (q ^ 2 + 1) * d3 q := by
  have h := Ring.mul_inverse_cancel q hq
  rw [casimir_coords]
  simp [evalChar, Fin.sum_univ_succ, chiTriv, hh, d3]
  grind

/-- **The Casimir on the block `(1³)`** is `c_(1³) d_(1³) = q⁻³[3]_q!`. -/
theorem casimir_sign (q : K) (hq : IsUnit q) :
    evalChar (chiSign q) (C0 q) = (q ^ 2 + 1) * d3 q * inv q ^ 6 := by
  have h := Ring.mul_inverse_cancel q hq
  rw [casimir_coords]
  simp [evalChar, Fin.sum_univ_succ, chiSign, hh, d3]
  grind

/-- **The Casimir on the block `(2,1)`** is the scalar `c_(2,1) d_(2,1) = 2 [3]_q`. -/
theorem casimir_refl (q : K) (hq : IsUnit q) (v : K × K) :
    actRefl q (C0 q) v = (d3 q * inv q ^ 2 * 2) • v := by
  have h := Ring.mul_inverse_cancel q hq
  rw [casimir_coords]
  ext <;> simp [actRefl, Fin.sum_univ_succ, rT, r1, r2, hh, d3] <;> grind

/-! ### The two characters and the block idempotents -/

/-- A character on a one-dimensional block is multiplicative as soon as each generator acts by a
scalar on the left. -/
theorem evalChar_mul (q : K) (χ : Fin 6 → K) (h0 : χ 0 = 1) (h3 : χ 3 = χ 1 * χ 2)
    (h4 : χ 4 = χ 2 * χ 1) (h5 : χ 5 = χ 1 * (χ 2 * χ 1))
    (e1 : ∀ x, evalChar χ (L1 q x) = χ 1 * evalChar χ x)
    (e2 : ∀ x, evalChar χ (L2 q x) = χ 2 * evalChar χ x) (x y : V K) :
    evalChar χ (mul q x y) = evalChar χ x * evalChar χ y := by
  have hT : ∀ i, evalChar χ (LT q i y) = χ i * evalChar χ y := by
    intro i
    fin_cases i
    · change evalChar χ y = χ 0 * _; rw [h0, one_mul]
    · exact e1 y
    · exact e2 y
    · change evalChar χ (L1 q (L2 q y)) = χ 3 * _; rw [e1, e2, h3, mul_assoc]
    · change evalChar χ (L2 q (L1 q y)) = χ 4 * _; rw [e2, e1, h4, mul_assoc]
    · change evalChar χ (L1 q (L2 q (L1 q y))) = χ 5 * _; rw [e1, e2, e1, h5]; ring
  have hl : evalChar χ (mul q x y) = ∑ i, x i * evalChar χ (LT q i y) := by
    simp only [evalChar, mul, Finset.sum_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_mul,
      Finset.mul_sum]
    rw [Finset.sum_comm]
    exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring
  rw [hl]
  simp only [hT]
  rw [show evalChar χ x = ∑ i, x i * χ i from rfl, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => by ring

theorem evalChar_triv_mul (q : K) (hq : IsUnit q) (x y : V K) :
    evalChar (chiTriv q) (mul q x y) = evalChar (chiTriv q) x * evalChar (chiTriv q) y := by
  have h := Ring.mul_inverse_cancel q hq
  refine evalChar_mul q _ rfl ?_ ?_ ?_ (fun x => ?_) (fun x => ?_) x y <;>
    simp [evalChar, Fin.sum_univ_succ, chiTriv, L1, L2, hh] <;> grind

theorem evalChar_sign_mul (q : K) (hq : IsUnit q) (x y : V K) :
    evalChar (chiSign q) (mul q x y) = evalChar (chiSign q) x * evalChar (chiSign q) y := by
  have h := Ring.mul_inverse_cancel q hq
  refine evalChar_mul q _ rfl ?_ ?_ ?_ (fun x => ?_) (fun x => ?_) x y <;>
    simp [evalChar, Fin.sum_univ_succ, chiSign, L1, L2, hh] <;> grind

/-- The central element `s ∑_w χ(T_w) T_{w⁻¹}`; for `s = 1/c_λ` it is the block idempotent `e_λ`. -/
def blockElt (s : K) (χ : Fin 6 → K) : V K := fun j => s * χ (invIdx j)

/-- `e_(3)`. -/
noncomputable def eTriv (q : K) : V K := blockElt (inv (q ^ 2 + 1) * inv (d3 q)) (chiTriv q)
/-- `e_(2,1)`. -/
noncomputable def eRefl (q : K) : V K := blockElt (q ^ 2 * inv (d3 q)) (chiRefl q)
/-- `e_(1³)`. -/
noncomputable def eSign (q : K) : V K :=
  blockElt (q ^ 6 * (inv (q ^ 2 + 1) * inv (d3 q))) (chiSign q)

/-- **The Casimir is central.** -/
theorem casimir_central_all (q : K) (x : V K) : mul q x (C0 q) = mul q (C0 q) x := by
  rw [casimir_coords]
  funext j; fin_cases j <;> simp [mul, Fin.sum_univ_succ, LT, L1, L2] <;> ring

theorem blockElt_central (q : K) (hq : IsUnit q) (x : V K) :
    mul q x (eTriv q) = mul q (eTriv q) x ∧ mul q x (eRefl q) = mul q (eRefl q) x ∧
      mul q x (eSign q) = mul q (eSign q) x := by
  have h := Ring.mul_inverse_cancel q hq
  refine ⟨?_, ?_, ?_⟩ <;> funext j <;> fin_cases j <;>
    simp [mul, eTriv, eRefl, eSign, blockElt, invIdx, chiTriv, chiRefl, chiSign,
      Fin.sum_univ_succ, LT, L1, L2, hh] <;> grind

theorem blockElt_sum (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) :
    eTriv q + eRefl q + eSign q = b 0 := by
  funext j
  have h := tau0_schur q hq h2 h3 (invIdx j)
  have hj : tau0val (K := K) (invIdx j) = b 0 j := by
    fin_cases j <;> simp [tau0val, invIdx, b]
  rw [← hj, h]
  simp only [eTriv, eRefl, eSign, blockElt, Pi.add_apply]; ring

/-- The trace of the block idempotents is `d_λ y_λ(z)`. -/
theorem tr_blockElt (q z : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) :
    tr q z (eTriv q) = yTriv q z ∧ tr q z (eRefl q) = 2 * yRefl q z ∧
      tr q z (eSign q) = ySign q z := by
  have h := Ring.mul_inverse_cancel q hq
  refine ⟨?_, ?_, ?_⟩
  · simp [tr, eTriv, blockElt, invIdx, chiTriv, tval, Fin.sum_univ_succ, yTriv, hh]
    grind
  · simp [tr, eRefl, blockElt, invIdx, chiRefl, tval, Fin.sum_univ_succ, yRefl, hh]
    grind
  · simp [tr, eSign, blockElt, invIdx, chiSign, tval, Fin.sum_univ_succ, ySign, hh]
    grind

/-- **How the idempotents act on the three blocks**: `e_λ` is `1` on the block `λ` and `0` on the
other two. -/
theorem blockElt_act (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) :
    (evalChar (chiTriv q) (eTriv q) = 1 ∧ evalChar (chiSign q) (eTriv q) = 0 ∧
      ∀ v, actRefl q (eTriv q) v = 0) ∧
    (evalChar (chiTriv q) (eRefl q) = 0 ∧ evalChar (chiSign q) (eRefl q) = 0 ∧
      ∀ v, actRefl q (eRefl q) v = v) ∧
    (evalChar (chiTriv q) (eSign q) = 0 ∧ evalChar (chiSign q) (eSign q) = 1 ∧
      ∀ v, actRefl q (eSign q) v = 0) := by
  have h := Ring.mul_inverse_cancel q hq
  have h2' := Ring.mul_inverse_cancel _ h2
  have h3' : (q ^ 4 + q ^ 2 + 1) * inv (d3 q) = 1 := Ring.mul_inverse_cancel _ h3
  refine ⟨⟨?_, ?_, fun v => ?_⟩, ⟨?_, ?_, fun v => ?_⟩, ⟨?_, ?_, fun v => ?_⟩⟩
  all_goals first
    | (simp [evalChar, eTriv, eRefl, eSign, blockElt, invIdx, chiTriv, chiRefl, chiSign,
        Fin.sum_univ_succ, hh]; grind)
    | (ext <;> simp [actRefl, eTriv, eRefl, eSign, blockElt, invIdx, chiTriv, chiRefl, chiSign,
        Fin.sum_univ_succ, rT, r1, r2, hh] <;> grind)

/-- `τ₀(x T_{w_j⁻¹})` is the coefficient of `T_{w_j}` in `x`. -/
theorem coeff_dual (q : K) (x : V K) (j : Fin 6) : (mul q x (b (invIdx j))) 0 = x j := by
  have h : ∀ i, (LT q i (b (invIdx j))) 0 = if i = j then 1 else 0 := fun i => by
    rw [← mul_b]; exact tau0_dual q i j
  simp [mul, h]

/-- The `T_e`-coefficient of an element that acts by zero on the three blocks is zero. -/
theorem coeff_zero_blocks (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q))
    (y : V K) (ht : evalChar (chiTriv q) y = 0) (hs : evalChar (chiSign q) y = 0)
    (hr : ∀ v, actRefl q y v = 0) : y 0 = 0 := by
  have hc : evalChar (chiRefl q) y = (actRefl q y (1, 0)).1 + (actRefl q y (0, 1)).2 := by
    have h := Ring.mul_inverse_cancel q hq
    simp [evalChar, actRefl, chiRefl, Fin.sum_univ_succ, rT, r1, r2, hh]
    grind
  have hc0 : evalChar (chiRefl q) y = 0 := by rw [hc, hr, hr]; simp
  have h0 : y 0 = ∑ i, y i * tau0val i := by simp [tau0val, Fin.sum_univ_succ]
  have e : ∑ i, y i * tau0val i = evalChar (chiTriv q) y * (inv (q ^ 2 + 1) * inv (d3 q)) +
      evalChar (chiRefl q) y * (q ^ 2 * inv (d3 q)) +
      evalChar (chiSign q) y * (q ^ 6 * (inv (q ^ 2 + 1) * inv (d3 q))) := by
    simp only [evalChar, Finset.sum_mul, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by rw [tau0_schur q hq h2 h3 i]; ring
  rw [h0, e, ht, hs, hc0]; ring

/-- An element that acts by zero on the three blocks is zero. -/
theorem blocks_faithful (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q))
    (x : V K) (ht : evalChar (chiTriv q) x = 0) (hs : evalChar (chiSign q) x = 0)
    (hr : ∀ v, actRefl q x v = 0) : x = 0 := by
  have hz : ∀ v, actRefl q (0 : V K) v = 0 := fun v => by simp [actRefl]
  funext j
  rw [← coeff_dual q x j]
  refine coeff_zero_blocks q hq h2 h3 _ ?_ ?_ fun v => ?_
  · rw [evalChar_triv_mul q hq, ht, zero_mul]
  · rw [evalChar_sign_mul q hq, hs, zero_mul]
  · rw [actRefl_mul q hq, hr]

/-- Two elements with the same action on the three blocks are equal. -/
theorem eq_of_blocks (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q))
    (x y : V K) (ht : evalChar (chiTriv q) x = evalChar (chiTriv q) y)
    (hs : evalChar (chiSign q) x = evalChar (chiSign q) y)
    (hr : ∀ v, actRefl q x v = actRefl q y v) : x = y := by
  have hl : ∀ χ : Fin 6 → K, evalChar χ (x - y) = evalChar χ x - evalChar χ y := fun χ => by
    simp [evalChar, sub_mul, Finset.sum_sub_distrib]
  refine sub_eq_zero.1 (blocks_faithful q hq h2 h3 _ (by rw [hl, ht, sub_self])
    (by rw [hl, hs, sub_self]) fun v => ?_)
  have : actRefl q (x - y) v = actRefl q x v - actRefl q y v := by
    simp [actRefl, sub_smul, Finset.sum_sub_distrib]
  rw [this, hr, sub_self]

/-- The `e_λ` are orthogonal idempotents. -/
theorem blockElt_orthogonal (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (d3 q)) :
    (mul q (eTriv q) (eTriv q) = eTriv q ∧ mul q (eRefl q) (eRefl q) = eRefl q ∧
      mul q (eSign q) (eSign q) = eSign q) ∧
    mul q (eTriv q) (eRefl q) = 0 ∧ mul q (eTriv q) (eSign q) = 0 ∧
      mul q (eRefl q) (eSign q) = 0 := by
  obtain ⟨⟨a1, a2, a3⟩, ⟨b1, b2, b3⟩, ⟨c1, c2, c3⟩⟩ := blockElt_act q hq h2 h3
  have z1 : ∀ χ : Fin 6 → K, evalChar χ 0 = 0 := fun χ => by simp [evalChar]
  have z2 : ∀ v, actRefl q (0 : V K) v = 0 := fun v => by simp [actRefl]
  have z3 : ∀ x : V K, actRefl q x 0 = 0 := fun x => by
    have := actRefl_mul q hq x 0 0
    rw [z2] at this
    rw [← this, show mul q x 0 = 0 from ?_, z2]
    funext j
    have hL : ∀ i, LT q i (0 : V K) = 0 := fun i => by
      fin_cases i <;> funext k <;> fin_cases k <;> simp [LT, L1, L2]
    simp [mul, hL]
  refine ⟨⟨?_, ?_, ?_⟩, ?_, ?_, ?_⟩ <;> refine eq_of_blocks q hq h2 h3 _ _ ?_ ?_ fun v => ?_ <;>
    simp [evalChar_triv_mul q hq, evalChar_sign_mul q hq, actRefl_mul q hq, a1, a2, a3, b1, b2, b3,
      c1, c2, c3, z1, z2, z3]

/-- `c_λ = q^{κ(λ)} ∏ [h_x]_q` and `dim_q λ = [3]_q! / ∏ [h_x]_q`, with `[2] = q + q⁻¹` and
`[3] = q² + 1 + q⁻²`; hooks `3,2,1`, `3,1,1`, `3,2,1` and content sums `3, 0, -3`. -/
theorem schur_hooks (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1)) (h3 : IsUnit (d3 q)) :
    let two := q + inv q
    let three := q ^ 2 + 1 + inv q ^ 2
    (q ^ 2 + 1) * d3 q = q ^ 3 * (three * two * 1) ∧
      d3 q * inv q ^ 2 = three * 1 * 1 ∧
      (q ^ 2 + 1) * d3 q * inv q ^ 6 = inv q ^ 3 * (three * two * 1) ∧
      IsUnit two ∧ IsUnit three ∧
      three * two * inv (three * two * 1) = 1 ∧ three * two * inv (three * 1 * 1) = two := by
  have h := Ring.mul_inverse_cancel q hq
  have u2 := (inv_two hq h2).1
  have e3 : q ^ 2 + 1 + inv q ^ 2 = d3 q * inv q ^ 2 := by unfold d3; grind
  have u3 : IsUnit (q ^ 2 + 1 + inv q ^ 2) := by
    rw [e3]; exact h3.mul ((IsUnit.ringInverse hq).pow 2)
  refine ⟨?_, ?_, ?_, u2, u3, ?_, ?_⟩
  · unfold d3; grind
  · unfold d3; grind
  · unfold d3; grind
  · rw [mul_one]; exact Ring.mul_inverse_cancel _ (u3.mul u2)
  · have := Ring.mul_inverse_cancel _ u3
    rw [mul_one, mul_one]; linear_combination (q + inv q) * this

/-- **Items 1 to 5 of the page.** -/
theorem h3_casimir_every_item (q : K) (hq : IsUnit q) (h2 : IsUnit (q ^ 2 + 1))
    (h3 : IsUnit (d3 q)) :
    -- the model: an associative unital algebra, `T_{w⁻¹}` dual to `T_w` for `τ₀`, and the trace
    ((∀ x y w : V K, mul q (mul q x y) w = mul q x (mul q y w)) ∧
      (∀ x : V K, mul q (b 0) x = x ∧ mul q x (b 0) = x) ∧
      (mul q (b 1) (b 1) = b 0 + hh q • b 1 ∧ mul q (b 2) (b 2) = b 0 + hh q • b 2) ∧
      (∀ i j, (mul q (b i) (b (invIdx j))) 0 = if i = j then 1 else 0) ∧
      ∀ z : K, tr q z (b 0) = 1 ∧ (∀ i j, tr q z (mul q (b i) (b j)) = tr q z (mul q (b j) (b i))) ∧
        ∀ a c : K, tr q z (mul q (a • b 0 + c • b 1) (b 2)) = z * tr q z (a • b 0 + c • b 1)) ∧
    -- 1. the Casimir: coordinates, centrality, blocks, Schur elements
    (C0 q = ![6, 3 * hh q, 3 * hh q, hh q ^ 2, hh q ^ 2, q ^ 3 - inv q ^ 3] ∧
      (∀ x, mul q x (C0 q) = mul q (C0 q) x) ∧
      ((∀ x y, evalChar (chiTriv q) (mul q x y) = evalChar (chiTriv q) x * evalChar (chiTriv q) y) ∧
        (∀ x y, evalChar (chiSign q) (mul q x y) = evalChar (chiSign q) x * evalChar (chiSign q) y) ∧
        ∀ x y v, actRefl q (mul q x y) v = actRefl q x (actRefl q y v)) ∧
      evalChar (chiTriv q) (C0 q) = (q ^ 2 + 1) * d3 q ∧
      (∀ v, actRefl q (C0 q) v = (d3 q * inv q ^ 2 * 2) • v) ∧
      evalChar (chiSign q) (C0 q) = (q ^ 2 + 1) * d3 q * inv q ^ 6 ∧
      (∀ i, tau0val i = chiTriv q i * (inv (q ^ 2 + 1) * inv (d3 q)) +
        chiRefl q i * q ^ 2 * inv (d3 q) + chiSign q i * q ^ 6 * (inv (q ^ 2 + 1) * inv (d3 q))) ∧
      -- `c_λ = q^κ ∏ [h]` and `dim_q λ = [3]! / ∏ [h]`, hooks `3,2,1`, `3,1,1`, `3,2,1`
      let two := q + inv q
      let three := q ^ 2 + 1 + inv q ^ 2
      (q ^ 2 + 1) * d3 q = q ^ 3 * (three * two * 1) ∧ d3 q * inv q ^ 2 = three * 1 * 1 ∧
        (q ^ 2 + 1) * d3 q * inv q ^ 6 = inv q ^ 3 * (three * two * 1) ∧ IsUnit two ∧ IsUnit three ∧
        three * two * inv (three * two * 1) = 1 ∧ three * two * inv (three * 1 * 1) = two) ∧
    -- 2. the Markov weights
    ((∀ z i, tval q z i =
        yTriv q z * chiTriv q i + yRefl q z * chiRefl q i + ySign q z * chiSign q i) ∧
      yTriv q (zD q) = (q ^ 4 + 1) * inv (q ^ 2 + 1) ^ 2 ∧
      yRefl q (zD q) = inv (q + inv q) ^ 2 ∧ ySign q (zD q) = 0) ∧
    -- 3. the trace of the Casimir
    ((∀ z, tr q z (C0 q) =
        6 + 6 * hh q * z + 2 * hh q ^ 2 * z ^ 2 + (q ^ 3 - inv q ^ 3) * (hh q * z ^ 2 + z)) ∧
      tr q (zD q) (C0 q) =
        (q ^ 4 + q ^ 2 + 1) * (q ^ 6 + q ^ 4 + q ^ 2 + 5) * inv (q ^ 2 + 1) ^ 2 ∧
      tr q (zD q) (C0 q) - (2 + inv (q + inv q)) =
        (q ^ 10 + 2 * q ^ 8 + 3 * q ^ 6 + 5 * q ^ 4 - q ^ 3 + 2 * q ^ 2 - q + 3)
          * inv (q ^ 2 + 1) ^ 2 ∧
      tr (1 : ℚ) (zD 1) (C0 1) = 6 ∧ 2 + inv ((1 : ℚ) + inv (1 : ℚ)) = 5 / 2) ∧
    -- 4. the inverse `q`-dimension sum
    (inv 1 + inv (q + inv q) + inv 1 = 2 + inv (q + inv q) ∧
      (inv q ^ 3 * ((q ^ 2 + 1) * d3 q) + d3 q * inv q ^ 2 +
          q ^ 3 * ((q ^ 2 + 1) * d3 q * inv q ^ 6)) * (inv (q + inv q) * (q ^ 2 * inv (d3 q)))
        = 2 + inv (q + inv q) ∧
      inv 1 + inv (q + inv q) = (q ^ 2 + q + 1) * inv (q ^ 2 + 1)) ∧
    -- 5. the central idempotents, the element `C_{dim_q}`, and `tr(e_(1³)) = 0` at `z₀`
    ((eTriv q + eRefl q + eSign q = b 0 ∧
        (evalChar (chiTriv q) (eTriv q) = 1 ∧ evalChar (chiSign q) (eTriv q) = 0 ∧
          ∀ v, actRefl q (eTriv q) v = 0) ∧
        (evalChar (chiTriv q) (eRefl q) = 0 ∧ evalChar (chiSign q) (eRefl q) = 0 ∧
          ∀ v, actRefl q (eRefl q) v = v) ∧
        (evalChar (chiTriv q) (eSign q) = 0 ∧ evalChar (chiSign q) (eSign q) = 1 ∧
          ∀ v, actRefl q (eSign q) v = 0)) ∧
      (∀ x : V K, mul q x (eTriv q) = mul q (eTriv q) x ∧ mul q x (eRefl q) = mul q (eRefl q) x ∧
        mul q x (eSign q) = mul q (eSign q) x) ∧
      ((mul q (eTriv q) (eTriv q) = eTriv q ∧ mul q (eRefl q) (eRefl q) = eRefl q ∧
          mul q (eSign q) (eSign q) = eSign q) ∧
        mul q (eTriv q) (eRefl q) = 0 ∧ mul q (eTriv q) (eSign q) = 0 ∧
          mul q (eRefl q) (eSign q) = 0) ∧
      (∀ t : V K →ₗ[K] K, IsUnit (t (eTriv q)) → IsUnit (t (eRefl q)) → IsUnit (t (eSign q)) →
        t (inv (1 * t (eTriv q)) • eTriv q + inv ((q + inv q) * t (eRefl q)) • eRefl q +
          inv (1 * t (eSign q)) • eSign q) = inv 1 + inv (q + inv q) + inv 1) ∧
      (∀ z, tr q z (eTriv q) = yTriv q z ∧ tr q z (eRefl q) = 2 * yRefl q z ∧
        tr q z (eSign q) = ySign q z) ∧
      tr q (zD q) (eSign q) = 0) := by
  have h := Ring.mul_inverse_cancel q hq
  have e3 : hh q ^ 3 + 3 * hh q = q ^ 3 - inv q ^ 3 := by simp only [hh]; grind
  refine ⟨⟨mul_assoc' q, fun x => ⟨one_mul' q x, mul_one' q x⟩, ⟨?_, ?_⟩, tau0_dual q, fun z =>
      ⟨?_, tr_comm q z, tr_markov q z⟩⟩,
    ⟨by rw [casimir_coords, e3], casimir_central_all q, ⟨evalChar_triv_mul q hq,
      evalChar_sign_mul q hq, actRefl_mul q hq⟩, casimir_triv q hq, casimir_refl q hq,
      casimir_sign q hq, tau0_schur q hq h2 h3, schur_hooks q hq h2 h3⟩,
    ⟨fun z => markov_weights q z hq h2 h3, yTriv_D q h2 h3, ?_, ySign_D q h2⟩,
    ⟨fun z => ?_, tr_casimir_D q hq h2, tr_casimir_D_sub q hq h2, tr_casimir_q1 _, ?_⟩,
    ⟨inv_qdim_sum_three q, inv_qdim_eq_schur_sum q hq h2 h3, inv_qdim_sum_three_D q hq h2⟩,
    ⟨blockElt_sum q hq h2 h3, blockElt_act q hq h2 h3⟩, blockElt_central q hq,
    blockElt_orthogonal q hq h2 h3,
    fun t t1 t2 t3 => ?_, fun z => tr_blockElt q z hq h2 h3, ?_⟩
  · funext j; fin_cases j <;> simp [mul, b, Fin.sum_univ_succ, LT, L1, Pi.single_apply]
  · funext j; fin_cases j <;> simp [mul, b, Fin.sum_univ_succ, LT, L2, Pi.single_apply]
  · simp [tr, b, Fin.sum_univ_succ, tval, Pi.single_apply]
  · rw [yRefl_D q h2 h3, (inv_two hq h2).2]; ring
  · rw [casimir_coords, e3]
    simp [tr, Fin.sum_univ_succ, tval]; ring
  · rw [Ring.inverse_one, Ring.inverse_eq_inv']; norm_num
  · have k : ∀ a c : K, IsUnit c → inv (a * c) * c = inv a := fun a c hc => by
      rw [Ring.mul_inverse_rev, mul_right_comm, Ring.inverse_mul_cancel _ hc, one_mul]
    simp only [map_add, map_smul, smul_eq_mul, k _ _ t1, k _ _ t2, k _ _ t3]
  · rw [(tr_blockElt q _ hq h2 h3).2.2, ySign_D q h2]

end QOU.MassCore.H3FrobeniusCasimir
