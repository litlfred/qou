import Mathlib.Algebra.Order.Ring.Defs
import QOU.Core.TripleLinking.MaurerCartan

/-!
# The volume form of the 3-sphere along a rotating circle: algebra over a commutative ring

For an imaginary unit quaternion `G` the elements `c + s G`, `c² + s² = 1`, form a circle that commutes with `G`. `vol3_circ` computes
the pulled back volume form of a map `c + s G` with variable `c`, `s`, `G`: it is `s² dθ ∧ det (G, dG, dG)`.

-- Ref: [dgkmsv2009] §2 (the indeterminacy of Pontryagin's invariant).
-/
set_option autoImplicit false
open scoped Quaternion
namespace QOU.TripleLinking
variable {R : Type*} [CommRing R]

/-- The unit quaternion `c + s G`. -/
def circ (c s : R) (G : ℍ[R]) : ℍ[R] := c • (1 : ℍ[R]) + s • G

lemma circ_mul {G : ℍ[R]} (hG : G * G = -1) (c s c' s' : R) : circ c s G * circ c' s' G = circ (c * c' - s * s') (s * c' + c * s') G := by
  have e : circ c s G * circ c' s' G = (c * c') • (1 : ℍ[R]) + (s * c' + c * s') • G + (s * s') • (G * G) := by
    simp only [circ, add_mul, mul_add, smul_mul_smul_comm, one_mul, mul_one, add_smul]; abel
  rw [e, hG, circ, sub_smul, smul_neg]; abel

lemma anti_comm {G v : ℍ[R]} (hG : IsIm G) (hv : IsIm v) (gv : G.imI * v.imI + G.imJ * v.imJ + G.imK * v.imK = 0) : v * G = -(G * v) := by
  simp only [IsIm] at hG hv
  ext <;> simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_neg, Quaternion.imI_neg,
    Quaternion.imJ_neg, Quaternion.imK_neg, hG, hv]
  · linear_combination (-2) * gv
  all_goals ring

lemma vol3_coplanar {G a b c : ℍ[R]} (n : G.imI ^ 2 + G.imJ ^ 2 + G.imK ^ 2 = 1) (ha : IsIm a) (hb : IsIm b) (hc : IsIm c)
    (ga : G.imI * a.imI + G.imJ * a.imJ + G.imK * a.imK = 0) (gb : G.imI * b.imI + G.imJ * b.imJ + G.imK * b.imK = 0)
    (gc : G.imI * c.imI + G.imJ * c.imJ + G.imK * c.imK = 0) : vol3 a b c = 0 := by
  rw [vol3_eq_det ha hb hc]
  linear_combination (-(a.imI * (b.imJ * c.imK - b.imK * c.imJ) - a.imJ * (b.imI * c.imK - b.imK * c.imI) + a.imK * (b.imI * c.imJ - b.imJ * c.imI))) * n
    + (G.imI * (b.imJ * c.imK - b.imK * c.imJ) + G.imJ * (b.imK * c.imI - b.imI * c.imK) + G.imK * (b.imI * c.imJ - b.imJ * c.imI)) * ga
    + (G.imI * (c.imJ * a.imK - c.imK * a.imJ) + G.imJ * (c.imK * a.imI - c.imI * a.imK) + G.imK * (c.imI * a.imJ - c.imJ * a.imI)) * gb
    + (G.imI * (a.imJ * b.imK - a.imK * b.imJ) + G.imJ * (a.imK * b.imI - a.imI * b.imK) + G.imK * (a.imI * b.imJ - a.imJ * b.imI)) * gc

lemma star_im {G : ℍ[R]} (hG : IsIm G) : star G = -G := by
  simp only [IsIm] at hG; ext <;> simp [hG]

lemma im_sq {G : ℍ[R]} (hG : IsIm G) (n : G.imI ^ 2 + G.imJ ^ 2 + G.imK ^ 2 = 1) : G * G = -1 := by
  simp only [IsIm] at hG
  ext <;> simp only [Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_neg, Quaternion.imI_neg,
    Quaternion.imJ_neg, Quaternion.imK_neg, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, hG]
  · linear_combination -n
  all_goals ring

lemma star_circ {G : ℍ[R]} (hG : IsIm G) (c s : R) : star (circ c s G) = circ c (-s) G := by
  simp [circ, star_im hG]

lemma circ_perp {G u : ℍ[R]} (hG : IsIm G) (hu : IsIm u) (gu : G.imI * u.imI + G.imJ * u.imJ + G.imK * u.imK = 0) (c s : R) :
    IsIm (circ c s G * u) ∧ G.imI * (circ c s G * u).imI + G.imJ * (circ c s G * u).imJ + G.imK * (circ c s G * u).imK = 0 := by
  simp only [IsIm] at hG hu ⊢
  constructor <;> simp only [circ, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_add, Quaternion.imI_add,
    Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul, Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one,
    Quaternion.imI_one, Quaternion.imJ_one, Quaternion.imK_one, hG, hu, smul_eq_mul]
  · linear_combination (-s) * gu
  · linear_combination c * gu

/-- **The volume form along a rotating circle.** `t` is the derivative of the angle, `u`, `v`, `w` the partial derivatives of `G`. -/
theorem vol3_circ {G u v w : ℍ[R]} {c s t : R} (h1 : c ^ 2 + s ^ 2 = 1) (hG : IsIm G) (hu : IsIm u) (hv : IsIm v) (hw : IsIm w)
    (n : G.imI ^ 2 + G.imJ ^ 2 + G.imK ^ 2 = 1) (gu : G.imI * u.imI + G.imJ * u.imJ + G.imK * u.imK = 0)
    (gv : G.imI * v.imI + G.imJ * v.imJ + G.imK * v.imK = 0) (gw : G.imI * w.imI + G.imJ * w.imJ + G.imK * w.imK = 0) :
    vol3 (star (circ c s G) * (t • circ (-s) c G + s • u)) (star (circ c s G) * (s • v)) (star (circ c s G) * (s • w)) =
      t * s ^ 2 * vol3 G v w := by
  have G2 := im_sq hG n
  have e0 : circ c (-s) G * circ (-s) c G = G := by
    rw [circ_mul G2, show c * -s - -s * c = 0 by ring, show -s * -s + c * c = 1 by linear_combination h1]; simp [circ]
  have ev : circ c (-s) G * v = v * circ c s G := by
    simp only [circ, add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, anti_comm hG hv gv, smul_neg, neg_smul, neg_mul]
  have e1 : circ c s G * circ c (-s) G = 1 := by
    rw [circ_mul G2, show c * c - s * -s = 1 by linear_combination h1, show s * c + c * -s = 0 by ring]; simp [circ]
  rw [star_circ hG]
  set U := circ c (-s) G with hU
  have z := vol3_coplanar n (circ_perp hG hu gu c (-s)).1 (circ_perp hG hv gv c (-s)).1 (circ_perp hG hw gw c (-s)).1
    (circ_perp hG hu gu c (-s)).2 (circ_perp hG hv gv c (-s)).2 (circ_perp hG hw gw c (-s)).2
  rw [← hU] at z
  have e2 : G * (U * v) * (U * w) = G * v * w := by
    rw [ev]
    calc _ = G * v * (circ c s G * U) * w := by noncomm_ring
      _ = _ := by rw [e1, mul_one]
  have e3 : U * (t • circ (-s) c G + s • u) * (U * (s • v)) * (U * (s • w)) =
      (t * s ^ 2) • (G * v * w) + s ^ 3 • (U * u * (U * v) * (U * w)) := by
    rw [mul_add, mul_smul_comm, e0, ← e2]
    simp only [mul_smul_comm, smul_mul_assoc, add_mul, smul_add, smul_smul]
    congr 2 <;> ring
  simp only [vol3] at z ⊢
  rw [e3, Quaternion.re_add, Quaternion.re_smul, Quaternion.re_smul]
  simp only [smul_eq_mul]
  linear_combination s ^ 3 * z
lemma conj_aux1 {a b : ℍ[R]} (ha : a * star a = 1) (hb : star b * b = 1) (g : ℍ[R]) :
    star a * b * g = star a * (b * g * star b) * a * (star a * b) := by
  calc star a * b * g = star a * b * g * (star b * b) := by rw [hb, mul_one]
    _ = star a * b * g * star b * 1 * b := by noncomm_ring
    _ = _ := by rw [← ha]; noncomm_ring

lemma conj_aux2 {a : ℍ[R]} (ha : star a * a = 1) (g : ℍ[R]) : star a * (a * g * star a) * a = g := by
  calc _ = (star a * a) * g * (star a * a) := by noncomm_ring
    _ = _ := by rw [ha, one_mul, mul_one]

lemma conj_aux3 {a k : ℍ[R]} (ha : star a * a = 1) (ha' : a * star a = 1) (hk : k * k = -1) :
    star a * k * a * (star a * k * a) = -1 := by
  calc _ = star a * k * (a * star a) * k * a := by noncomm_ring
    _ = star a * (k * k) * a := by rw [ha']; noncomm_ring
    _ = _ := by rw [hk, mul_neg, mul_one, neg_mul, ha]

/-- A quaternion that commutes with an imaginary unit `G` lies on the circle of `G`, if `2` is regular in the ring. -/
lemma eq_circ_of_comm (h2 : IsRegular (2 : R)) {G v : ℍ[R]} (hG : IsIm G) (n : G.imI ^ 2 + G.imJ ^ 2 + G.imK ^ 2 = 1) (h : v * G = G * v) :
    v = circ v.re (-(v * G).re) G := by
  have hG' : G.re = 0 := hG
  have h1 := congrArg QuaternionAlgebra.imI h
  have h2' := congrArg QuaternionAlgebra.imJ h
  have h3 := congrArg QuaternionAlgebra.imK h
  simp only [Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, hG'] at h1 h2' h3
  ext <;> refine h2.left ?_ <;> simp only [circ, Quaternion.re_mul, Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add,
    Quaternion.re_smul, Quaternion.imI_smul, Quaternion.imJ_smul, Quaternion.imK_smul, Quaternion.re_one, Quaternion.imI_one, Quaternion.imJ_one,
    Quaternion.imK_one, hG', smul_eq_mul]
  · ring
  · linear_combination (-2 * v.imI) * n + G.imJ * h3 - G.imK * h2'
  · linear_combination (-2 * v.imJ) * n + G.imK * h1 - G.imI * h3
  · linear_combination (-2 * v.imK) * n + G.imI * h2' - G.imJ * h1

/-- `1 - v u` intertwines two square roots `u`, `v` of `-1`. -/
lemma one_sub_mul {u v : ℍ[R]} (hu : u * u = -1) (hv : v * v = -1) : (1 - v * u) * u = v * (1 - v * u) := by
  rw [sub_mul, mul_sub, mul_assoc, hu, ← mul_assoc v v, hv]; simp [add_comm]

lemma one_add_ne [PartialOrder R] [IsStrictOrderedRing R] {q : ℍ[R]} (h : 0 ≤ q.re) : 1 + q ≠ 0 := fun e => by
  have := congrArg QuaternionAlgebra.re e
  simp only [Quaternion.re_add, Quaternion.re_one, Quaternion.re_zero] at this
  exact (add_pos_of_pos_of_nonneg one_pos h).ne' this

/-- The point of `[0, 1]` closest to `t`. -/
def cla {S : Type*} [CommRing S] [LinearOrder S] (t : S) : S := max 0 (min t 1)

lemma cla_mem {S : Type*} [CommRing S] [LinearOrder S] [IsStrictOrderedRing S] (t : S) : 0 ≤ cla t ∧ cla t ≤ 1 :=
  ⟨le_max_left _ _, max_le zero_le_one (min_le_right _ _)⟩

end QOU.TripleLinking
