import QOU.Transcendental.MathlibExt.SingularTwoPoint
import QOU.Transcendental.MathlibExt.PuncturedSphere
import QOU.Transcendental.MathlibExt.SphereCharts

/-!
# The suspension step for spheres

For poles `±v` other than `x₀`, the caps `S ∖ {v}`, `S ∖ {-v}` are open, contractible and cover
the sphere, and their intersection is homotopy equivalent to the unit sphere of `(ℝ ∙ v)ᗮ`
(`capEquiv`). Suspension gives `H_{i+1}(S, x₀) ≅ H_i(S', y₀)` (`suspStep`), and
`H_0(S, x₀) = 0` (`relH_zero`); the caps are open neighbourhoods, which is the archimedean input.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SingularSphere

open Set Metric CategoryTheory CategoryTheory.Limits MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.MayerVietorisChains MathlibExt.RelativeChains
  MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.SingularNaturality
  MathlibExt.TripleChains MathlibExt.SingularPairs MathlibExt.SingularLebesgue

variable (k : Type) [CommRing k]

section step

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] (v x₀ : sphere (0 : E) 1)

/-- The sphere minus two antipodes is homotopy equivalent to the equator. -/
def capEquiv : ContinuousMap.HomotopyEquiv (({v}ᶜ ∩ {-v}ᶜ : Set (sphere (0 : E) 1)))
    (sphere (0 : (ℝ ∙ (v : E))ᗮ) 1) :=
  (SphereCharts.puncturedHomeo v).toHomotopyEquiv.trans PuncturedSphere.homotopyEquiv

/-- **The two caps are neighbourhoods covering the sphere.** -/
theorem caps_nhds (x : sphere (0 : E) 1) :
    ∃ b : Bool, cond b ({v}ᶜ : Set (sphere (0 : E) 1)) {-v}ᶜ ∈ nhds x := by
  by_cases hx : x = v
  · refine ⟨false, isOpen_compl_singleton.mem_nhds ?_⟩
    rw [hx]; exact SphereCharts.neg_ne v |>.symm
  · exact ⟨true, isOpen_compl_singleton.mem_nhds hx⟩

variable (h1 : x₀ ≠ v) (h2 : x₀ ≠ -v)

/-- The base point on the equator. -/
def y₀ : sphere (0 : (ℝ ∙ (v : E))ᗮ) 1 := (capEquiv v).toFun ⟨x₀, h1, h2⟩

/-- **Suspension for spheres.** `H_{i+1}(S, x₀) ≅ H_i(S', y₀)` for the equator `S'` of the poles
`±v`. -/
def suspStep (i : ℕ) :
    relH k (sphere (0 : E) 1) x₀ (i + 1) ≅ relH k (sphere (0 : (ℝ ∙ (v : E))ᗮ) 1)
      (y₀ v x₀ h1 h2) i := by
  let U : Set (sphere (0 : E) 1) := {v}ᶜ
  let V : Set (sphere (0 : E) 1) := {-v}ᶜ
  have hpt : ∀ {n} (σ : (singular (sphere (0 : E) 1)).S n), (inS {x₀}).P σ →
      (inS U).P σ ∧ (inS V).P σ := fun σ ⟨_, h⟩ =>
    ⟨⟨(), h.trans (singleton_subset_iff.2 h1)⟩, ⟨(), h.trans (singleton_subset_iff.2 h2)⟩⟩
  have hL : ∀ {n : ℕ} (σ : (singular (sphere (0 : E) 1)).S n), ∃ r, Leb ((inS U).sup (inS V)) σ r :=
    fun σ => by
      obtain ⟨r, hr⟩ := exists_leb (caps_nhds v) σ
      refine ⟨r, fun a w hw => ?_⟩
      obtain ⟨b, hb⟩ := hr a w hw
      cases b
      · exact Or.inr ⟨(), hb⟩
      · exact Or.inl ⟨(), hb⟩
  have aU := isZero_rel_contractible k (U := U) (x₀ := x₀) h1
  have aV := isZero_rel_contractible k (U := V) (x₀ := x₀) h2
  haveI := relMap_quasiIso_of_eq (P := onSetCpx k (inS {x₀})) (inf_eq k U V)
  haveI := quasiIso_sub_pair k (P := {x₀}) (W := U ∩ V) (singleton_subset_iff.2 ⟨h1, h2⟩)
  let P' : Set ↥(U ∩ V) := {w | (w : sphere (0 : E) 1) ∈ ({x₀} : Set (sphere (0 : E) 1))}
  let g : C(P', ({y₀ v x₀ h1 h2} : Set (sphere (0 : (ℝ ∙ (v : E))ᗮ) 1))) :=
    ⟨fun _ => ⟨y₀ v x₀ h1 h2, rfl⟩, by fun_prop⟩
  let gi : C(({y₀ v x₀ h1 h2} : Set (sphere (0 : (ℝ ∙ (v : E))ᗮ) 1)), P') :=
    ⟨fun _ => ⟨⟨x₀, h1, h2⟩, rfl⟩, by fun_prop⟩
  let eA : ContinuousMap.HomotopyEquiv P' ({y₀ v x₀ h1 h2} : Set (sphere (0 : (ℝ ∙ (v : E))ᗮ) 1)) :=
    (Homeomorph.mk ⟨g, gi, fun x => Subtype.ext (Subtype.ext x.2.symm),
      fun x => Subtype.ext x.2.symm⟩ g.continuous gi.continuous).toHomotopyEquiv
  have hAB : MapsTo (capEquiv v).toFun P' {y₀ v x₀ h1 h2} := fun w hw => by
    have : w = ⟨x₀, h1, h2⟩ := Subtype.ext hw
    rw [this]; rfl
  have hg : ∀ x : P', ((eA.toFun x : _) : sphere (0 : (ℝ ∙ (v : E))ᗮ) 1) = (capEquiv v).toFun x :=
    fun x => (hAB x.2).symm
  haveI := quasiIso_relHom k (capEquiv v) eA hAB hg
  exact suspensionIso (inS {x₀}) (inS U) (inS V) hpt hL aU aV i ≪≫
    isoOfQuasiIsoAt (relMap (le_refl' _) (fun n => (inf_eq k U V n).le :
      Le (onSetCpx k ((inS U).inf (inS V))) (onSetCpx k (inS (U ∩ V))))) i ≪≫
    (isoOfQuasiIsoAt (relHom (sing k (val (U ∩ V)))
      (carries_inS k (val (U ∩ V)) (A := P') (B := {x₀}) fun _ h => h)
      (carries_val_top k (U ∩ V))) i).symm ≪≫
    isoOfQuasiIsoAt (relHom (sing k (capEquiv v).toFun) (carries_inS k (capEquiv v).toFun hAB)
      (carries_top k (capEquiv v).toFun)) i

end step

end MathlibExt.SingularSphere
