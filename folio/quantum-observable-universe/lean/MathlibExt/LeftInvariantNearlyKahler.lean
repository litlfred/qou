import Mathlib.LinearAlgebra.BilinearMap
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic

/-!
# The equations of a left-invariant nearly Kähler structure

Let `N` be a module over an ordered commutative ring with an alternating product `b`, a symmetric
form `g`, and an endomorphism `J` that is skew for `g`. Let `n X v` be the derivative of `J` for the
Levi-Civita connection of `g`, given by the Koszul formula in a left-invariant frame with product
`b` (`Koszul`). If `n X X = 0` and `n X (J v) = −J (n X v)`, then

* the form `ψ (X, Y, Z) = g (b X Y) (J Z) + g (b Y Z) (J X) + g (b Z X) (J Y)`, which is `−d` of the
  fundamental form, is the real part of a complex trilinear form: `ψ (J X, Y, Z) = ψ (X, J Y, Z)`
  (`psi_type`);
* `g (b X (J X)) w = g (J X) (b X w) + g X (b (J X) w) + 2 g X (b X (J w))` (`self_eq`).

The Jacobi identity is not used.

-- Ref: [arxiv-math-0612655v1] Butruille, "Homogeneous nearly Kähler manifolds", §1 and §2
-/

namespace MathlibExt.LeftInvariantNK

variable {R N : Type*} [CommRing R] [AddCommGroup N] [Module R N]

/-- The derivative of the metric at the unit element, for the frame with product `b`. -/
def dmet (g : N →ₗ[R] N →ₗ[R] R) (b : N →ₗ[R] N →ₗ[R] N) (a v w : N) : R :=
  -g (b a v) w - g v (b a w)

/-- The Koszul formula for the derivative `n` of `J`, multiplied by two. -/
def Koszul (g : N →ₗ[R] N →ₗ[R] R) (b : N →ₗ[R] N →ₗ[R] N) (J : N →ₗ[R] N) (n : N → N → N) : Prop :=
  ∀ X v w, 2 * g (n X v) w = 2 * g (b X (J v) - J (b X v)) w +
    (dmet g b X (J v) w + dmet g b (J v) X w - dmet g b w X (J v)) +
    (dmet g b X v (J w) + dmet g b v X (J w) - dmet g b (J w) X v)

/-- The derivative of the fundamental form, up to sign. -/
def psi (g : N →ₗ[R] N →ₗ[R] R) (b : N →ₗ[R] N →ₗ[R] N) (J : N →ₗ[R] N) (X Y Z : N) : R :=
  g (b X Y) (J Z) + g (b Y Z) (J X) + g (b Z X) (J Y)

variable [LinearOrder R] [IsStrictOrderedRing R] {g : N →ₗ[R] N →ₗ[R] R} {b : N →ₗ[R] N →ₗ[R] N}
  {J : N →ₗ[R] N} {n : N → N → N} (hg : ∀ x y, g x y = g y x) (hb : ∀ x y, b x y = -b y x)
  (hJ : ∀ x y, g (J x) y = -g x (J y)) (hn : Koszul g b J n)

include hg hb hJ hn

theorem formula (X v w : N) : g (n X v) w = g (b X v) (J w) + g (b X (J v)) w - g (J v) (b X w) -
    g X (b (J v) w) - g v (b X (J w)) - g X (b v (J w)) := by
  have h := hn X v w
  have s : ∀ x y z, g (b x y) z = -g (b y x) z := fun x y z => by
    rw [hb x y, map_neg, LinearMap.neg_apply]
  have s' : ∀ x y z, g z (b x y) = -g z (b y x) := fun x y z => by rw [hb x y, map_neg]
  simp only [dmet, map_sub, LinearMap.sub_apply, hJ (b X v) w] at h
  have : 2 * g (n X v) w = 2 * (g (b X v) (J w) + g (b X (J v)) w - g (J v) (b X w) -
    g X (b (J v) w) - g v (b X (J w)) - g X (b v (J w))) := by
    linear_combination h - s (J v) X w + s w X (J v) - hg (b X w) (J v) + s' w (J v) X -
      s v X (J w) + s (J w) X v - hg (b X (J w)) v + s' (J w) v X
  linarith

theorem skew (X v w : N) : g (n X v) w = -g (n X w) v := by
  rw [formula hg hb hJ hn, formula hg hb hJ hn]
  have s' : ∀ x y z, g z (b x y) = -g z (b y x) := fun x y z => by rw [hb x y, map_neg]
  linear_combination hg (b X v) (J w) + hg (b X (J v)) w - hg (J v) (b X w) - hg v (b X (J w)) -
    s' (J v) w X - s' v (J w) X

variable (h0 : ∀ X, n X X = 0) (hadd : ∀ X Y v, n (X + Y) v = n X v + n Y v)
  (hadd' : ∀ X v w, n X (v + w) = n X v + n X w)

include h0 hadd hadd' in
omit [LinearOrder R] [IsStrictOrderedRing R] hg hb hJ hn [Module R N] in
theorem alt (X Y : N) : n X Y = -n Y X := by
  have h := h0 (X + Y)
  rw [hadd, hadd', hadd', h0, h0, zero_add, add_zero] at h
  exact eq_neg_of_add_eq_zero_left h

include h0 hadd hadd'

theorem three_mul (X v w : N) : 3 * g (n X v) w = 2 * psi g b J X v w := by
  have a : ∀ x y z, g (n x y) z = -g (n y x) z := fun x y z => by
    rw [alt h0 hadd hadd' x y, map_neg, LinearMap.neg_apply]
  have e1 : g (n v w) X = g (n X v) w := by rw [skew hg hb hJ hn, a, neg_neg]
  have e2 : g (n w X) v = g (n X v) w := by rw [a, skew hg hb hJ hn, neg_neg]
  have f := formula hg hb hJ hn
  have s' : ∀ x y z, g z (b x y) = -g z (b y x) := fun x y z => by rw [hb x y, map_neg]
  have t : ∀ x y z, g (b x y) z = -g z (b y x) := fun x y z => by rw [hg, s']
  have h1 := f X v w
  have h2 := f v w X
  have h3 := f w X v
  rw [e1] at h2
  rw [e2] at h3
  rw [psi]
  linear_combination h1 + h2 + h3 - t w X (J v) - t X v (J w) - t v w (J X) + hg (b X (J v)) w +
    hg (b v (J w)) X + hg (b w (J X)) v - s' (J v) w X - s' X (J w) v - s' v (J X) w

theorem psi_type (hanti : ∀ X v, n X (J v) = -J (n X v)) (X Y Z : N) :
    psi g b J (J X) Y Z = psi g b J X (J Y) Z := by
  have h1 := three_mul hg hb hJ hn h0 hadd hadd' (J X) Y Z
  have h2 := three_mul hg hb hJ hn h0 hadd hadd' X (J Y) Z
  have h3 : n (J X) Y = n X (J Y) := by
    rw [alt h0 hadd hadd', hanti, neg_neg, hanti, alt h0 hadd hadd' X Y, map_neg, neg_neg]
  rw [h3] at h1
  linarith

omit hadd hadd' in
theorem self_eq (X w : N) :
    g (b X (J X)) w = g (J X) (b X w) + g X (b (J X) w) + 2 * g X (b X (J w)) := by
  have h := formula hg hb hJ hn X X w
  have h1 : g (b X X) (J w) = 0 := by
    have h2 := congrArg (fun y => g y (J w)) (hb X X)
    simp only [map_neg, LinearMap.neg_apply] at h2
    linarith
  rw [h0, map_zero, LinearMap.zero_apply, h1] at h
  linear_combination -h

end MathlibExt.LeftInvariantNK
