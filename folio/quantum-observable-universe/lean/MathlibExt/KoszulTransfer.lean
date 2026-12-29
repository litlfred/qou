import Mathlib.Algebra.Group.Hom.Basic
import Mathlib.Algebra.Ring.Invertible
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Ring

/-!
# The Koszul formula, and its transfer along a map of Lie algebras

Let `A` be a commutative ring in which `2` is a unit ("functions") and `𝔛` an abelian group
("vector fields") with a bracket `br`, an action `ρ u : A → A` of each field on functions and a
symmetric biadditive metric `g : 𝔛 → 𝔛 → A`. A map `∇ : 𝔛 → 𝔛 → 𝔛` is
*torsion-free* if `∇ u v − ∇ v u = [u, v]` and *metric* if
`ρ u (g v w) = g (∇ u v) w + g v (∇ u w)`.

* `koszul`: these two conditions determine `2 g(∇ᵤ v, w)`. Nothing is assumed about `br` and `ρ`,
  not even additivity.
* `leviCivita_unique`: so there is at most one such `∇` if the metric is nondegenerate.
* `leviCivita_transfer`: let `𝔩` be a second such system, over a ring `R`, and let `φ : 𝔩 → 𝔛`
  preserve the brackets and send the metric of `𝔩` to functions that every `φ x` kills. If a
  field that is orthogonal to the image of `φ` is zero, then `∇_{φ x} (φ y) = φ (∇_x y)`.

The last statement is the standard fact that the Levi-Civita connection of a left-invariant metric
is given on left-invariant fields by the Koszul formula of the Lie algebra. It holds on every
manifold with a frame whose brackets and scalar products are constant, so on quotients
`Γ\G` too.
-/

namespace MathlibExt.Koszul

variable {A R 𝔛 𝔩 : Type*} [CommRing A] [CommRing R] [AddCommGroup 𝔛] [AddCommGroup 𝔩]

/-- `∇` is torsion-free for the bracket `br` and preserves the metric `g`. -/
structure IsLeviCivita (br : 𝔛 → 𝔛 → 𝔛) (ρ : 𝔛 → A → A) (g : 𝔛 →+ 𝔛 →+ A)
    (nabla : 𝔛 → 𝔛 → 𝔛) : Prop where
  torsion : ∀ u v, nabla u v - nabla v u = br u v
  metric : ∀ u v w, ρ u (g v w) = g (nabla u v) w + g v (nabla u w)

variable {br : 𝔛 → 𝔛 → 𝔛} {ρ : 𝔛 → A → A} {g : 𝔛 →+ 𝔛 →+ A} {nabla : 𝔛 → 𝔛 → 𝔛}

/-- **The Koszul formula.** -/
theorem IsLeviCivita.koszul (h : IsLeviCivita br ρ g nabla) (symm : ∀ u v, g u v = g v u)
    (u v w : 𝔛) :
    2 * g (nabla u v) w = ρ u (g v w) + ρ v (g u w) - ρ w (g u v)
      + g (br u v) w - g (br v w) u + g (br w u) v := by
  rw [← h.torsion u v, ← h.torsion v w, ← h.torsion w u, h.metric, h.metric, h.metric]
  simp only [map_sub, AddMonoidHom.sub_apply]
  rw [symm v (nabla u w), symm u (nabla v w), symm u (nabla w v)]
  ring

/-- **At most one torsion-free metric connection**, for a nondegenerate metric. -/
theorem leviCivita_unique (h2 : IsUnit (2 : A)) (symm : ∀ u v, g u v = g v u)
    (nondeg : ∀ x, (∀ y, g x y = 0) → x = 0) {nabla' : 𝔛 → 𝔛 → 𝔛}
    (h : IsLeviCivita br ρ g nabla) (h' : IsLeviCivita br ρ g nabla') : nabla = nabla' := by
  funext u v
  refine sub_eq_zero.1 (nondeg _ fun w => h2.mul_left_cancel ?_)
  rw [map_sub, AddMonoidHom.sub_apply, mul_sub, h.koszul symm, h'.koszul symm, sub_self, mul_zero]

/-- **On fields that come from a Lie algebra with constant metric, the Levi-Civita connection is
the one of the Lie algebra.** On `𝔩` the functions are the scalars `R` and the fields kill them. -/
theorem leviCivita_transfer (h2 : IsUnit (2 : A)) (symm : ∀ u v, g u v = g v u)
    {brL : 𝔩 → 𝔩 → 𝔩} {gL : 𝔩 →+ 𝔩 →+ R} {nablaL : 𝔩 → 𝔩 → 𝔩} (symmL : ∀ x y, gL x y = gL y x)
    (c : R →+* A) (φ : 𝔩 →+ 𝔛) (hbr : ∀ x y, φ (brL x y) = br (φ x) (φ y))
    (hg : ∀ x y, g (φ x) (φ y) = c (gL x y)) (hρ : ∀ x r, ρ (φ x) (c r) = 0)
    (nondeg : ∀ x, (∀ y, g x (φ y) = 0) → x = 0)
    (h : IsLeviCivita br ρ g nabla) (hL : IsLeviCivita brL (fun _ _ => 0) gL nablaL) (x y : 𝔩) :
    nabla (φ x) (φ y) = φ (nablaL x y) := by
  refine sub_eq_zero.1 (nondeg _ fun z => h2.mul_left_cancel ?_)
  have e := congrArg c (hL.koszul symmL x y z)
  simp only [map_mul, map_ofNat, map_add, map_sub, map_zero] at e
  rw [map_sub, AddMonoidHom.sub_apply, mul_sub, h.koszul symm, hg, hg, hg, hg, hρ, hρ, hρ,
    ← hbr, ← hbr, ← hbr, hg, hg, hg, e]
  ring

end MathlibExt.Koszul
