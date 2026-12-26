import MathlibExt.BringPlaneSextic

/-!
# The map of order four on the plane model of Bring's curve

The collineations of the plane sextic `F` of `BringPlaneSextic` give the subgroup `A₅` of the
automorphism group `S₅` of Bring's curve. An odd automorphism is not a collineation. This file
gives one by an explicit formula. In the affine coordinates `x = X/Z`, `y = Y/Z` it is

`U(x, y) = (-(y⁵ + x³y - 3xy² + 1) / ((y - x²)(y³ - x)), -(y²x - 1) / (y³ - x))`.

`turnFun` is the same map with polynomial coordinates. All statements are identities of
polynomials modulo `F`, over a commutative ring.

* `cubics_turn`: on the sextic, `U` sends the four cubics `(L₀, L₁, L₂, L₃)` to
  `(-L₂, -L₃, L₁, L₀)`, times the scalar `turnScalar`;
* `toBring_turn`: so it induces on Bring's curve the 4-cycle `k ↦ 2k` of the coordinates;
* `turnFun_turnFun`: `U²` is `[X : Y : Z] ↦ [X : Z : Y]`;
* `turn_exceptional`: the scalar vanishes only at finitely many points, which are listed;
* `closure_eq_top`: `U` and the two generators of `A₅` generate `S₅`;
* `quarter_turn`: the summary.

With the labels `1, 3, 2, 4, 5` of the source written as `1, 2, 4, 3, 0`, the three permutations
are the `(13)(24)`, `(13425)` and `(1324)` of the source.

-- Ref: [braden-disney-hogg-2022] Braden, Disney-Hogg, Bring's curve: old and new, §2.3.
-/

set_option autoImplicit false

namespace BringPlaneSextic

open Equiv Finset

section Ring

variable {K : Type*} [CommRing K]

/-- The map `U` of order four on the plane sextic, with polynomial coordinates. -/
def turnFun (v : Fin 3 → K) : Fin 3 → K :=
  ![v 0 ^ 3 * v 1 * v 2 - 3 * v 0 * v 1 ^ 2 * v 2 ^ 2 + v 1 ^ 5 + v 2 ^ 5,
    -(v 0 * v 1 ^ 2 - v 2 ^ 3) * (v 0 ^ 2 - v 1 * v 2),
    -(v 0 * v 2 ^ 2 - v 1 ^ 3) * (v 0 ^ 2 - v 1 * v 2)]

/-- The scalar by which `turnFun` rescales the four cubics. -/
def turnScalar (v : Fin 3 → K) : K :=
  v 0 ^ 7 * v 1 ^ 5 + v 0 ^ 7 * v 2 ^ 5 - 11 * v 0 ^ 3 * v 1 ^ 7 * v 2 ^ 2 -
    11 * v 0 ^ 3 * v 1 ^ 2 * v 2 ^ 7 + 9 * v 0 ^ 2 * v 1 ^ 5 * v 2 ^ 5 +
    17 * v 0 * v 1 ^ 8 * v 2 ^ 3 + 17 * v 0 * v 1 ^ 3 * v 2 ^ 8 - v 1 ^ 11 * v 2 -
    21 * v 1 ^ 6 * v 2 ^ 6 - v 1 * v 2 ^ 11

/-- On the sextic, `U` permutes the four cubics up to signs and a common scalar. -/
theorem cubics_turn {v : Fin 3 → K} (h : sextic v = 0) :
    cubics (turnFun v) = turnScalar v •
      ![-(cubics v 2), -(cubics v 3), cubics v 1, cubics v 0] := by
  unfold sextic at h
  funext i
  fin_cases i <;> simp [cubics, turnFun, turnScalar]
  · linear_combination (-5 * v 0 ^ 3 * v 1 ^ 4 * v 2 ^ 2 - v 0 ^ 2 * v 1 ^ 7 +
      4 * v 0 ^ 2 * v 1 ^ 2 * v 2 ^ 5 + 11 * v 0 * v 1 ^ 5 * v 2 ^ 3 + v 0 * v 2 ^ 8 -
      10 * v 1 ^ 3 * v 2 ^ 6) * h
  · linear_combination (-5 * v 0 ^ 3 * v 1 ^ 2 * v 2 ^ 4 + 4 * v 0 ^ 2 * v 1 ^ 5 * v 2 ^ 2 -
      v 0 ^ 2 * v 2 ^ 7 + v 0 * v 1 ^ 8 + 11 * v 0 * v 1 ^ 3 * v 2 ^ 5 -
      10 * v 1 ^ 6 * v 2 ^ 3) * h
  · linear_combination (5 * v 0 ^ 4 * v 1 ^ 2 * v 2 ^ 3 + v 0 ^ 3 * v 1 ^ 5 * v 2 +
      v 0 ^ 3 * v 2 ^ 6 - 15 * v 0 ^ 2 * v 1 ^ 3 * v 2 ^ 4 - v 0 * v 1 ^ 6 * v 2 ^ 2 -
      v 0 * v 1 * v 2 ^ 7 + 10 * v 1 ^ 4 * v 2 ^ 5) * h
  · linear_combination (5 * v 0 ^ 4 * v 1 ^ 3 * v 2 ^ 2 + v 0 ^ 3 * v 1 ^ 6 +
      v 0 ^ 3 * v 1 * v 2 ^ 5 - 15 * v 0 ^ 2 * v 1 ^ 4 * v 2 ^ 3 - v 0 * v 1 ^ 7 * v 2 -
      v 0 * v 1 ^ 2 * v 2 ^ 6 + 10 * v 1 ^ 5 * v 2 ^ 4) * h

/-- The scalar of `turnFun_turnFun`. -/
def halfScalar (v : Fin 3 → K) : K :=
  -turnScalar v * (v 0 ^ 2 - v 1 * v 2) *
    (turnFun v 0 ^ 2 - turnFun v 1 * turnFun v 2)

/-- **The square of `U` exchanges `Y` and `Z`**, up to a scalar. -/
theorem turnFun_turnFun {v : Fin 3 → K} (h : sextic v = 0) :
    turnFun (turnFun v) = halfScalar v • ![v 0, v 2, v 1] := by
  have e := cubics_turn h
  have e2 := congrFun e 2
  have e3 := congrFun e 3
  simp only [cubics, Pi.smul_apply, smul_eq_mul, Matrix.cons_val] at e2 e3
  funext i
  fin_cases i
  · unfold sextic at h
    simp [halfScalar, turnFun, turnScalar]
    linear_combination (-5*v 0^10*v 1^7*v 2^2 - 5*v 0^10*v 1^2*v 2^7 - v 0^9*v 1^10 + 23*v 0^9*v
        1^5*v 2^5 - v 0^9*v 2^10 + 20*v 0^8*v 1^8*v 2^3 + 20*v 0^8*v 1^3*v 2^8 + v 0^7*v 1^11*v
        2 - 123*v 0^7*v 1^6*v 2^6 + v 0^7*v 1*v 2^11 + 205*v 0^5*v 1^7*v 2^7 - v 0^4*v 1^15 -
        67*v 0^4*v 1^10*v 2^5 - 67*v 0^4*v 1^5*v 2^10 - v 0^4*v 2^15 + 10*v 0^3*v 1^13*v 2^3 -
        95*v 0^3*v 1^8*v 2^8 + 10*v 0^3*v 1^3*v 2^13 + v 0^2*v 1^16*v 2 + 52*v 0^2*v 1^11*v 2^6
        + 52*v 0^2*v 1^6*v 2^11 + v 0^2*v 1*v 2^16 - 10*v 0*v 1^14*v 2^4 - 10*v 0*v 1^9*v 2^9 -
        10*v 0*v 1^4*v 2^14) * h
  · change -(turnFun v 0 * turnFun v 1 ^ 2 - turnFun v 2 ^ 3) * _ = halfScalar v * v 2
    rw [e2, halfScalar]
    ring
  · change -(turnFun v 0 * turnFun v 2 ^ 2 - turnFun v 1 ^ 3) * _ = halfScalar v * v 1
    rw [e3, halfScalar]
    ring

/-- The scalar `turnScalar` vanishes on the sextic only at the points of `sextic_exceptional` and
at points with `Y¹⁰ + 123 Y⁵Z⁵ + Z¹⁰ = 0`. -/
theorem turn_exceptional [IsDomain K] {v : Fin 3 → K} (h : sextic v = 0)
    (hg : turnScalar v = 0) :
    (v 0 ^ 2 - v 1 * v 2) * (v 0 * v 2 ^ 2 - v 1 ^ 3) = 0 ∨
      v 1 ^ 10 + 123 * v 1 ^ 5 * v 2 ^ 5 + v 2 ^ 10 = 0 := by
  unfold sextic at h
  unfold turnScalar at hg
  have : ((v 0 ^ 2 - v 1 * v 2) * (v 0 * v 2 ^ 2 - v 1 ^ 3)) ^ 3 *
      (v 1 ^ 10 + 123 * v 1 ^ 5 * v 2 ^ 5 + v 2 ^ 10) = 0 := by
    linear_combination (8*v 0^6*v 1^11*v 2^2 + 5*v 0^6*v 1^6*v 2^7 - 3*v 0^6*v 1*v 2^12 - v
        0^5*v 1^14 + 53*v 0^5*v 1^9*v 2^5 - 67*v 0^5*v 1^4*v 2^10 - 29*v 0^4*v 1^12*v 2^3 +
        349*v 0^4*v 1^7*v 2^8 + 15*v 0^4*v 1^2*v 2^13 + 3*v 0^3*v 1^15*v 2 - 335*v 0^3*v 1^10*v
        2^6 + 267*v 0^3*v 1^5*v 2^11 + 33*v 0^2*v 1^13*v 2^4 - 836*v 0^2*v 1^8*v 2^9 - 22*v
        0^2*v 1^3*v 2^14 - 4*v 0*v 1^16*v 2^2 + 461*v 0*v 1^11*v 2^7 - 238*v 0*v 1^6*v 2^12 + v
        0*v 1*v 2^17 - 34*v 1^14*v 2^5 + 357*v 1^9*v 2^10 + 17*v 1^4*v 2^15) * h + (8*v 0^3*v
        1^7*v 2^3 - 3*v 0^3*v 1^2*v 2^8 - v 0^2*v 1^10*v 2 + 55*v 0^2*v 1^5*v 2^6 + v 0^2*v 2^11
        - 40*v 0*v 1^8*v 2^4 + 15*v 0*v 1^3*v 2^9 - v 1^11*v 2^2 - 34*v 1^6*v 2^7) * hg
  exact (mul_eq_zero.1 this).imp_left fun h => pow_eq_zero_iff (by norm_num) |>.1 h

/-- The permutation `k ↦ 2k` of the coordinates, a 4-cycle. -/
def turnPerm : Perm (Fin 5) := ⟨fun k => 2 * k, fun k => 3 * k, by decide, by decide⟩

theorem sign_turnPerm : Perm.sign turnPerm = -1 := by decide

theorem turnPerm_sq : turnPerm ^ 2 = swap 1 4 * swap 2 3 := by decide

/-- The 4-cycle and the two generators of `A₅` generate `S₅`. -/
theorem closure_eq_top :
    Subgroup.closure {finRotate 5, flipPerm, turnPerm} = (⊤ : Subgroup (Perm (Fin 5))) := by
  refine eq_top_iff.2 fun σ _ => ?_
  have hr := Subgroup.subset_closure (show finRotate 5 ∈ ({finRotate 5, flipPerm, turnPerm} :
    Set (Perm (Fin 5))) by simp)
  have hf := Subgroup.subset_closure (show flipPerm ∈ ({finRotate 5, flipPerm, turnPerm} :
    Set (Perm (Fin 5))) by simp)
  have ht := Subgroup.subset_closure (show turnPerm ∈ ({finRotate 5, flipPerm, turnPerm} :
    Set (Perm (Fin 5))) by simp)
  rcases Int.units_eq_one_or (Perm.sign σ) with h | h
  · exact mem_of_rot_flip hr hf (Perm.mem_alternatingGroup.2 h)
  · refine (Subgroup.mul_mem_cancel_left _ ht).1 (mem_of_rot_flip hr hf ?_)
    rw [Perm.mem_alternatingGroup, map_mul, sign_turnPerm, h]
    decide

variable {z : K} (hz : z ^ 4 + z ^ 3 + z ^ 2 + z + 1 = 0)
include hz

/-- **`U` induces a 4-cycle of the coordinates of Bring's curve.** -/
theorem toBring_turn {v : Fin 3 → K} (h : sextic v = 0) (k : Fin 5) :
    toBring z (turnFun v) (turnPerm k) = turnScalar v * toBring z v k := by
  have h5 := pow_five hz
  unfold toBring
  rw [cubics_turn h]
  generalize cubics v = l
  generalize turnScalar v = c
  have p : turnPerm 0 = 0 ∧ turnPerm 1 = 2 ∧ turnPerm 2 = 4 ∧ turnPerm 3 = 1 ∧ turnPerm 4 = 3 :=
    by decide
  obtain ⟨p0, p1, p2, p3, p4⟩ := p
  fin_cases k <;> simp [ofCubics, p0, p1, p2, p3, p4] <;> grind

/-- `U` maps the sextic to itself. -/
theorem sextic_turn [IsDomain K] (h10 : (10 : K) ≠ 0) {v : Fin 3 → K} (h : sextic v = 0) :
    sextic (turnFun v) = 0 := by
  refine (mul_eq_zero.1 ?_).resolve_left h10
  rw [← sum_sq_toBring hz, ← Equiv.sum_comp turnPerm]
  simp only [toBring_turn hz h, mul_pow]
  rw [← mul_sum, sum_sq_toBring hz, h, mul_zero, mul_zero]

/-- **The plane sextic has an explicit automorphism `U` of order four, and `U` with the
collineations `R` and `S` generates `S₅`.** `U` maps the sextic to itself, induces the 4-cycle
`turnPerm` of the coordinates of Bring's curve, and its square is `[X : Y : Z] ↦ [X : Z : Y]`. The
two collineations induce `flipPerm` and `finRotate 5`, and the three permutations generate `S₅`.
That `S₅` is the whole automorphism group is `Hyperelliptic.IsBring.autEquivPerm'`.

Cited result: s40879-023-00706-0#proposition:2.13 -/
theorem quarter_turn [IsDomain K] (h10 : (10 : K) ≠ 0) :
    (∀ v : Fin 3 → K, sextic v = 0 → sextic (turnFun v) = 0 ∧
      (∀ k, toBring z (turnFun v) (turnPerm k) = turnScalar v * toBring z v k) ∧
      turnFun (turnFun v) = halfScalar v • ![v 0, v 2, v 1]) ∧
    (∀ (v : Fin 3 → K) k, toBring z (rotFun z v) (finRotate 5 k) = toBring z v k) ∧
    (∀ (v : Fin 3 → K) k, toBring z (flipFun z v) (flipPerm k) =
      5 * (1 + 2 * (z + z ^ 4)) * toBring z v k) ∧
    Subgroup.closure {finRotate 5, flipPerm, turnPerm} = (⊤ : Subgroup (Perm (Fin 5))) :=
  ⟨fun _ h => ⟨sextic_turn hz h10 h, toBring_turn hz h, turnFun_turnFun h⟩,
    fun v k => toBring_rot hz k v, fun v k => toBring_flip hz k v, closure_eq_top⟩

end Ring

end BringPlaneSextic
