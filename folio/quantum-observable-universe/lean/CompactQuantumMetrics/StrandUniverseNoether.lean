import QOU.Core.StrandUniverse
import MathlibExt.NoetherAxioms

/-!
# The Noether axioms for a universe with a chosen loop value

The strand of the Temperley–Lieb category, next to the unit object of a second category.

* `cup_words`: the cup of one strand is `e₁ ⊗ e₀ - a² e₀ ⊗ e₁` on the fibre.
* `state_strand`: every state of two strands is a multiple of the cup.
* `axioms_strand`: N0 and N2 hold for every volume form of degree two on the strand, and N1 holds exactly if the
  loop value is not a zero divisor.
-/

set_option backward.isDefEq.respectTransparency false
set_option autoImplicit false

open CategoryTheory MonoidalCategory TensorProduct
open _root_.MathlibExt _root_.MathlibExt.LinTensor
open QOU.HeckeTemperleyLieb.TLRect QOU.HeckeTemperleyLieb.TLRectFibre RTL

namespace QOU.StrandUniverse

universe u v u' v' w

variable {R : Type w} [CommRing R]

section TL

variable (a : Rˣ) {δ : R} (hδ : δ = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2))

/-- There is one diagram from no point to two points. -/
theorem diagram_zero_two (d : TLDiagram 0 2) : d = Cup 0 := by
  revert d; decide

theorem state_TL (f : obj δ 0 ⟶ obj δ 2) : ∃ r : R, f = r • (cupH 0 : obj δ 0 ⟶ obj δ 2) :=
  ⟨(f : TLDiagram 0 2 → R) (Cup 0), by
    funext d
    rw [diagram_zero_two d]
    exact ((mul_one _).symm.trans (congrArg _ (ite_eq_left rfl).symm))⟩

/-- **The cup on the fibre.** -/
theorem cup_words : ((strandFibre a hδ).map (cupH 0)).hom ((Functor.LaxMonoidal.ε (strandFibre a hδ)).hom (1 : R)) =
    (Functor.LaxMonoidal.μ (strandFibre a hδ) (obj δ 1) (obj δ 1)).hom
      ((-(a : R) ^ 2) • (strandBasis a hδ 0 ⊗ₜ[R] strandBasis a hδ 1) +
        (1 : R) • (strandBasis a hδ 1 ⊗ₜ[R] strandBasis a hδ 0)) := by
  have hL : ((strandFibre a hδ).map (cupH 0)).hom ((Functor.LaxMonoidal.ε (strandFibre a hδ)).hom (1 : R)) =
      rhoM ((a : R) ^ 2) (cupH (δ := δ) 0) (fun _ => 1) := rfl
  have hR : ∀ i j : Fin 2, (Functor.LaxMonoidal.μ (strandFibre a hδ) (obj δ 1) (obj δ 1)).hom
      (strandBasis a hδ i ⊗ₜ[R] strandBasis a hδ j) =
        wordTensor R 1 1 (Pi.single (fun _ => i) 1 ⊗ₜ[R] Pi.single (fun _ => j) 1) := fun i j => by
    have hb : ∀ i, strandBasis a hδ i = (Pi.single (fun _ => i) 1 : (Fin 1 → Fin 2) → R) := fun i => by
      exact (Module.Basis.reindex_apply (Pi.basisFun R (Fin 1 → Fin 2)) (Equiv.funUnique (Fin 1) (Fin 2)) i).trans
        (Pi.basisFun_apply R (Fin 1 → Fin 2) _)
    rw [hb, hb]; rfl
  rw [hL, map_add, map_smul, map_smul, hR, hR]
  funext z
  have hz : z = sn (sn (fun i : Fin 0 => i.elim0) (z 0)) (z 1) := by
    funext i; fin_cases i <;> rfl
  have h1 : rhoM ((a : R) ^ 2) (cupH (δ := δ) 0) (fun _ => 1) z = cupX ((a : R) ^ 2) (z 0) (z 1) := by
    rw [rhoM_dg, apply_eq_sum, Fintype.sum_unique, coeff_rhoL, mul_one]
    conv_lhs => rw [hz]
    rw [rho_Cup_sn _ (a.isUnit.pow 2), ite_eq_left (Subsingleton.elim _ _), one_mul]
  have h2 : ∀ i j : Fin 2, wordTensor R 1 1 (Pi.single (fun _ => i) 1 ⊗ₜ[R] Pi.single (fun _ => j) 1) z =
      (if z 0 = i then 1 else 0) * (if z 1 = j then 1 else 0) := fun i j => by
    rw [wordTensor_tmul, Pi.single_apply, Pi.single_apply]
    congr 1 <;> refine if_congr ⟨fun h => congrFun h 0, fun h => funext fun k => ?_⟩ rfl rfl <;>
      rw [Subsingleton.elim k 0] <;> exact h
  refine h1.trans ?_
  change _ = (-(a : R) ^ 2) • wordTensor R 1 1 _ z + (1 : R) • wordTensor R 1 1 _ z
  rw [h2, h2]
  generalize z 0 = i
  generalize z 1 = j
  fin_cases i <;> fin_cases j <;> simp [cupX]

end TL

/-- With a faithful linear monoidal functor to the modules, every endomorphism of the unit object is a scalar. -/
theorem unit_scalar {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
    (G : D ⥤ ModuleCat.{w} R) [G.Additive] [G.Linear R] [G.Monoidal] [G.Faithful] (g : 𝟙_ D ⟶ 𝟙_ D) :
    ∃ r : R, g = r • 𝟙 (𝟙_ D) := by
  let h : 𝟙_ (ModuleCat.{w} R) ⟶ 𝟙_ (ModuleCat.{w} R) :=
    Functor.LaxMonoidal.ε G ≫ G.map g ≫ Functor.OplaxMonoidal.η G
  have hh : h = (h.hom (1 : R) : R) • 𝟙 _ := ModuleCat.hom_ext (LinearMap.ext_ring (by
    change h.hom (1 : R) = (h.hom (1 : R) : R) * (1 : R)
    rw [mul_one]))
  refine ⟨h.hom (1 : R), G.map_injective ?_⟩
  rw [G.map_smul, G.map_id, ← cancel_epi (Functor.LaxMonoidal.ε G), ← cancel_mono (Functor.OplaxMonoidal.η G),
    Linear.comp_smul, Linear.smul_comp, Category.comp_id, Functor.Monoidal.ε_η, Category.assoc]
  exact hh

section Pair

variable {C : Type u'} [Category.{v'} C] [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C]
  [MonoidalLinear R C] {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
  [MonoidalPreadditive D] [MonoidalLinear R D] (F : C ⥤ ModuleCat.{w} R) (G : D ⥤ ModuleCat.{w} R)
  [F.Additive] [F.Linear R] [G.Additive] [G.Linear R] [F.Monoidal] [G.Monoidal]

/-- The basis of the fibre of the pair `(V, 𝟙)`. -/
noncomputable def pairBasis {ι : Type*} {V : C} (x : Module.Basis ι R (F.obj V)) :
    Module.Basis ι R ((LinTensor.fibre F G).obj (⟨V, 𝟙_ D⟩ : LinTensor R C D)) :=
  x.map ((ρ_ (F.obj V)).symm ≪≫ whiskerLeftIso _ (Functor.Monoidal.εIso G)).toLinearEquiv

omit [Preadditive D] [Linear R D] [MonoidalPreadditive D] [MonoidalLinear R D] [G.Additive] [G.Linear R] in
/-- The unit of the second functor, doubled. -/
theorem unit_double : (G.map (λ_ (𝟙_ D)).inv).hom ((Functor.LaxMonoidal.ε G).hom (1 : R)) =
    (Functor.LaxMonoidal.μ G (𝟙_ D) (𝟙_ D)).hom
      ((Functor.LaxMonoidal.ε G).hom (1 : R) ⊗ₜ[R] (Functor.LaxMonoidal.ε G).hom (1 : R)) := by
  have h := LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (Functor.LaxMonoidal.left_unitality G (𝟙_ D)))
    ((1 : R) ⊗ₜ[R] (Functor.LaxMonoidal.ε G).hom (1 : R))
  have h1 : (Functor.LaxMonoidal.ε G).hom (1 : R) = (G.map (λ_ (𝟙_ D)).hom).hom
      ((Functor.LaxMonoidal.μ G (𝟙_ D) (𝟙_ D)).hom
        ((Functor.LaxMonoidal.ε G).hom (1 : R) ⊗ₜ[R] (Functor.LaxMonoidal.ε G).hom (1 : R))) :=
    (one_smul R _).symm.trans h
  conv_lhs => rw [h1]
  have h2 : G.map (λ_ (𝟙_ D)).hom ≫ G.map (λ_ (𝟙_ D)).inv = 𝟙 _ := by rw [← G.map_comp, Iso.hom_inv_id, G.map_id]
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom h2) _

/-- **The coform of the pair** has the coefficients of the coform of `V`. -/
theorem pair_coform {V : C} {c : 𝟙_ C ⟶ V ⊗ V} {x : Module.Basis (Fin 2) R (F.obj V)} {s t : R}
    (h : (F.map c).hom ((Functor.LaxMonoidal.ε F).hom (1 : R)) = (Functor.LaxMonoidal.μ F V V).hom
      (s • (x 0 ⊗ₜ[R] x 1) + t • (x 1 ⊗ₜ[R] x 0))) :
    (Functor.OplaxMonoidal.δ (LinTensor.fibre F G) (⟨V, 𝟙_ D⟩ : LinTensor R C D) ⟨V, 𝟙_ D⟩).hom
      (CriticalPoint.transcribed (LinTensor.fibre F G) (⟨V, 𝟙_ D⟩ : LinTensor R C D) (m := 1)
        (pure (X := 𝟙_ (LinTensor R C D)) (Y := (⟨V, 𝟙_ D⟩ : LinTensor R C D) ⊗ ⟨V, 𝟙_ D⟩) c (λ_ (𝟙_ D)).inv)) =
      s • (pairBasis F G x 0 ⊗ₜ[R] pairBasis F G x 1) + t • (pairBasis F G x 1 ⊗ₜ[R] pairBasis F G x 0) := by
  let W : LinTensor R C D := ⟨V, 𝟙_ D⟩
  have alg : ∀ (A B : F.obj (V ⊗ V)) (E : G.obj (𝟙_ D ⊗ 𝟙_ D)),
      (s • A + t • B) ⊗ₜ[R] E = s • (A ⊗ₜ[R] E) + t • (B ⊗ₜ[R] E) := fun A B E => by
    rw [TensorProduct.add_tmul, TensorProduct.smul_tmul', TensorProduct.smul_tmul']
  have hμ : ∀ i j, (Functor.LaxMonoidal.μ (LinTensor.fibre F G) W W).hom
      (pairBasis F G x i ⊗ₜ[R] pairBasis F G x j) = (Functor.LaxMonoidal.μ F V V).hom (x i ⊗ₜ[R] x j) ⊗ₜ[R]
        (Functor.LaxMonoidal.μ G (𝟙_ D) (𝟙_ D)).hom
          ((Functor.LaxMonoidal.ε G).hom (1 : R) ⊗ₜ[R] (Functor.LaxMonoidal.ε G).hom (1 : R)) := fun i j => rfl
  have key : CriticalPoint.transcribed (LinTensor.fibre F G) W (m := 1)
      (pure (X := 𝟙_ (LinTensor R C D)) (Y := W ⊗ W) c (λ_ (𝟙_ D)).inv) =
      (Functor.LaxMonoidal.μ (LinTensor.fibre F G) W W).hom
        (s • (pairBasis F G x 0 ⊗ₜ[R] pairBasis F G x 1) + t • (pairBasis F G x 1 ⊗ₜ[R] pairBasis F G x 0)) := by
    rw [map_add, map_smul, map_smul, hμ, hμ, ← unit_double]
    refine .trans ?_ (alg _ _ _)
    have h' := h
    rw [map_add, map_smul, map_smul] at h'
    exact congrArg (· ⊗ₜ[R] (G.map (λ_ (𝟙_ D)).inv).hom ((Functor.LaxMonoidal.ε G).hom (1 : R))) h'
  rw [key]
  exact LinearMap.congr_fun (congrArg ModuleCat.Hom.hom (Functor.Monoidal.μ_δ (LinTensor.fibre F G) W W)) _

/-- Every state of two copies of `(V, 𝟙)` is a multiple of the coform, if this holds for `V`. -/
theorem pair_state {V : C} {c : 𝟙_ C ⟶ V ⊗ V} (hc : ∀ f : 𝟙_ C ⟶ V ⊗ V, ∃ r : R, f = r • c)
    (hD : ∀ g : 𝟙_ D ⟶ 𝟙_ D, ∃ r : R, g = r • 𝟙 (𝟙_ D))
    (f : 𝟙_ (LinTensor R C D) ⟶ (⟨V, 𝟙_ D⟩ : LinTensor R C D) ⊗ ⟨V, 𝟙_ D⟩) :
    ∃ r : R, f = r • pure (X := 𝟙_ (LinTensor R C D)) (Y := (⟨V, 𝟙_ D⟩ : LinTensor R C D) ⊗ ⟨V, 𝟙_ D⟩)
      c (λ_ (𝟙_ D)).inv := by
  induction f using hom_induction with
  | h0 => exact ⟨0, (zero_smul _ _).symm⟩
  | ha _ _ h h' =>
    obtain ⟨r, rfl⟩ := h
    obtain ⟨r', rfl⟩ := h'
    exact ⟨r + r', (add_smul _ _ _).symm⟩
  | h f g =>
    obtain ⟨r, rfl⟩ := hc f
    obtain ⟨r', h⟩ := hD (g ≫ (λ_ (𝟙_ D)).hom)
    have hg : g = r' • (λ_ (𝟙_ D)).inv := by
      rw [← cancel_mono (λ_ (𝟙_ D)).hom]
      refine h.trans ?_
      rw [Linear.smul_comp, Iso.inv_hom_id]
      rfl
    refine ⟨r * r', ?_⟩
    rw [hg, pure_smul_left, pure_smul_right, smul_smul]

end Pair

section Universe

attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst QuantumUniverse.braidedInst
  QuantumUniverse.balancedInst QuantumUniverse.fibreMonoidal QuantumUniverse.fibreFaithful
  QuantumUniverse.fibreAdditive QuantumUniverse.fibreLinear QuantumObservableUniverse.rigidInst

/-- **The Noether axioms for the universe of a unit `a`.** N0 and N2 hold for every volume form of degree two on its
fundamental object, and N1 holds exactly if the loop value `-(a² + a⁻²)` is not a zero divisor. -/
theorem axioms_strand [Nontrivial R] (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    let P := extendQ (strandTL a) Q
    (∀ S : VolumeForm P.fundamentalObj, S.degree = 2 → Noether.NoetherAxioms P.fibreFunctor S) ∧
      (Noether.HiddenFree P.fundamentalObj ↔ ∀ r : R, r * -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2) = 0 → r = 0) := by
  intro P
  letI := (strandTL a).cat; letI := (strandTL a).pre; letI := (strandTL a).lin; letI := (strandTL a).mon
  letI := (strandTL a).monPre; letI := (strandTL a).monLin; letI := (strandTL a).braided
  letI := (strandTL a).fibreMon; letI := (strandTL a).fibreAdd; letI := (strandTL a).fibreLin
  haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI := MonoidalLinear.ofFaithful (R := R) Q.fibreFunctor
  have hD : ∀ g : 𝟙_ Q.C ⟶ 𝟙_ Q.C, ∃ r : R, g = r • 𝟙 (𝟙_ Q.C) := unit_scalar Q.fibreFunctor
  exact Noether.axioms_of_one_state (LinTensor.fibre (strandTL a).fibre Q.fibreFunctor)
    (e := (strandTL a).cap' Q.C) (c := (strandTL a).cup' Q.C)
    ⟨(strandTL a).snake_left' Q.C, (strandTL a).snake_right' Q.C⟩
    (pair_state (state_TL (R := R)) hD)
    (pair_coform (strandTL a).fibre Q.fibreFunctor (cup_words a rfl))
    ((strandTL a).cup_cap' Q.C (cupH_capH 0))

end Universe

end QOU.StrandUniverse
