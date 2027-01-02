import MathlibExt.LocalHomology
import QOU.Transcendental.MathlibExt.SingularExcision

set_option autoImplicit false

noncomputable section

namespace MathlibExt.ManifoldLocalHomology

open Set CategoryTheory CategoryTheory.Limits Module MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.SingularPairs MathlibExt.LocalHomology

variable (k : Type) [CommRing k] {X : Type} [TopologicalSpace X]

theorem le_compl {A B : Set X} (hAB : A ⊆ B) :
    Le (onSetCpx k (inS Bᶜ)) (onSetCpx k (inS Aᶜ)) :=
  onSet_mono fun _ ⟨_, h⟩ => ⟨(), h.trans (compl_subset_compl.2 hAB)⟩

/-- Restriction `H_i(X, X ∖ B) → H_i(X, X ∖ A)` for `A ⊆ B`. -/
def restrictHS {A B : Set X} (hAB : A ⊆ B) (i : ℕ) : relHS k X Bᶜ i ⟶ relHS k X Aᶜ i :=
  HomologicalComplex.homologyMap (relMap (le_compl k hAB) (le_refl' (topCpx k (singular X)))) i

/-- `H_i(X) → H_i(X, X ∖ A)`. -/
def toRelHS (A : Set X) (i : ℕ) : (fullCpx k (singular X)).homology i ⟶ relHS k X Aᶜ i :=
  HomologicalComplex.homologyMap ((topIso k (singular X)).inv ≫ proj _ _) i

theorem proj_relMap {P P' Q : SubCpx k (singular X)} (hP : Le P P') :
    proj P Q ≫ relMap hP (le_refl' Q) = proj P' Q := by
  ext n : 1
  exact ModuleCat.hom_ext (LinearMap.ext fun _ => rfl)

/-- `H_i(X) → H_i(X, X ∖ B) → H_i(X, X ∖ A)` is `H_i(X) → H_i(X, X ∖ A)`. -/
theorem toRelHS_restrictHS {A B : Set X} (hAB : A ⊆ B) (i : ℕ) :
    toRelHS k B i ≫ restrictHS k hAB i = toRelHS k A i := by
  rw [toRelHS, restrictHS, ← HomologicalComplex.homologyMap_comp, Category.assoc, proj_relMap,
    toRelHS]

theorem restrictHS_restrictHS {A B C : Set X} (hAB : A ⊆ B) (hBC : B ⊆ C) (i : ℕ) :
    restrictHS k hBC i ≫ restrictHS k hAB i = restrictHS k (hAB.trans hBC) i := by
  rw [restrictHS, restrictHS, ← HomologicalComplex.homologyMap_comp, relMap_comp, restrictHS]

theorem restrictHS_refl (A : Set X) (i : ℕ) : restrictHS k (subset_refl A) i = 𝟙 _ := by
  rw [restrictHS]
  have : relMap (le_compl k (subset_refl A)) (le_refl' (topCpx k (singular X))) = 𝟙 _ := by
    ext n : 1
    refine ModuleCat.hom_ext (LinearMap.ext fun y => ?_)
    induction y using Submodule.Quotient.induction_on with
    | H x => rfl
  rw [this, HomologicalComplex.homologyMap_id]

theorem two_sets_eq {A B C : Set X} (h : ∀ σ : Set X, (σ ⊆ A ∧ σ ⊆ B) ↔ σ ⊆ C) (n : ℕ) :
    (onSetCpx k ((inS A).inf (inS B))).N n = (onSetCpx k (inS C)).N n := by
  show Finsupp.supported k k _ = Finsupp.supported k k _
  congr 1
  ext σ
  exact ⟨fun ⟨⟨_, hA⟩, ⟨_, hB⟩⟩ => ⟨(), (h _).1 ⟨hA, hB⟩⟩,
    fun ⟨_, hC⟩ => ⟨⟨(), ((h _).2 hC).1⟩, ⟨(), ((h _).2 hC).2⟩⟩⟩

theorem one_set_eq {A C : Set X} (h : A = C) (n : ℕ) :
    (onSetCpx k (inS A)).N n = (onSetCpx k (inS C)).N n := by rw [h]

/-- Relative complexes of equal pairs of subcomplexes are quasi-isomorphic. -/
theorem relMap_quasiIso_of_eq₂ {Y : AffineSimplicial} {P P' Q Q' : SubCpx k Y}
    (hP : ∀ n, P.N n = P'.N n) (hQ : ∀ n, Q.N n = Q'.N n) :
    QuasiIso (relMap (fun n => (hP n).le : Le P P') (fun n => (hQ n).le : Le Q Q')) := by
  refine relMap_quasiIso_of_bijective _ _ fun n => ⟨?_, ?_⟩
  · rw [injective_iff_map_eq_zero]
    intro x hx
    induction x using Submodule.Quotient.induction_on with
    | H y =>
      rw [Submodule.mapQ_apply, Submodule.Quotient.mk_eq_zero] at hx
      refine (Submodule.Quotient.mk_eq_zero _).2 ?_
      show (y : SC Y k n) ∈ P.N n
      rw [hP n]; exact hx
  · intro z
    induction z using Submodule.Quotient.induction_on with
    | H y => exact ⟨Submodule.Quotient.mk ⟨y, (hQ n).symm ▸ y.2⟩, rfl⟩

section chart

variable [T1Space X] {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U)
  {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (h : U ≃ₜ E)

include hU hx in
theorem closure_sub : closure Uᶜ ⊆ interior ({x}ᶜ : Set X) := by
  rw [hU.isClosed_compl.closure_eq, isOpen_compl_singleton.interior_eq]
  exact compl_subset_compl.2 (singleton_subset_iff.2 hx)

/-- **Local homology is local.** A chart `h : U ≃ₜ E` around `x` gives
`H_i(X, X ∖ x) ≅ H_i(E, E ∖ h x)`. -/
def localIso (hU : IsOpen U) (hx : x ∈ U) (h : U ≃ₜ E) (i : ℕ) : relHS k X {x}ᶜ i ≅ relHS k E {h ⟨x, hx⟩}ᶜ i := by
  haveI : QuasiIso (relMap (le_inf_left (k := k) (inS ({x}ᶜ : Set X)) (inS Uᶜᶜ))
      (onSet_le_top (inS Uᶜᶜ))) :=
    MathlibExt.SingularExcision.excision k (closure_sub hU hx)
  have hP : ∀ n, (onSetCpx k ((inS ({x}ᶜ : Set X)).inf (inS Uᶜᶜ))).N n =
      (onSetCpx k (inS (U ∩ {x}ᶜ))).N n :=
    two_sets_eq k fun σ => by rw [compl_compl, subset_inter_iff, and_comm]
  have hQ : ∀ n, (onSetCpx k (inS Uᶜᶜ)).N n = (onSetCpx k (inS U)).N n :=
    one_set_eq k (compl_compl U)
  haveI := relMap_quasiIso_of_eq₂ k hP hQ
  haveI := quasiIso_sub_pair k (P := U ∩ {x}ᶜ) (W := U) inter_subset_left
  let P' : Set U := {w | (w : X) ∈ U ∩ {x}ᶜ}
  let x0 : U := ⟨x, hx⟩
  let g : C(P', ({h x0}ᶜ : Set E)) := ⟨fun w => ⟨h w, fun he => w.2.2 (by
    have := h.injective he
    exact congrArg Subtype.val this)⟩, by fun_prop⟩
  let gi : C(({h x0}ᶜ : Set E), P') := ⟨fun y => ⟨h.symm y, (h.symm y).2, fun he => y.2 (by
    have : h.symm y = x0 := Subtype.ext he
    exact ((h.apply_symm_apply _).symm.trans (congrArg h this) : (y : E) = h x0))⟩, by fun_prop⟩
  let eA : ContinuousMap.HomotopyEquiv P' ({h x0}ᶜ : Set E) :=
    (Homeomorph.mk ⟨g, gi, fun w => Subtype.ext (by simp [g, gi]),
      fun y => Subtype.ext (by simp [g, gi])⟩ g.continuous gi.continuous).toHomotopyEquiv
  have hAB : MapsTo h.toHomotopyEquiv.toFun P' {h x0}ᶜ := fun w hw => (g ⟨w, hw⟩).2
  haveI := quasiIso_relHom k h.toHomotopyEquiv eA hAB fun _ => rfl
  exact (isoOfQuasiIsoAt (relMap (le_inf_left (k := k) (inS ({x}ᶜ : Set X)) (inS Uᶜᶜ))
      (onSet_le_top (inS Uᶜᶜ))) i).symm ≪≫
    isoOfQuasiIsoAt (relMap (fun n => (hP n).le) (fun n => (hQ n).le)) i ≪≫
    (isoOfQuasiIsoAt (relHom (sing k (val U))
      (carries_inS k (val U) (A := P') (B := U ∩ {x}ᶜ) fun _ h => h)
      (carries_val_top k U)) i).symm ≪≫
    isoOfQuasiIsoAt (relHom (sing k h.toHomotopyEquiv.toFun)
      (carries_inS k h.toHomotopyEquiv.toFun hAB) (carries_top k h.toHomotopyEquiv.toFun)) i

variable [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 1)

include hU hx h hE in
/-- **Local homology of a manifold.** If `x` has an open neighbourhood homeomorphic to a real
inner product space of dimension `n + 1`, then `H_{n+1}(X, X ∖ x; k) ≅ k`. -/
theorem manifold_local_top : Nonempty (relHS k X {x}ᶜ (n + 1) ≅ ModuleCat.of k k) := by
  obtain ⟨e⟩ := local_top k hE (h ⟨x, hx⟩)
  exact ⟨localIso k hU hx h (n + 1) ≪≫ e⟩

include hU hx h hE in
/-- `H_i(X, X ∖ x; k) = 0` for `i ≠ n + 1`. -/
theorem manifold_local_ne {i : ℕ} (hi : i ≠ n + 1) : IsZero (relHS k X {x}ᶜ i) :=
  IsZero.of_iso (local_ne k hE (h ⟨x, hx⟩) hi) (localIso k hU hx h i)

end chart

end MathlibExt.ManifoldLocalHomology
