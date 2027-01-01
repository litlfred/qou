import QOU.Transcendental.MathlibExt.BirkhoffGuenther.Isoformal.PolyArrayWindow

/-!
# Isoformal classes with integral slopes form an affine space: `polyArray_bijective`

A step of `Isoformal`.

Archimedean step: T2 polyArray_bijective
-/

set_option autoImplicit false

namespace MathlibExt.BirkhoffGuenther

open HahnSeries

variable {ι R : Type*} [NormedCommRing R] {μ : ι → ℤ}

/-- The coordinates are the arrays with entries in the windows. -/
theorem polyArray_bijective : Function.Bijective fun c : Place μ → R =>
    (⟨polyArray c, (polyArray_window c).1, (polyArray_window c).2⟩ :
      {V : ι → ι → convLaurent R // Upper μ V ∧ ∀ i j, V i j ∈ window R μ i j}) := by
  constructor
  · intro c c' h
    funext ⟨⟨i, j⟩, n⟩
    have h1 := congrArg (fun f : convLaurent R => (f : HahnSeries ℤ R).coeff n)
      (congrFun (congrFun (congrArg Subtype.val h) i) j)
    have e : ∀ c : Place μ → R, (polyArray c i j : HahnSeries ℤ R).coeff n = c ⟨(i, j), n⟩ :=
      fun c => (coeff_sum_single (fun m => c ⟨(i, j), m⟩) n).trans (dif_pos n.2)
    exact (e c).symm.trans (h1.trans (e c'))
  · rintro ⟨V, -, hV⟩
    refine ⟨fun p => (V p.1.1 p.1.2 : HahnSeries ℤ R).coeff p.2, Subtype.ext ?_⟩
    funext i j
    refine Subtype.ext (HahnSeries.ext (funext fun n => ?_))
    refine (coeff_sum_single (fun m => (V i j : HahnSeries ℤ R).coeff m.1) n).trans ?_
    split_ifs with h
    · rfl
    · exact (hV i j n (by rwa [Finset.mem_Ico] at h)).symm

end MathlibExt.BirkhoffGuenther
