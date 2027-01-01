import QOU.Transcendental.MathlibExt.StraightBlochWigner.TendstoTerm

/-!
# The straight class on two by two matrices

For a ring `R` with many units and a ring map `σ : R → ℂ`, the class of the volume form on
`H₃(GL₂(R), ℚ)` is a constant multiple of the Bloch–Wigner function of the Bloch class.

Archimedean step: T3 `MathlibExt.GeneralLinear.traceStraight_eq`
-/

set_option autoImplicit false

namespace MathlibExt.GeneralLinear

open HermitianSquares StandardForm SmoothForms IdealSimplex PlaneConfiguration Filter Topology OrderedClique

open QOU.Archimedean MathlibExt.BlochSuslinAndGoncharovB3 TensorProduct PlaneBlochMap Finsupp

variable {R : Type} [CommRing R]

attribute [local instance] PlaneConfiguration.leftMul

/-- **On `GL₂` of a commutative ring with many units, the class of the volume form at a complex place is a multiple of the
Bloch–Wigner function of the Bloch map.** -/
theorem traceStraight_eq [ManyUnits R] (σ : R →+* ℂ) {c : ℝ} (hc : ∀ z : ℂ, z ≠ 0 → z ≠ 1 → crossIntegral z = c * FiveTermProof.blochD z)
    (f : LinearMap.GeneralLinearGroup R (Fin 2 → R) →* Planeˣ) (hf : ∀ γ i, matEntry (f γ : Plane) i 0 = σ ((γ • e₀ R) i))
    (z : groupHomology (Rep.trivial ℚ (LinearMap.GeneralLinearGroup R (Fin 2 → R)) ℚ) 3) :
    traceStraight convex_plane f 3 imTr z = c * dilogRat σ (ratBloch ℚ z) := by
  have h₀ : [] ∈ frames R := ⟨by simp, List.Pairwise.nil⟩
  have h₀' : [] ∈ configurations R := ⟨by simp, List.Pairwise.nil⟩
  obtain ⟨w, hw, hz⟩ := exists_chain (k := ℚ) (T := frames R) frames_sublistClosed frames_smul (n := 3) (fun i _ => acyc_frames ℚ i) h₀ z
  have E : ratBloch ℚ z = value ℚ (fun l => (1 : ℚ) ⊗ₜ[ℤ] crossClass (l.map (· • e₀ R))) w := by
    have e := ratBloch_scalarMap' ℚ ℚ (isCocycle_tmul (R := R) ℚ) (AddMonoidHom.id _) (fun _ _ => rfl) (fun _ => rfl) h₀' z
    rw [scalarMap_self] at e
    have e' := classMap_map (k := ℚ) frames_sublistClosed frames_smul configurations_sublistClosed configurations_smul
      (MonoidHom.id _) (fun γ => γ • e₀ R) (fun g v => mul_smul g v (e₀ R)) (fun l hl => hl)
      (isCocycle_tmul (R := R) ℚ) (fun i _ => acyc_frames ℚ i) (fun i _ => acyc_configurations ℚ i) h₀ h₀' z
    rw [_root_.homologyMap_id] at e'
    exact e.trans (e'.trans (hz _ _ _))
  have E' : c * dilogRat σ (ratBloch ℚ z) = value ℚ (fun l => c * dilogAt σ (crossClass (l.map (· • e₀ R)))) w := by
    rw [E, value, value, Finsupp.linearCombination_apply, Finsupp.linearCombination_apply, Finsupp.sum, Finsupp.sum, map_sum,
      Finset.mul_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [map_smul, dilogRat_tmul, mul_smul_comm]
  have S (n : ℕ) : traceStraight convex_plane f 3 imTr z =
      value ℚ (fun l => listIntegral convex_plane 3 volForm (l.map fun γ => actPt (f γ) (basePt n))) w := by
    have hx (g v : LinearMap.GeneralLinearGroup R (Fin 2 → R)) :
        actPt (f (g • v)) (basePt n) = actPt (f g) (actPt (f v) (basePt n)) := by
      rw [smul_eq_mul, map_mul, actPt_mul]
    refine (classMap_straight convex_plane f (fun γ => actPt (f γ) (basePt n)) hx (traceInvariants 3 imTr) frames_sublistClosed
      frames_smul (fun i _ => acyc_frames ℚ i) h₀ z).symm.trans ?_
    exact hz ℝ _ (isCocycle_straight convex_plane f (fun γ => actPt (f γ) (basePt n)) hx (traceInvariants 3 imTr) (frames R))
  have T : Tendsto (fun n => value ℚ (fun l => listIntegral convex_plane 3 volForm (l.map fun γ => actPt (f γ) (basePt n))) w) atTop
      (𝓝 (value ℚ (fun l => c * dilogAt σ (crossClass (l.map (· • e₀ R)))) w)) := by
    simp only [value, Finsupp.linearCombination_apply, Finsupp.sum]
    refine tendsto_finset_sum _ fun l hl => ?_
    simp only [Rat.smul_def]
    refine Tendsto.const_mul _ ?_
    obtain ⟨⟨-, h⟩, hl⟩ := hw hl
    obtain ⟨a, b, x, y, rfl⟩ := List.length_eq_four.1 hl
    simp only [List.map_cons, List.map_nil, List.pairwise_cons, List.forall_mem_cons] at h
    obtain ⟨⟨hab, hac, had, -⟩, ⟨hbc, hbd, -⟩, ⟨hcd, -⟩, -⟩ := h
    exact tendsto_term σ hc f hf hab hac had hbc hbd hcd
  rw [E']
  exact tendsto_nhds_unique (tendsto_const_nhds.congr S) T

end MathlibExt.GeneralLinear
