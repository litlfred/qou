import QOU.Transcendental.QCalculus.ExtendedBloch.IsPreconnectedFtplus

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `component_unique`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- The points `((x₀; 0, 0), …, (x₄; 0, 0))` over `FT₊` all lie in one component of the inverse
image of `FT`, so `FThat₀` is a single component. -/
theorem component_unique {x y x' y' : ℂ} (h : FTplus x y) (h' : FTplus x' y')
    {B B' : Fin 5 → Cover} (hB : IsPoint x y 0 0 B) (hB' : IsPoint x' y' 0 0 B') :
    connectedComponentIn overFT B = connectedComponentIn overFT B' := by
  let U : Set (ℂ × ℂ) := {e | FTplus e.1 e.2}
  haveI : PreconnectedSpace U := Subtype.preconnectedSpace isPreconnected_ftplus
  let s : Fin 5 → U → SplitPlane := fun i e =>
    principal (five e.1.1 e.1.2 i) (five_ne e.2.1 i).1 (five_ne e.2.1 i).2
  have hs : ∀ i, Continuous (s i) := fun i => by
    refine Continuous.subtype_mk (continuous_iff_continuousAt.mpr fun e => ?_) _
    have hd : five e.1.1 e.1.2 i ∈ rogersDomain := ⟨Or.inr (e.2.2 i).ne', Or.inl (e.2.2 i).ne'⟩
    have h1 : ContinuousAt (fun e : U => five e.1.1 e.1.2 i) e :=
      ContinuousAt.comp (f := fun e : U => e.1) (g := fun e : ℂ × ℂ => five e.1 e.2 i)
        (differentiableAt_five e.2.1 i).continuousAt continuous_subtype_val.continuousAt
    exact h1.prodMk ((h1.clog hd.1).prodMk
      ((continuousAt_const.sub h1).clog (one_sub_mem_slitPlane_iff.mpr hd.2)))
  let b : U → Fin 5 → Cover := fun e i => Cover.mk (s i e) 0 0
  have hb : Continuous b := continuous_pi fun i =>
    continuous_quot_mk.comp ((hs i).prodMk continuous_const)
  have hbB : ∀ {x y B} (h : FTplus x y), IsPoint x y 0 0 B → b ⟨(x, y), h⟩ = B := by
    intro x y B h hB
    funext i
    obtain ⟨w, hw, hi⟩ := hB i
    have hd : w.z ∈ rogersDomain := by rw [hw]; exact ⟨Or.inr (h.2 i).ne', Or.inl (h.2 i).ne'⟩
    have : s i ⟨(x, y), h⟩ = w := by
      refine Subtype.ext (Prod.ext hw.symm (Prod.ext ?_ ?_))
      · change log (five x y i) = w.logz
        rw [w.logz_eq hd.1, hw]
      · change log (1 - five x y i) = w.log1z
        rw [w.log1z_eq hd.2, hw]
    change Cover.mk (s i ⟨(x, y), h⟩) 0 0 = B i
    rw [this, hi]
    rfl
  have hr : IsPreconnected (Set.range b) := isPreconnected_range hb
  have hsub : Set.range b ⊆ overFT := by
    rintro _ ⟨e, rfl⟩
    exact ⟨e.1.1, e.1.2, e.2.1, fun i => rfl⟩
  exact connectedComponentIn_eq (hr.subset_connectedComponentIn ⟨_, hbB h hB⟩ hsub ⟨_, hbB h' hB'⟩)

end ExtendedBloch
