import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.BfFaceSelf
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.BfFaceZpt
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.D4Faces
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.D4LiftB
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.D4Oth
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.D4Pair
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.Defs
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.EdgePtEq
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.OrientMul
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient.OrientSq

/-!
# The dihedral angle seen from an ideal point

At the ideal point `idealPt x (i, j)` of the edge `i j`, the normals of the two faces that meet in this
edge enclose the dihedral angle, and the direction of turning is that of the permutation
`i, j, oth i j`, times the orientation of the four vertices.

The other steps are in the modules of `FrameOrient/`, one theorem in each.

Archimedean step: T3 nu_mul_conj_nu
-/

set_option autoImplicit false

open QOU.FluidDynamics ComplexConjugate

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain IdealSchlafli

variable {x : Fin 6 → ℝ}

/-- **The dihedral angle at an ideal point.** -/
theorem nu_mul_conj_nu (h : Signs x) {i j : Fin 4} (hij : i ≠ j) {S : ℝ} (hS : 0 ≤ S)
    (hS2 : S ^ 2 = 1 - x (ev i j) ^ 2) :
    nu (face x (oth i j).1) (idealPt x (i, j)) * conj (nu (face x (oth i j).2) (idealPt x (i, j))) =
      -(x (ev i j) : ℂ) + Complex.I * ((orient x * par i j * S : ℝ) : ℂ) := by
  have hoth : ∀ i j : Fin 4, i ≠ j → (oth i j).1 ≠ i ∧ (oth i j).1 ≠ j ∧ (oth i j).2 ≠ i ∧
      (oth i j).2 ≠ j ∧ ev j i = ev i j := by decide
  obtain ⟨o1, o2, o3, o4, o5⟩ := hoth i j hij
  have hpar : ∀ i j : Fin 4, i ≠ j → (par i j : ℝ) ^ 2 = 1 := by
    intro i j h
    fin_cases i <;> fin_cases j <;> first
      | exact absurd rfl h
      | exact one_pow 2
      | exact neg_one_sq
  have hm : ∀ i j : Fin 4, i ≠ j → mat x (-1) (oth i j).1 (oth i j).2 = x (ev i j) := by
    intro i j hij
    fin_cases i <;> fin_cases j <;> first | exact absurd rfl hij | rfl
  have p1 := Bf_face_zpt h (a := (i, j)) hij o1 o2
  have p2 := Bf_face_zpt h (a := (i, j)) hij o3 o4
  have q1 := Bf_face_zpt h (a := (j, i)) hij.symm o2 o1
  have q2 := Bf_face_zpt h (a := (j, i)) hij.symm o4 o3
  have hre := nu_mul_conj_re p1 p2
  rw [Bf_face h.diag h.det h.pos, hm i j hij] at hre
  have hf := Bf_face_self h
  have n1 := nu_mul_conj_self (hf _) p1
  have n2 := nu_mul_conj_self (hf _) p2
  have hd := d4_faces h hij
  rw [edgePt_eq h (a := (i, j)) hij, edgePt_eq h (a := (j, i)) hij.symm] at hd
  have hsm : ∀ (A B C D : ℝ × ℂ × ℝ) (r r' : ℝ), d4 A B (r • C) (r' • D) = r * r' * d4 A B C D := by
    intro A B C D r r'
    simp only [d4, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
    ring
  rw [hsm, d4_liftB _ _ _ _ p1 p2] at hd
  set w := nu (face x (oth i j).1) (idealPt x (i, j)) * conj (nu (face x (oth i j).2) (idealPt x (i, j)))
    with hw
  have hnorm : w.re ^ 2 + w.im ^ 2 = 1 := by
    have : w * conj w = 1 := by
      rw [hw, map_mul, Complex.conj_conj]
      linear_combination conj (nu (face x (oth i j).2) (idealPt x (i, j))) *
        nu (face x (oth i j).2) (idealPt x (i, j)) * n1 + n2
    have := congrArg Complex.re this
    simp only [Complex.mul_re, Complex.conj_re, Complex.conj_im, Complex.one_re] at this
    linarith
  have him : w.im ^ 2 = S ^ 2 := by rw [hre] at hnorm; linarith
  have hε := orient_sq h
  have hp := hpar i j hij
  have hκ := orient_mul h
  have ρ1 := (edgePt_snd_pos h (a := (i, j)) hij).2
  have ρ2 := (edgePt_snd_pos h (a := (j, i)) hij.symm).2
  have goal : w.im = orient x * par i j * S := by
    rcases hS.eq_or_lt with h0 | h0
    · rw [← h0, mul_zero]
      rw [← h0] at him
      exact pow_eq_zero_iff two_ne_zero |>.1 (by rw [him]; ring)
    · have hx : 0 < 1 - x (ev i j) ^ 2 := by rw [← hS2]; exact pow_pos h0 2
      obtain ⟨s0, s1, s2⟩ := expNeg_eq h hij
      have hs : 0 < 1 - expNeg x i j ^ 2 := by
        have h2 := coshL_sq_sub_one h.diag h.det hij
        have h3 : 0 < coshL x i j ^ 2 - 1 := by
          rw [h2]; exact div_pos (mul_pos (neg_pos.2 h.det) hx)
            (mul_pos_of_neg_of_neg (h.diag i) (h.diag j))
        have : expNeg x i j ≠ 1 := fun h1 => by
          rw [h1] at s2
          have : coshL x i j = 1 := by linarith
          rw [this] at h3; norm_num at h3
        have := lt_of_le_of_ne s1 this
        nlinarith
      have hN : 0 < vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2 :=
        div_pos (mul_pos (vnorm_pos h.diag h.det _) (vnorm_pos h.diag h.det _))
          (sq_pos_of_neg h.det)
      have hpos : 0 < orient x * par i j * w.im := by
        have h4 := mul_pos (mul_pos hs (mul_pos hx hN)) hκ
        have h5 := congrArg (fun r => orient x * par i j * r) hd
        beta_reduce at h5
        have h6 : orient x * par i j * ((1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
            (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) *
              (par i j * det4 (vert x))) = (1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
            (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) *
              (orient x * det4 (vert x)) := by
          linear_combination ((1 - expNeg x i j ^ 2) * ((1 - x (ev i j) ^ 2) *
            (vnorm x (oth i j).1 * vnorm x (oth i j).2 / gdet x ^ 2)) *
              (orient x * det4 (vert x))) * hp
        rw [h6] at h5
        rw [← h5] at h4
        have h7 := mul_nonneg (mul_pos ρ1 ρ2).le (add_nonneg
          (sq_nonneg ((idealPt x (i, j)).re - (idealPt x (j, i)).re))
          (sq_nonneg ((idealPt x (i, j)).im - (idealPt x (j, i)).im)))
        by_contra hn
        have := mul_nonneg h7 (neg_nonneg.2 (not_lt.1 hn))
        linarith
      have h8 : (orient x * par i j * w.im) ^ 2 = S ^ 2 := by
        rw [mul_pow, mul_pow, hε, hp, him]; ring
      have h9 := (pow_left_inj₀ hpos.le h0.le two_ne_zero).1 h8
      rw [← h9]
      linear_combination (-w.im * par i j ^ 2) * hε - w.im * hp
  apply Complex.ext
  · rw [hre]; simp
  · rw [goal]; simp

end QOU.HyperbolicVolume.TruncatedTetrahedron
