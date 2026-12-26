import QOU.Core.TripleLinking.MaurerCartan

/-!
# Invariant vector fields on the 3-sphere: algebra over a commutative ring

The two identities behind the invariance of `∫ H(f) f^*(vol)` under right translations of `H`: the 2-form obtained from the volume form
by an invariant vector field `a` is closed (`vol3_closed`), and `∑ vol3 (a, A i, A j) A k = vol3 (A 0, A 1, A 2) a` (`vol3_cramer`).

-- Ref: [dgkmsv2009] §2; standard facts on Maurer-Cartan forms.
-/

set_option autoImplicit false

open scoped Quaternion

namespace QOU.TripleLinking

variable {R : Type*} [CommRing R]

/-- **The contraction of the volume form with an invariant field is closed.** `dA k i` stands for `∂ₖ A i`. -/
theorem vol3_closed {a : ℍ[R]} {A : Fin 3 → ℍ[R]} {dA : Fin 3 → Fin 3 → ℍ[R]} (ha : IsIm a) (hA : ∀ i, IsIm (A i)) (hI : ∀ k i, IsIm (dA k i))
    (hdA : ∀ k i, dA k i - dA i k = A i * A k - A k * A i) :
    vol3 a (dA 0 1) (A 2) + vol3 a (A 1) (dA 0 2) + (vol3 a (dA 1 2) (A 0) + vol3 a (A 2) (dA 1 0)) +
      (vol3 a (dA 2 0) (A 1) + vol3 a (A 0) (dA 2 1)) = 0 := by
  have h : ∀ k i, dA k i = dA i k + (A i * A k - A k * A i) := fun k i => by rw [← hdA k i]; abel
  have sw : ∀ {b c : ℍ[R]}, IsIm b → IsIm c → vol3 a b c = -vol3 a c b := fun hb hc => by
    rw [vol3_eq_det ha hb hc, vol3_eq_det ha hc hb]; ring
  rw [sw (hA 1) (hI 0 2), sw (hA 2) (hI 1 0), sw (hA 0) (hI 2 1), h 0 1, h 1 2, h 2 0]
  simp only [IsIm] at ha hA hI
  simp only [vol3, Quaternion.re_mul, Quaternion.imI_mul, Quaternion.imJ_mul, Quaternion.imK_mul, Quaternion.re_add, Quaternion.imI_add,
    Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_sub, Quaternion.imI_sub, Quaternion.imJ_sub, Quaternion.imK_sub, ha, hA, hI]
  ring

/-- **Cramer's rule** for imaginary quaternions. -/
theorem vol3_cramer {a : ℍ[R]} {A : Fin 3 → ℍ[R]} (ha : IsIm a) (hA : ∀ i, IsIm (A i)) :
    vol3 a (A 1) (A 2) • A 0 + vol3 a (A 2) (A 0) • A 1 + vol3 a (A 0) (A 1) • A 2 = vol3 (A 0) (A 1) (A 2) • a := by
  rw [vol3_eq_det ha (hA _) (hA _), vol3_eq_det ha (hA _) (hA _), vol3_eq_det ha (hA _) (hA _), vol3_eq_det (hA _) (hA _) (hA _)]
  simp only [IsIm] at ha hA
  ext <;> simp only [Quaternion.re_add, Quaternion.imI_add, Quaternion.imJ_add, Quaternion.imK_add, Quaternion.re_smul, Quaternion.imI_smul,
    Quaternion.imJ_smul, Quaternion.imK_smul, smul_eq_mul, ha, hA] <;> ring

end QOU.TripleLinking
