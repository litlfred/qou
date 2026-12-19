import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
import Mathlib.LinearAlgebra.Determinant
import Mathlib.Tactic.Ring

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Invariant alternating 3-forms on `𝔰𝔩₂`: the one direction of the associator tower

Drinfeld (*Quasi-Hopf algebras*, 1990) and Davydov (*Twisting of monoidal structures*, 1997):
the first-order deformations of the symmetric category `Rep 𝔤` as a braided monoidal category
with fixed symmetric braiding are classified by `H³_DY(Rep 𝔤) = (Λ³𝔤)^𝔤`; for simple `𝔤` this
is one-dimensional, spanned by the Cartan 3-form `(a, b, c) ↦ κ(a, [b, c])`. The KZ associator
`Φ = 1 + (ħ²/24)[t₁₂, t₂₃] + …` deforms along exactly this class. This file proves the `𝔰𝔩₂`
case over any commutative ring, in the basis `e, f, h` (`[h,e] = 2e`, `[h,f] = −2f`,
`[e,f] = h`), coordinates `x = x₀ e + x₁ f + x₂ h`:

* `alternating_eq_smul_det`: every alternating trilinear form on `R³` is `c · det`
  (`Λ³` of a free rank-3 module is free of rank one; Mathlib's `Basis.det` uniqueness).
* `det_ad_invariant`: `det` is `𝔰𝔩₂`-invariant, `det([x,a],b,c) + det(a,[x,b],c) +
  det(a,b,[x,c]) = 0`, because `ad x` is traceless.
* `cartan_eq_two_det`: the Cartan 3-form with the trace form
  `κ(x, y) = tr(xy) = x₀y₁ + x₁y₀ + 2x₂y₂` is `2 · det`.

So `(Λ³𝔰𝔩₂*)^{𝔰𝔩₂} = R · det`, and when `2` is a unit it is `R · (Cartan form)`: one direction.
This is the contrast with `FibonacciOcneanuRigidity`, where the Fibonacci fusion category has
no direction at all (`H³ = 0`, Etingof–Nikshych–Ostrik `van`). The tower is a one-parameter
deformation of a non-fusion category; fusion points are isolated.

Reading (cited, not formalised): the identification of Davydov–Yetter cohomology of `Rep 𝔤`
with `(Λ^• 𝔤)^𝔤` in degree 3 (Drinfeld 1990 §3; Davydov 1997; Etingof–Gelaki–Nikshych–Ostrik,
*Tensor Categories*, §7.22).
-/

namespace QOU.BraidsAndKnots.RationalAssociator.SlTwoInvariantThreeForm

variable {R : Type*} [CommRing R]

/-- The `𝔰𝔩₂` bracket in coordinates `(e, f, h)`. -/
def br (x y : Fin 3 → R) : Fin 3 → R :=
  ![2 * (x 2 * y 0 - x 0 * y 2), -2 * (x 2 * y 1 - x 1 * y 2), x 0 * y 1 - x 1 * y 0]

/-- The trace form `tr(xy)` on `𝔰𝔩₂` in coordinates `(e, f, h)`. -/
def kappa (x y : Fin 3 → R) : R := x 0 * y 1 + x 1 * y 0 + 2 * (x 2 * y 2)

/-- The determinant of three coordinate vectors. -/
def det3 (a b c : Fin 3 → R) : R := Matrix.det ![a, b, c]

theorem det3_eq (a b c : Fin 3 → R) : det3 a b c =
    a 0 * b 1 * c 2 - a 0 * b 2 * c 1 - a 1 * b 0 * c 2 + a 1 * b 2 * c 0 +
      a 2 * b 0 * c 1 - a 2 * b 1 * c 0 := by
  simp [det3, Matrix.det_fin_three]

/-- Sanity check of the bracket: `[h, e] = 2e`, `[h, f] = −2f`, `[e, f] = h`. -/
theorem br_basis :
    br (Pi.single 2 1) (Pi.single 0 1) = (2 : R) • (Pi.single 0 1 : Fin 3 → R) ∧
    br (Pi.single 2 1) (Pi.single 1 1) = (-2 : R) • (Pi.single 1 1 : Fin 3 → R) ∧
    br (Pi.single 0 1) (Pi.single 1 1) = (Pi.single 2 1 : Fin 3 → R) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext i <;> fin_cases i <;> simp [br]

/-- **Invariance.** `det` is `ad`-invariant: `ad x` has trace zero. -/
theorem det_ad_invariant (x a b c : Fin 3 → R) :
    det3 (br x a) b c + det3 a (br x b) c + det3 a b (br x c) = 0 := by
  simp only [det3_eq, br, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons]
  ring

/-- **The Cartan 3-form is `2 · det`.** -/
theorem cartan_eq_two_det (a b c : Fin 3 → R) : kappa a (br b c) = 2 * det3 a b c := by
  simp only [det3_eq, kappa, br, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
    Matrix.head_cons, Matrix.tail_cons]
  ring

/-- **`Λ³` of `R³` is one-dimensional.** Every alternating trilinear form is a multiple of the
determinant, the multiple being its value on the basis `(e, f, h)`. -/
theorem alternating_eq_smul_det (ω : (Fin 3 → R) [⋀^Fin 3]→ₗ[R] R) :
    ω = ω (Pi.basisFun R (Fin 3)) • (Pi.basisFun R (Fin 3)).det :=
  ω.eq_smul_basis_det (Pi.basisFun R (Fin 3))

/-- **The invariant 3-forms on `𝔰𝔩₂`.** Every alternating trilinear form is `c · det`, and every
such form is invariant; when `2` is a unit, `det = ½ · Cartan`. So the space is `R`, spanned by
the Cartan form: the single direction `ħ` of the associator tower. -/
theorem invariant_three_forms (ω : (Fin 3 → R) [⋀^Fin 3]→ₗ[R] R) :
    ∃ c : R, (∀ a b d, ω ![a, b, d] = c * det3 a b d) ∧
      ∀ x a b d, ω ![br x a, b, d] + ω ![a, br x b, d] + ω ![a, b, br x d] = 0 := by
  refine ⟨ω (Pi.basisFun R (Fin 3)), fun a b d => ?_, fun x a b d => ?_⟩
  · conv_lhs => rw [alternating_eq_smul_det ω]
    rw [AlternatingMap.smul_apply, smul_eq_mul, Pi.basisFun_det]
    rfl
  · have h : ∀ a b d : Fin 3 → R, ω ![a, b, d] = ω (Pi.basisFun R (Fin 3)) * det3 a b d := by
      intro a b d
      conv_lhs => rw [alternating_eq_smul_det ω]
      rw [AlternatingMap.smul_apply, smul_eq_mul, Pi.basisFun_det]
      rfl
    rw [h, h, h, ← mul_add, ← mul_add, det_ad_invariant, mul_zero]

end QOU.BraidsAndKnots.RationalAssociator.SlTwoInvariantThreeForm
