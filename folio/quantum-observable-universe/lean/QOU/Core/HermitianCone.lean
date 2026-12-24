import QOU.Core.HyperbolicVolume.HermAct
import QOU.Core.PlacedTetSides
import QOU.Core.CuspLinkTriangle
import QOU.Core.EdgeWedge

/-!
# QOU.Core.HermitianCone — Hermitian matrices as points of the upper half-space

A `2 × 2` Hermitian matrix is written `(a, b, d) : ℝ × ℂ × ℝ`. A vector `v ∈ ℂ²` gives the matrix `v v*` of determinant
zero (`rk`), an ideal point of `ℍ³`, and a point `z + t j` gives a matrix of determinant `t²` (`lift`). A geodesic plane is
the zero set of a linear function of the matrix (`pairing`).

* `hermAct_rk`, `hermAct_lift`: the action `X ↦ g X g*` of `SL(2, ℂ)` covers the action on vectors and, up to a positive
  factor, the Poincaré extension.
* `two_mul_Q_sum`: twice the determinant of `∑ s m • v m (v m)*` is `∑ s a s b |det(v a, v b)|²`, for any finite family.
* `Q_sum_pos_iff`: so with `s ≥ 0` and pairwise independent `v m`, the determinant is positive exactly when two of the
  coefficients are not zero.

-- Ref: [ratcliffe] §3.2; [thurston1978] Ch. 4
-/

set_option autoImplicit false

namespace QOU.Core.HermitianCone

open Complex QOU.HyperbolicVolume QOU.Core.PlacedTetSides QOU.Core.CuspLinkTriangle QOU.Core.IdealTetSideForms
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.UnitSphereInversion
open scoped ComplexConjugate

/-- The Hermitian matrix `v v*` of a vector `v ∈ ℂ²`. -/
noncomputable def rk (v : ℂ × ℂ) : ℝ × ℂ × ℝ := (normSq v.1, v.1 * conj v.2, normSq v.2)

/-- The Hermitian matrix of determinant `t²` over a point `z + t j` of the upper half-space. -/
def lift (p : Fin 3 → ℝ) : ℝ × ℂ × ℝ := (nsq p, ⟨p 0, p 1⟩, 1)

/-- The pairing of a geodesic-plane form with a Hermitian matrix. -/
def pairing (F : HermForm ℝ) (X : ℝ × ℂ × ℝ) : ℝ :=
  F.A * X.1 + 2 * (F.β.re * X.2.1.re + F.β.imI * X.2.1.im) + F.D * X.2.2

theorem pairing_add (F : HermForm ℝ) (X Y : ℝ × ℂ × ℝ) : pairing F (X + Y) = pairing F X + pairing F Y := by
  simp only [pairing, Prod.fst_add, Prod.snd_add, add_re, add_im]; ring

theorem pairing_smul (F : HermForm ℝ) (s : ℝ) (X : ℝ × ℂ × ℝ) : pairing F (s • X) = s * pairing F X := by
  simp only [pairing, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, real_smul, re_ofReal_mul, im_ofReal_mul]; ring

theorem pairing_lift {F : HermForm ℝ} (hβ : Horiz F.β) (p : Fin 3 → ℝ) : pairing F (lift p) = F.eval (emb p) := by
  have h := hβ.1
  rw [QOU.Core.EdgeWedge.eval_emb_expand, h]
  simp only [pairing, lift, nsq]; ring

theorem pairing_rk {F : HermForm ℝ} (hβ : Horiz F.β) (v : ℂ × ℂ) : pairing F (rk v) = qb F v := by
  obtain ⟨h1, h2⟩ := hβ
  simp only [pairing, rk, qb, HermForm.evalPair, Quaternion.normSq_def', cq, Complex.normSq_apply]
  simp [h1, h2, cq]
  ring

/-- The entries of an element of `SL(2, ℂ)` as an array of entries. -/
def ofSL (g : SL2C) : SL2 := ⟨⟨g 0 0, g 0 1, g 1 0, g 1 1⟩, linSL_det g⟩

theorem hermAct_rk (g : SL2C) (v : ℂ × ℂ) : hermAct (ent (ofSL g)) (rk v) = rk (linSL g v) := by
  have h : ∀ z : ℂ, ((normSq z : ℝ) : ℂ) = z * conj z := fun z => (mul_conj z).symm
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · apply ofReal_injective
    simp only [hermAct, re_A00, rk, h, linSL, IdealFaceForm.lin]
    simp only [A00, ofSL, ent, h, map_mul, conj_conj, map_add]
    ring
  · simp only [hermAct, rk, A01, ofSL, ent, h, linSL, IdealFaceForm.lin]
    simp only [map_mul, conj_conj, map_add]
    ring
  · apply ofReal_injective
    simp only [hermAct, re_A11, rk, h, linSL, IdealFaceForm.lin]
    simp only [A11, ofSL, ent, h, map_mul, conj_conj, map_add]
    ring

/-- **The action on Hermitian matrices covers the Poincaré extension**, up to a positive factor. -/
theorem hermAct_lift (g : SL2C) {p : Fin 3 → ℝ} (hp : p ∈ upperHalf) :
    ∃ N : ℝ, 0 < N ∧ hermAct (ent (ofSL g)) (lift p) = N • lift (poincareExt g p) := by
  obtain ⟨h1, h2⟩ := emb_poincareExt_mul_den g hp
  refine ⟨_, h2, ?_⟩
  set v := cq (g 1 0) * emb p + cq (g 1 1) with hv
  set u := cq (g 0 0) * emb p + cq (g 0 1) with hu
  set q := poincareExt g p
  have h3 : emb q * (Quaternion.normSq v : ℝ) = u * star v := by
    rw [← h1, mul_assoc, Quaternion.self_mul_star]
  have h4 : nsq q * Quaternion.normSq v = Quaternion.normSq u := by
    rw [← h1, map_mul, normSq_emb]
  have r := congrArg QuaternionAlgebra.re h3
  have i := congrArg QuaternionAlgebra.imI h3
  refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_)
  · show _ = Quaternion.normSq v * nsq q
    rw [mul_comm, h4]
    simp only [hermAct, A00, ofSL, ent, lift, hu, Quaternion.normSq_def', cq, emb]
    simp
    simp only [nsq]
    ring
  · trans Quaternion.normSq v * q 0
    swap
    · simp [lift]
    trans (u * star v).re
    · simp only [hermAct, A01, ofSL, ent, lift, hu, hv, cq, emb]
      simp
      simp only [nsq]
      ring
    · rw [← h3]; simp [emb, mul_comm]
  · trans Quaternion.normSq v * q 1
    swap
    · simp [lift]
    trans (u * star v).imI
    · simp only [hermAct, A01, ofSL, ent, lift, hu, hv, cq, emb]
      simp
      simp only [nsq]
      ring
    · rw [← h3]; simp [emb, mul_comm]
  · show _ = Quaternion.normSq v * 1
    simp only [hermAct, A11, ofSL, ent, lift, hv, Quaternion.normSq_def', cq, emb]
    simp
    simp only [nsq]
    ring

variable {ι : Type*} [Fintype ι]

theorem sum_rk (s : ι → ℝ) (v : ι → ℂ × ℂ) : ∑ m, s m • rk (v m) =
    (∑ m, s m * normSq (v m).1, ∑ m, (s m : ℂ) * ((v m).1 * conj (v m).2), ∑ m, s m * normSq (v m).2) := by
  refine Prod.ext ?_ (Prod.ext ?_ ?_)
  · simp [Prod.fst_sum, rk]
  · simp [Prod.fst_sum, Prod.snd_sum, rk]
  · simp [Prod.snd_sum, rk]

/-- **The determinant of a combination of rank-one Hermitian matrices** is a sum over pairs. -/
theorem two_mul_Q_sum (s : ι → ℝ) (v : ι → ℂ × ℂ) :
    2 * Q (∑ m, s m • rk (v m)) = ∑ a, ∑ b, s a * s b * normSq (vdet (v a) (v b)) := by
  have h : ∀ a b, s a * s b * normSq (vdet (v a) (v b)) =
      s a * normSq (v a).1 * (s b * normSq (v b).2) + s a * normSq (v a).2 * (s b * normSq (v b).1) -
      2 * (((s a : ℂ) * ((v a).1 * conj (v a).2)).re * ((s b : ℂ) * ((v b).1 * conj (v b).2)).re +
        ((s a : ℂ) * ((v a).1 * conj (v a).2)).im * ((s b : ℂ) * ((v b).1 * conj (v b).2)).im) := by
    intro a b
    simp only [vdet, normSq_apply, mul_re, mul_im, sub_re, sub_im, conj_re, conj_im, ofReal_re, ofReal_im]
    ring
  simp only [h, Finset.sum_sub_distrib, Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.sum_mul]
  rw [sum_rk, Q, normSq_apply, re_sum, im_sum]
  ring

/-- A combination with nonnegative coefficients of rank-one matrices with pairwise distinct kernels has
positive determinant exactly when two coefficients are not zero. -/
theorem Q_sum_pos_iff {s : ι → ℝ} (hs : ∀ m, 0 ≤ s m) {v : ι → ℂ × ℂ} (hv : ∀ a b, a ≠ b → vdet (v a) (v b) ≠ 0) :
    0 < Q (∑ m, s m • rk (v m)) ↔ ∃ a b, a ≠ b ∧ s a ≠ 0 ∧ s b ≠ 0 := by
  have h2 := two_mul_Q_sum s v
  have hn : ∀ a b, 0 ≤ s a * s b * normSq (vdet (v a) (v b)) := fun a b =>
    mul_nonneg (mul_nonneg (hs a) (hs b)) (normSq_nonneg _)
  constructor
  · intro h
    have h3 : (∑ a, ∑ b, s a * s b * normSq (vdet (v a) (v b))) ≠ 0 := by rw [← h2]; positivity
    obtain ⟨a, -, ha⟩ := Finset.exists_ne_zero_of_sum_ne_zero h3
    obtain ⟨b, -, hb⟩ := Finset.exists_ne_zero_of_sum_ne_zero ha
    refine ⟨a, b, ?_, fun h => hb (by rw [h]; ring), fun h => hb (by rw [h]; ring)⟩
    rintro rfl
    exact hb (by simp [vdet, mul_comm])
  · rintro ⟨a, b, hab, ha, hb⟩
    have h4 : 0 < s a * s b * normSq (vdet (v a) (v b)) :=
      mul_pos (mul_pos (lt_of_le_of_ne (hs a) (Ne.symm ha)) (lt_of_le_of_ne (hs b) (Ne.symm hb)))
        (normSq_pos.2 (hv a b hab))
    have h5 := (Finset.single_le_sum (fun b _ => hn a b) (Finset.mem_univ b)).trans
      (Finset.single_le_sum (f := fun a => ∑ b, s a * s b * normSq (vdet (v a) (v b)))
        (fun a _ => Finset.sum_nonneg fun b _ => hn a b) (Finset.mem_univ a))
    linarith

theorem Q_lift (p : Fin 3 → ℝ) : Q (lift p) = p 2 ^ 2 := by
  simp only [Q, lift, nsq, normSq_apply]; ring

end QOU.Core.HermitianCone
