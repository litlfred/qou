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

end QOU.MassCore.H3FrobeniusCasimir
