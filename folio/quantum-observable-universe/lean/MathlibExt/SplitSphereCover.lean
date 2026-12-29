import MathlibExt.SingularSphere
import MathlibExt.SplitSphereEssential
import QOU.Transcendental.MathlibExt.SphereCoveringLift
import Mathlib.Analysis.InnerProductSpace.PiL2
import Mathlib.Analysis.Normed.Module.Connected

/-!
# The complement of a split set in a sphere has no contractible covering

A subset `L` of a sphere is split when a homeomorphism of the sphere moves it off an equator with
points on both sides (`MathlibExt.SplitSphere.Split`). In spheres of dimension at least `3`, no
contractible space covers the complement of a split set
(`MathlibExt.SplitSphere.Split.no_contractible_cover`). For a link in `S³` with two or more split
parts, such as an unlink of two or more components, this excludes a complete hyperbolic structure on
the complement, of finite or infinite volume, because hyperbolic space is contractible.

**Why.** The separating equator lifts to the covering (`exists_lift`), where it contracts, so it is
null-homotopic in the complement. Then the equator is contractible
(`contractible_of_nullhomotopic`), which contradicts the homology of spheres
(`not_contractible_sphere`).

The bound on the dimension is sharp: the plane covers the `2`-sphere without two points.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SplitSphere

open Set Metric Module CategoryTheory CategoryTheory.Limits MathlibExt.SingularSphere MathlibExt.SingularPairs
  MathlibExt.SingularNaturality MathlibExt.RelativeChains MathlibExt.MayerVietorisChains MathlibExt.SingularSubdivision
  MathlibExt.SmallSingularChains MathlibExt.SingularAffine MathlibExt.ChainNaturality MathlibExt.TripleChains

/-- A contractible space has no homology relative to a point. -/
theorem isZero_relH_contractible (k : Type) [CommRing k] (X : Type) [TopologicalSpace X] [ContractibleSpace X] (x₀ : X)
    (i : ℕ) : IsZero (relH k X x₀ i) := by
  obtain ⟨e⟩ := ContractibleSpace.hequiv X PUnit.{1}
  let g : C(({x₀} : Set X), (univ : Set PUnit.{1})) := ⟨fun _ => ⟨PUnit.unit, trivial⟩, by fun_prop⟩
  let gi : C((univ : Set PUnit.{1}), ({x₀} : Set X)) := ⟨fun _ => ⟨x₀, rfl⟩, by fun_prop⟩
  let eA : ContinuousMap.HomotopyEquiv ({x₀} : Set X) (univ : Set PUnit.{1}) :=
    (Homeomorph.mk ⟨g, gi, fun x => Subtype.ext x.2.symm, fun _ => rfl⟩ g.continuous gi.continuous).toHomotopyEquiv
  haveI := quasiIso_relHom k e eA (fun _ _ => trivial) fun _ => rfl
  exact IsZero.of_iso (isZero_rel_univ k PUnit.{1} i) (isoOfQuasiIsoAt (relHom (sing k e.toFun)
    (carries_inS k e.toFun (A := {x₀}) (B := univ) fun _ _ => trivial) (carries_top k e.toFun)) i)

/-- **Spheres are not contractible.** -/
theorem not_contractible_sphere {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℝ E] [FiniteDimensional ℝ E]
    {n : ℕ} (hE : finrank ℝ E = n + 1) : ¬ ContractibleSpace (sphere (0 : E) 1) := by
  intro h
  obtain ⟨x₀⟩ : Nonempty (sphere (0 : E) 1) := inferInstance
  obtain ⟨e⟩ := sphere_top ℤ hE x₀
  have h1 := (isZero_relH_contractible ℤ (sphere (0 : E) 1) x₀ n).of_iso e.symm
  exact not_subsingleton ℤ ((ModuleCat.isZero_iff_subsingleton).1 h1)

open Module

variable {V : Type} [NormedAddCommGroup V] [InnerProductSpace ℝ V] [FiniteDimensional ℝ V]

/-- The orthogonal complement of a line has one dimension less. -/
theorem finrank_perp {W : Type*} [NormedAddCommGroup W] [InnerProductSpace ℝ W] [FiniteDimensional ℝ W] {u : W}
    (hu : u ≠ 0) {m : ℕ} (h : finrank ℝ W = m + 1) : finrank ℝ (ℝ ∙ u)ᗮ = m := by
  haveI : Fact (finrank ℝ W = m + 1) := ⟨h⟩
  exact Submodule.finrank_orthogonal_span_singleton hu

/-- **The complement of a split set in a sphere has no contractible covering.** Let `X` be a subset of the unit sphere
of a space of dimension `n + 4` that contains the equator of `e` and misses a point on each side of it. Then no
contractible space covers a space homeomorphic to `X`. -/
theorem no_contractible_cover {n : ℕ} (hV : finrank ℝ V = n + 4) {e p p' : V} (hp : ‖p‖ = 1) (hp' : ‖p'‖ = 1)
    (h : 0 < inner ℝ p e) (h' : inner ℝ p' e < 0) {X : Set V} (hX : ∀ x ∈ X, ‖x‖ = 1 ∧ x ≠ p ∧ x ≠ p')
    (heq : ∀ x : V, ‖x‖ = 1 → inner ℝ x e = 0 → x ∈ X) {Z : Type*} [TopologicalSpace Z] (ψ : Z ≃ₜ X)
    {Y : Type*} [TopologicalSpace Y] [ContractibleSpace Y] {q : Y → Z} (hq : IsCoveringMap q)
    (hs : Function.Surjective q) : False := by
  have he : e ≠ 0 := fun h0 => by rw [h0, inner_zero_right] at h; exact lt_irrefl _ h
  have h1 : finrank ℝ (ℝ ∙ e)ᗮ = n + 3 := finrank_perp he hV
  haveI : Nontrivial (ℝ ∙ e)ᗮ := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  obtain ⟨u, hu⟩ := exists_norm_eq (ℝ ∙ e)ᗮ (zero_le_one' ℝ)
  have h2 : finrank ℝ (ℝ ∙ u)ᗮ = n + 2 := finrank_perp (fun h0 => by rw [h0, norm_zero] at hu; exact zero_ne_one hu) h1
  haveI : Nontrivial (ℝ ∙ u)ᗮ := nontrivial_of_finrank_pos (R := ℝ) (by omega)
  have h3 : 1 < Module.rank ℝ (ℝ ∙ u)ᗮ := by
    rw [← finrank_eq_rank, h2]; exact_mod_cast (by omega : 1 < n + 2)
  let i : C(sphere (0 : (ℝ ∙ e)ᗮ) 1, X) :=
    ⟨fun x => ⟨((x : (ℝ ∙ e)ᗮ) : V), heq _ (mem_sphere_zero_iff_norm.mp x.2)
      (Submodule.mem_orthogonal_singleton_iff_inner_left.mp (x : (ℝ ∙ e)ᗮ).2)⟩, by fun_prop⟩
  obtain ⟨g₀, hg₀, hg⟩ := exists_lift hq hs hu
    (isPreconnected_sphere h3 0 1) (NormedSpace.sphere_nonempty.mpr zero_le_one)
    ((ψ.symm : C(X, Z)).comp i)
  let g : C(sphere (0 : (ℝ ∙ e)ᗮ) 1, Y) := ⟨g₀, hg₀⟩
  obtain ⟨y, hy⟩ := id_nullhomotopic Y
  let Q : C(Y, X) := (ψ : C(Z, X)).comp ⟨q, hq.continuous⟩
  have hn : i.Nullhomotopic := by
    refine ⟨ψ (q y), ?_⟩
    have h4 : (Q.comp ((ContinuousMap.id Y).comp g)).Homotopic (Q.comp ((ContinuousMap.const Y y).comp g)) :=
      (ContinuousMap.Homotopic.refl Q).comp (hy.comp (ContinuousMap.Homotopic.refl g))
    have h5 : Q.comp ((ContinuousMap.id Y).comp g) = i := ContinuousMap.ext fun x =>
      (congrArg ψ (hg x)).trans (ψ.apply_symm_apply _)
    rw [h5] at h4
    exact h4
  exact not_contractible_sphere (n := n + 2) h1 (contractible_of_nullhomotopic hp hp' h h' hX i (fun _ => rfl) hn)

/-- **Split sets.** A subset of the unit sphere is split when a homeomorphism of the sphere moves it off an
equator, with points on both sides. -/
def Split (L : Set (sphere (0 : V) 1)) : Prop :=
  ∃ (φ : sphere (0 : V) 1 ≃ₜ sphere (0 : V) 1) (e : V), (∀ x ∈ L, inner ℝ (φ x : V) e ≠ 0) ∧
    (∃ x ∈ L, 0 < inner ℝ (φ x : V) e) ∧ ∃ x ∈ L, inner ℝ (φ x : V) e < 0

/-- **The complement of a split set is not covered by a contractible space**, in spheres of dimension at least `3`. -/
theorem Split.no_contractible_cover {n : ℕ} (hV : finrank ℝ V = n + 4) {L : Set (sphere (0 : V) 1)} (hL : Split L)
    {Y : Type*} [TopologicalSpace Y] [ContractibleSpace Y] {q : Y → (Lᶜ : Set (sphere (0 : V) 1))}
    (hq : IsCoveringMap q) (hs : Function.Surjective q) : False := by
  obtain ⟨φ, e, h0, ⟨a, ha, ha'⟩, b, hb, hb'⟩ := hL
  let X : Set V := {x | ∃ h : ‖x‖ = 1, φ.symm ⟨x, mem_sphere_zero_iff_norm.mpr h⟩ ∉ L}
  let ψ : (Lᶜ : Set (sphere (0 : V) 1)) ≃ₜ X :=
    { toFun := fun x => ⟨φ x, mem_sphere_zero_iff_norm.mp (φ x).2, by
        change φ.symm (φ x) ∉ L; rw [φ.symm_apply_apply]; exact x.2⟩
      invFun := fun x => ⟨φ.symm ⟨x, mem_sphere_zero_iff_norm.mpr x.2.1⟩, x.2.2⟩
      left_inv := fun x => Subtype.ext (φ.symm_apply_apply x)
      right_inv := fun x => Subtype.ext (by
        change ((φ (φ.symm ⟨(x : V), mem_sphere_zero_iff_norm.mpr x.2.1⟩) : sphere (0 : V) 1) : V) = x
        rw [φ.apply_symm_apply])
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have hn : ∀ x : sphere (0 : V) 1, ‖(x : V)‖ = 1 := fun x => mem_sphere_zero_iff_norm.mp x.2
  have hne : ∀ c ∈ L, ∀ x ∈ X, x ≠ (φ c : V) := by
    rintro c hc x ⟨h1, h2⟩ rfl
    exact h2 (by change φ.symm (φ c) ∈ L; rw [φ.symm_apply_apply]; exact hc)
  refine SplitSphere.no_contractible_cover (X := X) hV (hn (φ a)) (hn (φ b)) ha' hb'
    (fun x hx => ⟨hx.1, hne a ha x hx, hne b hb x hx⟩) (fun x hx hxe => ⟨hx, fun h1 => h0 _ h1 ?_⟩)
    ψ hq hs
  rw [φ.apply_symm_apply]; exact hxe

end MathlibExt.SplitSphere
