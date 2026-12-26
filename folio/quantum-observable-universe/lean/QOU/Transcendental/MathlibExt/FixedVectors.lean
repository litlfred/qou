import QOU.Transcendental.MathlibExt.SquareIntegrableClass

/-!
# Fixed vectors have smooth representatives

Let `Λ` be a subgroup of the units `Aˣ` of a real Banach algebra of finite dimension and `ν` an
invariant finite measure on `Aˣ/Λ`.  A vector of `L²(Aˣ/Λ)` that is fixed by an open subgroup of
`Aˣ` is a multiple of its mean over a small neighbourhood of `1`, so it is represented by a smooth
function.

* `SquareIntegrableForms.exists_isRep_of_fixed`: the smooth representative.

Archimedean step: T3 `SquareIntegrableForms.exists_isRep_of_fixed`
-/

namespace MathlibExt.SquareIntegrableForms

open Set MeasureTheory SmoothVectors HomogeneousRepresentation
open scoped Topology ContDiff ENNReal

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]
  [MeasurableSpace A] [BorelSpace A] {Λ : Subgroup Aˣ} [MeasurableSpace (Aˣ ⧸ Λ)]
  [BorelSpace (Aˣ ⧸ Λ)] [MeasurableSMul Aˣ (Aˣ ⧸ Λ)] {ν : Measure (Aˣ ⧸ Λ)} [IsFiniteMeasure ν]
  [SMulInvariantMeasure Aˣ (Aˣ ⧸ Λ) ν] {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
  [CompleteSpace E]

/-- **A vector that is fixed by an open subgroup has a smooth representative.** -/
theorem exists_isRep_of_fixed (hν : ν ≠ 0) (l : Measure Aˣ) [l.IsMulLeftInvariant]
    [IsFiniteMeasureOnCompacts l] [l.IsOpenPosMeasure] {G : Subgroup Aˣ} (hG : IsOpen (G : Set Aˣ))
    {F : Lp E 2 ν} (hF : ∀ g ∈ G, rep Aˣ E ν 2 g F = F) : ∃ U : A → E, IsRep F U := by
  have : Fact ((2 : ℝ≥0∞) ≠ ⊤) := ⟨ENNReal.ofNat_ne_top⟩
  have hemb := Units.isOpenEmbedding_val (R := A)
  have hO : (Units.val '' (G : Set Aˣ) : Set A) ∈ 𝓝 (1 : A) :=
    (hemb.isOpenMap _ hG).mem_nhds ⟨1, G.one_mem, rfl⟩
  obtain ⟨r, hr, hrG⟩ := Metric.nhds_basis_closedBall.mem_iff.1 hO
  let f : ContDiffBump (1 : A) := ⟨r / 2, r, half_pos hr, half_lt_self hr⟩
  have : ProperSpace A := FiniteDimensional.proper_real A
  have hK : IsCompact (Metric.closedBall (1 : A) r) := isCompact_closedBall _ _
  have hKu : Metric.closedBall (1 : A) r ⊆ {x | IsUnit x} := fun x hx => by
    obtain ⟨g, -, hg⟩ := hrG hx
    exact ⟨g, hg⟩
  have hfK (x : A) (hx : x ∉ Metric.closedBall (1 : A) r) : f x = 0 :=
    f.zero_of_le_dist (not_le.1 hx).le
  have hfc : Continuous fun g : Aˣ => f (g : A) := f.continuous.comp Units.continuous_val
  have hfs : HasCompactSupport fun g : Aˣ => f (g : A) :=
    HasCompactSupport.intro (hemb.isInducing.isCompact_preimage' hK fun x hx => by
      obtain ⟨g, hg⟩ := hKu hx
      exact ⟨g, hg⟩) fun g hg => hfK g hg
  have hc : 0 < ∫ g : Aˣ, f (g : A) ∂l :=
    hfc.integral_pos_of_hasCompactSupport_nonneg_nonzero hfs (fun g => f.nonneg) (x := 1) (by
      rw [Units.val_one, f.one_of_mem_closedBall (Metric.mem_closedBall_self (half_pos hr).le)]
      exact one_ne_zero)
  have hs : smoothing (rep Aˣ E ν 2) l f F = (∫ g : Aˣ, f (g : A) ∂l) • F := by
    rw [smoothing, ← integral_smul_const]
    refine integral_congr_ae (Filter.Eventually.of_forall fun g => ?_)
    by_cases hg : (g : A) ∈ Metric.closedBall (1 : A) r
    · obtain ⟨g', hg', h⟩ := hrG hg
      rw [← Units.ext h]
      exact congrArg _ (hF g' hg')
    · change f (g : A) • _ = f (g : A) • _
      rw [hfK _ hg, zero_smul, zero_smul]
  obtain ⟨U, hU, -, hU', hU'', -⟩ := exists_smooth_representative (l := l) hν f.contDiff hK hKu hfK
      F
  have h := (IsRep.mk hU hU' hU'').smul (∫ g : Aˣ, f (g : A) ∂l)⁻¹
  rw [hs, inv_smul_smul₀ hc.ne'] at h
  exact ⟨_, h⟩

end MathlibExt.SquareIntegrableForms
