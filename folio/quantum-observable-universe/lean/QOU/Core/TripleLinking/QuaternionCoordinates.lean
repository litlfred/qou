import QOU.Core.TripleLinking.CharacteristicMap
import QOU.Core.TripleLinking.RotatingCircle

/-!
# Quaternions and the coordinate forms of the characteristic map: algebra over a commutative ring

`quatF` and `quatI` embed `R⁴` and `R³` into the quaternions. The map `rot x v = -x v x̄` and the determinants used for the
characteristic map of a link are expressed by products of quaternions.

-- Ref: [dgkmsv2009] §2.
-/

set_option autoImplicit false

open scoped Quaternion

namespace QOU.TripleLinking

variable {R : Type*} [CommRing R]

/-- The quaternion with the given four coordinates. -/
def quatF (x : Fin 4 → R) : ℍ[R] := ⟨x 0, x 1, x 2, x 3⟩

/-- The imaginary quaternion with the given three coordinates. -/
def quatI (v : Fin 3 → R) : ℍ[R] := ⟨0, v 0, v 1, v 2⟩

lemma isIm_quatI (v : Fin 3 → R) : IsIm (quatI v) := rfl

lemma vol3_quatI (u v w : Fin 3 → R) : vol3 (quatI u) (quatI v) (quatI w) = u ⬝ᵥ crossProduct v w := by
  rw [vol3_eq_det (isIm_quatI _) (isIm_quatI _) (isIm_quatI _)]
  simp [quatI, crossProduct, dotProduct, Fin.sum_univ_three]; ring

lemma quatI_rot (x : Fin 4 → R) (v : Fin 3 → R) : quatI (-rot x v) = quatF x * quatI v * star (quatF x) := by
  ext <;> simp only [quatI, quatF, rot, Pi.neg_apply, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons, Matrix.tail_cons,
    Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_star, Quaternion.imI_star, Quaternion.imJ_star, Quaternion.imK_star]
    <;> ring

/-- The determinant of `f, f a, f b, f c` for imaginary `a, b, c`. -/
lemma vol3_eq_detF {f a b c : ℍ[R]} (h : f.re ^ 2 + f.imI ^ 2 + f.imJ ^ 2 + f.imK ^ 2 = 1) (ha : IsIm a) (hb : IsIm b) (hc : IsIm c) :
    (fun (x y z t : ℍ[R]) =>
      (x.re * y.imI - x.imI * y.re) * (z.imJ * t.imK - z.imK * t.imJ) - (x.re * y.imJ - x.imJ * y.re) * (z.imI * t.imK - z.imK * t.imI)
      + (x.re * y.imK - x.imK * y.re) * (z.imI * t.imJ - z.imJ * t.imI) + (x.imI * y.imJ - x.imJ * y.imI) * (z.re * t.imK - z.imK * t.re)
      - (x.imI * y.imK - x.imK * y.imI) * (z.re * t.imJ - z.imJ * t.re) + (x.imJ * y.imK - x.imK * y.imJ) * (z.re * t.imI - z.imI * t.re))
      f (f * a) (f * b) (f * c) = vol3 a b c := by
  rw [vol3_eq_det ha hb hc]
  simp only [IsIm] at ha hb hc
  simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, ha, hb, hc]
  linear_combination (a.imI * (b.imJ * c.imK - b.imK * c.imJ) - a.imJ * (b.imI * c.imK - b.imK * c.imI) + a.imK * (b.imI * c.imJ - b.imJ * c.imI)) *
    (f.re ^ 2 + f.imI ^ 2 + f.imJ ^ 2 + f.imK ^ 2 + 1) * h

end QOU.TripleLinking
