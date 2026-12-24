import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import Mathlib.Analysis.Convex.Contractible
import Mathlib.Topology.LocallyConstant.Basic
import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Algebra.Group.Commutator
import Mathlib.Tactic

/-!
# Additive functions of paths

An additive function of the paths in a space `U`, invariant under homotopies with fixed ends, is a homomorphism of the fundamental groupoid into an
abelian group `A`. On a simply connected space it is the difference of a potential (`PathHom.exists_potential`). A homomorphism of the loops at one
point of a path connected space extends to all paths (`exists_pathHom`).

-- Ref: R. Brown, *Topology and Groupoids*, chapter 6.
-/

set_option autoImplicit false

open Set Topology

namespace QOU.TripleLinking

/-- An additive function of paths that is invariant under homotopies with fixed ends. -/
structure PathHom (U A : Type*) [TopologicalSpace U] [AddCommGroup A] where
  val : ∀ {x y : U}, Path x y → A
  trans : ∀ {x y z : U} (γ : Path x y) (γ' : Path y z), val (γ.trans γ') = val γ + val γ'
  htp : ∀ {x y : U} {γ γ' : Path x y}, γ.Homotopic γ' → val γ = val γ'

namespace PathHom

variable {U A : Type*} [TopologicalSpace U] [AddCommGroup A] (F : PathHom U A)

lemma refl (x : U) : F.val (Path.refl x) = 0 := by
  have h1 := F.trans (Path.refl x) (Path.refl x)
  rw [F.htp ⟨Path.Homotopy.reflTrans (Path.refl x)⟩] at h1
  exact left_eq_add.1 h1

lemma symm {x y : U} (γ : Path x y) : F.val γ.symm = -F.val γ := by
  have h1 := F.trans γ γ.symm
  rw [← F.htp ⟨Path.Homotopy.reflTransSymm γ⟩, F.refl] at h1
  exact (neg_eq_of_add_eq_zero_right h1.symm).symm

lemma cast {x y x' y' : U} (γ : Path x y) (hx : x' = x) (hy : y' = y) : F.val (γ.cast hx hy) = F.val γ := by subst hx hy; rfl

/-- Two paths with the same values have the same `val`. -/
lemma congr {x y x' y' : U} {γ : Path x y} {γ' : Path x' y'} (h : ∀ t, γ t = γ' t) : F.val γ = F.val γ' := by
  have hx : x = x' := by rw [← γ.source, h, γ'.source]
  have hy : y = y' := by rw [← γ.target, h, γ'.target]
  subst hx hy
  exact congrArg _ (Path.ext (funext h))

/-- The restriction along a continuous map. -/
def comap {C : Type*} [TopologicalSpace C] {f : C → U} (hf : Continuous f) : PathHom C A where
  val γ := F.val (γ.map hf)
  trans γ γ' := by rw [Path.map_trans, F.trans]
  htp h := F.htp (h.map ⟨f, hf⟩)

lemma comap_val {C : Type*} [TopologicalSpace C] {f : C → U} (hf : Continuous f) {x y : C} (γ : Path x y) : (F.comap hf).val γ = F.val (γ.map hf) := rfl

/-- **On a simply connected space there is a potential.** -/
theorem exists_potential [SimplyConnectedSpace U] : ∃ g : U → A, ∀ {x y : U} (γ : Path x y), F.val γ = g y - g x := by
  obtain ⟨b⟩ : Nonempty U := inferInstance
  refine ⟨fun x => F.val (PathConnectedSpace.somePath b x), fun {x y} γ => ?_⟩
  rw [eq_sub_iff_add_eq, add_comm, ← F.trans]
  exact F.htp (SimplyConnectedSpace.paths_homotopic _ _)

/-- Two paths in a convex subset with the same ends. -/
lemma eq_of_convex {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {U : Set V} (F : PathHom U A) {C : Set V} (hC : Convex ℝ C) (hU : C ⊆ U)
    {x y : U} (γ γ' : Path x y) (h : ∀ t, (γ t : V) ∈ C) (h' : ∀ t, (γ' t : V) ∈ C) : F.val γ = F.val γ' := by
  have hx : (x : V) ∈ C := by simpa using h 0
  have hy : (y : V) ∈ C := by simpa using h 1
  haveI : ContractibleSpace C := hC.contractibleSpace ⟨_, hx⟩
  let j : C → U := fun z => ⟨z, hU z.2⟩
  have cj : Continuous j := continuous_subtype_val.subtype_mk _
  let l : ∀ δ : Path x y, (∀ t, (δ t : V) ∈ C) → Path (⟨x, hx⟩ : C) ⟨y, hy⟩ := fun δ hδ =>
    ⟨⟨fun t => ⟨δ t, hδ t⟩, (continuous_subtype_val.comp δ.continuous).subtype_mk _⟩, Subtype.ext (by simp), Subtype.ext (by simp)⟩
  have e : ∀ δ hδ, F.val δ = (F.comap cj).val (l δ hδ) := fun δ hδ => F.congr fun t => rfl
  rw [e γ h, e γ' h']
  exact (F.comap cj).htp (SimplyConnectedSpace.paths_homotopic _ _)

end PathHom

/-- **A homomorphism of the loops at one point extends to all paths.** -/
theorem exists_pathHom {U A : Type*} [TopologicalSpace U] [AddCommGroup A] [PathConnectedSpace U] {b : U} {χ : Path b b → A}
    (h : ∀ c c' : Path b b, χ (c.trans c') = χ c + χ c') (h' : ∀ {c c' : Path b b}, c.Homotopic c' → χ c = χ c') :
    ∃ F : PathHom U A, ∀ c : Path b b, F.val c = χ c := by
  let β : ∀ x : U, Path b x := fun x => PathConnectedSpace.somePath b x
  let χ' : ((⟨b⟩ : FundamentalGroupoid U) ⟶ ⟨b⟩) → A := Quotient.lift χ fun _ _ h => h' h
  let e : ∀ {x y : U}, Path x y → ((⟨x⟩ : FundamentalGroupoid U) ⟶ ⟨y⟩) := fun γ => ⟦γ⟧
  have eh : ∀ {x y : U} {γ γ' : Path x y}, γ.Homotopic γ' → e γ = e γ' := fun h => Quotient.sound h
  have m : ∀ p q, χ' (CategoryTheory.CategoryStruct.comp p q) = χ' p + χ' q := by
    rintro ⟨p⟩ ⟨q⟩; exact h p q
  have es : ∀ {x y : U} (γ : Path x y), CategoryTheory.CategoryStruct.comp (e γ.symm) (e γ) = CategoryTheory.CategoryStruct.id _ := fun γ =>
    (Quotient.sound (Path.Homotopic.symm ⟨Path.Homotopy.reflSymmTrans γ⟩) : _ = ⟦Path.refl _⟧)
  have es' : ∀ {x y : U} (γ : Path x y), CategoryTheory.CategoryStruct.comp (e γ) (e γ.symm) = CategoryTheory.CategoryStruct.id _ := fun γ =>
    (Quotient.sound (Path.Homotopic.symm ⟨Path.Homotopy.reflTransSymm γ⟩) : _ = ⟦Path.refl _⟧)
  let v : ∀ {x y : U}, ((⟨x⟩ : FundamentalGroupoid U) ⟶ ⟨y⟩) → A := fun {x y} p =>
    χ' (CategoryTheory.CategoryStruct.comp (e (β x)) (CategoryTheory.CategoryStruct.comp p (e (β y).symm)))
  refine ⟨⟨fun γ => v (e γ), fun {x y z} γ γ' => ?_, fun h => congrArg v (eh h)⟩, fun c => ?_⟩
  · show χ' _ = χ' _ + χ' _
    rw [← m]; congr 1
    show CategoryTheory.CategoryStruct.comp (e (β x)) (CategoryTheory.CategoryStruct.comp (CategoryTheory.CategoryStruct.comp (e γ) (e γ')) (e (β z).symm)) = _
    simp only [CategoryTheory.Category.assoc]
    rw [← CategoryTheory.Category.assoc (e (β y).symm), es, CategoryTheory.Category.id_comp]
  · show χ' (CategoryTheory.CategoryStruct.comp (e (β b)) (CategoryTheory.CategoryStruct.comp (e c) (e (β b).symm))) = χ' (e c)
    have h0 : χ' (e (β b)) + χ' (e (β b).symm) = 0 := by
      rw [← m, es']
      have := m (CategoryTheory.CategoryStruct.id _) (CategoryTheory.CategoryStruct.id _)
      rw [CategoryTheory.Category.id_comp] at this
      exact left_eq_add.1 this
    rw [m, m]
    linear_combination (norm := module) h0

end QOU.TripleLinking
