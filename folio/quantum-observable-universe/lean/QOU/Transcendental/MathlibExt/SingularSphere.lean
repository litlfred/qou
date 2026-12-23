import QOU.Transcendental.MathlibExt.SingularSphereBase
import QOU.Transcendental.MathlibExt.PuncturedSphere
import QOU.Transcendental.MathlibExt.SphereCharts

/-!
# Homology of spheres

For a real inner product space `E` of dimension `n + 1`, any point `x₀` of its unit sphere `S`, and
any commutative ring `k`: `H_n(S, x₀; k) ≅ k` (`sphere_top`) and `H_i(S, x₀; k) = 0` for `i ≠ n`
(`sphere_ne`) (Hatcher, *Algebraic Topology*, Cor. 2.14).

**Why.** Choose a pole `v ⊥ x₀`. The caps `S ∖ {v}` and `S ∖ {-v}` are open, contractible and
cover `S`, and their intersection is homotopy equivalent to the unit sphere of `(ℝ ∙ v)ᗮ`, of one
dimension less (`capEquiv`). Suspension (`MathlibExt.TripleChains.suspensionIso`) gives
`H_{i+1}(S, x₀) ≅ H_i(S', y₀)` (`suspStep`) and `H_0(S, x₀) = 0`; induction ends at the
two-point sphere of a line (`relH_twoPoint`).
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

variable (h1 : x₀ ≠ v) (h2 : x₀ ≠ -v)

/-- The base point on the equator. -/
def y₀ : sphere (0 : (ℝ ∙ (v : E))ᗮ) 1 := (capEquiv v).toFun ⟨x₀, h1, h2⟩

omit [InnerProductSpace ℝ E] in
theorem inf_eq (U V : Set (sphere (0 : E) 1)) (n : ℕ) :
    (onSetCpx k ((inS U).inf (inS V))).N n = (onSetCpx k (inS (U ∩ V))).N n := by
  show Finsupp.supported k k _ = Finsupp.supported k k _
  congr 1
  ext σ
  exact ⟨fun ⟨⟨_, hU⟩, ⟨_, hV⟩⟩ => ⟨(), subset_inter hU hV⟩,
    fun ⟨_, h⟩ => ⟨⟨(), h.trans inter_subset_left⟩, ⟨(), h.trans inter_subset_right⟩⟩⟩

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
      have hU : ∀ x, ∃ b : Bool, cond b U V ∈ nhds x := fun x => by
        by_cases hx : x = v
        · refine ⟨false, isOpen_compl_singleton.mem_nhds ?_⟩
          rw [hx]; exact SphereCharts.neg_ne v |>.symm
        · exact ⟨true, isOpen_compl_singleton.mem_nhds hx⟩
      obtain ⟨r, hr⟩ := exists_leb hU σ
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

include h1 h2 in
/-- `H_0(S, x₀) = 0` for a sphere with two poles `±v` other than `x₀`. -/
theorem relH_zero : IsZero (relH k (sphere (0 : E) 1) x₀ 0) := by
  let U : Set (sphere (0 : E) 1) := {v}ᶜ
  let V : Set (sphere (0 : E) 1) := {-v}ᶜ
  refine suspension_zero (inS {x₀}) (inS U) (inS V) (fun σ ⟨_, h⟩ =>
    ⟨⟨(), h.trans (singleton_subset_iff.2 h1)⟩, ⟨(), h.trans (singleton_subset_iff.2 h2)⟩⟩)
    (fun σ => ?_) (isZero_rel_contractible k (U := U) (x₀ := x₀) h1)
    (isZero_rel_contractible k (U := V) (x₀ := x₀) h2)
  have hU : ∀ x, ∃ b : Bool, cond b U V ∈ nhds x := fun x => by
    by_cases hx : x = v
    · refine ⟨false, isOpen_compl_singleton.mem_nhds ?_⟩
      rw [hx]; exact SphereCharts.neg_ne v |>.symm
    · exact ⟨true, isOpen_compl_singleton.mem_nhds hx⟩
  obtain ⟨r, hr⟩ := exists_leb hU σ
  refine ⟨r, fun a w hw => ?_⟩
  obtain ⟨b, hb⟩ := hr a w hw
  cases b
  · exact Or.inr ⟨(), hb⟩
  · exact Or.inl ⟨(), hb⟩

end step

section induction

open Module

/-- A unit vector orthogonal to `x₀` gives poles other than `±x₀`. -/
theorem exists_pole {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E] {n : ℕ} (hE : finrank ℝ E = n + 2) (x₀ : sphere (0 : E) 1) :
    ∃ v : sphere (0 : E) 1, x₀ ≠ v ∧ x₀ ≠ -v := by
  haveI : Fact (finrank ℝ E = (n + 1) + 1) := ⟨hE⟩
  have hx : (x₀ : E) ≠ 0 := ne_zero_of_mem_unit_sphere x₀
  have hr : finrank ℝ (ℝ ∙ (x₀ : E))ᗮ = n + 1 := Submodule.finrank_orthogonal_span_singleton hx
  obtain ⟨w, hw⟩ := (Module.finrank_pos_iff_exists_ne_zero (R := ℝ)).1 (by rw [hr]; omega)
  have hw0 : (w : E) ≠ 0 := fun h => hw (Subtype.ext h)
  have hin : inner ℝ (x₀ : E) (w : E) = 0 :=
    (Submodule.mem_orthogonal_singleton_iff_inner_right).1 w.2
  let v : sphere (0 : E) 1 := ⟨‖(w : E)‖⁻¹ • (w : E), by
    simp [norm_smul, norm_ne_zero_iff.2 hw0]⟩
  have hv : inner ℝ (x₀ : E) (v : E) = 0 := by
    simp [v, inner_smul_right, hin]
  have h11 : inner ℝ (x₀ : E) (x₀ : E) = 1 := by
    rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x₀]; norm_num
  refine ⟨v, fun h => ?_, fun h => ?_⟩
  · rw [← h] at hv; rw [hv] at h11; norm_num at h11
  · have : (v : E) = -(x₀ : E) := by rw [h]; simp
    rw [this, inner_neg_right, h11] at hv; norm_num at hv

theorem two_points {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (hE : finrank ℝ E = 1) (x₀ : sphere (0 : E) 1) (x : sphere (0 : E) 1) : x = x₀ ∨ x = -x₀ := by
  have hx : (x₀ : E) ≠ 0 := ne_zero_of_mem_unit_sphere x₀
  obtain ⟨c, hc⟩ := (finrank_eq_one_iff_of_nonzero' (K := ℝ) (x₀ : E) hx).1 hE x
  have hn : |c| = 1 := by
    have := congrArg norm hc
    rw [norm_smul, norm_eq_of_mem_sphere x₀, norm_eq_of_mem_sphere x, mul_one,
      Real.norm_eq_abs] at this
    exact this
  rcases abs_eq (zero_le_one' ℝ) |>.1 hn with h | h
  · left; refine Subtype.ext ?_; rw [← hc, h, one_smul]
  · right; refine Subtype.ext ?_; rw [← hc, h, neg_one_smul]; rfl

theorem inner_self_one {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    (x₀ : sphere (0 : E) 1) : inner ℝ (x₀ : E) (x₀ : E) = 1 := by
  rw [real_inner_self_eq_norm_sq, norm_eq_of_mem_sphere x₀]; norm_num

/-- **Homology of spheres.** For a real inner product space `E` of dimension `n + 1` and any point
`x₀` of its unit sphere, `H_i(Sⁿ, x₀) = 0` for `i < n` and `H_{j+n}(Sⁿ, x₀) ≅ H_j(pt)`, with
coefficients in any commutative ring. -/
theorem sphere_homology (n : ℕ) : ∀ (E : Type) [NormedAddCommGroup E] [InnerProductSpace ℝ E]
    [FiniteDimensional ℝ E], finrank ℝ E = n + 1 → ∀ x₀ : sphere (0 : E) 1,
    (∀ i < n, IsZero (relH k (sphere (0 : E) 1) x₀ i)) ∧
      ∀ j, Nonempty (relH k (sphere (0 : E) 1) x₀ (j + n) ≅
        (fullCpx k (singular PUnit.{1})).homology j) := by
  induction n with
  | zero =>
    intro E _ _ _ hE x₀
    refine ⟨fun i hi => absurd hi (Nat.not_lt_zero i), fun j => ⟨?_⟩⟩
    have h11 := inner_self_one x₀
    have hs : ∀ x : sphere (0 : E) 1, x = x₀ ∨ x = -x₀ := two_points hE x₀
    have hc : Continuous fun x : sphere (0 : E) 1 => inner ℝ (x₀ : E) (x : E) :=
      continuous_const.inner continuous_subtype_val
    have o0 : IsOpen ({x₀} : Set (sphere (0 : E) 1)) := by
      convert isOpen_lt (continuous_const : Continuous fun _ : sphere (0 : E) 1 => (0 : ℝ)) hc using 1
      ext x
      rcases hs x with rfl | rfl
      · simp [h11]
      · simp [inner_neg_right, h11, SphereCharts.neg_ne x₀]
    have o1 : IsOpen ({-x₀} : Set (sphere (0 : E) 1)) := by
      convert isOpen_lt hc (continuous_const : Continuous fun _ : sphere (0 : E) 1 => (0 : ℝ)) using 1
      ext x
      rcases hs x with rfl | rfl
      · simp [h11, (SphereCharts.neg_ne x).symm]
      · simp [inner_neg_right, h11]
    exact relH_twoPoint k (SphereCharts.neg_ne x₀).symm hs o0 o1 j
  | succ n ih =>
    intro E _ _ _ hE x₀
    obtain ⟨v, h1, h2⟩ := exists_pole hE x₀
    haveI : Fact (finrank ℝ E = (n + 1) + 1) := ⟨hE⟩
    have hW : finrank ℝ (ℝ ∙ (v : E))ᗮ = n + 1 :=
      Submodule.finrank_orthogonal_span_singleton (ne_zero_of_mem_unit_sphere v)
    obtain ⟨ihz, ihj⟩ := ih (ℝ ∙ (v : E))ᗮ hW (y₀ v x₀ h1 h2)
    refine ⟨fun i hi => ?_, fun j => ?_⟩
    · rcases i with _ | i
      · exact relH_zero k v x₀ h1 h2
      · exact IsZero.of_iso (ihz i (by omega)) (suspStep k v x₀ h1 h2 i)
    · obtain ⟨e⟩ := ihj j
      exact ⟨suspStep k v x₀ h1 h2 (j + n) ≪≫ e⟩

/-- `H_n(Sⁿ, x₀) ≅ k`. -/
theorem sphere_top {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} (hE : finrank ℝ E = n + 1) (x₀ : sphere (0 : E) 1) :
    Nonempty (relH k (sphere (0 : E) 1) x₀ n ≅ ModuleCat.of k k) := by
  obtain ⟨e⟩ := (sphere_homology k n E hE x₀).2 0
  obtain ⟨e'⟩ := point_homology_zero k
  rw [zero_add] at e
  exact ⟨e ≪≫ e'⟩

/-- `H_i(Sⁿ, x₀) = 0` for `i ≠ n`. -/
theorem sphere_ne {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} (hE : finrank ℝ E = n + 1) (x₀ : sphere (0 : E) 1) {i : ℕ} (hi : i ≠ n) :
    IsZero (relH k (sphere (0 : E) 1) x₀ i) := by
  rcases lt_or_gt_of_ne hi with h | h
  · exact (sphere_homology k n E hE x₀).1 i h
  · obtain ⟨j, rfl⟩ : ∃ j, i = (j + 1) + n := ⟨i - n - 1, by omega⟩
    obtain ⟨e⟩ := (sphere_homology k n E hE x₀).2 (j + 1)
    exact IsZero.of_iso (point_homology_pos k (j + 1) (by omega)) e

end induction

end MathlibExt.SingularSphere
