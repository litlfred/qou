import MathlibExt.HomogeneousRelationGrowth
import MathlibExt.VacuumAlgebra

/-!
# The ring of critical points of a transcribed volume form

Let `F : C ⥤ ModuleCat R` be a monoidal functor, `W` an object and `ω : 𝟙 ⟶ W^{⊗(m+1)}` a volume
form. Its image in `F W ⊗ ⋯ ⊗ F W` has one first derivative for each linear functional `φ` on `F W`:
apply `φ` to the first factor. `CriticalRing` is the tensor algebra of `F W` modulo all of them.
No basis is chosen.

* `exists_form`: in a basis of `F W` the derivatives are those of an ordinary form in the letters,
  so `CriticalRing` maps onto `VolumeFormRing.DerivRing`.
* `degree_le_three_of_three_le_rank`: if `F W` is free of rank at least three and `CriticalRing` is
  left Noetherian, the degree is at most three.
-/

set_option autoImplicit false

universe w v u

namespace MathlibExt.CriticalPoint

open CategoryTheory MonoidalCategory TensorProduct FreeAlgebra.VolumeFormRing

/-- The tensor power `W^{⊗(m+1)}`, bracketed to the left. -/
def pow {C : Type u} [Category.{v} C] [MonoidalCategory C] (W : C) : ℕ → C
  | 0 => W
  | m + 1 => pow W m ⊗ W

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]
  (F : C ⥤ ModuleCat.{w} R) [F.Monoidal] (W : C)

/-- The derivative along `φ`: apply `φ` to the first factor of an element of `F (W^{⊗(m+1)})`. -/
noncomputable def contract (φ : Module.Dual R (F.obj W)) :
    ∀ m, F.obj (pow W m) →ₗ[R] TensorAlgebra R (F.obj W)
  | 0 => Algebra.linearMap R _ ∘ₗ φ
  | m + 1 => TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
      (contract φ m) (TensorAlgebra.ι R)) ∘ₗ (Functor.OplaxMonoidal.δ F (pow W m) W).hom

/-- The relations: every first derivative vanishes. -/
inductive Rel {m : ℕ} (x : F.obj (pow W m)) :
    TensorAlgebra R (F.obj W) → TensorAlgebra R (F.obj W) → Prop
  | mk (φ : Module.Dual R (F.obj W)) : Rel x (contract F W φ m x) 0

/-- The transcribed volume form, an element of `F (W^{⊗(m+1)})`. -/
noncomputable def transcribed {m : ℕ} (ω : 𝟙_ C ⟶ pow W m) : F.obj (pow W m) :=
  (F.map ω).hom ((Functor.LaxMonoidal.ε F).hom (1 : R))

/-- **The ring of critical points** of a volume form: the tensor algebra modulo its first
derivatives. -/
abbrev CriticalRing {m : ℕ} (ω : 𝟙_ C ⟶ pow W m) := RingQuot (Rel F W (transcribed F W ω))

section Basis

variable {n : ℕ} (b : Module.Basis (Fin n) R (F.obj W))

/-- The tensor algebra in the letters of a basis. -/
noncomputable def toFree : TensorAlgebra R (F.obj W) →ₐ[R] FreeAlgebra R (Fin n) :=
  TensorAlgebra.lift R (b.constr R (FreeAlgebra.ι R))

theorem toFree_ι (i : Fin n) : toFree F W b (TensorAlgebra.ι R (b i)) = FreeAlgebra.ι R i := by
  rw [toFree, TensorAlgebra.lift_ι_apply, Module.Basis.constr_basis]

theorem toFree_surjective : Function.Surjective (toFree F W b) := by
  intro y
  induction y using FreeAlgebra.induction with
  | grade0 r => exact ⟨algebraMap R _ r, AlgHom.commutes _ r⟩
  | grade1 i => exact ⟨_, toFree_ι F W b i⟩
  | mul x y hx hy =>
    obtain ⟨x, rfl⟩ := hx; obtain ⟨y, rfl⟩ := hy; exact ⟨x * y, map_mul _ _ _⟩
  | add x y hx hy =>
    obtain ⟨x, rfl⟩ := hx; obtain ⟨y, rfl⟩ := hy; exact ⟨x + y, map_add _ _ _⟩

/-- Append a letter to a form. -/
def extend {m : ℕ} (w : (Fin (1 + m) → Fin n) → R) (c : Fin n → R) :
    (Fin (1 + (m + 1)) → Fin n) → R :=
  fun t => w (fun i => t (Fin.castSucc i)) * c (t (Fin.last (1 + m)))

theorem relator_extend {m : ℕ} (w : (Fin (1 + m) → Fin n) → R) (c : Fin n → R) (u : Fin 1 → Fin n) :
    relator (extend w c) u = relator w u * ∑ i, c i • FreeAlgebra.ι R i := by
  rw [relator, relator, Finset.sum_mul_sum, ← Finset.sum_product',
    ← (Fin.snocEquiv fun _ : Fin (m + 1) => Fin n).sum_comp, Finset.univ_product_univ,
    ← (Equiv.prodComm _ _).sum_comp]
  refine Finset.sum_congr rfl fun p _ => ?_
  obtain ⟨v, i⟩ := p
  have e1 : (fun t => Fin.append u (Fin.snoc v i : Fin (m + 1) → Fin n) (Fin.castSucc t)) =
      Fin.append u v := by
    funext t
    refine Fin.addCases (fun s => ?_) (fun s => ?_) t
    · rw [Fin.append_left]; exact Fin.append_left u _ s
    · rw [Fin.append_right]
      exact (Fin.append_right u _ (Fin.castSucc s)).trans (Fin.snoc_castSucc (α := fun _ => Fin n) i v s)
  have e2 : Fin.append u (Fin.snoc v i : Fin (m + 1) → Fin n) (Fin.last (1 + m)) = i :=
    (Fin.append_right u _ (Fin.last m)).trans (Fin.snoc_last (α := fun _ => Fin n) i v)
  have e3 : mono R (Fin.snoc v i : Fin (m + 1) → Fin n) = mono R v * FreeAlgebra.ι R i := by
    have h : (fun t => FreeAlgebra.ι R ((Fin.snoc v i : Fin (m + 1) → Fin n) t)) =
        (Fin.snoc (fun t => FreeAlgebra.ι R (v t)) (FreeAlgebra.ι R i) :
          Fin (m + 1) → FreeAlgebra R (Fin n)) := by
      funext t
      refine Fin.lastCases ?_ (fun s => ?_) t <;> simp
    rw [mono, h, List.ofFn_succ', List.concat_eq_append, List.prod_append]
    simp [mono]
  have e0 : extend w c (Fin.append u (Fin.snoc v i : Fin (m + 1) → Fin n)) =
      w (Fin.append u v) * c i := congrArg₂ (· * ·) (congrArg w e1) (congrArg c e2)
  change extend w c (Fin.append u (Fin.snoc v i : Fin (m + 1) → Fin n)) •
    mono R (Fin.snoc v i : Fin (m + 1) → Fin n) = _
  rw [e0, e3, smul_mul_smul_comm]

/-- **In a basis the derivatives are those of a form in the letters.** -/
theorem exists_form : ∀ (m : ℕ) (x : F.obj (pow W m)), ∃ w : (Fin (1 + m) → Fin n) → R,
    ∀ φ : Module.Dual R (F.obj W),
      toFree F W b (contract F W φ m x) = ∑ i, φ (b i) • relator w (fun _ => i)
  | 0, x => by
    refine ⟨fun t => b.repr x (t 0), fun φ => ?_⟩
    have h : ∀ i : Fin n, relator (j := 1) (m := 0) (fun t => b.repr x (t 0)) (fun _ => i) =
        algebraMap R _ (b.repr x i) := by
      intro i
      rw [relator, Fintype.sum_unique]
      simp only [mono, List.ofFn_zero, List.prod_nil]
      rw [Algebra.algebraMap_eq_smul_one]
      rfl
    change toFree F W b (algebraMap R _ (φ x)) = _
    rw [AlgHom.commutes]
    simp only [h, Algebra.smul_def, ← map_mul, ← map_sum]
    congr 1
    conv_lhs => rw [← b.sum_repr x, map_sum]
    exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm]
  | m + 1, x => by
    have key : ∀ y : F.obj (pow W m) ⊗[R] F.obj W, ∃ w : (Fin (1 + (m + 1)) → Fin n) → R,
        ∀ φ : Module.Dual R (F.obj W),
          toFree F W b (TensorProduct.lift ((LinearMap.mul R (TensorAlgebra R (F.obj W))).compl₁₂
            (contract F W φ m) (TensorAlgebra.ι R)) y) = ∑ i, φ (b i) • relator w (fun _ => i) := by
      intro y
      induction y using TensorProduct.induction_on with
      | zero => exact ⟨0, fun φ => by simp [relator]⟩
      | tmul y z =>
        obtain ⟨w, hw⟩ := exists_form m y
        refine ⟨extend w (b.repr z), fun φ => ?_⟩
        have hz : toFree F W b (TensorAlgebra.ι R z) = ∑ i, b.repr z i • FreeAlgebra.ι R i := by
          conv_lhs => rw [← b.sum_repr z]
          simp only [map_sum, map_smul, toFree_ι]
        simp only [TensorProduct.lift.tmul, LinearMap.compl₁₂_apply, LinearMap.mul_apply', map_mul,
          hw, hz, relator_extend, Finset.sum_mul, smul_mul_assoc]
      | add y z hy hz =>
        obtain ⟨w, hw⟩ := hy
        obtain ⟨w', hw'⟩ := hz
        refine ⟨w + w', fun φ => ?_⟩
        rw [map_add, map_add, hw, hw', ← Finset.sum_add_distrib]
        refine Finset.sum_congr rfl fun i _ => ?_
        rw [← smul_add]
        simp only [relator, Pi.add_apply, add_smul, Finset.sum_add_distrib]
    exact key _

include b in
/-- The ring of critical points maps onto the ring of a form in the letters. -/
theorem exists_derivRing {m : ℕ} (ω : 𝟙_ C ⟶ pow W m)
    (h : IsNoetherianRing (CriticalRing F W ω)) :
    ∃ w : (Fin (1 + m) → Fin n) → R, IsNoetherianRing (DerivRing w) := by
  obtain ⟨w, hw⟩ := exists_form F W b m (transcribed F W ω)
  let g : CriticalRing F W ω →ₐ[R] DerivRing w :=
    RingQuot.liftAlgHom R ⟨(RingQuot.mkAlgHom R (DerivRel w)).comp (toFree F W b), by
      rintro _ _ ⟨φ⟩
      rw [AlgHom.comp_apply, hw, map_zero, map_sum]
      refine Finset.sum_eq_zero fun i _ => ?_
      rw [map_smul, RingQuot.mkAlgHom_rel R (DerivRel.mk (w := w) fun _ => i), map_zero, smul_zero]⟩
  have hg : Function.Surjective g := by
    intro y
    obtain ⟨y, rfl⟩ := RingQuot.mkAlgHom_surjective R _ y
    obtain ⟨x, rfl⟩ := toFree_surjective F W b y
    exact ⟨RingQuot.mkAlgHom R _ x, RingQuot.liftAlgHom_mkAlgHom_apply _ _ _ _⟩
  exact ⟨w, isNoetherianRing_of_surjective _ _ g.toRingHom hg⟩

include b in
/-- **Degree at most three.** If `F W` is free of rank at least three over a nonzero ring and the
ring of critical points of `ω` is left Noetherian, the degree `m + 1` is at most three. -/
theorem degree_le_three_of_three_le_rank [Nontrivial R] (hn : 3 ≤ n) {m : ℕ} (ω : 𝟙_ C ⟶ pow W m)
    (h : IsNoetherianRing (CriticalRing F W ω)) : m + 1 ≤ 3 := by
  obtain ⟨w, hw⟩ := exists_derivRing F W b ω h
  have := degree_le_three_of_three_letters (R := R) (ι := Fin n) (by simpa using hn) hw
  omega

include b in
/-- **Rank at most three in degree three or more.** -/
theorem rank_le_three_of_three_le_degree [Nontrivial R] {m : ℕ} (hm : 2 ≤ m) (ω : 𝟙_ C ⟶ pow W m)
    (h : IsNoetherianRing (CriticalRing F W ω)) : n ≤ 3 := by
  obtain ⟨w, hw⟩ := exists_derivRing F W b ω h
  by_contra hn
  exact not_isNoetherianRing_of_four_letters (R := R) (by rw [Fintype.card_fin]; omega) hm w hw

end Basis

end MathlibExt.CriticalPoint
