import QOU.Transcendental.MathlibExt.KhesinClosed.Winding.IsVarConst

/-!
# The variation of the angle along a curve in the circle: `IsVar.add`

One step towards `IsVar.deform`; see `Winding.lean`.

Archimedean step: T2 IsVar.add
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

variable {f g : ℝ → Circle} {s t r w w' : ℝ}

/-- The variation over adjacent intervals. -/
lemma IsVar.add (hsr : s ≤ r) (hrt : r ≤ t) (h : IsVar f s r w) (h' : IsVar f r t w') :
    IsVar f s t (w + w') := by
  obtain ⟨θ, h1, h2, rfl⟩ := h
  obtain ⟨θ', h3, h4, rfl⟩ := h'
  have he : Circle.exp (θ r) = Circle.exp (θ' r) :=
    (h2 r ⟨hsr, le_rfl⟩).symm.trans (h4 r ⟨le_rfl, hrt⟩)
  refine ⟨fun u => if u ≤ r then θ u else θ' u + (θ r - θ' r), ?_, fun u hu => ?_, ?_⟩
  · refine ContinuousOn.if ?_ ?_ ?_
    · rintro u ⟨-, hu⟩
      have hu' : u = r := by
        have := frontier_le_subset_eq continuous_id continuous_const hu
        exact this
      rw [hu']; ring
    · refine h1.mono fun u hu => ⟨hu.1.1, ?_⟩
      have := hu.2
      rwa [show {a : ℝ | a ≤ r} = Iic r from rfl, isClosed_Iic.closure_eq] at this
    · refine (h3.add continuousOn_const).mono fun u hu => ⟨?_, hu.1.2⟩
      have := hu.2
      simp only [not_le] at this
      exact closure_lt_subset_le continuous_const continuous_id this
  · beta_reduce
    split_ifs with hur
    · exact h2 u ⟨hu.1, hur⟩
    · rw [Circle.exp_add, Circle.exp_sub, he, div_self', mul_one]
      exact h4 u ⟨(not_le.1 hur).le, hu.2⟩
  · beta_reduce
    rw [if_pos hsr]
    split_ifs with htr
    · rw [le_antisymm htr hrt]; ring
    · ring

end MathlibExt.KhesinClosed
