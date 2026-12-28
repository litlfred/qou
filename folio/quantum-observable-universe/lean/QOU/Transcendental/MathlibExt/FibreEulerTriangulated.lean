import QOU.Transcendental.MathlibExt.FibreEuler
import QOU.Transcendental.MathlibExt.FibreRestrictTrivial
import QOU.Transcendental.MathlibExt.SimplicialPieceContractible
import QOU.Transcendental.BraidKnotOctonion.CechSimplicialComparison
import QOU.Transcendental.BraidKnotOctonion.CechPLComplex.StarsCover

/-!
# The Euler characteristic of a fibre bundle over a triangulated space

Let `Ω ⊆ ℝᵐ` carry a linear triangulation `S₀` (`CentralExtension.Cech.PL.GTri`), and let
`p : E → Ω` be a fibre bundle with fibre `F`: every point has an open neighbourhood `U` with a
homeomorphism `p⁻¹(U) ≅ U × F` over `U`. If `F` has finite singular homology over a commutative
Artinian ring `k` (for instance a field), then so do `E` and `Ω`, and
`ℓ(k) · χ(E) = χ(F) · χ(Ω)` (`euler_mul_gtri`), with `ℓ(k)` the length of `k` (`1` for a field).

**Why.** The space `Ω` has a finite good cover subordinate to the trivialising cover, built from
the triangulation, so no appeal to Riemannian convex balls (Bott–Tu, Thm 5.1) is needed. By the
Lebesgue number lemma the trivialising cover has a Lebesgue number `δ`; repeated edge
subdivision (`CentralExtension.Cech.PL.GTri.exists_fine`) gives a triangulation whose open vertex
stars have diameter `< δ` (`CentralExtension.Cech.PL.GTri.dist_lt_of_mem_fam`), so each star lies
in one trivialising set. The intersections of these stars are the pieces of the subdivided
complex, each contractible or empty
(`MathlibExt.SimplicialPieceContractible.piece_hequiv`), and over each the bundle has the
homotopy type of `F` (`MathlibExt.FibreRestrictTrivial.preimage_hequiv`). The finite good cover
theorem `MathlibExt.FibreEuler.euler_mul` then gives the product formula.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.FibreEulerTriangulated

open Set CentralExtension.Cech CentralExtension.Cech.PL MathlibExt.EulerCharFinite
  MathlibExt.SingularOpenMayerVietoris MathlibExt.MayerVietorisChains MathlibExt.SingularAffine
  MathlibExt.SingularChainsBridge MathlibExt.FibreEuler

variable (k : Type) [CommRing k] {m : ℕ} {Ω : Set (Fin m → ℝ)}
  {E F : Type} [TopologicalSpace E] [TopologicalSpace F]

local notation "χ" => EulerCharExactSequence.eulerChar

/-- **`χ(E) = χ(F) · χ(Ω)` for a fibre bundle over a linearly triangulated `Ω`.** -/
theorem euler_mul_gtri [IsArtinianRing k] (S₀ : PL.GTri Ω) (p : C(E, Ω)) {N : ℕ}
    (fF : FinLen (fullCpx k (singular F))) (bF : Bdd (fullCpx k (singular F)) N)
    (hloc : ∀ x : Ω, ∃ U : Set Ω, IsOpen U ∧ x ∈ U ∧
      ∃ e : p ⁻¹' U ≃ₜ U × F, ∀ z, ((e z).1 : Ω) = p z) :
    FinLen (fullCpx k (singular E)) ∧ FinLen (fullCpx k (singular Ω)) ∧ ∃ M,
      Bdd (fullCpx k (singular E)) M ∧ Bdd (fullCpx k (singular Ω)) M ∧ ∀ M', M ≤ M' →
        EulerCharExactSequence.len (k := k) k * χ (fullCpx k (singular E)) M' =
          χ (fullCpx k (singular F)) N * χ (fullCpx k (singular Ω)) M' := by
  choose U hU hxU e he using hloc
  letI : CompactSpace Ω := S₀.T.H.compactSpace
  obtain ⟨δ, hδ, hleb⟩ := lebesgue_number_lemma_of_metric isCompact_univ hU
    fun x _ => mem_iUnion.2 ⟨x, hxU x⟩
  obtain ⟨S, hB, -⟩ := S₀.exists_fine (G := Unit) (gtriBound S₀) (gtri_bounded S₀)
    (reach_self_gtri S₀ Unit) (show 0 < (δ / 4) ^ 2 by positivity)
  -- each open vertex star of the fine triangulation lies in a trivialising set
  have hstar : ∀ v, (S.T.fam v : Set Ω).Nonempty → ∃ x, (S.T.fam v : Set Ω) ⊆ U x := by
    rintro v ⟨y, hy⟩
    obtain ⟨x, hx⟩ := hleb y (mem_univ y)
    refine ⟨x, fun q hq => hx ?_⟩
    rw [Metric.mem_ball]
    exact S.dist_lt_of_mem_fam (by positivity) hB (by linarith) hq hy
  let H := S.T.H
  let P : Finset S.T.V → Set Ω := fun T => H.symm ⁻¹' piece S.T.F T ∅
  let 𝒢 : Set (Set Ω) := {A | ∃ T : Finset S.T.V, T.Nonempty ∧ A = P T}
  have hopen : ∀ W ∈ 𝒢, IsOpen W := by
    rintro W ⟨T, -, rfl⟩
    have : piece S.T.F T (∅ : Set (S.T.V → ℝ)) = ⋂ v ∈ T, {x : PSpace S.T.F | 0 < x.1 v} := by
      ext x
      simp [piece]
    refine IsOpen.preimage H.symm.continuous ?_
    rw [this]
    exact isOpen_biInter_finset fun v _ =>
      isOpen_lt continuous_const ((continuous_apply v).comp continuous_subtype_val)
  have hinter : ∀ W ∈ 𝒢, ∀ W' ∈ 𝒢, W ∩ W' ∈ 𝒢 := by
    rintro W ⟨T, hT, rfl⟩ W' ⟨T', -, rfl⟩
    refine ⟨T ∪ T', hT.mono Finset.subset_union_left, ?_⟩
    simp only [P]
    rw [← preimage_inter, piece_inter, union_empty]
  have htriv : ∀ W ∈ 𝒢, W = ∅ ∨ (Nonempty (ContinuousMap.HomotopyEquiv W PUnit.{1}) ∧
      Nonempty (ContinuousMap.HomotopyEquiv (p ⁻¹' W) F)) := by
    rintro W ⟨T, hT, rfl⟩
    rcases MathlibExt.SimplicialPieceContractible.piece_hequiv S.T.F hT with ⟨-, ⟨c⟩⟩ | ⟨-, h0⟩
    · have hPT : P T = H '' piece S.T.F T ∅ := (H.image_eq_preimage_symm _).symm
      let cW : ContinuousMap.HomotopyEquiv (P T) PUnit.{1} :=
        ((Homeomorph.setCongr hPT).trans (H.image (piece S.T.F T ∅)).symm).toHomotopyEquiv.trans c
      obtain ⟨v, hv⟩ := hT
      have hsub : P T ⊆ (S.T.fam v : Set Ω) := fun q hq => hq.1 v hv
      have hne : (S.T.fam v : Set Ω).Nonempty := by
        refine ⟨H (c.invFun PUnit.unit : PSpace S.T.F), hsub ?_⟩
        show H.symm (H (c.invFun PUnit.unit : PSpace S.T.F)) ∈ piece S.T.F T ∅
        rw [Homeomorph.symm_apply_apply]
        exact (c.invFun PUnit.unit).2
      obtain ⟨x, hx⟩ := hstar v hne
      exact Or.inr ⟨⟨cW⟩, MathlibExt.FibreRestrictTrivial.preimage_hequiv p (hsub.trans hx) (e x)
        (he x) ⟨cW⟩⟩
    · exact Or.inl (by simp only [P, h0, preimage_empty])
  refine euler_mul k p fF bF 𝒢 hopen hinter htriv Finset.univ (fun v => P {v})
    (fun v _ => ⟨{v}, Finset.singleton_nonempty v, rfl⟩) ?_
  refine eq_univ_of_forall fun q => ?_
  obtain ⟨v, hv⟩ := stars_cover S.T.F (H.symm q)
  exact mem_biUnion (Finset.mem_univ v) (by simpa [P, piece, PL.star] using hv)

end MathlibExt.FibreEulerTriangulated

end
