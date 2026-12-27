import QOU.Transcendental.QCalculus.ExtendedBloch.ComboDeriv

/-!
# The lifted five-term relation is the most general lift: `combo_zero`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

theorem combo_zero {k : Fin 5 → ℤ} (h : ∀ x y, FTplus x y → exp (combo k x y) = 1) :
    ∀ i, k i = 0 := by
  have p1 : FTplus (((1 / 3 : ℝ) : ℂ) + ((1 / 3 : ℝ) : ℂ) * I) I :=
    ftplus_of_triangle (by norm_num) (by norm_num) (by norm_num) (by simp)
  have p2 : FTplus (((1 / 3 : ℝ) : ℂ) + ((1 / 6 : ℝ) : ℂ) * (2 * I)) (2 * I) :=
    ftplus_of_triangle (by norm_num) (by norm_num) (by norm_num) (by simp)
  obtain ⟨a1, b1⟩ := combo_deriv h p1
  obtain ⟨-, b2⟩ := combo_deriv h p2
  have a1r := congrArg re a1
  have a1i := congrArg im a1
  have b1r := congrArg re b1
  have b1i := congrArg im b1
  have b2r := congrArg re b2
  have b2i := congrArg im b2
  simp at a1r a1i b1r b1i b2r b2i
  ring_nf at a1r a1i b1r b1i b2r b2i
  have h4 : (k 4 : ℝ) = 0 := by linarith
  have h3 : (k 3 : ℝ) = 0 := by linarith
  have h2 : (k 2 : ℝ) = 0 := by linarith
  have h1 : (k 1 : ℝ) = 0 := by linarith
  have h0 : (k 0 : ℝ) = 0 := by linarith
  intro i
  fin_cases i
  · exact_mod_cast h0
  · exact_mod_cast h1
  · exact_mod_cast h2
  · exact_mod_cast h3
  · exact_mod_cast h4

end ExtendedBloch
