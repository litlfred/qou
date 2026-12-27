import QOU.Transcendental.QCalculus.ExtendedBloch.ContinuousDilogP

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `isLift_coords`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The Rogers dilogarithm `R(z) = ½ log z log(1−z) − ∫₀ᶻ log(1−t)/t dt` on the split
plane. -/
noncomputable def rogersP (w : SplitPlane) : ℂ := 1 / 2 * w.logz * w.log1z + dilogP w

/-- `R(z; p, q) = R(z) + πi/2 (p log(1−z) + q log z) − π²/6`, modulo `π²`. -/
noncomputable def rogersPQ (w : SplitPlane) (p q : ℤ) : CModPiSq :=
  cls (rogersP w + Real.pi * I / 2 * (p * w.log1z + q * w.logz) - (Real.pi : ℂ) ^ 2 / 6)

/-- The logarithmic coordinates of `(z; p, q)`. -/
noncomputable def coords (t : SplitPlane × ℤ × ℤ) : ℂ × ℂ × ℂ :=
  (t.1.z, t.1.logz + t.2.1 * (Real.pi * I), -t.1.log1z + t.2.2 * (Real.pi * I))

theorem isLift_coords (t : SplitPlane × ℤ × ℤ) : IsLift (coords t) := by
  obtain ⟨w, p, q⟩ := t
  obtain ⟨m, hm⟩ := exp_eq_exp_iff_exists_int.mp (w.exp_logz.trans (exp_log w.z_ne_zero).symm)
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp
    (w.exp_log1z.trans (exp_log w.one_sub_z_ne_zero).symm)
  refine ⟨w.z_ne_zero, w.z_ne_one, ⟨2 * m + p, ?_⟩, -(2 * n) + q, ?_⟩
  · simp only [coords, hm]; push_cast; ring
  · simp only [coords, hn]; push_cast; ring

end ExtendedBloch
