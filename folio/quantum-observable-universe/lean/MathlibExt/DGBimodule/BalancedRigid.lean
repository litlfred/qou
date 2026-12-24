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

`L` is a graded algebra over a field `k`, zero in negative degrees, with `L_0 = k` and finite-dimensional parts, noetherian
on both sides. A balanced dualizing complex `X` over `L` is rigid (Van den Bergh, Proposition 8.2 (2)).

Let `I` be the injective resolution of `X`, `F ⊆ I` the part of internal degrees at least `e` for a small `e`, so that
`F → I` is a quasi-isomorphism, `N = F^*` the graded dual, `P → L` a free resolution of the bimodule `L`, `Q = P ⊗_L N`, `Γ`
the torsion part and `L^*` the graded dual of `L`. Then
`Hom (P, F ⊗ F) ≃ Hom_L (Q, F) ≃ Hom_L (Q, I) ≃ Hom_L (N, I) = Hom_L (N, Γ I) ≃ Hom_L (Q, Γ I) ≃ Hom_L (Q, L^*) ≃
Hom_L (N, L^*) ≃ F`.
-/

set_option autoImplicit false

open DirectSum MulOpposite

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {k L : Type u} [Field k] [Ring L] [Algebra k L] {𝓛 : ℤ → Submodule k L}

/-- The chain of quasi-isomorphisms, from its ingredients. -/
theorem homOuter_qiso_of [IsNoetherianRing L] (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) {I F P : Bi 𝓛} (hIb : I.Bounded)
    (hIl : I.InjectiveLeft) (hI : BiCpx.QIso (gammaLeft h I) (gradedDual h)) {j : BiCpx.Hom F I} (hj : j.IsQuasiIso)
    (hF : IsFinCoh F) (hN : ∀ n : (dualCpx F h.internal).X, n ∈ torsion 𝓛 (dualCpx F h.internal).X) (hP : Projective P)
    (hPb : P.BoundedAbove) {α : BiCpx.Hom (balTen P (dualCpx F h.internal) h.internal) (dualCpx F h.internal)}
    (hα : α.IsQuasiIso) : BiCpx.QIso F (homOuter P F h.internal) := by
  have s1 := BiCpx.QIso.of_quasiIso _ (outerBal_isQuasiIso (hL := h.internal) hP hPb (evTen_isQuasiIso hF))
  have s2 := BiCpx.QIso.of_quasiIso _ (homLeftBal_isQuasiIso h.internal (N := dualCpx F h.internal) hP hPb hj)
  have s3 := BiCpx.QIso.of_quasiIso _ (homLeftPre_isQuasiIso h.internal hIl hIb hα)
  have s4 := BiCpx.QIso.of_quasiIso _ (homLeftPost_gammaHom_isQuasiIso h I hN)
  have s5 := BiCpx.QIso.of_quasiIso _ (homLeftPre_isQuasiIso h.internal (gammaLeft_injectiveLeft h hn hIl) (gammaLeft_bounded hIb) hα)
  have s6 : BiCpx.QIso (homLeft (balTen P (dualCpx F h.internal) h.internal) (gammaLeft h I) h.internal)
      (homLeft (balTen P (dualCpx F h.internal) h.internal) (gradedDual h) h.internal) :=
    hI.map (fun Y => homLeft (balTen P (dualCpx F h.internal) h.internal) Y h.internal)
      fun _ _ _ hf => ⟨_, homLeftBal_isQuasiIso h.internal (N := dualCpx F h.internal) hP hPb hf⟩
  have s7 := BiCpx.QIso.of_quasiIso _ (homLeftPre_isQuasiIso h.internal (gradedDual_injectiveLeft (h := h)) gradedDual_bounded hα)
  obtain ⟨κ, hκ⟩ := exists_bidual_hom (F := F) (h := h)
  have s8 := BiCpx.QIso.of_quasiIso _ (bidual_isQuasiIso hF hκ)
  exact s8.trans (s7.trans (s6.symm.trans (s5.symm.trans (s4.trans (s3.trans (s2.symm.trans s1.symm))))))

/-- The two connectedness conditions. -/
theorem isConn_of (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥) (h0 : 𝓛 0 = 1) [Nontrivial L] : IsConn 𝓛 ∧ IsConn (opGr 𝓛) := by
  have h1 : ∀ b ∈ 𝓛 0, ∃ r, b = algebraMap k L r := fun b hb => by
    rw [h0, Submodule.mem_one] at hb
    obtain ⟨r, hr⟩ := hb; exact ⟨r, hr.symm⟩
  refine ⟨⟨h, hn, h1, (algebraMap k L).injective⟩, ⟨h.op, fun n hlt => ?_, fun b hb => ?_, (algebraMap k Lᵐᵒᵖ).injective⟩⟩
  · rw [eq_bot_iff]
    intro x hx
    rw [mem_opGr, hn n hlt, Submodule.mem_bot] at hx
    exact (Submodule.mem_bot k).2 (unop_injective hx)
  · obtain ⟨r, hr⟩ := h1 _ hb
    exact ⟨r, unop_injective hr⟩

/-- Over the zero ring every complex is rigid. -/
theorem isRigid_of_subsingleton [Subsingleton L] (h : IsGradedAlg 𝓛) (X : Bi 𝓛) : IsRigid h X := by
  have h1 : ∀ Y : Bi 𝓛, ∀ y : Y.X, y = 0 := fun Y y => by
    rw [← one_smul L y, Subsingleton.elim (1 : L) 0, zero_smul]
  have h2 : ∀ (Y : Bi 𝓛) i, Y.gr i = ⊥ := fun Y i => by
    rw [eq_bot_iff]; intro y _; exact (Submodule.mem_bot k).2 (h1 Y y)
  have h3 : ∀ Y Z : Bi 𝓛, ∃ φ : BiCpx.Hom Y Z, φ.IsQuasiIso := fun Y Z =>
    ⟨⟨0, fun _ _ => (smul_zero _).symm, fun _ _ => (smul_zero _).symm, fun _ => zero_mem _, fun _ => (map_zero _).symm⟩,
      ⟨fun z _ => ⟨0, map_zero _, 0, by rw [h1 Z z, map_zero, map_zero, add_zero]⟩, fun y _ _ => ⟨0, by rw [h1 Y y, map_zero]⟩⟩⟩
  refine ⟨X, ⟨0, fun p g _ => h2 X _⟩, Module.Flat.of_free, BiCpx.QIso.refl X, reg h, ⟨h3 _ _, fun p g _ => h2 _ _, ?_⟩,
    BiCpx.QIso.of_quasiIso _ (h3 _ _).choose_spec⟩
  intro M N π _ _ _ _ φ _ _ _
  exact ⟨0, fun _ _ => (smul_zero _).symm, fun _ _ => (smul_zero _).symm, fun _ _ _ => zero_mem _,
    fun x => (h1 N _).trans (h1 N _).symm⟩

/-- **A balanced dualizing complex is rigid.** -/
theorem IsBalancedDualizing.isRigid [IsNoetherianRing L] (h : IsGradedAlg 𝓛) (hn : ∀ n < 0, 𝓛 n = ⊥)
    (h0 : 𝓛 0 = 1) (hf : ∀ n, Module.Finite k (𝓛 n)) {X : Bi 𝓛} (hX : IsBalancedDualizing h X) : IsRigid h X := by
  obtain ⟨⟨hfg, -, -⟩, I, hI, hΓ, -⟩ := hX
  obtain hL | hL := subsingleton_or_nontrivial L
  · exact isRigid_of_subsingleton h X
  have hIF := IsFinCoh.of_fgLeft h hn hf hI.bounded (FGLeft.of_qiso hI.qiso hfg)
  obtain ⟨e, he⟩ := hIF.low
  have hj := truncHom_isQuasiIso (hL := h.internal) (hn := hn) he
  have hFX : BiCpx.QIso (trunc h.internal hn I e) X := (BiCpx.QIso.of_quasiIso _ hj).trans hI.qiso.symm
  have hF : IsFinCoh (trunc h.internal hn I e) :=
    IsFinCoh.of_fgLeft h hn hf (trunc_bounded hI.bounded) (FGLeft.of_qiso hFX.symm hfg)
  obtain ⟨c1, c2⟩ := isConn_of h hn h0
  obtain ⟨J, c, γ, w, hw, hww, -, hP⟩ := exists_freeResolution c1 c2 fun n => Module.Projective.of_free
  have hP1 := hP.projective.projective
  obtain ⟨ε, hε⟩ := hP.exists_hom
  have hPb : BiCpx.BoundedAbove _ := ⟨0, hP.nonpos⟩
  obtain ⟨e₀, d1, d2, d3, η, d4, d5, d6⟩ := exists_right_contraction h
    (rightOnly_projective c γ h.internal c2.graded.internal h.mul_mem c2.graded.mul_mem w hw hww h.one_mem c2.graded.one_mem) hPb hε
  refine ⟨_, trunc_bounded hI.bounded, Module.Flat.of_free, hFX, _, hP, hFX.symm.trans ?_⟩
  exact homOuter_qiso_of h hn hI.bounded hI.left hΓ hj hF (dual_torsion (hL := h.internal)) hP1 hPb
    (balAug_isQuasiIso h ε d1 d2 d3 d4 d5 d6)

end MathlibExt.DGBimodule
