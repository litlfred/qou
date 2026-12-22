import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A rotational Beltrami field is a Reeb field

The dictionary step of `prop:reeb-turing-completeness-classical` (Etnyre and Ghrist), as algebra.
A closed oriented 3-manifold is parallelizable, so a vector field is a triple `Fin 3 → C` over the
ring `C` of functions. `G` holds the metric coefficients and `m` is the volume form on the frame.
The curl of `X` is defined by `d (g X ·) = vol (curl X, ·, ·)`; only this relation is used, so
the exterior derivative enters as the 2-form `dα` it produces. If `curl X = f X` with `f` and the
squared length `g X X` invertible, then `α = g X ·` has `X / g X X` as its Reeb field, and
`α ∧ dα` is an invertible multiple of the volume on frames that contain `X`.

The hypothesis `curl X = f X` with `f` invertible is needed: it is what makes `α` a contact form.
-/

namespace QOU.InformationTheory

variable {C : Type*} [CommRing C]

/-- The metric pairing `g X v` with coefficients `G`. -/
def pairing (G : Fin 3 → Fin 3 → C) (X v : Fin 3 → C) : C :=
  ∑ i, ∑ j, G i j * X i * v j

/-- The volume form with value `m` on the frame. -/
def vol (m : C) (u v w : Fin 3 → C) : C :=
  m * (u 0 * (v 1 * w 2 - v 2 * w 1) - u 1 * (v 0 * w 2 - v 2 * w 0) +
    u 2 * (v 0 * w 1 - v 1 * w 0))

/-- `X` is a rotational Beltrami field for `(G, m)`: `dα` is the 2-form `d (g X ·)`, the curl of `X`
is `f X`, and both `f` and the squared length `h` are units. -/
structure IsRotationalBeltrami (G : Fin 3 → Fin 3 → C) (m : C)
    (dα : (Fin 3 → C) → (Fin 3 → C) → C) (X : Fin 3 → C) (f h : Cˣ) : Prop where
  /-- `d (g X ·) = vol (curl X, ·, ·)` with `curl X = f X`. -/
  curl_eq : ∀ v w, dα v w = vol m (fun i => (f : C) * X i) v w
  /-- `h` is the squared length of `X`. -/
  length_eq : pairing G X X = h

variable {G : Fin 3 → Fin 3 → C} {m : C} {dα : (Fin 3 → C) → (Fin 3 → C) → C} {X : Fin 3 → C}
  {f h : Cˣ}

/-- The Reeb conditions `α R = 1` and `dα (R, ·) = 0` hold for `R = X / g X X`. -/
theorem IsRotationalBeltrami.reeb (H : IsRotationalBeltrami G m dα X f h) :
    pairing G X (fun i => ((h⁻¹ : Cˣ) : C) * X i) = 1 ∧
      ∀ v, dα (fun i => ((h⁻¹ : Cˣ) : C) * X i) v = 0 := by
  refine ⟨?_, fun v => by rw [H.curl_eq, vol]; ring⟩
  have h₁ : pairing G X (fun i => ((h⁻¹ : Cˣ) : C) * X i) = ((h⁻¹ : Cˣ) : C) * pairing G X X := by
    simp only [pairing, Fin.sum_univ_three]; ring
  rw [h₁, H.length_eq, Units.inv_mul]

/-- `α ∧ dα`, evaluated by the shuffle formula. -/
def wedge {V : Type*} (α : V → C) (β : V → V → C) (u v w : V) : C :=
  α u * β v w - α v * β u w + α w * β u v

/-- **Contact condition.** On a frame that starts with `X`, `α ∧ dα` is the unit `h f` times the
volume, so `α` is a contact form where the volume form does not vanish. -/
theorem IsRotationalBeltrami.wedge_eq (H : IsRotationalBeltrami G m dα X f h) (v w : Fin 3 → C) :
    wedge (pairing G X) dα X v w = ((h * f : Cˣ) : C) * vol m X v w := by
  simp only [wedge, H.length_eq, H.curl_eq, vol, Units.val_mul]
  ring

end QOU.InformationTheory
