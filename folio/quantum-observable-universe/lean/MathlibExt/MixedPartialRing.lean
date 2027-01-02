import MathlibExt.CriticalPointAlgebra

/-!
# The ring of all mixed partials of a volume form

Let `F : C ⥤ ModuleCat R` be a monoidal functor and `ω : 𝟙 ⟶ W^{⊗k}` a coform of degree `k ≥ 2`.
Apply linear functionals to its first `k - 2` factors. What is left lies in `F W ⊗ F W`.
`MixedPartialRing` is the tensor algebra of `F W` modulo all these relations of length two.

* In degree two no functional is applied, and the ring is the tensor algebra modulo `ω`:
  `isNoetherianAlg_mixed_of_vac`.
* In degree three one functional is applied, and the ring is the ring of first derivatives,
  `CriticalRing`: `isNoetherianAlg_mixed_iff_critical`.

No basis is chosen.
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.CriticalPoint

open CategoryTheory MonoidalCategory TensorProduct VacuumAlgebra

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] (W : C)

/-- Apply `φ` to the first of the `m + 2` factors and keep the others. -/
noncomputable def dropFirst (φ : Module.Dual R (F.obj W)) :
    ∀ m, F.obj (pow W (m + 1)) →ₗ[R] F.obj (pow W m)
  | 0 => TensorProduct.lift ((LinearMap.lsmul R (F.obj W)) ∘ₗ φ) ∘ₗ
      (Functor.OplaxMonoidal.δ F W W).hom
  | m + 1 => (Functor.LaxMonoidal.μ F (pow W m) W).hom ∘ₗ
      TensorProduct.map (dropFirst φ m) LinearMap.id ∘ₗ
      (Functor.OplaxMonoidal.δ F (pow W (m + 1)) W).hom

/-- An element of `F (W ⊗ W)` as an element of length two in the tensor algebra. -/
noncomputable def quad : F.obj (pow W 1) →ₗ[R] TensorAlgebra R (F.obj W) :=
  TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
    (TensorAlgebra.ι R) (TensorAlgebra.ι R)) ∘ₗ (Functor.OplaxMonoidal.δ F W W).hom

/-- The mixed partials of `x ∈ F (W^{⊗(m+2)})` that have length two: `m` functionals are applied to
the first factors. -/
def partials : ∀ m, F.obj (pow W (m + 1)) → Set (TensorAlgebra R (F.obj W))
  | 0, x => {quad F W x}
  | m + 1, x => {a | ∃ φ, a ∈ partials m (dropFirst F W φ (m + 1) x)}

/-- The relations: every mixed partial of length two vanishes. -/
inductive RelTwo {m : ℕ} (x : F.obj (pow W (m + 1))) :
    TensorAlgebra R (F.obj W) → TensorAlgebra R (F.obj W) → Prop
  | mk {a : TensorAlgebra R (F.obj W)} (h : a ∈ partials F W m x) : RelTwo x a 0

/-- **The ring of all mixed partials** of a coform of degree `m + 2`: the tensor algebra modulo the
partials of length two. -/
abbrev MixedPartialRing {m : ℕ} (ω : 𝟙_ C ⟶ pow W (m + 1)) :=
  RingQuot (RelTwo F W (transcribed F W ω))

/-- In degree three the partials of length two are the first derivatives. -/
theorem quad_dropFirst (φ : Module.Dual R (F.obj W)) (x : F.obj (pow W 2)) :
    quad F W (dropFirst F W φ 1 x) = contract F W φ 2 x := by
  have h1 : ∀ y : F.obj (pow W 1),
      TensorAlgebra.ι R (dropFirst F W φ 0 y) = contract F W φ 1 y := by
    intro y
    have : ∀ z : F.obj W ⊗[R] F.obj W,
        TensorAlgebra.ι R (TensorProduct.lift ((LinearMap.lsmul R (F.obj W)) ∘ₗ φ) z) =
          TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
            (Algebra.linearMap R _ ∘ₗ φ) (TensorAlgebra.ι R)) z := by
      intro z
      induction z using TensorProduct.inductionOn with
      | tmul a b => simp [Algebra.smul_def]
      | add a b ha hb => simp only [map_add, ha, hb]
    exact this _
  have h2 : ∀ z : F.obj (pow W 1) ⊗[R] F.obj W,
      TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
        (TensorAlgebra.ι R) (TensorAlgebra.ι R))
        (TensorProduct.map (show F.obj (pow W 1) →ₗ[R] F.obj W from dropFirst F W φ 0)
          (LinearMap.id (M := F.obj W)) z) =
        TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
          (contract F W φ 1) (TensorAlgebra.ι R)) z := by
    intro z
    induction z using TensorProduct.inductionOn with
    | tmul a b => exact congrArg (· * TensorAlgebra.ι R b) (h1 a)
    | add a b ha hb => rw [map_add, map_add, map_add, ha, hb]
  have h3 : ∀ z : F.obj W ⊗[R] F.obj W, (Functor.OplaxMonoidal.δ F W W).hom
      ((Functor.LaxMonoidal.μ F W W).hom z) = z := fun z =>
    congrArg (fun f => f.hom z) (Functor.Monoidal.μ_δ F W W)
  exact (congrArg (TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
    (TensorAlgebra.ι R) (TensorAlgebra.ι R))) (h3 _)).trans (h2 _)

/-- **In degree three the ring is the ring of first derivatives.** -/
theorem relTwo_eq_rel (x : F.obj (pow W 2)) : RelTwo F W (m := 1) x = Rel F W (m := 2) x := by
  funext a b
  apply propext
  constructor
  · rintro ⟨φ, rfl⟩
    rw [quad_dropFirst]; exact .mk φ
  · rintro ⟨φ⟩
    exact .mk ⟨φ, (quad_dropFirst F W φ x).symm⟩

theorem isNoetherianAlg_mixed_iff_critical (ω : 𝟙_ C ⟶ pow W 2) :
    IsNoetherianAlg (MixedPartialRing F W (m := 1) ω) ↔
      IsNoetherianAlg (CriticalRing F W (m := 2) ω) := by
  unfold MixedPartialRing CriticalRing
  rw [relTwo_eq_rel]

/-- **In degree two the ring is the vacuum algebra of the coform.** -/
theorem isNoetherianAlg_mixed_of_vac (c : 𝟙_ C ⟶ W ⊗ W)
    (h : IsNoetherianAlg (Vac R (transcribedCoform F c))) :
    IsNoetherianAlg (MixedPartialRing F W (m := 0) c) := by
  have e : RelTwo F W (m := 0) (transcribed F W (m := 1) c) =
      VacuumAlgebra.Rel R (transcribedCoform F c) := by
    funext a b
    apply propext
    constructor
    · rintro ⟨h⟩
      obtain rfl := h
      exact .relator
    · rintro ⟨⟩
      exact .mk rfl
  unfold MixedPartialRing
  rw [e]; exact h

/-- **Rank at most three in degree three.** -/
theorem rank_le_three_of_mixed [Nontrivial R] {n : ℕ} (b : Module.Basis (Fin n) R (F.obj W))
    (ω : 𝟙_ C ⟶ pow W 2) (h : IsNoetherianAlg (MixedPartialRing F W (m := 1) ω)) : n ≤ 3 :=
  rank_le_three_of_three_le_degree F W b le_rfl ω
    ((isNoetherianAlg_mixed_iff_critical F W ω).1 h).1

end MathlibExt.CriticalPoint
