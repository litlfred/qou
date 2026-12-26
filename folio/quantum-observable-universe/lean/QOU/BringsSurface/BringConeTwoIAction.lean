import QOU.BringsSurface.QuaternionConjugationOrientation
import QOU.StandardModel.BringTwistFlipsHypercharge
import MathlibExt.BinaryIcosahedral
import Mathlib.LinearAlgebra.Trace

/-!
# The `S₅ × C₂` action on the quaternion cone, through `2I`

Bean `qou-h0zz` (owner card, 2026-12-04: "Build the action via 2I"). Question from
`QuaternionConjugationOrientation.lean`: does Bring's reflection `c` act on the cone
`ℍ = BringCone R` as conjugation `p ↦ p̄`, or as `L_w ∘ (p ↦ p̄)`? The second would make the
cone chirality `Γᵢ` the hypercharge sign.

## The action

* **`A₅` through `2I`.** Let `R` be a commutative ring with one half and a root `φ` of
  `x² = x + 1`, for example `ℚ(√5)`. The binary icosahedral group `2I ⊂ ℍ` over `R` maps onto
  `A₅` with kernel `{1, -1}` (`MathlibExt.BinaryIcosahedral`). Let `σ` be an endomorphism of `R`
  with `σ φ = 1 − φ`. Then `g · p = g p σ(g)⁻¹` is an action of `A₅` on `ℍ`
  (`coneAct_mul`, `coneAct_eq_of_toAlternating_eq`), and its character is that of the standard
  4-dimensional representation (`trace_coneAct`, from `trace_leftRight`). On the five classes of
  `A₅` the values are `4, 0, 1, −1, −1` (`char_identity`, `char_order_two`, `char_order_three`,
  `char_order_five`).
* **Odd elements of `S₅`** act on `std ⊗ sgn` with determinant `−1`
  (`twist_det_eq_sign`, checked on all 120 permutations in the basis `eⱼ − e₄`): they
  reverse the cone's orientation.
* **The reflection `c`** generates the central `C₂`. In the copies `[2,1,1,1]^±` of
  `prop:bring-reflection-parity` it acts by the scalar `±1`; in the reflection-odd copy, where
  the hypercharge sign lives (`prop:hypercharge-sign-is-bring-orientation`), it is `−1`.

## Answer

`c = −1` is **neither** conjugation **nor** `L_w ∘` conjugation. It has determinant `+1`
(`neg_one_det`), while both of those have determinant `−1` (`star_coord_det`,
`leftMul_star_det`), so `c_ne_star_type` separates them whenever `2 ≠ 0`. And `−1` commutes
with every `Γ_u` (`neg_comm_chiralGammaU`). So **the cone chirality grading cannot see the
reflection**, just as the unit tangent bundle cannot
(`prop:braid-chirality-blind-to-hypercharge-sign`).
On the cone the orientation is reversed by the odd elements of `S₅`, not by `c`.

This is a scope-(a) negative: it concerns the cone carrying `H⁰(B, K)` with `c` central. It
does not exclude a cone on which `c` acts non-centrally.

Ring arithmetic only. No empirical value enters.
-/

namespace QOU.Tetraplectic

open Matrix

variable {R : Type*} [CommRing R]

/-- Coordinate matrix of right multiplication by `q`. -/
def rightMulMat (q : BringCone R) : Matrix (Fin 4) (Fin 4) R :=
  !![q.re, -q.imI, -q.imJ, -q.imK;
     q.imI, q.re, q.imK, -q.imJ;
     q.imJ, -q.imK, q.re, q.imI;
     q.imK, q.imJ, -q.imI, q.re]

theorem coord_rightMul (q p : BringCone R) : coord (p * q) = rightMulMat q *ᵥ coord p := by
  funext k
  fin_cases k <;> simp [coord, rightMulMat, Matrix.mulVec, dotProduct, Fin.sum_univ_four] <;>
    ring

/-- **Trace of `p ↦ a p b` is `4 Re a Re b`.** -/
theorem trace_leftRight (a b : BringCone R) :
    (leftMulMat a * rightMulMat b).trace = 4 * a.re * b.re := by
  simp [Matrix.trace, Fin.sum_univ_four, leftMulMat, rightMulMat]
  ring

section Characters

/-- Identity class: `4 · 1 · 1 = 4`. -/
theorem char_identity : 4 * (1 : R) * 1 = 4 := by ring

/-- Order 2 in `A₅` lifts to order 4 in `2I`, real part `0`. -/
theorem char_order_two (r : R) : 4 * 0 * r = 0 := by ring

/-- Order 3 lifts to real part `½` (or `−½` for the other lift; the sign cancels), fixed by
`σ`. -/
theorem char_order_three (d : BinaryIcosahedral.Golden R) : 4 * d.h * d.h = 1 := by
  linear_combination (2 * d.h + 1) * d.two_mul_h

/-- Order 5: real parts `φ/2` and `σ(φ/2) = (1 − φ)/2`, for either class (`φ ↔ 1 − φ`). -/
theorem char_order_five (d : BinaryIcosahedral.Golden R) :
    4 * (d.h * d.φ) * (d.h * (1 - d.φ)) = -1 := by
  linear_combination (2 * d.h + 1) * (d.φ * (1 - d.φ)) * d.two_mul_h - d.sq

end Characters

/-- The basis `eⱼ − e₄` of the traceless strand charges: the action `y ↦ y ∘ g⁻¹` has matrix
`M g k j = [g j = k] − [g 4 = k]`. -/
def permMat4 (g : Equiv.Perm (Fin 5)) : Matrix (Fin 4) (Fin 4) ℤ :=
  fun k j => (if g j.castSucc = k.castSucc then 1 else 0) - (if g 4 = k.castSucc then 1 else 0)

/-- The basis vector `eⱼ − e₄`. -/
def basisVec (j : Fin 4) : Fin 5 → ℤ := fun i => (if i = j.castSucc then 1 else 0) -
  (if i = 4 then 1 else 0)

/-- `permMat4` is the matrix of `y ↦ y ∘ g⁻¹` in the basis `eⱼ − e₄`. -/
theorem permMat4_spec : ∀ (g : Equiv.Perm (Fin 5)) (j : Fin 4) (i : Fin 5),
    basisVec j (g⁻¹ i) = ∑ k, permMat4 g k j * basisVec k i := by
  decide +kernel

/-- **On `std`, the determinant of `g` is its sign.** -/
theorem permMat4_det : ∀ g : Equiv.Perm (Fin 5),
    (permMat4 g).det = ((Equiv.Perm.sign g : ℤˣ) : ℤ) := by
  decide +kernel

/-- **On `std ⊗ sgn = H⁰(B, K)` too:** the twisted matrix `sgn(g) · M g` has determinant
`sgn(g)⁴ · sgn(g) = sgn(g)`. Odd elements reverse the cone's orientation. -/
theorem twist_det_eq_sign (g : Equiv.Perm (Fin 5)) :
    (((Equiv.Perm.sign g : ℤˣ) : ℤ) • permMat4 g).det = ((Equiv.Perm.sign g : ℤˣ) : ℤ) := by
  rw [Matrix.det_smul, permMat4_det, Fintype.card_fin]
  rcases Int.units_eq_one_or (Equiv.Perm.sign g) with h | h <;> rw [h] <;> norm_num

/-- `L_w ∘ conjugation` has determinant `−(N w)²`, so `−1` for a unit. -/
theorem leftMul_star_det (w : BringCone R) :
    (leftMulMat w * Matrix.diagonal ![1, -1, -1, -1]).det = -(Quaternion.normSq w) ^ 2 := by
  rw [Matrix.det_mul, leftMul_det, star_coord_det]; ring

/-- **The central reflection `c = −1` preserves orientation.** -/
theorem neg_one_det : (-1 : Matrix (Fin 4) (Fin 4) R).det = 1 := by
  rw [Matrix.det_neg, Matrix.det_one, Fintype.card_fin]; norm_num

/-- `−1` commutes with every chirality grading `Γ_u`. -/
theorem neg_comm_chiralGammaU (u p : BringCone R) :
    chiralGammaU u (-p) = -(chiralGammaU u p) := by
  simp [chiralGammaU, leftMul, reebM_i]

/-- **`c = −1` is neither conjugation nor `L_w ∘` conjugation** (for a unit `w`), when
`2 ≠ 0`: the determinants are `+1` against `−1`. -/
theorem c_ne_star_type (h2 : (2 : R) ≠ 0) (w : BringCone R) (hw : Quaternion.normSq w = 1) :
    (-1 : Matrix (Fin 4) (Fin 4) R) ≠ Matrix.diagonal ![1, -1, -1, -1] ∧
      (-1 : Matrix (Fin 4) (Fin 4) R) ≠ leftMulMat w * Matrix.diagonal ![1, -1, -1, -1] := by
  have hne : (1 : R) ≠ -1 := by
    intro h; apply h2; linear_combination h
  constructor
  · intro h; have := congrArg Matrix.det h; rw [neg_one_det, star_coord_det] at this
    exact hne this
  · intro h; have := congrArg Matrix.det h
    rw [neg_one_det, leftMul_star_det, hw] at this; exact hne (by simpa using this)

/-! ## The same facts for linear maps -/

section LinearMaps

/-- Conjugation as a linear map. -/
def conjEnd (R : Type*) [CommRing R] : Module.End R (BringCone R) where
  toFun := star
  map_add' := star_add
  map_smul' r p := by ext <;> simp

/-- The basis `1, i, j, k`. -/
noncomputable def coneBasis (R : Type*) [CommRing R] : Module.Basis (Fin 4) R (BringCone R) :=
  QuaternionAlgebra.basisOneIJK (-1) 0 (-1)

theorem coneBasis_repr (p : BringCone R) (i : Fin 4) :
    (coneBasis R).repr p i = ![p.re, p.imI, p.imJ, p.imK] i := rfl

theorem coneBasis_apply (i : Fin 4) : coneBasis R i =
    ![(⟨1, 0, 0, 0⟩ : BringCone R), ⟨0, 1, 0, 0⟩, ⟨0, 0, 1, 0⟩, ⟨0, 0, 0, 1⟩] i := by
  apply (coneBasis R).repr.injective
  ext j
  rw [Module.Basis.repr_self, coneBasis_repr]
  fin_cases i <;> fin_cases j <;> simp

theorem toMatrix_mulLeft (a : BringCone R) :
    LinearMap.toMatrix (coneBasis R) (coneBasis R) (LinearMap.mulLeft R a) = leftMulMat a := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [LinearMap.toMatrix_apply, coneBasis_repr, coneBasis_apply, leftMulMat]

theorem toMatrix_mulRight (b : BringCone R) :
    LinearMap.toMatrix (coneBasis R) (coneBasis R) (LinearMap.mulRight R b) = rightMulMat b := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [LinearMap.toMatrix_apply, coneBasis_repr, coneBasis_apply, rightMulMat]

/-- **Trace of `p ↦ a p b` is `4 Re a Re b`,** as a linear map. -/
theorem trace_mulLeft_mulRight (a b : BringCone R) :
    LinearMap.trace R (BringCone R) (LinearMap.mulLeft R a * LinearMap.mulRight R b) =
      4 * a.re * b.re := by
  rw [LinearMap.trace_eq_matrix_trace R (coneBasis R), LinearMap.toMatrix_mul, toMatrix_mulLeft,
    toMatrix_mulRight, trace_leftRight]

theorem det_conjEnd : LinearMap.det (conjEnd R) = -1 := by
  rw [← LinearMap.det_toMatrix (coneBasis R)]
  refine Eq.trans (congrArg Matrix.det ?_) (star_coord_det (R := R))
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [LinearMap.toMatrix_apply, coneBasis_repr, coneBasis_apply, conjEnd]

theorem det_mulLeft (w : BringCone R) :
    LinearMap.det (LinearMap.mulLeft R w) = Quaternion.normSq w ^ 2 := by
  rw [← LinearMap.det_toMatrix (coneBasis R), toMatrix_mulLeft, leftMul_det]

/-- **The central reflection `c = −1` preserves orientation.** -/
theorem det_neg_one : LinearMap.det (-1 : Module.End R (BringCone R)) = 1 := by
  have h : (-1 : Module.End R (BringCone R)) = LinearMap.mulLeft R (-1) := by ext <;> simp
  rw [h, det_mulLeft]; simp

/-- **`c = −1` is neither conjugation nor `L_w ∘` conjugation** for a unit `w`, as linear maps, when
`2 ≠ 0`. -/
theorem neg_one_ne_conj (h2 : (2 : R) ≠ 0) (w : BringCone R) (hw : Quaternion.normSq w = 1) :
    (-1 : Module.End R (BringCone R)) ≠ conjEnd R ∧
      (-1 : Module.End R (BringCone R)) ≠ LinearMap.mulLeft R w * conjEnd R := by
  have hne : (1 : R) ≠ -1 := fun h => h2 (by linear_combination h)
  constructor <;> intro h <;> have h' := congrArg LinearMap.det h
  · rw [det_neg_one, det_conjEnd] at h'
    exact hne h'
  · rw [det_neg_one, map_mul, det_mulLeft, det_conjEnd, hw, one_pow, one_mul] at h'
    exact hne h'

end LinearMaps

/-! ## The action of `A₅` through `2I` -/

section Action

open BinaryIcosahedral

/-- Apply a ring endomorphism to the four coordinates. -/
def mapQ (σ : R →+* R) (p : BringCone R) : BringCone R := ⟨σ p.re, σ p.imI, σ p.imJ, σ p.imK⟩

theorem mapQ_mul (σ : R →+* R) (p q : BringCone R) : mapQ σ (p * q) = mapQ σ p * mapQ σ q := by
  ext <;> simp [mapQ] <;> ring

theorem mapQ_one (σ : R →+* R) : mapQ σ (1 : BringCone R) = 1 := by
  ext <;> simp [mapQ]

theorem mapQ_neg (σ : R →+* R) (p : BringCone R) : mapQ σ (-p) = -mapQ σ p := by
  ext <;> simp [mapQ]

/-- The action `g · p = g p σ(g)⁻¹`. -/
def coneAct (σ : R →+* R) (g : (Quaternion R)ˣ) (p : BringCone R) : BringCone R :=
  (g : Quaternion R) * p * mapQ σ ((g⁻¹ : (Quaternion R)ˣ) : Quaternion R)

theorem coneAct_one (σ : R →+* R) (p : BringCone R) : coneAct σ 1 p = p := by
  simp [coneAct, mapQ_one]

theorem coneAct_mul (σ : R →+* R) (g g' : (Quaternion R)ˣ) (p : BringCone R) :
    coneAct σ (g * g') p = coneAct σ g (coneAct σ g' p) := by
  simp only [coneAct, _root_.mul_inv_rev, Units.val_mul, mapQ_mul, mul_assoc]

/-- The action as a linear map. -/
def coneEnd (σ : R →+* R) (g : (Quaternion R)ˣ) : Module.End R (BringCone R) :=
  LinearMap.mulLeft R (g : Quaternion R) *
    LinearMap.mulRight R (mapQ σ ((g⁻¹ : (Quaternion R)ˣ) : Quaternion R))

theorem coneEnd_apply (σ : R →+* R) (g : (Quaternion R)ˣ) (p : BringCone R) :
    coneEnd σ g p = coneAct σ g p := by
  simp [coneEnd, coneAct, mul_assoc]

/-- The trace of the matrix of `y ↦ y ∘ g⁻¹` on `std` is the number of fixed points minus one. -/
theorem trace_permMat4 : ∀ g : Equiv.Perm (Fin 5), (permMat4 g).trace = (fix g : ℤ) - 1 := by
  decide +kernel

variable [Nontrivial R] (d : Golden R)

/-- Elements of `2I` over the same even permutation act in the same way, so `A₅` acts. -/
theorem coneAct_eq_of_toAlternating_eq (σ : R →+* R) {g g' : d.twoI}
    (h : d.toAlternating g = d.toAlternating g') (p : BringCone R) :
    coneAct σ g p = coneAct σ g' p := by
  have h1 : d.toAlternating (g * g'⁻¹) = 1 := by rw [map_mul, map_inv, h, mul_inv_cancel]
  have h2 : (g : (Quaternion R)ˣ) = (g * g'⁻¹ : d.twoI) * (g' : (Quaternion R)ˣ) := by simp
  rw [h2, coneAct_mul]
  rcases (d.mem_ker_iff _).mp h1 with h3 | h3
  · rw [Units.ext (h3.trans Units.val_one.symm), coneAct_one]
  · rw [Units.ext (h3.trans (Units.val_neg 1).symm)]
    simp [coneAct, mapQ_neg, mapQ_one]

omit [Nontrivial R] in
/-- The inverse of an element of `2I` has the same real part. -/
theorem re_inv (g : d.twoI) : (((g : (Quaternion R)ˣ)⁻¹ : (Quaternion R)ˣ) : Quaternion R).re =
    ((g : (Quaternion R)ˣ) : Quaternion R).re := by
  have key : ∀ u ∈ d.twoI, ((u⁻¹ : (Quaternion R)ˣ) : Quaternion R) = star (u : Quaternion R) := by
    intro u hu
    rw [d.twoI_eq_closure] at hu
    induction hu using Subgroup.closure_induction with
    | mem x hx =>
      obtain ⟨b, rfl⟩ := hx
      rfl
    | one => simp
    | mul x y _ _ hx hy =>
      rw [_root_.mul_inv_rev, Units.val_mul, hx, hy, Units.val_mul, StarMul.star_mul]
    | inv x _ hx => rw [inv_inv, hx, star_star]
  rw [key _ g.2, Quaternion.re_star]

/-- **The character of the action** is the character of `std`. -/
theorem trace_coneAct (σ : R →+* R) (hσ : σ d.φ = 1 - d.φ) (g : d.twoI) :
    LinearMap.trace R (BringCone R) (coneEnd σ g) =
      ((permMat4 (d.toAlternating g : Equiv.Perm (Fin 5))).trace : R) := by
  rw [coneEnd, trace_mulLeft_mulRight, trace_permMat4]
  change 4 * _ * σ (((g : (Quaternion R)ˣ)⁻¹ : (Quaternion R)ˣ) : Quaternion R).re = _
  rw [re_inv, d.four_mul_re_mul_re σ hσ g]
  push_cast
  ring

/-- **The action of Bring's symmetries on the quaternion cone through `2I`.** Over a nontrivial
commutative ring with one half, a root `φ` of `x² = x + 1` and an endomorphism `σ` with
`σ φ = 1 − φ`:

1. `2I` has 120 elements and maps onto `A₅` with kernel `{1, −1}`; the action `g p σ(g)⁻¹` depends
   only on the image in `A₅` and has the character of `std`;
2. on `std` and on `std ⊗ sgn` the determinant of a permutation is its sign;
3. `−1` has determinant `1`, is neither conjugation nor `L_w ∘` conjugation for a unit `w`, and
   commutes with every chirality grading. -/
theorem bring_cone_twoI_action (σ : R →+* R) (hσ : σ d.φ = 1 - d.φ) :
    (Nat.card d.twoI = 120 ∧ Function.Surjective d.toAlternating ∧
      (∀ g : d.twoI, d.toAlternating g = 1 ↔ ((g : (Quaternion R)ˣ) : Quaternion R) = 1 ∨
        ((g : (Quaternion R)ˣ) : Quaternion R) = -1) ∧
      (∀ g g' : d.twoI, d.toAlternating g = d.toAlternating g' →
        ∀ p : BringCone R, coneAct σ g p = coneAct σ g' p) ∧
      (∀ (g : d.twoI) (p : BringCone R), coneEnd σ g p = coneAct σ g p) ∧
      ∀ g : d.twoI, LinearMap.trace R (BringCone R) (coneEnd σ g) =
        ((permMat4 (d.toAlternating g : Equiv.Perm (Fin 5))).trace : R)) ∧
    (∀ g : Equiv.Perm (Fin 5), (permMat4 g).det = ((Equiv.Perm.sign g : ℤˣ) : ℤ) ∧
      (((Equiv.Perm.sign g : ℤˣ) : ℤ) • permMat4 g).det = ((Equiv.Perm.sign g : ℤˣ) : ℤ)) ∧
    LinearMap.det (-1 : Module.End R (BringCone R)) = 1 ∧
    (∀ w : BringCone R, Quaternion.normSq w = 1 →
      (-1 : Module.End R (BringCone R)) ≠ conjEnd R ∧
      (-1 : Module.End R (BringCone R)) ≠ LinearMap.mulLeft R w * conjEnd R) ∧
    ∀ u p : BringCone R, chiralGammaU u (-p) = -(chiralGammaU u p) := by
  refine ⟨⟨d.card_twoI, d.toAlternating_surjective, d.mem_ker_iff,
    fun _ _ h => coneAct_eq_of_toAlternating_eq d σ h, fun g => coneEnd_apply σ g,
    trace_coneAct d σ hσ⟩,
    fun g => ⟨permMat4_det g, twist_det_eq_sign g⟩, det_neg_one,
    fun w hw => neg_one_ne_conj ?_ w hw,
    neg_comm_chiralGammaU⟩
  intro h2
  have := d.two_mul_h
  rw [h2, zero_mul] at this
  exact zero_ne_one this

end Action

end QOU.Tetraplectic
