import MathlibExt.DGBimodule.RightContraction
import MathlibExt.DGBimodule.Truncate
import MathlibExt.DGBimodule.TorsionHom
import MathlibExt.DGBimodule.TorsionInjective
import MathlibExt.DGBimodule.HomBal
import MathlibExt.DGBimodule.BiDual
import MathlibExt.DGBimodule.ReesAuslander
import MathlibExt.DGBimodule.DualizingOne

/-!
# A balanced dualizing complex is rigid

`L` is a connected graded algebra over a commutative ring `R`, left noetherian, whose parts are projective `R`-modules. Let `X`
be a balanced dualizing complex over `L` that is isomorphic, in the derived category of graded bimodules, to a complex `F` that
is perfect over `R` in each degree (`IsPerfect`). Then `X` is rigid (Van den Bergh, Proposition 8.2 (2), over a field). If `R`
is semisimple, for example a field, and the parts of `L` are finitely generated, then `F` exists for every balanced dualizing
complex.

Let `I` be the injective resolution of `X`, `N = F^*` the graded dual, `P → L` a free resolution of the bimodule `L`,
`Q = P ⊗_L N`, `Γ` the torsion part and `L^*` the graded dual of `L`. Then
`Hom (P, F ⊗ F) ≃ Hom_L (Q, F) ≃ Hom_L (Q, I) ≃ Hom_L (N, I) = Hom_L (N, Γ I) ≃ Hom_L (Q, Γ I) ≃ Hom_L (Q, L^*) ≃
Hom_L (N, L^*) ≃ F`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

/-- The chain of quasi-isomorphisms, from its ingredients. -/
theorem homOuter_qiso_of [IsNoetherianRing L] (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) {I F P : Bi 𝓛} (hIb : I.Bounded)
    (hIl : I.InjectiveLeft) (hI : BiCpx.QIso (gammaLeft h I) (gradedDual h)) (hFI : BiCpx.QIso F I)
    (hF : IsPerfect F) (hP : Projective P) (hPb : P.BoundedAbove)
    {α : BiCpx.Hom (balTen P (dualCpx F h.internal) h.internal) (dualCpx F h.internal)} (hα : α.IsQuasiIso)
    (hα' : (homLeftPre h.internal (gradedDual h) α).IsQuasiIso) : BiCpx.QIso F (homOuter P F h.internal) := by
  obtain ⟨e, he⟩ := hF.low
  have post : ∀ {Y Y' : Bi 𝓛}, BiCpx.QIso Y Y' → BiCpx.QIso
      (homLeft (balTen P (dualCpx F h.internal) h.internal) Y h.internal)
      (homLeft (balTen P (dualCpx F h.internal) h.internal) Y' h.internal) := fun hY =>
    hY.map (fun Y => homLeft (balTen P (dualCpx F h.internal) h.internal) Y h.internal)
      fun _ _ _ hf => ⟨_, homLeftBal_isQuasiIso h.internal (N := dualCpx F h.internal) hP hPb (hF.homAllPost hf)⟩
  have s1 := BiCpx.QIso.of_quasiIso _ (outerBal_isQuasiIso (hL := h.internal) hP hPb (evTen_isQuasiIso hF))
  have s3 := BiCpx.QIso.of_quasiIso _ (homLeftPre_isQuasiIso h.internal hIl hIb hα)
  have s4 := BiCpx.QIso.of_quasiIso _ (homLeftPost_gammaHom_isQuasiIso h I (dual_torsion (hL := h.internal) he))
  have s5 := BiCpx.QIso.of_quasiIso _ (homLeftPre_isQuasiIso h.internal (gammaLeft_injectiveLeft h hn hIl) (gammaLeft_bounded hIb) hα)
  have s7 := BiCpx.QIso.of_quasiIso _ hα'
  obtain ⟨κ, hκ⟩ := exists_bidual_hom (F := F) (h := h)
  have s8 := BiCpx.QIso.of_quasiIso _ (bidual_isQuasiIso hF hκ)
  exact s8.trans (s7.trans ((post hI).symm.trans (s5.symm.trans (s4.trans (s3.trans ((post hFI).symm.trans s1.symm))))))

/-- A complex with projective parts is flat. -/
theorem flat_of_projective {F : Bi 𝓛} (hF : ∀ i, Module.Projective R (F.gr i)) : Module.Flat R F.X := by
  obtain ⟨E, r, h1, -⟩ := exists_coordinates hF
  haveI : Module.Projective R F.X := Module.Projective.of_split E r (LinearMap.ext h1)
  infer_instance

/-- Connectedness for the opposite algebra. -/
theorem IsConn.op (h : IsConn 𝓛) : IsConn (opGr 𝓛) := by
  refine ⟨h.graded.op, fun n hlt => ?_, fun b hb => ?_, fun r r' e => h.injective (op_injective e)⟩
  · rw [eq_bot_iff]
    intro x hx
    rw [mem_opGr, h.nonneg n hlt, Submodule.mem_bot] at hx
    exact (Submodule.mem_bot R).2 (unop_injective hx)
  · obtain ⟨r, hr⟩ := h.zero _ hb
    exact ⟨r, unop_injective hr⟩

/-- **A balanced dualizing complex is rigid**, if it is isomorphic to a complex that is perfect over the base ring in each
degree. -/
theorem IsBalancedDualizing.isRigid [IsNoetherianRing L] (h : IsConn 𝓛) (hp : ∀ n, Module.Projective R (𝓛 n)) {X F : Bi 𝓛}
    (hX : IsBalancedDualizing h.graded X) (hF : IsPerfect F) (hFX : BiCpx.QIso F X) : IsRigid h.graded X := by
  obtain ⟨-, I, hI, hΓ, -⟩ := hX
  have c2 := h.op
  obtain ⟨J, c, γ, w, hw, hww, -, hP⟩ := exists_freeResolution h c2 hp
  have hP1 := hP.projective.projective
  obtain ⟨ε, hε⟩ := hP.exists_hom
  have hPb : BiCpx.BoundedAbove _ := ⟨0, hP.nonpos⟩
  obtain ⟨e₀, d1, d2, d3, η, d4, d5, d6⟩ := exists_right_contraction h.graded
    (rightOnly_projective c γ h.graded.internal c2.graded.internal hp h.graded.mul_mem c2.graded.mul_mem w hw hww
      h.graded.one_mem c2.graded.one_mem) hPb hε
  obtain ⟨σ, H, s1, s2, s3, s4, s5⟩ := balAug_homotopy (N := dualCpx F h.graded.internal) h.graded ε d1 d2 d3 d4 d5 d6
  exact ⟨F, hF.bounded, flat_of_projective hF.projective, hFX, _, hP, hFX.symm.trans
    (homOuter_qiso_of h.graded h.nonneg hI.bounded hI.left hΓ (hFX.trans hI.qiso) hF hP1 hPb
      (balAug_isQuasiIso h.graded ε d1 d2 d3 d4 d5 d6) (homLeftPre_gradedDual_isQuasiIso s1 s2 s3 s4 s5))⟩

/-- **Over a semisimple base ring**, for example a field, a balanced dualizing complex is isomorphic to a complex that is perfect
in each degree. -/
theorem IsBalancedDualizing.exists_perfect [IsSemisimpleRing R] (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥)
    (hf : ∀ n, Module.Finite R (𝓛 n)) {X : Bi 𝓛} (hX : IsBalancedDualizing h X) : ∃ F, IsPerfect F ∧ BiCpx.QIso F X := by
  obtain ⟨⟨hfg, -, -⟩, I, hI, -, -⟩ := hX
  obtain ⟨e, he⟩ := (IsFinCoh.of_fgLeft h hn hf hI.bounded (FGLeft.of_qiso hI.qiso hfg)).low
  have hFX : BiCpx.QIso (trunc h.internal hn I e) X :=
    (BiCpx.QIso.of_quasiIso _ (truncHom_isQuasiIso (hL := h.internal) (hn := hn) he)).trans hI.qiso.symm
  refine ⟨_, IsFinCoh.isPerfect (IsFinCoh.of_fgLeft h hn hf (trunc_bounded hI.bounded) (FGLeft.of_qiso hFX.symm hfg))
    ⟨e, fun p g hg => ?_⟩, hFX⟩
  rw [eq_bot_iff]
  exact fun x hx => (Submodule.mem_bot R).2 (trunc_low hg hx)

end MathlibExt.DGBimodule
