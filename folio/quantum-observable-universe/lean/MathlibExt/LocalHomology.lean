import MathlibExt.SingularSphere

/-!
# Local homology of a Euclidean space

For a real inner product space `E` of dimension `n + 1`, any `x ∈ E` and any commutative ring `k`:
`H_{n+1}(E, E ∖ x; k) ≅ k` (`local_top`) and `H_i(E, E ∖ x; k) = 0` for `i ≠ n + 1` (`local_ne`).

**Why.** `E` is contractible, so for a point `x₀ ≠ x` the triple `x₀ ∈ E ∖ x ⊆ E` gives
`H_{i+1}(E, E ∖ x) ≅ H_i(E ∖ x, x₀)` (`MathlibExt.TripleChains.deltaIso`), and `E ∖ x` is homotopy
equivalent to the unit sphere (`punctureEquiv`), whose homology is `MathlibExt.SingularSphere`.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.LocalHomology

open Set Metric CategoryTheory CategoryTheory.Limits Module MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.SingularPairs MathlibExt.SingularSphere

variable (k : Type) [CommRing k]

/-- Homology of `X` relative to a subset `A`. -/
abbrev relHS (X : Type) [TopologicalSpace X] (A : Set X) (i : ℕ) : ModuleCat.{0} k :=
  (relCpx (onSetCpx k (inS A)) (topCpx k (singular X))).homology i

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]

/-- `E` minus a point, translated to the punctured space. -/
def puncture (x : E) : ({x}ᶜ : Set E) ≃ₜ ({0}ᶜ : Set E) where
  toFun y := ⟨(y : E) - x, sub_ne_zero.2 y.2⟩
  invFun y := ⟨(y : E) + x, fun h => y.2 (by simpa using congrArg (· - x) h)⟩
  left_inv y := Subtype.ext (sub_add_cancel _ _)
  right_inv y := Subtype.ext (add_sub_cancel_right _ _)
  continuous_toFun := (continuous_subtype_val.sub continuous_const).subtype_mk _
  continuous_invFun := (continuous_subtype_val.add continuous_const).subtype_mk _

/-- `E ∖ {x}` is homotopy equivalent to the unit sphere. -/
def punctureEquiv (x : E) : ContinuousMap.HomotopyEquiv ({x}ᶜ : Set E) (sphere (0 : E) 1) :=
  (puncture x).toHomotopyEquiv.trans PuncturedSphere.homotopyEquiv

omit [InnerProductSpace ℝ E] in
theorem top_eq (n : ℕ) : (onSetCpx k (inS (univ : Set E))).N n = (topCpx k (singular E)).N n := by
  refine eq_top_iff.2 fun y _ => (Finsupp.mem_supported k y).2 fun σ _ => ⟨(), subset_univ _⟩

theorem acyclic_point (x₀ : E) (i : ℕ) :
    IsZero ((relCpx (onSetCpx k (inS {x₀})) (topCpx k (singular E))).homology i) := by
  haveI := relMap_quasiIso_of_eq (P := onSetCpx k (inS {x₀})) (top_eq k (E := E))
  haveI : ContractibleSpace (univ : Set E) := (Homeomorph.Set.univ E).contractibleSpace
  exact IsZero.of_iso (isZero_rel_contractible k (U := univ) (x₀ := x₀) (mem_univ _) i)
    (isoOfQuasiIsoAt (relMap (le_refl' _) (fun n => (top_eq k (E := E) n).le :
      Le (onSetCpx k (inS (univ : Set E))) (topCpx k (singular E)))) i).symm

section step

variable (x x₀ : E) (hx : x₀ ≠ x)

/-- The base point on the sphere. -/
def b₀ : sphere (0 : E) 1 := (punctureEquiv x).toFun ⟨x₀, hx⟩

omit [InnerProductSpace ℝ E] in
include hx in
theorem le_pt : Le (onSetCpx k (inS {x₀})) (onSetCpx k (inS ({x}ᶜ : Set E))) :=
  onSet_mono fun _ ⟨_, h⟩ => ⟨(), h.trans (singleton_subset_iff.2 hx)⟩

/-- `H_{i+1}(E, E ∖ x) ≅ H_i(S, b₀)`. -/
def localStep (i : ℕ) :
    relHS k E {x}ᶜ (i + 1) ≅ relH k (sphere (0 : E) 1) (b₀ x x₀ hx) i := by
  haveI := quasiIso_sub_pair k (P := {x₀}) (W := ({x}ᶜ : Set E)) (singleton_subset_iff.2 hx)
  let P' : Set ↥({x}ᶜ : Set E) := {w | (w : E) ∈ ({x₀} : Set E)}
  let g : C(P', ({b₀ x x₀ hx} : Set (sphere (0 : E) 1))) := ⟨fun _ => ⟨b₀ x x₀ hx, rfl⟩, by fun_prop⟩
  let gi : C(({b₀ x x₀ hx} : Set (sphere (0 : E) 1)), P') := ⟨fun _ => ⟨⟨x₀, hx⟩, rfl⟩, by fun_prop⟩
  let eA : ContinuousMap.HomotopyEquiv P' ({b₀ x x₀ hx} : Set (sphere (0 : E) 1)) :=
    (Homeomorph.mk ⟨g, gi, fun y => Subtype.ext (Subtype.ext y.2.symm),
      fun y => Subtype.ext y.2.symm⟩ g.continuous gi.continuous).toHomotopyEquiv
  have hAB : MapsTo (punctureEquiv x).toFun P' {b₀ x x₀ hx} := fun w hw => by
    have : w = ⟨x₀, hx⟩ := Subtype.ext hw
    rw [this]; rfl
  haveI := quasiIso_relHom k (punctureEquiv x) eA hAB fun y => (hAB y.2).symm
  exact deltaIso (le_pt k x x₀ hx) (onSet_le_top _) (acyclic_point k x₀) i ≪≫
    (isoOfQuasiIsoAt (relHom (sing k (val ({x}ᶜ : Set E)))
      (carries_inS k (val ({x}ᶜ : Set E)) (A := P') (B := {x₀}) fun _ h => h)
      (carries_val_top k ({x}ᶜ : Set E))) i).symm ≪≫
    isoOfQuasiIsoAt (relHom (sing k (punctureEquiv x).toFun)
      (carries_inS k (punctureEquiv x).toFun hAB) (carries_top k (punctureEquiv x).toFun)) i

include hx in
theorem local_zero : IsZero (relHS k E {x}ᶜ 0) := by
  have hS := tripleSC_shortExact (le_pt k x x₀ hx) (onSet_le_top (inS ({x}ᶜ : Set E)))
  have : Epi (tripleSC (le_pt k x x₀ hx) (onSet_le_top (inS ({x}ᶜ : Set E)))).g := hS.epi_g
  have : Epi ((tripleSC (le_pt k x x₀ hx) (onSet_le_top (inS ({x}ᶜ : Set E)))).g.f 0) :=
    inferInstance
  have := HomologicalComplex.epi_homologyMap_of_epi_of_not_rel
    (tripleSC (le_pt k x x₀ hx) (onSet_le_top (inS ({x}ᶜ : Set E)))).g 0 (by simp)
  exact @IsZero.of_epi _ _ _ _ _ (HomologicalComplex.homologyMap
    (tripleSC (le_pt k x x₀ hx) (onSet_le_top (inS ({x}ᶜ : Set E)))).g 0) this
    (acyclic_point k x₀ 0)

end step

/-- There is a point other than `x`. -/
theorem exists_ne_point [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 1) (x : E) :
    ∃ x₀ : E, x₀ ≠ x := by
  obtain ⟨w, hw⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := ℝ) (M := E)).1 (by omega)
  exact ⟨x + w, fun h => hw (by simpa using h)⟩

/-- **Local homology of a Euclidean space.** For a real inner product space `E` of dimension
`n + 1` and any `x ∈ E`, `H_{n+1}(E, E ∖ x; k) ≅ k`. -/
theorem local_top [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 1) (x : E) :
    Nonempty (relHS k E {x}ᶜ (n + 1) ≅ ModuleCat.of k k) := by
  obtain ⟨x₀, hx⟩ := exists_ne_point hE x
  obtain ⟨e⟩ := sphere_top k hE (b₀ x x₀ hx)
  exact ⟨localStep k x x₀ hx n ≪≫ e⟩

/-- `H_i(E, E ∖ x; k) = 0` for `i ≠ dim E`. -/
theorem local_ne [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 1) (x : E) {i : ℕ}
    (hi : i ≠ n + 1) : IsZero (relHS k E {x}ᶜ i) := by
  obtain ⟨x₀, hx⟩ := exists_ne_point hE x
  rcases i with _ | i
  · exact local_zero k x x₀ hx
  · exact IsZero.of_iso (sphere_ne k hE (b₀ x x₀ hx) (by omega)) (localStep k x x₀ hx i)

end MathlibExt.LocalHomology
