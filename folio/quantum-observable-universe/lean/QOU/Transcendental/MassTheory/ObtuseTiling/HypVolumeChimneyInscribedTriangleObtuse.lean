import QOU.Transcendental.MassTheory.ObtuseTiling.ObtuseWedgesAeEqInscribedTriangle

/-!
# `ObtuseTiling`, step 12 of 20: `hypVolume_chimney_inscribedTriangle_obtuse`

Split from `QOU.Transcendental.MassTheory.ObtuseTiling` so that each module carries one archimedean step
(issue #12834). The file's overview is in `ObtuseTiling.lean`.

Archimedean step: T3 hypVolume_chimney_inscribedTriangle_obtuse
-/

namespace QOU.Archimedean.HyperbolicVolume
open _root_.BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller
open Real Set MeasureTheory

/-! ### The Λ-sum on an obtuse triangle

The set-level tiling above becomes the volume identity by additivity.  The one
thing worth watching is that **the subtraction never happens in `ℝ≥0∞`** — it is
carried out in `ℝ` at the very end.  Rather than computing
`Vol(W_α) + Vol(W_β) − Vol(W_sub)`, which would need truncated subtraction and a
finiteness side-condition at every step, the argument reads the partition the
other way round:

    W_α ∪ W_β  =ᵐ  T ⊔ W_sub          (disjointly)

so `Vol(W_α) + Vol(W_β) = Vol(T) + Vol(W_sub)` is a statement about **sums**, and
`Vol(T)` is recovered by cancelling the finite term `Vol(W_sub)`.  That the
union is a.e. the *disjoint* union of the two is exactly what
`wedgeAt_sub_subset_alphaBeta_of_ne` and `notMem_sub_of_mem_inscribedTriangle`
supply: containment one way, strict disjointness the other. -/

/-- **MILNOR'S Λ-SUM ON AN OBTUSE TRIANGLE.**

    Vol(chimney (inscribedTriangle R t α β γ) R)  =  Λ(α) + Λ(β) + Λ(γ)

for `π/2 < γ` — the obtuse counterpart of `hypVolume_chimney_inscribedTriangle`,
whose hypotheses are `α, β, γ < π/2`.  Together the two cover every triangle
except the right-angled one, where `γ = π/2` makes `W_sub` degenerate to a
half-plane and both statements' wedge machinery (`ψ < π/2`) fails.

`Λ(γ)` is negative here — `γ` obtuse puts `Λ(γ) = −Λ(π−γ)` with `π−γ` acute —
which is the analytic face of Milnor's "one piece enters with a minus sign".
The identity is the same one the acute case proves; only its realisation changes.

Note that no analytic continuation is used, and none of the three angles is
required to be acute in the *statement*: acuteness of `α` and `β` is derived
from `γ` obtuse via `acute_of_obtuse_third`. -/
theorem hypVolume_chimney_inscribedTriangle_obtuse {R t α β γ : ℝ} (hR : 0 < R)
    (hα0 : 0 < α) (hβ0 : 0 < β) (hγ : π / 2 < γ) (hsum : α + β + γ = π) :
    hypVolume (chimney (inscribedTriangle R t α β γ) R)
      = ENNReal.ofReal (Lob α + Lob β + Lob γ) := by
  obtain ⟨hα, hβ⟩ := acute_of_obtuse_third hα0 hβ0 hγ hsum
  have hπ : 0 < π := Real.pi_pos
  have hψ0 : 0 < π - γ := by linarith
  have hψ : π - γ < π / 2 := by linarith
  have mα := measurableSet_wedgeAt R (t + 2 * γ + α) α
  have mβ := measurableSet_wedgeAt R (t + 2 * γ + 2 * α + β) β
  have ms := measurableSet_wedgeAt R (t + γ + π) (π - γ)
  have mT := measurableSet_inscribedTriangle R t α β γ
  have mO := measurableSet_obtuseWedges R t α β γ
  have hUsub : ∀ w ∈ wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β,
      w.1 ^ 2 + w.2 ^ 2 < R ^ 2 := by
    rintro w (hw | hw)
    · exact wedgeAt_subset_disk hα0 hα w hw
    · exact wedgeAt_subset_disk hβ0 hβ w hw
  -- (1) the union of the two surviving wedges is a.e. the DISJOINT union `T ⊔ W_sub`
  have hae : (wedgeAt R (t + 2 * γ + α) α ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β
        : Set (ℝ × ℝ))
      =ᵐ[(volume : Measure (ℝ × ℝ))]
        ((inscribedTriangle R t α β γ ∪ wedgeAt R (t + γ + π) (π - γ)) : Set (ℝ × ℝ)) := by
    rw [ae_eq_set]
    constructor
    · refine measure_mono_null ?_ (volume_chordLine (t + γ) (R * Real.cos γ))
      intro w hw
      by_contra hcon
      simp only [Set.mem_setOf_eq] at hcon
      have hmem : w ∈ obtuseWedges R t α β γ := ⟨hw.1, fun h => hw.2 (Or.inr h)⟩
      exact hw.2 (Or.inl
        (obtuseWedges_subset_inscribedTriangle_of_ne hα0 hβ0 hγ hsum hmem hcon))
    · refine measure_mono_null ?_ (volume_perpLine (t + (2 * γ + 2 * α)))
      intro w hw
      by_contra hcon
      simp only [Set.mem_setOf_eq] at hcon
      rcases hw.1 with hwT | hwS
      · exact hw.2 (inscribedTriangle_subset_obtuseWedges_of_ne hα0 hβ0 hγ.le hsum hwT hcon)
      · exact hw.2 (wedgeAt_sub_subset_alphaBeta_of_ne hα0 hβ0 hγ hsum hwS hcon)
  have hdisjW : Disjoint (wedgeAt R (t + 2 * γ + α) α)
      (wedgeAt R (t + 2 * γ + 2 * α + β) β) :=
    disjoint_wedgeAt_adjacent hα0 hα hβ0 hβ (by ring)
  have hdisjT : Disjoint (inscribedTriangle R t α β γ) (wedgeAt R (t + γ + π) (π - γ)) :=
    Set.disjoint_left.mpr fun _ hw => notMem_sub_of_mem_inscribedTriangle hw
  -- (2) additivity turns that into a statement about SUMS, never a difference
  have key : ENNReal.ofReal (Lob α) + ENNReal.ofReal (Lob β)
      = (∫⁻ w in inscribedTriangle R t α β γ,
            ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))))
        + ENNReal.ofReal (Lob (π - γ)) := by
    have h1 : (∫⁻ w in wedgeAt R (t + 2 * γ + α) α
          ∪ wedgeAt R (t + 2 * γ + 2 * α + β) β,
          ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))))
        = ENNReal.ofReal (Lob α) + ENNReal.ofReal (Lob β) := by
      rw [lintegral_union mβ hdisjW, lintegral_wedgeAt hR hα0 hα,
        lintegral_wedgeAt hR hβ0 hβ]
    have h2 : (∫⁻ w in inscribedTriangle R t α β γ ∪ wedgeAt R (t + γ + π) (π - γ),
          ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))))
        = (∫⁻ w in inscribedTriangle R t α β γ,
              ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))))
          + ENNReal.ofReal (Lob (π - γ)) := by
      rw [lintegral_union ms hdisjT, lintegral_wedgeAt hR hψ0 hψ]
    rw [← h1, ← h2]
    exact setLIntegral_congr hae
  -- (3) the triangle's own volume, via the a.e. tiling (its vertices are ON the
  -- circle, so only an a.e. disk bound is available)
  have hTvol : hypVolume (chimney (inscribedTriangle R t α β γ) R)
      = ∫⁻ w in inscribedTriangle R t α β γ,
          ENNReal.ofReal (1 / (2 * (R ^ 2 - w.1 ^ 2 - w.2 ^ 2))) := by
    refine hypVolume_chimney_of_ae_lt mT ?_
    rw [Measure.restrict_congr_set
      (obtuseWedges_ae_eq_inscribedTriangle (R := R) (t := t) hα0 hβ0 hγ hsum).symm]
    exact (ae_restrict_iff' mO).mpr
      (Filter.Eventually.of_forall fun w hw => hUsub w hw.1)
  -- (4) cancel the finite `Vol(W_sub)`; the subtraction happens in ℝ, not ℝ≥0∞
  have na : 0 ≤ Lob α := Lob_nonneg_of_lt_pi_div_two hα0 hα
  have nb : 0 ≤ Lob β := Lob_nonneg_of_lt_pi_div_two hβ0 hβ
  have nc : 0 ≤ Lob (π - γ) := Lob_nonneg_of_lt_pi_div_two hψ0 hψ
  rw [← ENNReal.ofReal_add na nb] at key
  have hsub := ENNReal.sub_eq_of_eq_add ENNReal.ofReal_ne_top key
  -- `lob_sum_eq_reflected` is the corpus's own statement of Milnor's reduction;
  -- its docstring named this geometric realisation as the open step.
  rw [hTvol, lob_sum_eq_reflected hsum, show α + β = π - γ by linarith,
    ENNReal.ofReal_sub _ nc]
  exact hsub.symm

end QOU.Archimedean.HyperbolicVolume
