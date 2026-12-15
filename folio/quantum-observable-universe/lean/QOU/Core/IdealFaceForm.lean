/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.Algebra.Star.Basic
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FinCases
import Mathlib.Algebra.BigOperators.Fin

/-!
# QOU.Core.IdealFaceForm — the geodesic face through three ideal vertices, ring-first

Ideal points of `H³` are lines in `K²` (`K = ℂ`); write `[u v] = u₁ v₂ − u₂ v₁`. For three
ideal vertices `a, b, c` the function

  `T_{abc}(x) = [a c]^* [b c] [a x] [b x]^*`,   `Φ_{abc}(x) = T_{abc}(x) − T_{abc}(x)^*`

is `2i` times a Hermitian form in `x`, and `Φ_{abc}(x) = 2i |[a c]|² |[b x]|² Im z`, with
`z = [a x][b c]/([a c][b x])` the cross-ratio. Its zero set is the circle through `a, b, c`
(the boundary of the geodesic face spanned by them), and its sign says on which side of the
oriented circle `x` lies. This file proves, over any commutative `*`-ring:

* `faceForm_self_left/mid/right`: `Φ_{abc}` vanishes at `a`, `b`, `c`;
* `faceForm_swap`, `faceForm_cycle`: **`Φ` is alternating** in `(a, b, c)` (the cyclic law
  is the Plücker relation);
* `faceForm_smul_*`: rescaling a vertex `a ↦ λ a` multiplies `Φ` by `λ λ^*`;
* `faceForm_map`: **`Φ` is invariant under `SL(2)`**: `Φ_{ga,gb,gc}(gx) = Φ_{abc}(x)`.

So a face pairing that sends the vertices of one face to (multiples of) the vertices of
another, by an odd relabelling, carries the face form to a negative multiple of the
partner's: the face to the face, and the tetrahedron's side to the opposite side. This is
the algebraic core of the face step of Poincaré's polyhedron theorem.

-- Ref: [ratcliffe] §4.3 (cross ratio; circles in the Riemann sphere)
-- Ref: [beardon1983] §4.4 (cross-ratios, circles and Hermitian forms)
-/

namespace QOU.Core.IdealFaceForm

variable {K : Type*} [CommRing K]
/-- The bracket `[u v] = u₁ v₂ − u₂ v₁`. -/
def br (u v : K × K) : K := u.1 * v.2 - u.2 * v.1

theorem br_self (u : K × K) : br u u = 0 := by simp only [br]; ring

theorem br_swap (u v : K × K) : br v u = - br u v := by simp only [br]; ring

theorem br_smul_left (l : K) (u v : K × K) : br (l • u) v = l * br u v := by
  simp only [br, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

theorem br_smul_right (l : K) (u v : K × K) : br u (l • v) = l * br u v := by
  simp only [br, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]; ring

/-- The linear map `(u₁, u₂) ↦ (p u₁ + q u₂, r u₁ + s u₂)`. -/
def lin (p q r s : K) (u : K × K) : K × K := (p * u.1 + q * u.2, r * u.1 + s * u.2)

theorem br_lin (p q r s : K) (u v : K × K) :
    br (lin p q r s u) (lin p q r s v) = (p * s - q * r) * br u v := by
  simp only [br, lin]; ring

variable [StarRing K]

/-- `T_{abc}(x) = [a c]^* [b c] [a x] [b x]^*`. -/
def faceT (a b c x : K × K) : K := star (br a c) * br b c * br a x * star (br b x)

/-- **The face form** `Φ_{abc}(x) = T_{abc}(x) − T_{abc}(x)^*` (`2i` times a Hermitian form
in `x`). -/
def faceForm (a b c x : K × K) : K := faceT a b c x - star (faceT a b c x)

theorem star_faceForm (a b c x : K × K) : star (faceForm a b c x) = - faceForm a b c x := by
  simp only [faceForm, star_sub, star_star]; ring

theorem faceForm_self_left (a b c : K × K) : faceForm a b c a = 0 := by
  simp [faceForm, faceT, br_self]

theorem faceForm_self_mid (a b c : K × K) : faceForm a b c b = 0 := by
  simp [faceForm, faceT, br_self]

theorem faceForm_self_right (a b c : K × K) : faceForm a b c c = 0 := by
  simp only [faceForm, faceT, star_mul, star_star]; ring

theorem faceForm_rep12 (a c x : K × K) : faceForm a a c x = 0 := by
  simp only [faceForm, faceT, star_mul, star_star]; ring

theorem faceForm_rep13 (a b x : K × K) : faceForm a b a x = 0 := by
  simp [faceForm, faceT, br_self]

theorem faceForm_rep23 (a b x : K × K) : faceForm a b b x = 0 := by
  simp [faceForm, faceT, br_self]

/-- Swapping the first two vertices negates the face form. -/
theorem faceForm_swap (a b c x : K × K) : faceForm b a c x = - faceForm a b c x := by
  simp only [faceForm, faceT, star_mul, star_star]; ring

/-- **The face form is invariant under a cyclic relabelling** (Plücker). -/
theorem faceForm_cycle (a b c x : K × K) : faceForm b c a x = faceForm a b c x := by
  simp only [faceForm, faceT, br, star_mul, star_star, star_sub]; ring

theorem faceForm_swap23 (a b c x : K × K) : faceForm a c b x = - faceForm a b c x := by
  rw [← faceForm_cycle a c b x, faceForm_swap, faceForm_cycle]

theorem faceForm_swap13 (a b c x : K × K) : faceForm c b a x = - faceForm a b c x := by
  rw [← faceForm_cycle c b a x, faceForm_swap23, faceForm_cycle]

theorem faceForm_smul_left (l : K) (a b c x : K × K) :
    faceForm (l • a) b c x = l * star l * faceForm a b c x := by
  simp only [faceForm, faceT, br_smul_left, star_mul, star_star]; ring

theorem faceForm_smul_mid (l : K) (a b c x : K × K) :
    faceForm a (l • b) c x = l * star l * faceForm a b c x := by
  simp only [faceForm, faceT, br_smul_left, star_mul, star_star]; ring

theorem faceForm_smul_right (l : K) (a b c x : K × K) :
    faceForm a b (l • c) x = l * star l * faceForm a b c x := by
  simp only [faceForm, faceT, br_smul_right, star_mul, star_star]; ring

theorem faceForm_smul_point (l : K) (a b c x : K × K) :
    faceForm a b c (l • x) = l * star l * faceForm a b c x := by
  simp only [faceForm, faceT, br_smul_right, star_mul, star_star]; ring

/-- **The face form is invariant under `SL(2)`.** -/
theorem faceForm_lin {p q r s : K} (h : p * s - q * r = 1) (a b c x : K × K) :
    faceForm (lin p q r s a) (lin p q r s b) (lin p q r s c) (lin p q r s x) =
      faceForm a b c x := by
  simp only [faceForm, faceT, br_lin, h, one_mul]

/-- Exchanging the third vertex and the test point negates the face form: `Φ_{abc}(d)` is
alternating in all four arguments. -/
theorem faceForm_swap_point (a b c d : K × K) : faceForm a b d c = - faceForm a b c d := by
  simp only [faceForm, faceT, star_mul, star_star]; ring

/-! ## The orientation of four ideal points -/

/-- **The orientation of four ideal points** `v₀, …, v₃`: `Φ_{v₁ v₂ v₃}(v₀)`, `2i |·|² Im` of
their cross-ratio. -/
def orient4 (v : Fin 4 → K × K) : K := faceForm (v 1) (v 2) (v 3) (v 0)

/-- A transposition of two of the four points negates the orientation. -/
theorem orient4_swap {x y : Fin 4} (hxy : x ≠ y) (v : Fin 4 → K × K) :
    orient4 (v ∘ Equiv.swap x y) = - orient4 v := by
  fin_cases x <;> fin_cases y <;> simp only [ne_eq, not_true_eq_false] at hxy <;>
    simp (config := { decide := true }) only [orient4, Function.comp_apply,
      Equiv.swap_apply_def, Fin.reduceFinMk, Fin.isValue, if_true, if_false] <;>
    simp only [faceForm, faceT, br, star_mul, star_sub, star_star] <;> ring

/-- **The orientation is alternating**: relabelling the four points by `σ` multiplies it by
the sign of `σ`. -/
theorem orient4_perm (σ : Equiv.Perm (Fin 4)) (v : Fin 4 → K × K) :
    orient4 (v ∘ σ) = (Equiv.Perm.sign σ : ℤ) • orient4 v := by
  induction σ using Equiv.Perm.swap_induction_on generalizing v with
  | one => simp
  | swap_mul f x y hxy ih =>
    rw [Equiv.Perm.coe_mul, ← Function.comp_assoc, ih, orient4_swap hxy, map_mul,
      Equiv.Perm.sign_swap hxy]
    simp

/-- `SL(2)` preserves the orientation. -/
theorem orient4_lin {p q r s : K} (h : p * s - q * r = 1) (u : Fin 4 → K × K) :
    orient4 (fun m => lin p q r s (u m)) = orient4 u :=
  faceForm_lin h _ _ _ _

/-- Rescaling the four points by `c m` multiplies the orientation by `∏ c c^*`. -/
theorem orient4_smul (c : Fin 4 → K) (u : Fin 4 → K × K) :
    orient4 (fun m => c m • u m) = (∏ m, c m * star (c m)) * orient4 u := by
  simp only [orient4, faceForm_smul_left, faceForm_smul_mid, faceForm_smul_right,
    faceForm_smul_point, Fin.prod_univ_four]
  ring

/-! ## The side of a face -/

/-- **The side function of face `k`** of the tetrahedron with ideal vertices `v`: with the
`k`-th vertex replaced by the test point `x`,
`side v k x = −orient(v) · orient(v[k ↦ x])`. It vanishes on the three vertices of the face,
and at `v k` it is `−orient(v)²`, so (over `ℂ`, where `orient` is purely imaginary) the
tetrahedron's own vertex is on its positive side. -/
def side (v : Fin 4 → K × K) (k : Fin 4) (x : K × K) : K :=
  - (orient4 v * orient4 (Function.update v k x))

theorem side_self (v : Fin 4 → K × K) (k : Fin 4) : side v k (v k) = - (orient4 v * orient4 v) := by
  rw [side, Function.update_eq_self]

/-- The side function vanishes on the vertices of the face. -/
theorem side_vertex (v : Fin 4 → K × K) {k m : Fin 4} (hmk : m ≠ k) : side v k (v m) = 0 := by
  have h : orient4 (Function.update v k (v m)) = 0 := by
    fin_cases k <;> fin_cases m <;> simp only [ne_eq, not_true_eq_false] at hmk <;>
      simp [orient4, Fin.ext_iff, faceForm_self_left,
        faceForm_self_mid, faceForm_self_right, faceForm_rep12, faceForm_rep13, faceForm_rep23]
  rw [side, h, mul_zero, neg_zero]

/-- **The face-pairing law.** Let `g ∈ SL(2)` send the vertices `v m` (`m ≠ k`) of face `k`
of one tetrahedron to multiples `c m · w (σ m)` of the vertices of another, relabelled by an
odd permutation `σ`. Then the side function of the partner face `σ k`, pulled back by `g`, is
a negative multiple of the side function of face `k`:

  `orient(w) · side_v,k(x) = −(∏_{m ≠ k} c_m c_m^*) · orient(v) · side_w,σk(g x)`.

So when both tetrahedra have orientations that are positive multiples of each other, `g`
carries the face to the partner face and the tetrahedron's side to the opposite side. -/
theorem side_pair {p q r s : K} (hdet : p * s - q * r = 1) (v w : Fin 4 → K × K)
    (σ : Equiv.Perm (Fin 4)) (hσ : Equiv.Perm.sign σ = -1) (k : Fin 4) (c : Fin 4 → K)
    (hv : ∀ m, m ≠ k → lin p q r s (v m) = c m • w (σ m)) (x : K × K) :
    orient4 w * side v k x =
      - ((∏ m, Function.update c k 1 m * star (Function.update c k 1 m)) * orient4 v *
        side w (σ k) (lin p q r s x)) := by
  set W := Function.update w (σ k) (lin p q r s x) with hW
  have hg : (fun m => lin p q r s (Function.update v k x m)) =
      fun m => Function.update c k 1 m • (W ∘ σ) m := by
    funext m
    by_cases hm : m = k
    · subst hm
      simp only [hW, Function.update_self, Function.comp_apply]
      ext <;> simp
    · have hσm : σ m ≠ σ k := fun h => hm (σ.injective h)
      simp only [Function.update_of_ne hm, Function.comp_apply, hW,
        Function.update_of_ne hσm, hv m hm]
  have key : orient4 (Function.update v k x) =
      - ((∏ m, Function.update c k 1 m * star (Function.update c k 1 m)) * orient4 W) := by
    rw [← orient4_lin hdet, hg, orient4_smul, orient4_perm, hσ]
    simp
  simp only [side, key]
  ring

end QOU.Core.IdealFaceForm
