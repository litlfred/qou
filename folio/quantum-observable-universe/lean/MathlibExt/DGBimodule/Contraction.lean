import MathlibExt.DGBimodule.Homogeneous
import MathlibExt.DGBimodule.Lifting
import Mathlib.RingTheory.SimpleModule.Basic

/-!
# Splitting a complex over a semisimple ring

* `exists_contraction`: a complex over a semisimple commutative ring (for example a field) has a homogeneous linear map `s` of degree `-1` such that
  `π = 1 - d s - s d` satisfies `d π = 0 = π d`, and on each degree the image of `π` is no larger than the cohomology.
-/

set_option autoImplicit false

open DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

universe u v

variable {R S T : Type u} {G : Type v} [CommRing R] [Ring S] [Algebra R S] [Ring T] [Algebra R T] [AddCommGroup G]
  [DecidableEq G] {𝒮 : G → Submodule R S} {𝒯 : G → Submodule R T}

/-- Over a semisimple ring a linear map has a section over its range that is defined everywhere. -/
theorem exists_section_range [IsSemisimpleRing R] {M N : Type*} [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N]
    (D : M →ₗ[R] N) : ∃ f : N →ₗ[R] M, ∀ y ∈ LinearMap.range D, D (f y) = y := by
  obtain ⟨K, hK⟩ := exists_isCompl (LinearMap.ker D)
  obtain ⟨Q, hQ⟩ := exists_isCompl (LinearMap.range D)
  let D' : K →ₗ[R] LinearMap.range D := D.rangeRestrict ∘ₗ K.subtype
  have hD' : Function.Bijective D' := by
    refine ⟨(injective_iff_map_eq_zero D').2 fun x hx => ?_, ?_⟩
    · have : x.1 ∈ LinearMap.ker D ⊓ K := ⟨congrArg Subtype.val hx, x.2⟩
      rw [hK.inf_eq_bot, Submodule.mem_bot] at this
      exact Subtype.ext this
    · rintro ⟨_, x, rfl⟩
      obtain ⟨a, ha, b, hb, rfl⟩ := Submodule.mem_sup.1 (hK.sup_eq_top.ge (Submodule.mem_top (x := x)))
      exact ⟨⟨b, hb⟩, Subtype.ext (by
        change D b = D (a + b)
        rw [map_add, LinearMap.mem_ker.1 ha, zero_add])⟩
  let e := LinearEquiv.ofBijective D' hD'
  refine ⟨K.subtype ∘ₗ e.symm.toLinearMap ∘ₗ Submodule.linearProjOfIsCompl _ _ hQ, fun y hy => ?_⟩
  rw [LinearMap.comp_apply, LinearMap.comp_apply, show y = ((⟨y, hy⟩ : LinearMap.range D) : N) from rfl,
    Submodule.linearProjOfIsCompl_apply_left]
  exact congrArg Subtype.val (e.apply_symm_apply ⟨y, hy⟩)

theorem projective_of_semisimple [IsSemisimpleRing R] (M : Type*) [AddCommGroup M] [Module R M] : Module.Projective R M := by
  obtain ⟨f, hf⟩ := exists_section_range (Finsupp.linearCombination R (id : M → M))
  refine Module.Projective.of_split f (Finsupp.linearCombination R (id : M → M)) (LinearMap.ext fun x => hf x ?_)
  exact ⟨Finsupp.single x 1, by rw [Finsupp.linearCombination_single, one_smul]; rfl⟩

/-- A homogeneous linear map `s` with `d s d = d`. -/
theorem exists_section [IsSemisimpleRing R] (X : BiCpx 𝒮 𝒯) : ∃ s : X.X →ₗ[R] X.X, (∀ (p : ℤ) (g : G), ∀ x ∈ X.gr (p, g), s x ∈ X.gr (p - 1, g)) ∧
    ∀ x, X.d (s (X.d x)) = X.d x := by
  have h : ∀ i : ℤ × G, ∃ f : X.X →ₗ[R] X.X, (∀ x, f x ∈ X.gr (i.1 - 1, i.2)) ∧
      ∀ x ∈ X.gr (i.1 - 1, i.2), X.d (f (X.d x)) = X.d x := fun i => by
    let D : X.gr (i.1 - 1, i.2) →ₗ[R] X.X := X.d ∘ₗ Submodule.subtype _
    obtain ⟨f, hf⟩ := exists_section_range D
    exact ⟨Submodule.subtype _ ∘ₗ f, fun x => (f x).2, fun x hx => hf _ ⟨⟨x, hx⟩, rfl⟩⟩
  choose f h1 h2 using h
  refine ⟨glue X.internal fun i => f i ∘ₗ (X.gr i).subtype, fun p g x hx => ?_, fun x => ?_⟩
  · rw [glue_apply X.internal _ hx]; exact h1 (p, g) x
  · refine LinearMap.congr_fun (hom_ext X.internal (f := X.d ∘ₗ glue X.internal (fun i => f i ∘ₗ (X.gr i).subtype) ∘ₗ X.d)
      (g := X.d) fun i x hx => ?_) x
    have h3 := X.d_mem (p := i.1) (g := i.2) hx
    change X.d (glue X.internal _ (X.d x)) = X.d x
    rw [glue_apply X.internal _ h3]
    refine h2 (i.1 + 1, i.2) x ?_
    change x ∈ X.gr (i.1 + 1 - 1, i.2)
    rw [add_sub_cancel_right]; exact hx

/-- The map `π = 1 - d s - s d`. -/
def hpi (X : BiCpx 𝒮 𝒯) (s : X.X →ₗ[R] X.X) : X.X →ₗ[R] X.X := LinearMap.id - (X.d ∘ₗ s + s ∘ₗ X.d)

theorem hpi_apply (X : BiCpx 𝒮 𝒯) (s : X.X →ₗ[R] X.X) (x : X.X) : hpi X s x = x - (X.d (s x) + s (X.d x)) := rfl

theorem eq_hpi (X : BiCpx 𝒮 𝒯) (s : X.X →ₗ[R] X.X) (x : X.X) : x = hpi X s x + (X.d (s x) + s (X.d x)) :=
  (sub_add_cancel _ _).symm

/-- **A complex over a semisimple ring splits.** The last condition says that the image of `π` in degree `i` is contained in the image of
every submodule `V` that represents the cohomology in degree `i`. -/
theorem exists_contraction [IsSemisimpleRing R] (X : BiCpx 𝒮 𝒯) : ∃ s q : X.X →ₗ[R] X.X,
    (∀ (p : ℤ) (g : G), ∀ x ∈ X.gr (p, g), s x ∈ X.gr (p - 1, g)) ∧ (∀ x, X.d (hpi X s x) = 0) ∧
      (∀ x, hpi X s (X.d x) = 0) ∧ ∀ (i : ℤ × G) (V : Submodule R X.X),
        (∀ z ∈ X.gr i, X.d z = 0 → ∃ v ∈ V, ∃ w, z = v + X.d w) → ∀ x ∈ X.gr i, hpi X s x ∈ V.map q := by
  obtain ⟨s, h1, h2⟩ := exists_section X
  have hs : ∀ x, (s - s ∘ₗ s ∘ₗ X.d) x = s x - s (s (X.d x)) := fun _ => rfl
  have h3 : ∀ x, hpi X (s - s ∘ₗ s ∘ₗ X.d) x = (LinearMap.id - X.d ∘ₗ s : X.X →ₗ[R] X.X) (x - s (X.d x)) := fun x => by
    rw [hpi_apply, hs, hs, X.d_d, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply]
    simp only [map_sub, map_zero, sub_zero]; abel
  refine ⟨s - s ∘ₗ s ∘ₗ X.d, LinearMap.id - X.d ∘ₗ s, fun p g x hx => ?_, fun x => ?_, fun x => ?_, fun i V hV x hx => ?_⟩
  · refine sub_mem (h1 p g x hx) ?_
    have := h1 _ _ _ (X.d_mem hx)
    rw [add_sub_cancel_right] at this
    exact h1 _ _ _ this
  · rw [h3, LinearMap.sub_apply, map_sub, LinearMap.id_apply, LinearMap.comp_apply, X.d_d, map_sub, h2]; simp
  · rw [h3, X.d_d, map_zero, sub_zero, LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, h2, sub_self]
  · have h4 : s (X.d x) ∈ X.gr i := by
      have := h1 _ _ _ (X.d_mem (p := i.1) (g := i.2) hx)
      rwa [add_sub_cancel_right] at this
    obtain ⟨v, hv, w, hw⟩ := hV (x - s (X.d x)) (sub_mem hx h4) (by rw [map_sub, h2, sub_self])
    rw [h3, hw]
    refine ⟨v, hv, ?_⟩
    rw [map_add]
    have : (LinearMap.id - X.d ∘ₗ s : X.X →ₗ[R] X.X) (X.d w) = 0 := by
      rw [LinearMap.sub_apply, LinearMap.id_apply, LinearMap.comp_apply, h2, sub_self]
    rw [this, add_zero]

theorem hpi_mem {X : BiCpx 𝒮 𝒯} {s : X.X →ₗ[R] X.X} (hs : ∀ (p : ℤ) (g : G), ∀ x ∈ X.gr (p, g), s x ∈ X.gr (p - 1, g))
    {i : ℤ × G} {x : X.X} (hx : x ∈ X.gr i) : hpi X s x ∈ X.gr i := by
  have h1 := X.d_mem (hs i.1 i.2 x hx)
  have h2 := hs _ _ _ (X.d_mem (p := i.1) (g := i.2) hx)
  rw [sub_add_cancel] at h1
  rw [add_sub_cancel_right] at h2
  exact sub_mem hx (add_mem h1 h2)

end MathlibExt.DGBimodule
