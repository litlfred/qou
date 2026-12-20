import QOU.Core.VacuumNoetherianCoamenable

/-!
# The fibre rank is two unless the loop scalar is one

`QOU.Core.VacuumNoetherianCoamenable` derived `n ≤ 2` for the fibre rank `n = rank τ(V)` from
condition 3(b) (the Noetherian vacuum algebra), and took `n ≥ 2` from faithfulness on the
Temperley–Lieb invariants. Here `n ≥ 2` is derived from the axioms instead, with one condition on
a single scalar:

* `n ≠ 0` (`QuantumObservableUniverse.fibreRank_ne_zero`), from the axioms alone. A zero fibre on
  `V` makes every morphism out of `V ⊗ V` zero (faithfulness), so the epimorphism
  `π : V ⊗ V ↠ Λ²V` kills `Λ²V ≅ 𝟙`, and then `τ(𝟙) ≅ R` is zero.
* `n ≠ 1` unless the **loop scalar** `d = τ(ev ∘ coev) ∈ R` equals `1`
  (`QuantumObservableUniverse.loopScalar_eq_one_of_rank_one`). In rank one the transported snake
  identity reads `e · f = 1` for the coordinates `e` of `τ(coev)` and `f` of `τ(ev)`, and the loop
  is the same product `e · f`. Rank-one fibre functors do exist at that value (Bichon 2003), so
  the condition cannot be dropped without a further axiom.

So `d ≠ 1` gives `n = 2` (`QuantumObservableUniverse.fibreRank_eq_two`) and co-amenability
(`QuantumObservableUniverse.coamenable_of_loopScalar_ne_one`), with no premise on the invariants.

Ring-first: any nontrivial commutative ring `R`; no field, no `q`, no measured value.

-- Ref: [bichon2003] https://doi.org/10.1081/AGB-120022801 (fibre functors of every rank).
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory Module
open QOU.BraidsAndKnots.FibreCoamenabilityBraided

universe u v w

section Generic

variable {R : Type w} [CommRing R]

/-- In a free module of rank one every element of `M ⊗ M` is a multiple of `b₀ ⊗ b₀`. -/
theorem exists_eq_smul_tmul_of_rank_one {M : Type*} [AddCommGroup M] [Module R M]
    (b : Basis (Fin 1) R M) (t : TensorProduct R M M) :
    ∃ c : R, t = c • (TensorProduct.tmul R (b 0) (b 0)) := by
  have hm : ∀ m : M, m = b.repr m 0 • b 0 := fun m => by
    conv_lhs => rw [← b.sum_repr m]
    simp
  induction t using TensorProduct.induction_on with
  | zero => exact ⟨0, by simp⟩
  | tmul m m' =>
    refine ⟨b.repr m 0 * b.repr m' 0, ?_⟩
    rw [hm m, hm m', TensorProduct.smul_tmul_smul]
    simp
  | add s t hs ht =>
    obtain ⟨c, rfl⟩ := hs
    obtain ⟨c', rfl⟩ := ht
    exact ⟨c + c', by rw [add_smul]⟩

/-- **In rank one the snake identity forces the loop to be `1`.** -/
theorem loop_eq_one_of_rank_one {M : ModuleCat.{w} R} (b : Basis (Fin 1) R M)
    (η' : 𝟙_ (ModuleCat.{w} R) ⟶ tensorObj M M) (ε' : tensorObj M M ⟶ 𝟙_ (ModuleCat.{w} R))
    (h : (λ_ M).inv ≫ η' ▷ M ≫ (α_ M M M).hom ≫ M ◁ ε' ≫ (ρ_ M).hom = 𝟙 M) :
    ε'.hom (η'.hom (1 : R)) = 1 := by
  obtain ⟨e, he⟩ := exists_eq_smul_tmul_of_rank_one b (η'.hom (1 : R))
  have hx := congrArg (fun φ : M ⟶ M => φ.hom (b 0)) h
  simp only [ModuleCat.hom_comp, LinearMap.comp_apply,
    ModuleCat.MonoidalCategory.leftUnitor_inv_apply,
    ModuleCat.MonoidalCategory.whiskerRight_apply, he, ← TensorProduct.smul_tmul', map_smul,
    ModuleCat.MonoidalCategory.associator_hom_apply, ModuleCat.hom_id, LinearMap.id_apply] at hx
  have hw : (M ◁ ε').hom (TensorProduct.tmul R (b 0) (TensorProduct.tmul R (b 0) (b 0))) =
      TensorProduct.tmul R (b 0) (ε'.hom (TensorProduct.tmul R (b 0) (b 0)) : R) :=
    ModuleCat.MonoidalCategory.whiskerLeft_apply M ε' (b 0) _
  have hρ : (ρ_ M).hom.hom (TensorProduct.tmul R (b 0)
      (ε'.hom (TensorProduct.tmul R (b 0) (b 0)) : R)) =
      (ε'.hom (TensorProduct.tmul R (b 0) (b 0)) : R) • b 0 :=
    ModuleCat.MonoidalCategory.rightUnitor_hom_apply (b 0) _
  rw [hw, hρ] at hx
  have hr := congrArg (fun m => b.repr m 0) hx
  simp only [map_smul, Basis.repr_self, Finsupp.smul_apply, Finsupp.single_eq_same,
    smul_eq_mul, mul_one] at hr
  rw [he, map_smul, smul_eq_mul]
  exact hr

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] (F : C ⥤ ModuleCat.{w} R) [F.Monoidal]

/-- A monoidal functor carries a snake identity to the transported snake identity. -/
theorem snake_transport {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)
    (h : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V) :
    (λ_ (F.obj V)).inv ≫
      (Functor.LaxMonoidal.ε F ≫ F.map η ≫ Functor.OplaxMonoidal.δ F V V) ▷ F.obj V ≫
      (α_ _ _ _).hom ≫ F.obj V ◁ (Functor.LaxMonoidal.μ F V V ≫ F.map ε ≫
        Functor.OplaxMonoidal.η F) ≫ (ρ_ (F.obj V)).hom = 𝟙 (F.obj V) := by
  have := congrArg F.map h
  simp only [Functor.map_comp, Functor.Monoidal.map_whiskerLeft,
    Functor.Monoidal.map_whiskerRight, Functor.Monoidal.map_leftUnitor_inv,
    Functor.Monoidal.map_rightUnitor, Functor.Monoidal.map_associator] at this
  rw [CategoryTheory.Functor.map_id] at this
  rw [← this]
  simp only [MonoidalCategory.comp_whiskerRight, MonoidalCategory.whiskerLeft_comp,
    Category.assoc, Functor.Monoidal.μ_δ_assoc]

/-- The loop scalar `τ(ev ∘ coev) ∈ R`, read through `τ(𝟙) ≅ R`. -/
noncomputable def loopScalarOf {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C) : R :=
  (Functor.LaxMonoidal.ε F ≫ F.map (η ≫ ε) ≫ Functor.OplaxMonoidal.η F).hom (1 : R)

/-- **A rank-one fibre has loop scalar `1`.** -/
theorem loopScalarOf_eq_one_of_rank_one {V : C} (η : 𝟙_ C ⟶ V ⊗ V) (ε : V ⊗ V ⟶ 𝟙_ C)
    (h : (λ_ V).inv ≫ η ▷ V ≫ (α_ V V V).hom ≫ V ◁ ε ≫ (ρ_ V).hom = 𝟙 V)
    (b : Basis (Fin 1) R (F.obj V)) : loopScalarOf F η ε = 1 := by
  have h1 := loop_eq_one_of_rank_one b _ _ (snake_transport F η ε h)
  have hc : Functor.LaxMonoidal.ε F ≫ F.map (η ≫ ε) ≫ Functor.OplaxMonoidal.η F =
      (Functor.LaxMonoidal.ε F ≫ F.map η ≫ Functor.OplaxMonoidal.δ F V V) ≫
        (Functor.LaxMonoidal.μ F V V ≫ F.map ε ≫ Functor.OplaxMonoidal.η F) := by
    simp only [Functor.map_comp, Category.assoc, Functor.Monoidal.δ_μ_assoc]
  rw [← h1, loopScalarOf, hc]
  rfl

/-- **A zero fibre contradicts the volume form.** If `τ(V) = 0`, faithfulness kills every
morphism out of `V ⊗ V`; the epimorphism `π : V ⊗ V ↠ Λ²V` then kills `Λ²V ≅ 𝟙`, so `τ(𝟙) = 0`,
which is impossible since `τ(𝟙) ≅ R`. -/
theorem false_of_subsingleton_fibre [Nontrivial R] [Preadditive C] [F.Faithful]
    [F.PreservesZeroMorphisms] {V Λ : C} (π : V ⊗ V ⟶ Λ) [Epi π] (e : Λ ≅ 𝟙_ C)
    (hV : Subsingleton (F.obj V)) : False := by
  have hT : ∀ t : TensorProduct R (F.obj V) (F.obj V), t = 0 := fun t => by
    induction t using TensorProduct.induction_on with
    | zero => rfl
    | tmul m n => rw [Subsingleton.elim m 0, TensorProduct.zero_tmul]
    | add s t hs ht => rw [hs, ht, add_zero]
  have hπ : π = 0 := by
    apply F.map_injective
    ext x
    have hx : x = (Functor.LaxMonoidal.μ F V V).hom ((Functor.OplaxMonoidal.δ F V V).hom x) := by
      rw [← ModuleCat.comp_apply, Functor.Monoidal.δ_μ]; rfl
    rw [hx, hT ((Functor.OplaxMonoidal.δ F V V).hom x), map_zero, map_zero, F.map_zero]
    rfl
  have hΛ : 𝟙 Λ = 0 := by
    rw [← cancel_epi π, hπ, Limits.zero_comp, Limits.zero_comp]
  have h1 : 𝟙 (𝟙_ C) = 0 := by
    rw [← e.inv_hom_id, ← Category.id_comp e.hom, hΛ, Limits.zero_comp, Limits.comp_zero]
  have hF : 𝟙 (F.obj (𝟙_ C)) = 0 := by rw [← F.map_id, h1, F.map_zero]
  have h10 : (1 : R) = 0 := by
    have := congrArg (fun φ : F.obj (𝟙_ C) ⟶ F.obj (𝟙_ C) =>
      (Functor.OplaxMonoidal.η F).hom (φ.hom ((Functor.LaxMonoidal.ε F).hom (1 : R)))) hF
    simp only [ModuleCat.hom_id, LinearMap.id_apply, ModuleCat.hom_zero, LinearMap.zero_apply,
      map_zero] at this
    rw [← this, ← ModuleCat.comp_apply, Functor.Monoidal.ε_η]
    rfl
  exact one_ne_zero h10

end Generic

section Axioms

variable {R : Type w} [CommRing R] [Nontrivial R]

/-- **The loop scalar** of a quantum observable universe: `τ(ev ∘ coev) ∈ R`, with
`ev = volumeIso.hom ∘ π` and `coev` the coform. -/
noncomputable def QuantumObservableUniverse.loopScalar (Q : QuantumObservableUniverse.{u, v, w} R) :
    R :=
  letI := Q.catInst; letI := Q.monInst; letI := Q.fibreMonoidal
  loopScalarOf Q.fibreFunctor Q.coform (Q.exteriorSquareProj ≫ Q.volumeIso.hom)

/-- **The fibre rank is not zero** (axioms alone). -/
theorem QuantumObservableUniverse.fibreRank_ne_zero (Q : QuantumObservableUniverse.{u, v, w} R)
    (b : letI := Q.catInst; Basis (Fin 0) R (Q.fibreFunctor.obj Q.fundamentalObj)) : False := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.fibreMonoidal
  letI := Q.fibreFaithful; letI := Q.fibreAdditive; haveI := Q.exteriorSquare_epi
  refine false_of_subsingleton_fibre Q.fibreFunctor Q.exteriorSquareProj Q.volumeIso ⟨fun m m' => ?_⟩
  rw [← b.sum_repr m, ← b.sum_repr m']
  simp

omit [Nontrivial R] in
/-- **A rank-one fibre has loop scalar `1`**, by the transported snake identity. -/
theorem QuantumObservableUniverse.loopScalar_eq_one_of_rank_one
    (Q : QuantumObservableUniverse.{u, v, w} R)
    (b : letI := Q.catInst; Basis (Fin 1) R (Q.fibreFunctor.obj Q.fundamentalObj)) :
    Q.loopScalar = 1 := by
  letI := Q.catInst; letI := Q.monInst; letI := Q.fibreMonoidal
  exact loopScalarOf_eq_one_of_rank_one Q.fibreFunctor Q.coform _ Q.coform_snake_left b

/-- **The fibre rank is two** whenever the loop scalar is not `1`: condition 3(b) gives `n ≤ 2`,
the volume form gives `n ≠ 0`, and the snake identity gives `n ≠ 1`. -/
theorem QuantumObservableUniverse.fibreRank_eq_two (Q : QuantumObservableUniverse.{u, v, w} R)
    {n : ℕ} (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hd : Q.loopScalar ≠ 1) : n = 2 := by
  have h2 := Q.fibreRank_le_two b
  interval_cases n
  · exact (Q.fibreRank_ne_zero b).elim
  · exact (hd (Q.loopScalar_eq_one_of_rank_one b)).elim
  · rfl

/-- **Co-amenability from the axioms and `d ≠ 1`**, with no premise on the invariants. -/
theorem QuantumObservableUniverse.coamenable_of_loopScalar_ne_one
    (Q : QuantumObservableUniverse.{u, v, w} R) {n : ℕ}
    (b : letI := Q.catInst; Basis (Fin n) R (Q.fibreFunctor.obj Q.fundamentalObj))
    (hd : Q.loopScalar ≠ 1) : Coamenable 2 n catalan := by
  have h := Q.fibreRank_eq_two b hd
  exact (tl_coamenable_iff_eq_two (by omega)).mpr h

end Axioms

end QOU
