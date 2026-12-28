import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# The exterior derivative of a covector field in three dimensions, as a curl

`A` is a commutative ring with three derivations `D 0`, `D 1`, `D 2`; for smooth functions on an
open set of `ℝ³` they are the partial derivatives. A vector field and a covector field are triples
in `A`. The exterior derivative `dform` is defined by Koszul's formula with the bracket of vector
fields, and the wedge product with a one-form by its three-term formula.

* `dform_eq_curl`: `dα(V, W) = curl α · (V × W)`.
* `wedge_dform`: `α ∧ dα = (α · curl α) vol`.
* `curl_smul`: `curl (h α) = h curl α + ∇h × α`.
* `wedge_dform_smul`: `(fξ) ∧ d(fξ) = f² (ξ · curl ξ) vol`.
* `dform_smul_plane`: on the plane field orthogonal to a unit field `ξ`,
  `d(fξ)(V, W) = f (ξ · curl ξ) ξ · (V × W)`.
* `dot_curl_smul`: `(hξ) · curl (hξ) = h² (ξ · curl ξ)`.
-/

set_option autoImplicit false

namespace QOU.FluidDynamics.PlaneField

variable {A : Type*} [CommRing A] (D : Fin 3 → Derivation ℤ A A)

/-- The dot product of two triples. -/
def dot (a b : Fin 3 → A) : A := a 0 * b 0 + a 1 * b 1 + a 2 * b 2

/-- The cross product of two triples. -/
def cross (a b : Fin 3 → A) : Fin 3 → A :=
  ![a 1 * b 2 - a 2 * b 1, a 2 * b 0 - a 0 * b 2, a 0 * b 1 - a 1 * b 0]

/-- The gradient of a function. -/
def grad (f : A) : Fin 3 → A := fun i => D i f

/-- The curl of a triple. -/
def curl (a : Fin 3 → A) : Fin 3 → A :=
  ![D 1 (a 2) - D 2 (a 1), D 2 (a 0) - D 0 (a 2), D 0 (a 1) - D 1 (a 0)]

/-- The derivative of a function along a vector field. -/
def along (V : Fin 3 → A) (f : A) : A := V 0 * D 0 f + V 1 * D 1 f + V 2 * D 2 f

/-- The bracket of two vector fields. -/
def bracket (V W : Fin 3 → A) : Fin 3 → A := fun j => along D V (W j) - along D W (V j)

/-- The exterior derivative of a covector field, by Koszul's formula. -/
def dform (α V W : Fin 3 → A) : A :=
  along D V (dot α W) - along D W (dot α V) - dot α (bracket D V W)

/-- The three-form `α ∧ dα`, evaluated on three vector fields. -/
def wedgeD (α U V W : Fin 3 → A) : A :=
  dot α U * dform D α V W + dot α V * dform D α W U + dot α W * dform D α U V

/-- The cross product in terms of the dot product. -/
theorem dot_cross (a b c : Fin 3 → A) : dot a (cross b c)
    = a 0 * (b 1 * c 2 - b 2 * c 1) + a 1 * (b 2 * c 0 - b 0 * c 2)
      + a 2 * (b 0 * c 1 - b 1 * c 0) := rfl

/-- The dot product with a curl. -/
theorem dot_curl (a b : Fin 3 → A) : dot a (curl D b)
    = a 0 * (D 1 (b 2) - D 2 (b 1)) + a 1 * (D 2 (b 0) - D 0 (b 2))
      + a 2 * (D 0 (b 1) - D 1 (b 0)) := rfl

theorem dot_comm (a b : Fin 3 → A) : dot a b = dot b a := by simp only [dot]; ring

/-- **`dα(V, W) = curl α · (V × W)`.** -/
theorem dform_eq_curl (α V W : Fin 3 → A) : dform D α V W = dot (curl D α) (cross V W) := by
  change _ = (D 1 (α 2) - D 2 (α 1)) * (V 1 * W 2 - V 2 * W 1)
    + (D 2 (α 0) - D 0 (α 2)) * (V 2 * W 0 - V 0 * W 2)
    + (D 0 (α 1) - D 1 (α 0)) * (V 0 * W 1 - V 1 * W 0)
  simp only [dform, along, bracket, dot, map_add, Derivation.leibniz, smul_eq_mul]
  ring

/-- **`α ∧ dα = (α · curl α) vol`.** -/
theorem wedge_dform (α U V W : Fin 3 → A) :
    wedgeD D α U V W = dot α (curl D α) * dot U (cross V W) := by
  simp only [wedgeD, dform_eq_curl, dot_cross, dot_curl]
  simp only [dot]
  change _ * ((D 1 (α 2) - D 2 (α 1)) * _ + (D 2 (α 0) - D 0 (α 2)) * _
      + (D 0 (α 1) - D 1 (α 0)) * _)
    + _ * ((D 1 (α 2) - D 2 (α 1)) * _ + (D 2 (α 0) - D 0 (α 2)) * _
      + (D 0 (α 1) - D 1 (α 0)) * _)
    + _ * ((D 1 (α 2) - D 2 (α 1)) * _ + (D 2 (α 0) - D 0 (α 2)) * _
      + (D 0 (α 1) - D 1 (α 0)) * _) = _
  ring

/-- **The product rule `curl (h α) = h curl α + ∇h × α`.** -/
theorem curl_smul (h : A) (α : Fin 3 → A) :
    curl D (h • α) = h • curl D α + cross (grad D h) α := by
  have e : ∀ i j, D i (h * α j) = h * D i (α j) + α j * D i h := fun i j => by
    rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul]
  funext i
  fin_cases i
  · change D 1 (h * α 2) - D 2 (h * α 1)
      = h * (D 1 (α 2) - D 2 (α 1)) + (D 1 h * α 2 - D 2 h * α 1)
    rw [e, e]; ring
  · change D 2 (h * α 0) - D 0 (h * α 2)
      = h * (D 2 (α 0) - D 0 (α 2)) + (D 2 h * α 0 - D 0 h * α 2)
    rw [e, e]; ring
  · change D 0 (h * α 1) - D 1 (h * α 0)
      = h * (D 0 (α 1) - D 1 (α 0)) + (D 0 h * α 1 - D 1 h * α 0)
    rw [e, e]; ring

/-- **`(hξ) · curl (hξ) = h² (ξ · curl ξ)`.** The gradient of `h` drops out. -/
theorem dot_curl_smul (h : A) (ξ : Fin 3 → A) :
    dot (h • ξ) (curl D (h • ξ)) = h ^ 2 * dot ξ (curl D ξ) := by
  simp only [dot_curl, Pi.smul_apply, Derivation.leibniz, smul_eq_mul]
  ring

/-- **`(fξ) ∧ d(fξ) = f² (ξ · curl ξ) vol`.** -/
theorem wedge_dform_smul (f : A) (ξ U V W : Fin 3 → A) :
    wedgeD D (f • ξ) U V W = f ^ 2 * dot ξ (curl D ξ) * dot U (cross V W) := by
  rw [wedge_dform, dot_curl_smul]

/-- **The Levi datum of a plane field is one scalar.** For a unit field `ξ` and fields `V`, `W`
orthogonal to it, `d(fξ)(V, W) = f (ξ · curl ξ) ξ · (V × W)`. -/
theorem dform_smul_plane (f : A) (ξ V W : Fin 3 → A) (h1 : dot ξ ξ = 1) (hV : dot ξ V = 0)
    (hW : dot ξ W = 0) :
    dform D (f • ξ) V W = f * dot ξ (curl D ξ) * dot ξ (cross V W) := by
  rw [dform_eq_curl, curl_smul]
  -- a component of `C` in the plane does not pair with `V × W`
  have key : ∀ C : Fin 3 → A, dot C (cross V W) = dot ξ C * dot ξ (cross V W) := fun C => by
    simp only [dot_cross]
    simp only [dot] at h1 hV hW ⊢
    linear_combination (-(C 0 * (V 1 * W 2 - V 2 * W 1) + C 1 * (V 2 * W 0 - V 0 * W 2)
        + C 2 * (V 0 * W 1 - V 1 * W 0))) * h1
      + ((ξ 1 * C 2 - ξ 2 * C 1) * V 0 + (ξ 2 * C 0 - ξ 0 * C 2) * V 1
        + (ξ 0 * C 1 - ξ 1 * C 0) * V 2) * hW
      - ((ξ 1 * C 2 - ξ 2 * C 1) * W 0 + (ξ 2 * C 0 - ξ 0 * C 2) * W 1
        + (ξ 0 * C 1 - ξ 1 * C 0) * W 2) * hV
  have h2 : dot ξ (f • curl D ξ + cross (grad D f) ξ) = f * dot ξ (curl D ξ) := by
    change ξ 0 * (f * curl D ξ 0 + (D 1 f * ξ 2 - D 2 f * ξ 1))
      + ξ 1 * (f * curl D ξ 1 + (D 2 f * ξ 0 - D 0 f * ξ 2))
      + ξ 2 * (f * curl D ξ 2 + (D 0 f * ξ 1 - D 1 f * ξ 0)) = _
    simp only [dot]
    ring
  rw [key, h2]

/-! ## Every item of the proposition in one statement -/

omit D in
/-- A component of `C` in the plane orthogonal to a unit vector `ξ` does not pair with an area element of that plane. -/
theorem dot_cross_plane {ξ v w : Fin 3 → A} (h1 : dot ξ ξ = 1) (hv : dot ξ v = 0) (hw : dot ξ w = 0) (C : Fin 3 → A) :
    dot C (cross v w) = dot ξ C * dot ξ (cross v w) := by
  simp only [dot_cross]
  simp only [dot] at h1 hv hw ⊢
  linear_combination (-(C 0 * (v 1 * w 2 - v 2 * w 1) + C 1 * (v 2 * w 0 - v 0 * w 2) + C 2 * (v 0 * w 1 - v 1 * w 0))) * h1
    + ((ξ 1 * C 2 - ξ 2 * C 1) * v 0 + (ξ 2 * C 0 - ξ 0 * C 2) * v 1 + (ξ 0 * C 1 - ξ 1 * C 0) * v 2) * hw
    - ((ξ 1 * C 2 - ξ 2 * C 1) * w 0 + (ξ 2 * C 0 - ξ 0 * C 2) * w 1 + (ξ 0 * C 1 - ξ 1 * C 0) * w 2) * hv

/-- **Every item of `prop:core-levi-form`.** (a) and (b) are the two pointwise identities, over a commutative ring. (c), (d), (e) are
the three identities of vector calculus, over a commutative ring with three derivations. The Levi datum of the plane field orthogonal
to a unit field `ξ`: `(fξ) ∧ d(fξ) = f² (ξ · curl ξ) vol`, its restriction to the plane is `f (ξ · curl ξ)` times the area form, and
`(fξ) · curl (fξ) = f² (ξ · curl ξ)`. At a point `ev` where `f` is not zero, with values in a ring without zero divisors, the
three-form is not zero exactly when `ξ · curl ξ` is not. The two examples: a shear field `(s, c, 0)` with `∂₃ s = c`, `∂₃ c = -s`
has `ξ · curl ξ = s² + c²`, and a constant field has `ξ · curl ξ = 0`. -/
theorem core_levi_form_every_item :
    (∀ (f : A) (ξ C v w : Fin 3 → A), dot ξ ξ = 1 → dot ξ v = 0 → dot ξ w = 0 →
      f * dot C (cross v w) = f * dot ξ C * dot ξ (cross v w)) ∧
    (∀ (f : A) (ξ C g : Fin 3 → A), dot (f • ξ) (f • C + cross g ξ) = f ^ 2 * dot ξ C) ∧
    (∀ α V W : Fin 3 → A, dform D α V W = dot (curl D α) (cross V W)) ∧
    (∀ α U V W : Fin 3 → A, wedgeD D α U V W = dot α (curl D α) * dot U (cross V W)) ∧
    (∀ (h : A) (α : Fin 3 → A), curl D (h • α) = h • curl D α + cross (grad D h) α) ∧
    (∀ (f : A) (ξ U V W : Fin 3 → A), wedgeD D (f • ξ) U V W = f ^ 2 * dot ξ (curl D ξ) * dot U (cross V W) ∧
      dot (f • ξ) (curl D (f • ξ)) = f ^ 2 * dot ξ (curl D ξ) ∧
      (dot ξ ξ = 1 → dot ξ V = 0 → dot ξ W = 0 → dform D (f • ξ) V W = f * dot ξ (curl D ξ) * dot ξ (cross V W)) ∧
      ∀ {K : Type*} [CommRing K] [NoZeroDivisors K] (ev : A →+* K), ev f ≠ 0 → ev (dot U (cross V W)) = 1 →
        (ev (wedgeD D (f • ξ) U V W) ≠ 0 ↔ ev (dot ξ (curl D ξ)) ≠ 0)) ∧
    (∀ s c : A, D 2 s = c → D 2 c = -s → dot ![s, c, 0] (curl D ![s, c, 0]) = s ^ 2 + c ^ 2) ∧
    ∀ ξ : Fin 3 → A, (∀ i j, D i (ξ j) = 0) → dot ξ (curl D ξ) = 0 := by
  refine ⟨fun f ξ C v w h1 hv hw => by rw [dot_cross_plane h1 hv hw C, mul_assoc], fun f ξ C g => ?_, dform_eq_curl D, wedge_dform D,
    curl_smul D, fun f ξ U V W => ⟨wedge_dform_smul D f ξ U V W, dot_curl_smul D f ξ, dform_smul_plane D f ξ V W,
      fun ev hf hv => ?_⟩, fun s c h1 h2 => ?_, fun ξ h => ?_⟩
  · change f * ξ 0 * (f * C 0 + (g 1 * ξ 2 - g 2 * ξ 1)) + f * ξ 1 * (f * C 1 + (g 2 * ξ 0 - g 0 * ξ 2))
      + f * ξ 2 * (f * C 2 + (g 0 * ξ 1 - g 1 * ξ 0)) = f ^ 2 * (ξ 0 * C 0 + ξ 1 * C 1 + ξ 2 * C 2)
    ring
  · rw [wedge_dform_smul, map_mul, hv, mul_one, map_mul, map_pow]
    exact ⟨fun h k => h (by rw [k, mul_zero]), fun h => mul_ne_zero (pow_ne_zero 2 hf) h⟩
  · rw [dot_curl]
    simp [h1, h2]
    ring
  · rw [dot_curl]
    simp [h]

end QOU.FluidDynamics.PlaneField
