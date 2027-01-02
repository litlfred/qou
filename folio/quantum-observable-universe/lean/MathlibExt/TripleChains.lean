import MathlibExt.AffineRelativeChains

/-!
# The sequence of a triple, and suspension

For subcomplexes `P ≤ Q ≤ R` of chains, `0 → Q/P → R/P → R/Q → 0` is short exact
(`tripleSC_shortExact`). If `Q/P` is acyclic, `R/P → R/Q` is a quasi-isomorphism
(`quasiIso_of_acyclic`); if `R/P` is acyclic, the connecting map is an isomorphism
`H_{i+1}(R/Q) ≅ H_i(Q/P)` (`deltaIso`).

**Suspension** (`suspensionIso`). If every simplex is Lebesgue for `U ∪ V`, and `pt ≤ U ∩ V` with
`C^U/C^pt` and `C^V/C^pt` acyclic, then `H_{i+1}(C/C^pt) ≅ H_i(C^{U∩V}/C^pt)`, and
`H_0(C/C^pt) = 0` (`suspension_zero`). The chain is: the triple `pt ≤ U ≤ C`, excision
`C^V/C^{U∩V} → C/C^U`, and the triple `pt ≤ U ∩ V ≤ V`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.TripleChains

open CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.MayerVietorisChains MathlibExt.RelativeChains

universe u v

section general

variable {C : Type u} [Category.{v} C] [Abelian C]
  {S : ShortComplex (ChainComplex C ℕ)} (hS : S.ShortExact)

include hS

/-- If the first term of a short exact sequence of complexes is acyclic, the second map is a
quasi-isomorphism. -/
theorem quasiIso_g_of_acyclic (h : ∀ i, IsZero (S.X₁.homology i)) : QuasiIso S.g := by
  rw [quasiIso_iff]
  intro i
  rw [quasiIsoAt_iff_isIso_homologyMap]
  have hm : Mono (HomologicalComplex.homologyMap S.g i) :=
    (hS.homology_exact₂ i).mono_g ((h i).eq_of_src _ _)
  have he : Epi (HomologicalComplex.homologyMap S.g i) := by
    rcases i with _ | j
    · have : Epi S.g := hS.epi_g
      have : Epi (S.g.f 0) := inferInstance
      exact HomologicalComplex.epi_homologyMap_of_epi_of_not_rel S.g 0 (by simp)
    · exact (hS.homology_exact₃ (j + 1) j rfl).epi_f ((h j).eq_of_tgt _ _)
  exact isIso_of_mono_of_epi _

end general

section triple

variable {k : Type u} [CommRing k] {Y : AffineSimplicial.{u}} {P Q R : SubCpx k Y}

theorem le_refl' (P : SubCpx k Y) : Le P P := fun n => le_refl (P.N n)

theorem Le.trans' (h : Le P Q) (h' : Le Q R) : Le P R := fun n => (h n).trans (h' n)

/-- The sequence of a triple `P ≤ Q ≤ R`: `Q / P → R / P → R / Q`. -/
def tripleSC (hPQ : Le P Q) (hQR : Le Q R) : ShortComplex (ChainComplex (ModuleCat.{u} k) ℕ) :=
  ShortComplex.mk (relMap (le_refl' P) hQR) (relMap hPQ (le_refl' R)) (by
    rw [relMap_comp]
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
    induction y using Submodule.Quotient.induction_on with
    | H x =>
      show Submodule.Quotient.mk _ = 0
      rw [Submodule.Quotient.mk_eq_zero]
      exact x.2)

/-- **The sequence of a triple is short exact.** -/
theorem tripleSC_shortExact (hPQ : Le P Q) (hQR : Le Q R) : (tripleSC hPQ hQR).ShortExact := by
  refine HomologicalComplex.shortExact_of_degreewise_shortExact _ fun n => ?_
  refine ShortComplex.ShortExact.mk' ?_ ?_ ?_
  · rw [ShortComplex.moduleCat_exact_iff]
    intro y hy
    induction y using Submodule.Quotient.induction_on with
    | H r =>
      have hr : (r : SC Y k n) ∈ Q.N n := (Submodule.Quotient.mk_eq_zero (relN Q R n)).1 hy
      exact ⟨Submodule.Quotient.mk ⟨r, hr⟩, rfl⟩
  · refine (ModuleCat.mono_iff_injective _).2 ?_
    rw [← LinearMap.ker_eq_bot (f := ((tripleSC hPQ hQR).map
      (HomologicalComplex.eval _ _ n)).f.hom), eq_bot_iff]
    intro y hy
    induction y using Submodule.Quotient.induction_on with
    | H q =>
      have hq : (q : SC Y k n) ∈ P.N n := (Submodule.Quotient.mk_eq_zero (relN P R n)).1 hy
      exact (Submodule.mem_bot k).2 ((Submodule.Quotient.mk_eq_zero (relN P Q n)).2 hq)
  · refine (ModuleCat.epi_iff_surjective _).2 fun y => ?_
    induction y using Submodule.Quotient.induction_on with
    | H r => exact ⟨Submodule.Quotient.mk r, rfl⟩

/-- If `Q / P` is acyclic, `R / P → R / Q` is a quasi-isomorphism. -/
theorem quasiIso_of_acyclic (hPQ : Le P Q) (hQR : Le Q R)
    (h : ∀ i, IsZero ((relCpx P Q).homology i)) : QuasiIso (relMap hPQ (le_refl' R)) :=
  quasiIso_g_of_acyclic (tripleSC_shortExact hPQ hQR) h

/-- If `R / P` is acyclic, the connecting map is an isomorphism
`H_{i+1}(R / Q) ≅ H_i(Q / P)`. -/
def deltaIso (hPQ : Le P Q) (hQR : Le Q R) (h : ∀ i, IsZero ((relCpx P R).homology i)) (i : ℕ) :
    (relCpx Q R).homology (i + 1) ≅ (relCpx P Q).homology i :=
  (tripleSC_shortExact hPQ hQR).δIso (i + 1) i rfl (h _) (h _)

section suspension

open MathlibExt.SmallSingularChains

variable (pt U V : Sieve Y) (hpt : ∀ {n} (σ : Y.S n), pt.P σ → U.P σ ∧ V.P σ)
  (hL : ∀ {n : ℕ} (σ : Y.S n), ∃ r, Leb (U.sup V) σ r)

include hpt in
theorem le_pt_inf : Le (onSetCpx k pt) (onSetCpx k (U.inf V)) := onSet_mono fun σ h => hpt σ h

include hpt in
theorem le_pt_left : Le (onSetCpx k pt) (onSetCpx k U) := onSet_mono fun σ h => (hpt σ h).1

/-- **Suspension.** Let `U`, `V` be sieves such that every simplex is Lebesgue for `U ∪ V`, and
`pt` a sieve inside `U ∩ V` with `C^U / C^pt` and `C^V / C^pt` acyclic. Then
`H_{i+1}(C / C^pt) ≅ H_i(C^{U ∩ V} / C^pt)`. -/
def suspensionIso (aU : ∀ i, IsZero ((relCpx (onSetCpx k pt) (onSetCpx k U)).homology i))
    (aV : ∀ i, IsZero ((relCpx (onSetCpx k pt) (onSetCpx k V)).homology i)) (i : ℕ) :
    (relCpx (onSetCpx k pt) (topCpx k Y)).homology (i + 1) ≅
      (relCpx (onSetCpx k pt) (onSetCpx k (U.inf V))).homology i :=
  haveI := quasiIso_of_acyclic (le_pt_left (k := k) pt U V hpt) (onSet_le_top U) aU
  haveI := MathlibExt.RelativeChains.excision (k := k) U V hL
  isoOfQuasiIsoAt (relMap (le_pt_left (k := k) pt U V hpt) (le_refl' (topCpx k Y))) (i + 1) ≪≫
    (isoOfQuasiIsoAt (relMap (le_inf_left (k := k) U V) (onSet_le_top V))
      (i + 1)).symm ≪≫
    deltaIso (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V) aV i

include hpt hL in
/-- In degree `0` the relative homology `H_0(C / C^pt)` vanishes under the same hypotheses. -/
theorem suspension_zero (aU : ∀ i, IsZero ((relCpx (onSetCpx k pt) (onSetCpx k U)).homology i))
    (aV : ∀ i, IsZero ((relCpx (onSetCpx k pt) (onSetCpx k V)).homology i)) :
    IsZero ((relCpx (onSetCpx k pt) (topCpx k Y)).homology 0) := by
  haveI := quasiIso_of_acyclic (le_pt_left (k := k) pt U V hpt) (onSet_le_top U) aU
  haveI := MathlibExt.RelativeChains.excision (k := k) U V hL
  have hS := tripleSC_shortExact (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)
  have : Epi (tripleSC (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)).g := hS.epi_g
  have : Epi ((tripleSC (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)).g.f 0) :=
    inferInstance
  have he : Epi (HomologicalComplex.homologyMap
      (tripleSC (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)).g 0) := HomologicalComplex.epi_homologyMap_of_epi_of_not_rel
    (tripleSC (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)).g 0 (by simp)
  have hz : IsZero ((tripleSC (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)).X₃.homology 0) :=
    IsZero.of_epi (HomologicalComplex.homologyMap
      (tripleSC (le_pt_inf (k := k) pt U V hpt) (le_inf_right U V)).g 0) (aV 0)
  exact IsZero.of_iso (IsZero.of_iso hz (isoOfQuasiIsoAt (relMap (le_inf_left (k := k) U V)
      (onSet_le_top V)) 0).symm)
    (isoOfQuasiIsoAt (relMap (le_pt_left (k := k) pt U V hpt) (le_refl' (topCpx k Y))) 0)

end suspension

section eq

/-- Relative complexes of equal subcomplexes are quasi-isomorphic. -/
theorem relMap_quasiIso_of_eq (h : ∀ n, Q.N n = R.N n) :
    QuasiIso (relMap (le_refl' P) (fun n => (h n).le : Le Q R)) := by
  refine relMap_quasiIso_of_bijective _ _ fun n => ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_zero]
    intro x hx
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      rw [Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hx
      exact (Submodule.Quotient.mk_eq_zero _).2 hx
  · intro z
    induction z using Submodule.Quotient.induction_on with
    | H y => exact ⟨Submodule.Quotient.mk ⟨y, (h n).symm ▸ y.2⟩, rfl⟩

end eq

end triple

end MathlibExt.TripleChains
