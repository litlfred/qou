import QOU.Transcendental.QCalculus.ExtendedBloch.RogCoords

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `diff_of_im`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-! ### The cover -/

/-- The two identifications that glue the sheets `P × {(p, q)}`. On the cut `(−∞,0)` the point
`x + 0i` is the one with `Im log z = π`; on the cut `(1,∞)` it is the one with
`Im log(1−z) = −π`. -/
inductive CutRel : SplitPlane × ℤ × ℤ → SplitPlane × ℤ × ℤ → Prop
  | left (w w' : SplitPlane) (p q : ℤ) (hz : w.z = w'.z) (hre : w.z.re < 0) (him : w.z.im = 0)
      (up : w.logz.im = Real.pi) (down : w'.logz.im = -Real.pi) :
      CutRel (w, p, q) (w', p + 2, q)
  | right (w w' : SplitPlane) (p q : ℤ) (hz : w.z = w'.z) (hre : 1 < w.z.re) (him : w.z.im = 0)
      (up : w.log1z.im = -Real.pi) (down : w'.log1z.im = Real.pi) :
      CutRel (w, p, q) (w', p, q + 2)

/-- Neumann's cover `Ĉ` of `ℂ ∖ {0,1}`. -/
def Cover : Type := Quot CutRel

instance : TopologicalSpace Cover := inferInstanceAs (TopologicalSpace (Quot CutRel))

/-- The point `(z; p, q)` of `Ĉ`. -/
def Cover.mk (w : SplitPlane) (p q : ℤ) : Cover := Quot.mk CutRel (w, p, q)

theorem diff_of_im {u v : ℂ} (h : exp u = exp v) (hu : u.im = Real.pi)
    (hv : v.im = -Real.pi) : u = v + 2 * (Real.pi * I) := by
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp h
  have h1 := congrArg im hn
  simp [hu, hv] at h1
  have h2 : ((n : ℝ) - 1) * (2 * Real.pi) = 0 := by linarith
  have h3 : (n : ℝ) = 1 := by
    have := (mul_eq_zero.mp h2).resolve_right (by positivity)
    linarith
  have h4 : (n : ℂ) = 1 := by exact_mod_cast h3
  rw [hn, h4]
  ring

end ExtendedBloch
