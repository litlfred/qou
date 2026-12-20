/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Core.IdealFaceForm
import QOU.Core.HermFormBoundary
import QOU.Core.IdealTetHermitianFaces

/-!
# QOU.Core.IdealTetSideForms — the faces of the standard ideal tetrahedron as face forms

Over `ℂ` the face form `Φ_{abc}(x)` of `QOU.Core.IdealFaceForm` is `2i Im T_{abc}(x)`, so the
side function `side v k x = −orient(v) orient(v[k ↦ x])` is real
(`side_eq_ofReal`). For the standard ideal tetrahedron with vertices `∞, p₁, p₂, p₃`
(`stdV`), its four side functions are the boundary values `Q_H(x) = A|u|² + 2Re(β̄ u v̄) +
D|v|²` of the face forms `tetForms` of `QOU.Core.IdealTetHermitianFaces`:

* `side_stdV_one/two/three`: for the vertical faces, `side = 2 Q_H` exactly;
* `side_stdV_zero`: for the floor, if `|p_m| = 1`, `side(x) = side(∞) · Q_H(x)`, with
  `side(∞) = 4 (Im T)² ≥ 0`.

So the four half-spaces cutting out the tetrahedron are the positive sides of its faces in
the intrinsic sense of `side`, which is what the face-pairing law `side_pair` speaks of.

-- Ref: [beardon1983] §4.3 ; [ratcliffe] §4.3
-/

namespace QOU.Core.IdealTetSideForms

open QOU.Core.IdealFaceForm QOU.Core.GeodesicHermitianForm QOU.Core.QuaternionPoincare
open QOU.Core.IdealTetHermitianFaces QOU.Core.SignedAreaVerticalPlane Quaternion
open ComplexConjugate

/-- The boundary value `Q_H(u, v)` of a geodesic-plane form at a pair of complex numbers. -/
noncomputable def qb (H : HermForm ℝ) (x : ℂ × ℂ) : ℝ := H.evalPair (cq x.1) (cq x.2)

theorem faceForm_eq_im (a b c x : ℂ × ℂ) :
    faceForm a b c x = ((2 * (faceT a b c x).im : ℝ) : ℂ) * Complex.I := Complex.sub_conj _

/-- The side function over `ℂ` is real: `4 Im T(v) Im T(v[k↦x])`. -/
theorem side_eq_ofReal (v : Fin 4 → ℂ × ℂ) (k : Fin 4) (x : ℂ × ℂ) :
    side v k x = ((4 * (faceT (v 1) (v 2) (v 3) (v 0)).im *
      (faceT (Function.update v k x 1) (Function.update v k x 2) (Function.update v k x 3)
        (Function.update v k x 0)).im : ℝ) : ℂ) := by
  simp only [side, orient4, faceForm_eq_im]
  push_cast
  ring_nf
  rw [Complex.I_sq]
  ring

/-- The standard ideal vertices `∞, p₁, p₂, p₃`. -/
def stdV (p1 p2 p3 : ℂ) : Fin 4 → ℂ × ℂ
  | 0 => (1, 0)
  | 1 => (p1, 1)
  | 2 => (p2, 1)
  | 3 => (p3, 1)

theorem faceT_std0 (p q r : ℂ) (x : ℂ × ℂ) :
    faceT (p, 1) (q, 1) (r, 1) x = star (p - r) * (q - r) * (p * x.2 - x.1) *
      star (q * x.2 - x.1) := by
  simp only [faceT, br, mul_one, one_mul]

theorem faceT_std2 (p r : ℂ) (x : ℂ × ℂ) :
    faceT (p, 1) x (r, 1) (1, 0) = star (p - r) * (x.1 - r * x.2) * star x.2 := by
  simp only [faceT, br, mul_zero, mul_one, zero_sub, star_neg]; ring

theorem faceT_std3 (p q : ℂ) (x : ℂ × ℂ) :
    faceT (p, 1) (q, 1) x (1, 0) = star (p * x.2 - x.1) * (q * x.2 - x.1) := by
  simp only [faceT, br, mul_zero, mul_one, zero_sub, star_neg, star_one]; ring

theorem faceT_std1 (q r : ℂ) (x : ℂ × ℂ) :
    faceT x (q, 1) (r, 1) (1, 0) = star (x.1 - r * x.2) * (q - r) * x.2 := by
  simp only [faceT, br, mul_zero, mul_one, zero_sub, star_neg, star_one]; ring

theorem side_stdV_one (p1 p2 p3 : ℂ) (x : ℂ × ℂ) :
    side (stdV p1 p2 p3) 1 x =
      ((2 * qb (vertForm (p2.re, p2.im) (p3.re, p3.im) (p1.re, p1.im)) x : ℝ) : ℂ) := by
  rw [side_eq_ofReal]
  congr 1
  have h0 : Function.update (stdV p1 p2 p3) 1 x 0 = (1, 0) := rfl
  have h1 : Function.update (stdV p1 p2 p3) 1 x 1 = x := Function.update_self _ _ _
  have h2 : Function.update (stdV p1 p2 p3) 1 x 2 = (p2, 1) := rfl
  have h3 : Function.update (stdV p1 p2 p3) 1 x 3 = (p3, 1) := rfl
  rw [h0, h1, h2, h3]
  have s1 : stdV p1 p2 p3 1 = ((p1, 1) : ℂ × ℂ) := rfl
  have s2 : stdV p1 p2 p3 2 = ((p2, 1) : ℂ × ℂ) := rfl
  have s3 : stdV p1 p2 p3 3 = ((p3, 1) : ℂ × ℂ) := rfl
  have s0 : stdV p1 p2 p3 0 = ((1, 0) : ℂ × ℂ) := rfl
  rw [s0, s1, s2, s3, faceT_std0 p1 p2 p3 (1, 0), faceT_std1 p2 p3 x]
  obtain ⟨⟨u0, u1⟩, ⟨v0, v1⟩⟩ := x
  obtain ⟨a1, b1⟩ := p1
  obtain ⟨a2, b2⟩ := p2
  obtain ⟨a3, b3⟩ := p3
  simp only [qb, HermForm.evalPair, vertForm, sarea, normSq_def', re_mul, imI_mul,
    imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star, cq_re, cq_imI, cq_imJ, cq_imK,
    Complex.mul_im, Complex.mul_re, Complex.sub_re, Complex.sub_im, Complex.star_def,
    Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.one_im, Complex.zero_re,
    Complex.zero_im]
  ring

theorem side_stdV_two (p1 p2 p3 : ℂ) (x : ℂ × ℂ) :
    side (stdV p1 p2 p3) 2 x =
      ((2 * qb (vertForm (p1.re, p1.im) (p3.re, p3.im) (p2.re, p2.im)) x : ℝ) : ℂ) := by
  rw [side_eq_ofReal]
  congr 1
  have h0 : Function.update (stdV p1 p2 p3) 2 x 0 = (1, 0) := rfl
  have h1 : Function.update (stdV p1 p2 p3) 2 x 1 = (p1, 1) := rfl
  have h2 : Function.update (stdV p1 p2 p3) 2 x 2 = x := Function.update_self _ _ _
  have h3 : Function.update (stdV p1 p2 p3) 2 x 3 = (p3, 1) := rfl
  rw [h0, h1, h2, h3]
  have s1 : stdV p1 p2 p3 1 = ((p1, 1) : ℂ × ℂ) := rfl
  have s2 : stdV p1 p2 p3 2 = ((p2, 1) : ℂ × ℂ) := rfl
  have s3 : stdV p1 p2 p3 3 = ((p3, 1) : ℂ × ℂ) := rfl
  have s0 : stdV p1 p2 p3 0 = ((1, 0) : ℂ × ℂ) := rfl
  rw [s0, s1, s2, s3, faceT_std0 p1 p2 p3 (1, 0), faceT_std2 p1 p3 x]
  obtain ⟨⟨u0, u1⟩, ⟨v0, v1⟩⟩ := x
  obtain ⟨a1, b1⟩ := p1
  obtain ⟨a2, b2⟩ := p2
  obtain ⟨a3, b3⟩ := p3
  simp only [qb, HermForm.evalPair, vertForm, sarea, normSq_def', re_mul, imI_mul,
    imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star, cq_re, cq_imI, cq_imJ, cq_imK,
    Complex.mul_im, Complex.mul_re, Complex.sub_re, Complex.sub_im, Complex.star_def,
    Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.one_im, Complex.zero_re,
    Complex.zero_im]
  ring

theorem side_stdV_three (p1 p2 p3 : ℂ) (x : ℂ × ℂ) :
    side (stdV p1 p2 p3) 3 x =
      ((2 * qb (vertForm (p1.re, p1.im) (p2.re, p2.im) (p3.re, p3.im)) x : ℝ) : ℂ) := by
  rw [side_eq_ofReal]
  congr 1
  have h0 : Function.update (stdV p1 p2 p3) 3 x 0 = (1, 0) := rfl
  have h1 : Function.update (stdV p1 p2 p3) 3 x 1 = (p1, 1) := rfl
  have h2 : Function.update (stdV p1 p2 p3) 3 x 2 = (p2, 1) := rfl
  have h3 : Function.update (stdV p1 p2 p3) 3 x 3 = x := Function.update_self _ _ _
  rw [h0, h1, h2, h3]
  have s1 : stdV p1 p2 p3 1 = ((p1, 1) : ℂ × ℂ) := rfl
  have s2 : stdV p1 p2 p3 2 = ((p2, 1) : ℂ × ℂ) := rfl
  have s3 : stdV p1 p2 p3 3 = ((p3, 1) : ℂ × ℂ) := rfl
  have s0 : stdV p1 p2 p3 0 = ((1, 0) : ℂ × ℂ) := rfl
  rw [s0, s1, s2, s3, faceT_std0 p1 p2 p3 (1, 0), faceT_std3 p1 p2 x]
  obtain ⟨⟨u0, u1⟩, ⟨v0, v1⟩⟩ := x
  obtain ⟨a1, b1⟩ := p1
  obtain ⟨a2, b2⟩ := p2
  obtain ⟨a3, b3⟩ := p3
  simp only [qb, HermForm.evalPair, vertForm, sarea, normSq_def', re_mul, imI_mul,
    imJ_mul, imK_mul, re_star, imI_star, imJ_star, imK_star, cq_re, cq_imI, cq_imJ, cq_imK,
    Complex.mul_im, Complex.mul_re, Complex.sub_re, Complex.sub_im, Complex.star_def,
    Complex.conj_re, Complex.conj_im, Complex.one_re, Complex.one_im, Complex.zero_re,
    Complex.zero_im]
  ring

/-- **The floor**: for vertices on the unit circle, the side function of face `0` is
`side(∞) · Q_H` with `H = (1, 0, −1)` the unit hemisphere. -/
theorem side_stdV_zero (p1 p2 p3 : ℂ) (h1 : Complex.normSq p1 = 1) (h2 : Complex.normSq p2 = 1)
    (h3 : Complex.normSq p3 = 1) (x : ℂ × ℂ) :
    side (stdV p1 p2 p3) 0 x =
      side (stdV p1 p2 p3) 0 (stdV p1 p2 p3 0) * ((qb unitHemiForm x : ℝ) : ℂ) := by
  rw [side_eq_ofReal, side_eq_ofReal, Function.update_eq_self, ← Complex.ofReal_mul]
  congr 1
  have h0 : Function.update (stdV p1 p2 p3) 0 x 0 = x := Function.update_self _ _ _
  have e1 : Function.update (stdV p1 p2 p3) 0 x 1 = (p1, 1) := rfl
  have e2 : Function.update (stdV p1 p2 p3) 0 x 2 = (p2, 1) := rfl
  have e3 : Function.update (stdV p1 p2 p3) 0 x 3 = (p3, 1) := rfl
  rw [h0, e1, e2, e3]
  have s1 : stdV p1 p2 p3 1 = ((p1, 1) : ℂ × ℂ) := rfl
  have s2 : stdV p1 p2 p3 2 = ((p2, 1) : ℂ × ℂ) := rfl
  have s3 : stdV p1 p2 p3 3 = ((p3, 1) : ℂ × ℂ) := rfl
  have s0 : stdV p1 p2 p3 0 = ((1, 0) : ℂ × ℂ) := rfl
  rw [s0, s1, s2, s3, faceT_std0 p1 p2 p3 (1, 0), faceT_std0 p1 p2 p3 x]
  have hone : (p1 * ((1, 0) : ℂ × ℂ).2 - ((1, 0) : ℂ × ℂ).1) *
      star (p2 * ((1, 0) : ℂ × ℂ).2 - ((1, 0) : ℂ × ℂ).1) = 1 := by simp
  rw [mul_assoc (star (p1 - p3) * (p2 - p3)), hone, mul_one,
    mul_assoc (star (p1 - p3) * (p2 - p3))]
  obtain ⟨⟨u0, u1⟩, ⟨v0, v1⟩⟩ := x
  obtain ⟨a1, b1⟩ := p1
  obtain ⟨a2, b2⟩ := p2
  obtain ⟨a3, b3⟩ := p3
  simp only [Complex.normSq_apply] at h1 h2 h3
  have hq : qb unitHemiForm ((⟨u0, u1⟩ : ℂ), (⟨v0, v1⟩ : ℂ)) =
      (u0 ^ 2 + u1 ^ 2) - (v0 ^ 2 + v1 ^ 2) := by
    simp only [qb, HermForm.evalPair, unitHemiForm, star_zero, zero_mul, re_zero, mul_zero,
      add_zero, normSq_def', cq_re, cq_imI, cq_imJ, cq_imK]
    ring
  generalize hc : star (⟨a1, b1⟩ - ⟨a3, b3⟩ : ℂ) * (⟨a2, b2⟩ - ⟨a3, b3⟩) = c
  generalize hXY : ((⟨a1, b1⟩ : ℂ) * (⟨v0, v1⟩ : ℂ) - ⟨u0, u1⟩) *
    star ((⟨a2, b2⟩ : ℂ) * ⟨v0, v1⟩ - ⟨u0, u1⟩) = z
  have hcre : c.re = (a1 - a3) * (a2 - a3) + (b1 - b3) * (b2 - b3) := by
    rw [← hc]; simp [Complex.mul_re]; ring
  have hcim : c.im = (a1 - a3) * (b2 - b3) - (b1 - b3) * (a2 - a3) := by
    rw [← hc]; simp [Complex.mul_im]; ring
  have hzre : z.re = (a1 * v0 - b1 * v1 - u0) * (a2 * v0 - b2 * v1 - u0) +
      (a1 * v1 + b1 * v0 - u1) * (a2 * v1 + b2 * v0 - u1) := by
    rw [← hXY]; simp [Complex.mul_re, Complex.mul_im]; ring
  have hzim : z.im = (a1 * v1 + b1 * v0 - u1) * (a2 * v0 - b2 * v1 - u0) -
      (a1 * v0 - b1 * v1 - u0) * (a2 * v1 + b2 * v0 - u1) := by
    rw [← hXY]; simp [Complex.mul_re, Complex.mul_im]; ring
  rw [hq, Complex.mul_im, hcre, hcim, hzre, hzim]
  linear_combination (4 * ((a1 - a3) * (b2 - b3) - (b1 - b3) * (a2 - a3))) *
    ((-a2*b3*v0^2 - a2*b3*v1^2 - a2*u0*v1 + a2*u1*v0 + a3*b2*v0^2 + a3*b2*v1^2 + a3*u0*v1
      - a3*u1*v0 - b2*u0*v0 - b2*u1*v1 + b3*u0*v0 + b3*u1*v1) * h1 +
     (a1*b3*v0^2 + a1*b3*v1^2 + a1*u0*v1 - a1*u1*v0 - a3*b1*v0^2 - a3*b1*v1^2 - a3*u0*v1
      + a3*u1*v0 + b1*u0*v0 + b1*u1*v1 - b3*u0*v0 - b3*u1*v1) * h2 +
     (-a1*b2*v0^2 - a1*b2*v1^2 - a1*u0*v1 + a1*u1*v0 + a2*b1*v0^2 + a2*b1*v1^2 + a2*u0*v1
      - a2*u1*v0 - b1*u0*v0 - b1*u1*v1 + b2*u0*v0 + b2*u1*v1) * h3)

end QOU.Core.IdealTetSideForms
