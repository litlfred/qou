import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.MassTheory.BlochGroupComplex.BlochDFiveTermSolution
import QOU.Transcendental.MassTheory.BlochRigidity.Reflection
import QOU.Transcendental.MassTheory.BlochRigidity.Instance

/-!
# The regular ideal octahedron

When all dihedral angles are zero the truncated tetrahedron is the regular ideal octahedron. Its
volume is found by cutting it into four ideal tetrahedra around an axis, each with the shape `i`.

Archimedean step: T3 twoVol_zero
-/

set_option autoImplicit false

open Complex

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open TruncatedChain QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochGroupComplex

/-- The term of an ideal triangle and the point at infinity. -/
noncomputable def tri (u v w : ℂ) : ℝ := blochD ((w - u) / (v - u))

theorem tri_swap (u v w : ℂ) : tri u w v = -tri u v w := by
  rw [tri, tri, ← blochD_inv, inv_div]

theorem tri_left (u w : ℂ) : tri u u w = 0 := by simp [tri, blochD_zero']

theorem tri_eq (u v : ℂ) : tri u v v = 0 := by linarith [tri_swap u v v]

theorem tri_swap' (u v w : ℂ) : tri v u w = -tri u v w := by
  by_cases h : u = v
  · rw [h, tri_left]; simp
  · rw [tri, tri, ← blochD_one_sub]
    have h1 : u - v ≠ 0 := sub_ne_zero.2 h
    have h2 : v - u ≠ 0 := sub_ne_zero.2 (Ne.symm h)
    congr 1
    field_simp
    ring

/-- When opposite points of the edges coincide, the surface is that of an octahedron. -/
theorem surface_collapse {z : Fin 4 × Fin 4 → ℂ} (h : ∀ i j, z (i, j) = z (j, i)) :
    triangles z = 2 * ((tri (z (0, 1)) (z (0, 2)) (z (1, 2)) - tri (z (2, 3)) (z (0, 2)) (z (1, 2))) +
      (tri (z (0, 1)) (z (1, 2)) (z (1, 3)) - tri (z (2, 3)) (z (1, 2)) (z (1, 3))) +
      (tri (z (0, 1)) (z (1, 3)) (z (0, 3)) - tri (z (2, 3)) (z (1, 3)) (z (0, 3))) +
      (tri (z (0, 1)) (z (0, 3)) (z (0, 2)) - tri (z (2, 3)) (z (0, 3)) (z (0, 2)))) := by
  show surface (fun a b c => tri (z a) (z b) (z c)) = _
  simp only [surface, hexagon, quad, h 1 0, h 2 0, h 3 0, h 2 1, h 3 1, h 3 2, tri_left, tri_eq]
  have e1 := tri_swap (z (0, 1)) (z (1, 2)) (z (1, 3))
  have e2 := tri_swap (z (0, 1)) (z (0, 2)) (z (0, 3))
  have e3 := tri_swap (z (0, 1)) (z (0, 2)) (z (1, 2))
  have e4 := tri_swap (z (0, 1)) (z (0, 3)) (z (1, 3))
  have e5 := tri_swap (z (2, 3)) (z (0, 2)) (z (0, 3))
  have e6 := tri_swap (z (2, 3)) (z (1, 2)) (z (1, 3))
  have e7 := tri_swap (z (2, 3)) (z (0, 3)) (z (1, 3))
  have e8 := tri_swap' (z (2, 3)) (z (1, 2)) (z (1, 3))
  have e9 := tri_swap' (z (2, 3)) (z (0, 2)) (z (0, 3))
  have e10 := tri_swap (z (1, 2)) (z (2, 3)) (z (1, 3))
  have e11 := tri_swap (z (0, 2)) (z (2, 3)) (z (0, 3))
  linarith

/-- Two triangles over the same side, seen from the two ends of the axis. -/
theorem tri_sub_tri {n s a b : ℂ} (h1 : a - n ≠ 0) (h2 : b - n ≠ 0) (h3 : a - s ≠ 0) (h4 : b - s ≠ 0)
    (h5 : s - n ≠ 0) (h6 : a - b ≠ 0) :
    tri n a b - tri s a b =
      blochD ((a - s) * (b - n) / ((a - n) * (b - s))) + tri n s b - tri n s a := by
  have key := blochD_fiveTermSolution ((a - n) / (s - n)) ((b - n) / (s - n)) ?_
  · rw [show (b - n) / (s - n) / ((a - n) / (s - n)) = (b - n) / (a - n) by field_simp,
      show (1 - ((a - n) / (s - n))⁻¹) / (1 - ((b - n) / (s - n))⁻¹) =
        (a - s) * (b - n) / ((a - n) * (b - s)) by
          rw [inv_div, inv_div, show 1 - (s - n) / (a - n) = (a - s) / (a - n) by field_simp; ring,
            show 1 - (s - n) / (b - n) = (b - s) / (b - n) by field_simp; ring]
          field_simp,
      show (1 - (a - n) / (s - n)) / (1 - (b - n) / (s - n)) = ((b - s) / (a - s))⁻¹ by
          rw [show 1 - (a - n) / (s - n) = -(a - s) / (s - n) by field_simp; ring,
            show 1 - (b - n) / (s - n) = -(b - s) / (s - n) by field_simp; ring]
          field_simp, blochD_inv] at key
    simp only [tri]
    linarith
  · refine ⟨div_ne_zero h1 h5, fun h => h3 ?_, div_ne_zero h2 h5, fun h => h4 ?_, fun h => h6 ?_⟩
    · rw [div_eq_one_iff_eq h5] at h; linear_combination h
    · rw [div_eq_one_iff_eq h5] at h; linear_combination h
    · rw [div_left_inj' h5] at h; linear_combination h

/-- The vertices of the regular ideal octahedron, before truncation. -/
theorem vert_one : vert (fun _ => 1) = ![(1 / 2, ⟨3 / 2, -1⟩, 9 / 2), (2, ⟨2, -1⟩, 2),
    (1 / 2, ⟨-1 / 2, -1⟩, 1 / 2), (0, ⟨0, 1⟩, 0)] := by
  have g : ∀ i j, gcof (fun _ => (1 : ℝ)) i j = if i = j then -4 else 4 := by
    intro i j
    fin_cases i <;> fin_cases j <;> simp [gcof] <;> norm_num
  have hd : gdet (fun _ => (1 : ℝ)) = -16 := by norm_num [gdet]
  have hn : ∀ i, vnorm (fun _ => 1) i = 8 := fun i => by
    rw [vnorm, g, hd, if_pos rfl, show (-4 : ℝ) * -16 = 8 ^ 2 by norm_num]
    exact Real.sqrt_sq (by norm_num)
  have hA : coordA (fun _ => 1) = 4 := by
    rw [coordA, g, if_pos rfl, show -(-4 : ℝ) = 2 ^ 2 by norm_num, Real.sqrt_sq (by norm_num)]
    norm_num
  have f0 : face (fun _ => (1 : ℝ)) 0 = (1, ⟨0, 0⟩, -1) := by
    show vec 1 0 0 0 = _
    norm_num [vec]
  have f1 : face (fun _ => (1 : ℝ)) 1 = (-1 / 2, ⟨-1 / 2, 0⟩, 3 / 2) := by
    show vec (-1) (-1) (-(1 - 1 ^ 2)) 0 = _
    norm_num [vec]
  have f2 : face (fun _ => (1 : ℝ)) 2 = (1, ⟨2, 0⟩, 3) := by
    show vec (-1) ((1 - 1 ^ 2) / coordA fun _ => 1) (coordA fun _ => 1) 0 = _
    rw [hA]; norm_num [vec]
  have f3 : face (fun _ => (1 : ℝ)) 3 = (3 / 2, ⟨3 / 2, -2⟩, 7 / 2) := by
    show (gcof (fun _ => (1 : ℝ)) 3 3)⁻¹ • (vnorm (fun _ => 1) 3 • vec 0 0 0 1 +
      (-gcof (fun _ => (1 : ℝ)) 3 0) • face (fun _ => (1 : ℝ)) 0 +
      (-gcof (fun _ => (1 : ℝ)) 3 1) • face (fun _ => (1 : ℝ)) 1 +
      (-gcof (fun _ => (1 : ℝ)) 3 2) • face (fun _ => (1 : ℝ)) 2) = _
    rw [f0, f1, f2, hn, g, g, g, g, if_pos rfl, if_neg (by decide), if_neg (by decide),
      if_neg (by decide)]
    refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp [vec] <;> norm_num
  funext i
  rw [vert, hn, g, g, g, g, f0, f1, f2, f3]
  fin_cases i <;> refine Prod.ext ?_ (Prod.ext (Complex.ext ?_ ?_) ?_) <;> simp <;> norm_num

theorem expNeg_one {i j : Fin 4} (hij : i ≠ j) : expNeg (fun _ => 1) i j = 1 := by
  have h : Signs fun _ : Fin 6 => (1 : ℝ) := by
    have := signs_cos (α := fun _ => 0) ⟨fun _ => le_refl _, fun _ => by simp [Real.pi_pos]⟩
    simpa using this
  have h1 := coshL_sq_sub_one h.diag h.det hij
  rw [one_pow, sub_self, mul_zero, zero_div] at h1
  obtain ⟨s0, -, s2⟩ := expNeg_eq h hij
  have h2 := one_le_coshL h hij
  have h3 : coshL (fun _ => 1) i j = 1 := by nlinarith
  rw [h3] at s2
  nlinarith

/-- The ideal points of the regular octahedron. -/
theorem zpt_one : zpt (fun _ => 1) (0, 1) = (7 - 4 * I) / 13 ∧
    zpt (fun _ => 1) (0, 2) = (1 - 2 * I) / 5 ∧ zpt (fun _ => 1) (0, 3) = 1 / 3 ∧
    zpt (fun _ => 1) (1, 2) = (3 - 4 * I) / 5 ∧ zpt (fun _ => 1) (1, 3) = 1 ∧
    zpt (fun _ => 1) (2, 3) = -1 := by
  have e : ∀ i j, i ≠ j → zpt (fun _ => 1) (i, j) =
      ((vert (fun _ => 1) i).2.1 + (vert (fun _ => 1) j).2.1) /
        (((vert (fun _ => 1) i).2.2 + (vert (fun _ => 1) j).2.2 : ℝ) : ℂ) := fun i j hij => by
    simp only [zpt, edgePt, expNeg_one hij, one_smul]; rfl
  rw [vert_one] at e
  refine ⟨(e 0 1 (by decide)).trans ?_, (e 0 2 (by decide)).trans ?_, (e 0 3 (by decide)).trans ?_,
    (e 1 2 (by decide)).trans ?_, (e 1 3 (by decide)).trans ?_, (e 2 3 (by decide)).trans ?_⟩ <;>
  · refine Complex.ext ?_ ?_ <;> simp [Complex.div_re, Complex.div_im, Complex.normSq_apply] <;>
      norm_num

/-- **The surface of the regular octahedron.** -/
theorem triangles_one : triangles (zpt fun _ => 1) = 8 * blochD I := by
  have hs : ∀ i j, zpt (fun _ => 1) (i, j) = zpt (fun _ => 1) (j, i) := fun i j => by
    by_cases h : i = j
    · rw [h]
    · simp only [zpt, edgePt, expNeg_one h, expNeg_one (Ne.symm h), one_smul,
        add_comm (vert (fun _ => 1) i)]
  obtain ⟨z01, z02, z03, z12, z13, z23⟩ := zpt_one
  have nr : ∀ {w : ℂ}, w.re ≠ 0 → w ≠ 0 := fun h h0 => h (by rw [h0]; rfl)
  have shape : ∀ {n s a b : ℂ}, a - n ≠ 0 → b - n ≠ 0 → a - s ≠ 0 → b - s ≠ 0 → s - n ≠ 0 →
      a - b ≠ 0 → (a - s) * (b - n) = I * ((a - n) * (b - s)) →
      tri n a b - tri s a b = blochD I + tri n s b - tri n s a := by
    intro n s a b h1 h2 h3 h4 h5 h6 h
    rw [tri_sub_tri h1 h2 h3 h4 h5 h6, h, mul_div_assoc, div_self (mul_ne_zero h1 h4), mul_one]
  have a1 : (1 - 2 * I) / 5 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have a2 : (3 - 4 * I) / 5 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have a3 : 1 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have a4 : 1 / 3 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have b1 : (1 - 2 * I) / 5 - -1 ≠ 0 := nr (by simp; norm_num)
  have b2 : (3 - 4 * I) / 5 - -1 ≠ 0 := nr (by simp; norm_num)
  have b3 : (1 : ℂ) - -1 ≠ 0 := nr (by simp)
  have b4 : (1 : ℂ) / 3 - -1 ≠ 0 := nr (by simp; norm_num)
  have c : -1 - (7 - 4 * I) / 13 ≠ 0 := nr (by simp; norm_num)
  have d1 : (1 - 2 * I) / 5 - (3 - 4 * I) / 5 ≠ 0 := nr (by simp; norm_num)
  have d2 : (3 - 4 * I) / 5 - 1 ≠ 0 := nr (by simp; norm_num)
  have d3 : (1 : ℂ) - 1 / 3 ≠ 0 := nr (by simp; norm_num)
  have d4 : 1 / 3 - (1 - 2 * I) / 5 ≠ 0 := nr (by simp; norm_num)
  rw [surface_collapse hs, z01, z02, z03, z12, z13, z23,
    shape a1 a2 b1 b2 c d1 (by linear_combination (24/325 - 24*I/325) * I_sq),
    shape a2 a3 b2 b3 c d2 (by linear_combination (48/65) * I_sq),
    shape a3 a4 b3 b4 c d3 (by linear_combination (-16/39) * I_sq),
    shape a4 a1 b4 b1 c d4 (by linear_combination (8*I/65 - 88/195) * I_sq)]
  ring

/-- **Twice the volume of the regular ideal octahedron.** -/
theorem twoVol_zero : twoVol (fun _ => 0) = 8 * blochD I := by
  have h : IsAngles fun _ => 0 := ⟨fun _ => le_refl _, fun _ => by simp [Real.pi_pos]⟩
  have h1 : cosv (fun _ => 0) = fun _ => 1 := by funext e; simp [cosv]
  have h2 := twoVol_eq h
  rw [h1, triangles_one] at h2
  have h3 : Signs (fun _ : Fin 6 => (1 : ℝ)) := by rw [← h1]; exact signs_cos h
  have h4 : (0 : ℝ) ≤ twoVol fun _ => 0 := mul_nonneg two_pos.le ENNReal.toReal_nonneg
  rcases eq_or_eq_neg_of_sq_eq_sq _ 1 ((orient_sq h3).trans (one_pow 2).symm) with h5 | h5
  · rw [h2, h5, one_mul]
  · rw [h2, h5] at h4
    linarith [blochD_I_pos]

end QOU.HyperbolicVolume.TruncatedTetrahedron
