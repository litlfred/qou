import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameOrient
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm

/-!
# The volume of the truncated tetrahedron with given angles

Twice the volume is a sum of values of the Bloch–Wigner function over the boundary triangles.

Archimedean step: T3 two_mul_vol_frame
-/

set_option autoImplicit false

open MeasureTheory QOU.FluidDynamics QOU.Archimedean.FiveTermProof

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain TruncatedRegions

/-- The sum over the boundary triangles, with the ideal points `z`. -/
noncomputable def triangles (z : Fin 4 × Fin 4 → ℂ) : ℝ :=
  surface fun a b c => blochD ((z c - z a) / (z b - z a))

/-- The truncated tetrahedron with the faces `P` and the truncating planes `K`. -/
def body (P K : Fin 4 → ℝ × ℂ × ℝ) : Set H3 :=
  {p | (∀ i, 0 ≤ Bf (P i) (liftH p)) ∧ ∀ i, 0 ≤ Bf (K i) (liftH p)}

variable {x : Fin 6 → ℝ}

theorem two_mul_vol_frame (h : Signs x) : H3.vol (body (face x) (vert x)) ≠ ⊤ ∧
    2 * orient x * (H3.vol (body (face x) (vert x))).toReal = triangles (idealPt x) := by
  obtain ⟨w, hw₁, hw⟩ := exists_dual (det4_vert_ne_zero h)
  set c : Fin 4 → Fin 4 → ℝ := fun i j => if i = j then 1 else coshL x i j with hc
  set s : Fin 4 → Fin 4 → ℝ := fun i j => if i = j then 1 else expNeg x i j with hs
  have hsum : ∀ i j, 0 < s i j ∧ s i j ≤ 1 ∧ s i j ^ 2 + 1 = 2 * s i j * c i j ∧ 1 ≤ c i j := by
    intro i j
    simp only [hc, hs]
    split_ifs with hij
    · norm_num
    · obtain ⟨h1, h2, h3⟩ := expNeg_eq h hij
      exact ⟨h1, h2, h3, one_le_coshL h hij⟩
  have hinv : ∀ i j, (s i j)⁻¹ = 2 * c i j - s i j := by
    intro i j
    obtain ⟨h1, -, h3, -⟩ := hsum i j
    refine inv_eq_of_mul_eq_one_right ?_
    linarith
  have hedge : ∀ a : Fin 4 × Fin 4, a.1 ≠ a.2 → edgePt (vert x) s a =
      edgePt (vert x) (expNeg x) a := by
    intro a ha
    simp only [edgePt, hs, if_neg ha]
  -- the functional that is positive on the vertices and at `∞`
  obtain ⟨hcc, hcQ⟩ := center_causal h
  set y : Fin 4 → ℝ := ![(center x).2.2 / 2, -(center x).2.1.re, -(center x).2.1.im,
    (center x).1 / 2] with hy
  have hyB : ∀ Y, lin y Y = Bf Y (center x) := by
    intro Y; simp only [lin, Bf, hy, Matrix.cons_val]; ring
  have hc3 : 0 < (center x).2.2 := by
    refine lt_of_le_of_ne hcc.2.2 fun h0 => ?_
    rw [Q_eq, ← h0] at hcQ
    nlinarith [sq_nonneg (center x).2.1.re, sq_nonneg (center x).2.1.im]
  have hB : ∀ i j, i ≠ j → Bf (vert x i) (vert x j) = c i j := fun i j hij => by
    rw [Bf_vert_vert h.diag h.det h.pos, hc]; exact (if_neg hij).symm
  have hBs : ∀ i, Bf (vert x i) (vert x i) = -1 := fun i => by
    rw [Bf_vert_vert h.diag h.det h.pos, coshL_self h.diag h.det]
  have key := two_mul_vol_eq_surface (K := vert x) (w := w) (s := s) (c := c)
    (r := fun i j => (s i j)⁻¹) (q := liftB none) (y := y)
    (t := fun a b c => blochD ((idealPt x c - idealPt x a) / (idealPt x b - idealPt x a)))
    (det4_vert_ne_zero h) (fun i j => (hsum i j).1)
    (fun i j => by simp only [hs, eq_comm (a := i), expNeg_symm i j]) (fun _ _ => rfl)
    (fun i j => (hsum i j).2.2.2) (fun i j => (hsum i j).2.1.trans (hsum i j).2.2.2)
    (fun i j => by
      show c i j ≤ (s i j)⁻¹
      rw [hinv]; linarith [(hsum i j).2.1, (hsum i j).2.2.2])
    hinv (fun i => by rw [hyB]; exact Bf_vert_center h i)
    (by simp [lin, hy, liftB, hc3]) hw₁ hw hBs hB
    (fun a b c ⟨ha, hb, hc, _⟩ => by
      rw [hedge a ha, hedge b hb, hedge c hc]
      exact hasInt_triangle (edgePt_snd_pos h ha).2 (edgePt_snd_pos h hb).2 (edgePt_snd_pos h hc).2
        (edgePt_eq h ha) (edgePt_eq h hb) (edgePt_eq h hc))
  have hset : body (face x) (vert x) = {p | (∀ i, 0 ≤ lin (w i) (liftH p)) ∧
      ∀ i, lin (w i) (liftH p) ≤ off c (fun j => lin (w j) (liftH p)) i} := by
    ext p
    have h1 : ∀ i, Bf (face x i) (liftH p) = -gdet x / vnorm x i * lin (w i) (liftH p) := by
      intro i
      conv_lhs => rw [hw₁ (liftH p), Bf_sum]
      simp only [Bf_comm (face x i), Bf_vert_face h.diag h.det h.pos, mul_ite, mul_zero,
        Finset.sum_ite_eq', Finset.mem_univ, if_true]
      ring
    have h2 := fun i => Bf_vertex hw₁ hBs hB i (liftH p)
    refine and_congr (forall_congr' fun i => ?_) (forall_congr' fun i => ?_)
    · rw [h1, mul_nonneg_iff_of_pos_left (div_pos (neg_pos.2 h.det) (vnorm_pos h.diag h.det i))]
    · rw [h2, sub_nonneg]
  rw [hset]
  exact key

end QOU.HyperbolicVolume.TruncatedTetrahedron
