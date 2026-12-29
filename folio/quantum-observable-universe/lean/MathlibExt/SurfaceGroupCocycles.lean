import MathlibExt.QuantumModularCech
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Dimension.Finrank

-- Lean v4.35 port: the group commutator bracket is now a scoped instance.
open commutatorElement

/-!
# Functional equations on a surface group: `H¹(Γ_g, M) = M^{2g}`

`MathlibExt.QuantumModularCech` shows that a *finite* group (for Bring's curve, the
icosahedral group `A₅`) carries no rational functional equation: `H¹ = 0` by averaging. This
file shows the opposite for the *infinite* group that uniformises a compact surface.

The fundamental group of a closed orientable surface of genus `g` is
`Γ_g = ⟨a₁, b₁, …, a_g, b_g | [a₁, b₁] ⋯ [a_g, b_g]⟩` (`SurfaceGroup g`). With the trivial
slash action (`trivialSlash`):

* a 1-cocycle is an additive character, `h(γδ) = h(γ) + h(δ)`
  (`isCocycle_trivialSlash_iff`);
* the only coboundary is `0`, since `v − v|γ = 0` (`isCoboundaryIn_trivialSlash_iff`), so
  `H¹ = Z¹`;
* the relator is a product of commutators, so it dies in any commutative target
  (`lift_surfaceRelator`), and a cocycle is the same as an arbitrary choice of values on the
  `2g` generators: `Z¹(Γ_g, M) ≃ₗ (Fin g ⊕ Fin g → M)` (`cocycleEquiv`).

Hence `H¹(Γ_g, ℚ) ≅ ℚ^{2g}` (`finrank_cocycles`). For Bring's curve, `g = 4`, this is `ℚ⁸`
(`bring_surfaceGroup_H1_finrank`), and every nonzero class is a functional equation that is not
a coboundary (`surfaceGroup_exists_nontrivial`). The contrast with `A₅`
(`alternating_five_H1_vanishes_over_ℚ`) is `bring_finite_vs_surface`.

**What is cited, not proved here.** That Bring's curve is a closed orientable surface of genus 4
(Edge 1978; Braden–Disney-Hogg 2022), so its fundamental group is `Γ₄` by the classification of
surfaces; that it is uniformised by a torsion-free subgroup of index 120 in the `(2,4,5)` triangle
group, with quotient `S₅` (area `12π = 120 · π/10`); and Eichler–Shimura in weight 2, which
identifies `H¹(Γ₄, ℂ) = ℂ⁸` with the periods of the 4 holomorphic differentials and their
conjugates. The cellular computation of the same 8-dimensional `H¹` on Bring's regular map is
`QOU.BringsSurface.BringH1Standard`.

Sorry-free, axiom-free, no analysis.
-/

namespace QuantumModular.Surface

open QuantumModular

/-- The trivial right slash action `f|γ = f`. -/
def trivialSlash (G : Type*) [Group G] (M : Type*) [AddCommGroup M] : RightSlash G M where
  slash _ := AddMonoidHom.id M
  slash_one _ := rfl
  slash_mul _ _ _ := rfl

section Trivial

variable {G : Type*} [Group G] {M : Type*} [AddCommGroup M]

/-- For the trivial action a 1-cocycle is an additive character of `G`. -/
theorem isCocycle_trivialSlash_iff (h : G → M) :
    IsCocycle (trivialSlash G M) h ↔ ∀ γ δ, h (γ * δ) = h γ + h δ := Iff.rfl

/-- For the trivial action the only coboundary is `0`: `H¹ = Z¹`. -/
theorem isCoboundaryIn_trivialSlash_iff (V : AddSubgroup M) (h : G → M) :
    IsCoboundaryIn (trivialSlash G M) V h ↔ h = 0 := by
  constructor
  · rintro ⟨v, -, hv⟩
    funext γ
    simp [hv γ, defect, trivialSlash]
  · rintro rfl
    exact ⟨0, V.zero_mem, fun γ => by simp [defect, trivialSlash]⟩

/-- A cocycle for the trivial action vanishes at `1`. -/
theorem cocycle_one {h : G → M} (hc : IsCocycle (trivialSlash G M) h) : h 1 = 0 := by
  have := hc 1 1
  rw [one_mul] at this
  exact left_eq_add.mp this

variable (R : Type*) [Ring R] [Module R M]

/-- The `R`-module of 1-cocycles for the trivial action, which is `H¹` since coboundaries
vanish. -/
def cocycles (G : Type*) [Group G] (M : Type*) [AddCommGroup M] [Module R M] :
    Submodule R (G → M) where
  carrier := {h | IsCocycle (trivialSlash G M) h}
  zero_mem' := fun _ _ => by simp
  add_mem' := fun {a b} ha hb γ δ => by
    simp only [Pi.add_apply]
    rw [(isCocycle_trivialSlash_iff a).mp ha, (isCocycle_trivialSlash_iff b).mp hb]
    exact add_add_add_comm _ _ _ _
  smul_mem' := fun c {a} ha γ δ => by
    simp only [Pi.smul_apply]
    rw [(isCocycle_trivialSlash_iff a).mp ha, smul_add]
    rfl

/-- A cocycle for the trivial action as a monoid hom to `Multiplicative M`. -/
def cocycleHom {h : G → M} (hc : IsCocycle (trivialSlash G M) h) : G →* Multiplicative M where
  toFun γ := Multiplicative.ofAdd (h γ)
  map_one' := by simp [cocycle_one hc]
  map_mul' γ δ := by rw [(isCocycle_trivialSlash_iff h).mp hc]; rfl

end Trivial

/-! ## The surface group -/

/-- The surface relator `[a₁, b₁] ⋯ [a_g, b_g]`, with `a_i = inl i`, `b_i = inr i`. -/
def surfaceRelator (g : ℕ) : FreeGroup (Fin g ⊕ Fin g) :=
  (List.ofFn fun i : Fin g =>
    ⁅(FreeGroup.of (Sum.inl i) : FreeGroup (Fin g ⊕ Fin g)), FreeGroup.of (Sum.inr i)⁆).prod

/-- The fundamental group of the closed orientable surface of genus `g`. -/
abbrev SurfaceGroup (g : ℕ) : Type :=
  PresentedGroup ({surfaceRelator g} : Set (FreeGroup (Fin g ⊕ Fin g)))

/-- The surface relator is a product of commutators, so it maps to `1` in any commutative
group. -/
theorem lift_surfaceRelator {g : ℕ} {A : Type*} [CommGroup A] (f : Fin g ⊕ Fin g → A) :
    FreeGroup.lift f (surfaceRelator g) = 1 := by
  unfold surfaceRelator
  rw [map_list_prod, List.map_ofFn]
  apply List.prod_eq_one
  intro x hx
  rw [List.mem_ofFn] at hx
  obtain ⟨i, rfl⟩ := hx
  simp [commutatorElement_def]

variable {M : Type*} [AddCommGroup M] (R : Type*) [Ring R] [Module R M]

/-- The additive character of `Γ_g` with prescribed values on the generators. -/
def charOf {g : ℕ} (f : Fin g ⊕ Fin g → M) : SurfaceGroup g →* Multiplicative M :=
  PresentedGroup.toGroup (f := fun i => Multiplicative.ofAdd (f i)) (by
    rintro r rfl
    exact lift_surfaceRelator _)

theorem isCocycle_charOf {g : ℕ} (f : Fin g ⊕ Fin g → M) :
    IsCocycle (trivialSlash (SurfaceGroup g) M) (fun γ => Multiplicative.toAdd (charOf f γ)) :=
  fun γ δ => by simp only [map_mul, toAdd_mul]; rfl

/-- **Cocycles on `Γ_g` are free on the `2g` generators**:
`Z¹(Γ_g, M) ≃ₗ (Fin g ⊕ Fin g → M)`, `h ↦ (h(a_i), h(b_i))`. -/
def cocycleEquiv (g : ℕ) :
    cocycles R (SurfaceGroup g) M ≃ₗ[R] (Fin g ⊕ Fin g → M) where
  toFun h i := h.1 (PresentedGroup.of i)
  invFun f := ⟨fun γ => Multiplicative.toAdd (charOf f γ), isCocycle_charOf f⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv h := by
    obtain ⟨h, hc⟩ := h
    apply Subtype.ext
    have : charOf (fun i => h (PresentedGroup.of i)) = cocycleHom hc :=
      PresentedGroup.ext fun x => by simp [charOf, PresentedGroup.toGroup.of, cocycleHom]
    funext γ
    simp only [this]
    rfl
  right_inv f := by
    funext i
    simp [charOf, PresentedGroup.toGroup.of]

/-- `H¹(Γ_g, ℚ)` has dimension `2g`. -/
theorem finrank_cocycles (g : ℕ) :
    Module.finrank ℚ (cocycles ℚ (SurfaceGroup g) ℚ) = 2 * g := by
  rw [(cocycleEquiv ℚ g).finrank_eq, Module.finrank_fintype_fun_eq_card, Fintype.card_sum,
    Fintype.card_fin]
  ring

/-- **Bring's curve, genus 4: `H¹(Γ₄, ℚ) ≅ ℚ⁸`.** -/
theorem bring_surfaceGroup_H1_finrank :
    Module.finrank ℚ (cocycles ℚ (SurfaceGroup 4) ℚ) = 8 :=
  finrank_cocycles 4

/-- For `g ≥ 1` and nontrivial `M`, `Γ_g` carries a functional-equation cocycle that is not a
coboundary for any `V`. -/
theorem surfaceGroup_exists_nontrivial {g : ℕ} (hg : 0 < g) [Nontrivial M] :
    ∃ h : SurfaceGroup g → M, IsCocycle (trivialSlash (SurfaceGroup g) M) h ∧
      ∀ V : AddSubgroup M, ¬ IsCoboundaryIn (trivialSlash (SurfaceGroup g) M) V h := by
  obtain ⟨m, hm⟩ := exists_ne (0 : M)
  let f : Fin g ⊕ Fin g → M := fun _ => m
  refine ⟨fun γ => Multiplicative.toAdd (charOf f γ), isCocycle_charOf f, fun V hcob => hm ?_⟩
  have h0 := (isCoboundaryIn_trivialSlash_iff V _).mp hcob
  have := congrFun h0 (PresentedGroup.of (Sum.inl ⟨0, hg⟩))
  simpa [charOf, PresentedGroup.toGroup.of, f] using this

/-- **Finite versus infinite for Bring's curve.** Its automorphism group `A₅` (orientation
preserving, acting on any `ℚ`-vector space) has no nontrivial rational functional equation,
while its fundamental group `Γ₄` has an 8-dimensional space of them (trivial action, `ℚ`). -/
theorem bring_finite_vs_surface :
    (∀ (N : Type) [AddCommGroup N] [Module ℚ N]
        (S : RightSlash (alternatingGroup (Fin 5)) N) (V : Submodule ℚ N)
        (h : alternatingGroup (Fin 5) → N), IsCocycle S h → (∀ γ, h γ ∈ V) →
          IsCoboundaryIn S V.toAddSubgroup h) ∧
      Module.finrank ℚ (cocycles ℚ (SurfaceGroup 4) ℚ) = 8 :=
  ⟨fun _ _ _ S V h hc hV => Cech.alternating_five_H1_vanishes_over_ℚ S V h hc hV,
    bring_surfaceGroup_H1_finrank⟩

end QuantumModular.Surface
