import HeckeTemperleyLieb.Common
import HeckeTemperleyLieb.TwBasisField
import HeckeTemperleyLieb.OcneanuTraceAnyRing

/-!
# A concrete model of the `HeckeElement` interface

`QOU.HeckeAlgebra.HeckeElement n` is `EuclideanSpace ℝ (Fin n!)`, and the layer
built on it (`QOU.HeckeAlgebra.MarkovTrace`) carries three opaque data: a
multiplication `heckeMul`, a stabilisation `heckeStab`, and the Riesz weight
`markovTraceWeight` of the Markov trace. Its two former axioms (cyclicity and the
Markov property) were removed, and `markov_axioms_vacuous_of_weight_zero` records
that nothing in that layer forces the trace to be non-zero (bean `qou-k5jt`).

This file shows that the interface has a concrete, non-degenerate model in which
both former axioms are theorems. For real `q`, a unit `qi` and any `z`:

* `heckeEquiv` identifies `H_{m+1} = Hecke ℝ q qi m` with `HeckeElement (m+1)`
  as real vector spaces, through the `T_w` basis of the Iwahori–Hecke algebra
  (`QOU.Hecke.TwBasis.basisTwOfField`) and the rescaling `σ_i ↦ qi⁻¹ σ_i`, which
  is an algebra isomorphism `Hecke K q qi m ≃ IwahoriHecke K (q·qi⁻¹) m`
  (`toIwahori`);
* `modelMul`, `modelStab` and `modelWeight` are the multiplication, the map
  `x ↦ ι(x)·σ_m` and the Riesz weight of the Ocneanu trace
  (`QOU.SchurWeyl.OcneanuTraceAnyRing.tr`) carried across that identification;
* `modelTrace_cyclic`, `modelTrace_markov` and `modelTrace_one` are the two
  former axioms and the normalisation, so `modelWeight_ne_zero`.

No parameter is pinned: the statements hold for every `q`, every unit `qi` and
every `z`. Whether the opaque data of `QOU.HeckeAlgebra.MarkovTrace` should be
replaced by these definitions is a separate decision; nothing here edits them.
-/

namespace QOU.HeckeAlgebra.HeckeElementModel

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion
open QOU.Hecke QOU.Hecke.TwBasis

/-! ## 1. `Hecke K q qi m ≅ IwahoriHecke K (q·qi⁻¹) m` -/

section Iso

variable {K : Type*} [CommRing K] (q : K) (u : Kˣ) (m : ℕ)

/-- The Iwahori parameter `Q = q·qi⁻¹`. -/
def Q : K := q * ↑u⁻¹

theorem u_mul_Q : (u : K) * Q q u = q := by
  simp [Q, mul_left_comm (u : K) q, Units.mul_inv, mul_one]

/-- `σ_i ↦ qi · T_i`. -/
noncomputable def toIwahori : Hecke K q u m →ₐ[K] IwahoriHecke K (Q q u) m :=
  Hecke.lift K q u m (fun i => (u : K) • IwahoriHecke.σ K (Q q u) m i)
    (fun i => by
      have hQ := u_mul_Q q u
      rw [smul_mul_smul_comm, IwahoriHecke.σ_quadratic, smul_add, smul_smul, smul_smul,
        smul_smul]
      congr 1
      · congr 1; linear_combination (u : K) * hQ
      · congr 1; linear_combination (u : K) * hQ)
    (fun i hi => by
      simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
      rw [IwahoriHecke.σ_braid])
    (fun i j h => by
      simp only [smul_mul_smul_comm]
      rw [IwahoriHecke.σ_commute K (Q q u) m i j h])

theorem toIwahori_σ (i : Fin m) :
    toIwahori q u m (Hecke.σ K q u m i) = (u : K) • IwahoriHecke.σ K (Q q u) m i :=
  Hecke.lift_σ _ _ _ _ _ _ _ _ i

/-- The relations of `IwahoriHecke` hold for `qi⁻¹ σ_i` in `Hecke`. -/
theorem ofIwahori_respects :
    ∀ ⦃x y : FreeAlgebra K (Fin m)⦄, QOU.Hecke.HeckeRel K (Q q u) m x y →
      FreeAlgebra.lift K (fun i => ((u⁻¹ : Kˣ) : K) • Hecke.σ K q u m i) x
        = FreeAlgebra.lift K (fun i => ((u⁻¹ : Kˣ) : K) • Hecke.σ K q u m i) y := by
  intro x y h
  cases h with
  | quadratic i =>
      simp only [map_mul, map_add, map_smul, map_one, FreeAlgebra.lift_ι_apply]
      rw [smul_mul_smul_comm, Hecke.σ_quadratic, smul_add, smul_smul, smul_smul, smul_smul]
      have hu : ((u⁻¹ : Kˣ) : K) * (u : K) = 1 := Units.inv_mul u
      congr 1
      · congr 1; simp only [Q]; linear_combination (-((u⁻¹ : Kˣ) : K)) * hu
      · congr 1; simp only [Q]; linear_combination q * ((u⁻¹ : Kˣ) : K) * hu
  | braid i hi =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply]
      simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
      rw [Hecke.σ_braid]
  | commute i j hij =>
      simp only [map_mul, FreeAlgebra.lift_ι_apply]
      simp only [smul_mul_smul_comm]
      rw [Hecke.σ_commute K q u m i j hij]

/-- `T_i ↦ qi⁻¹ · σ_i`. -/
noncomputable def ofIwahori : IwahoriHecke K (Q q u) m →ₐ[K] Hecke K q u m :=
  RingQuot.liftAlgHom K ⟨FreeAlgebra.lift K (fun i => ((u⁻¹ : Kˣ) : K) • Hecke.σ K q u m i),
    ofIwahori_respects q u m⟩

theorem ofIwahori_σ (i : Fin m) :
    ofIwahori q u m (IwahoriHecke.σ K (Q q u) m i) = ((u⁻¹ : Kˣ) : K) • Hecke.σ K q u m i :=
  (RingQuot.liftAlgHom_mkAlgHom_apply K _ (ofIwahori_respects q u m) (FreeAlgebra.ι K i)).trans
    (FreeAlgebra.lift_ι_apply _ i)

/-- Algebra maps out of `IwahoriHecke` are determined by the generators. -/
theorem iwahori_hom_ext {A : Type*} [Semiring A] [Algebra K A]
    {φ ψ : IwahoriHecke K (Q q u) m →ₐ[K] A}
    (h : ∀ i, φ (IwahoriHecke.σ K (Q q u) m i) = ψ (IwahoriHecke.σ K (Q q u) m i)) :
    φ = ψ := by
  have key : φ.comp (IwahoriHecke.mk K (Q q u) m) = ψ.comp (IwahoriHecke.mk K (Q q u) m) := by
    apply FreeAlgebra.hom_ext
    funext i
    first | exact h i | simpa only [Function.comp_apply, AlgHom.comp_apply, IwahoriHecke.mk, IwahoriHecke.σ] using h i
  ext z
  obtain ⟨x, rfl⟩ := RingQuot.mkAlgHom_surjective K (QOU.Hecke.HeckeRel K (Q q u) m) z
  exact AlgHom.congr_fun key x

/-- **`Hecke K q qi m ≃ IwahoriHecke K (q·qi⁻¹) m`** as `K`-algebras. -/
noncomputable def iwahoriEquiv : Hecke K q u m ≃ₐ[K] IwahoriHecke K (Q q u) m :=
  AlgEquiv.ofAlgHom (toIwahori q u m) (ofIwahori q u m)
    (iwahori_hom_ext q u m fun i => by
      rw [AlgHom.comp_apply, ofIwahori_σ, map_smul, toIwahori_σ, smul_smul, Units.inv_mul,
        one_smul, AlgHom.id_apply])
    (Hecke.hom_ext K q u m fun i => by
      rw [AlgHom.comp_apply, toIwahori_σ, map_smul, ofIwahori_σ, smul_smul, Units.mul_inv,
        one_smul, AlgHom.id_apply])

/-- **The `T_w` basis of `Hecke K q qi m`**, over any commutative ring, transported
    from `basisTwOfField` along `iwahoriEquiv`. -/
noncomputable def heckeBasis : Module.Basis (Equiv.Perm (Fin (m + 1))) K (Hecke K q u m) :=
  (basisTwOfField K (Q q u) m).map (iwahoriEquiv q u m).symm.toLinearEquiv

end Iso

/-! ## 2. The identification with `HeckeElement (m+1)` -/

section Model

variable (q : ℝ) (u : ℝˣ) (z : ℝ)

theorem card_perm (m : ℕ) : Fintype.card (Equiv.Perm (Fin (m + 1))) = heckeDim (m + 1) := by
  rw [Fintype.card_perm, Fintype.card_fin, heckeDim]

/-- `H_{m+1} ≃ HeckeElement (m+1)`: coordinates in the `T_w` basis, indexed by
    `Fin (m+1)!` through a fixed enumeration of `S_{m+1}`. -/
noncomputable def heckeEquiv (m : ℕ) : Hecke ℝ q u m ≃ₗ[ℝ] HeckeElement (m + 1) :=
  ((heckeBasis q u m).reindex (Fintype.equivFinOfCardEq (card_perm m))).equivFun.trans
    (EuclideanSpace.equiv (Fin (heckeDim (m + 1))) ℝ).toLinearEquiv.symm

/-- **Multiplication** on `HeckeElement (m+1)`, carried from `H_{m+1}`. -/
noncomputable def modelMul {m : ℕ} (x y : HeckeElement (m + 1)) : HeckeElement (m + 1) :=
  heckeEquiv q u m ((heckeEquiv q u m).symm x * (heckeEquiv q u m).symm y)

/-- **Stabilisation** `x ↦ ι(x) · σ_m`, `HeckeElement (m+1) → HeckeElement (m+2)`. -/
noncomputable def modelStab {m : ℕ} (x : HeckeElement (m + 1)) : HeckeElement (m + 2) :=
  heckeEquiv q u (m + 1)
    (heckeIncl ℝ q u m ((heckeEquiv q u m).symm x) * Hecke.σ ℝ q u (m + 1) (Fin.last m))

/-- The Ocneanu trace as a functional on `HeckeElement (m+1)`. -/
noncomputable def modelTraceL (m : ℕ) : HeckeElement (m + 1) →L[ℝ] ℝ :=
  LinearMap.toContinuousLinearMap
    (OcneanuTraceAnyRing.tr q u z m ∘ₗ (heckeEquiv q u m).symm.toLinearMap)

/-- **The Riesz weight** of the Ocneanu trace: the vector `w` with
    `⟪w, x⟫ = tr(x)`, which is what `markovTraceWeight` stands for. -/
noncomputable def modelWeight (m : ℕ) : HeckeElement (m + 1) :=
  (InnerProductSpace.toDual ℝ (HeckeElement (m + 1))).symm (modelTraceL q u z m)

/-- The trace in the interface's form, `x ↦ ⟪w, x⟫`. -/
noncomputable def modelTrace {m : ℕ} (x : HeckeElement (m + 1)) : ℝ :=
  frobeniusInner (modelWeight q u z m) x

theorem modelTrace_apply {m : ℕ} (x : HeckeElement (m + 1)) :
    modelTrace q u z x = OcneanuTraceAnyRing.tr q u z m ((heckeEquiv q u m).symm x) := by
  unfold modelTrace frobeniusInner modelWeight
  rw [InnerProductSpace.toDual_symm_apply]
  rfl

/-- **Cyclicity** (the former axiom `MarkovTrace_cyclic`), as a theorem. -/
theorem modelTrace_cyclic {m : ℕ} (x y : HeckeElement (m + 1)) :
    modelTrace q u z (modelMul q u x y) = modelTrace q u z (modelMul q u y x) := by
  simp only [modelTrace_apply, modelMul, LinearEquiv.symm_apply_apply]
  exact (OcneanuTraceAnyRing.ocneanuTraceFamily q u z).tr_cyclic m _ _

/-- **The Markov property** (the former axiom `MarkovTrace_markov_axiom`), as a
    theorem: `tr(stab x) = z · tr x`. -/
theorem modelTrace_markov {m : ℕ} (x : HeckeElement (m + 1)) :
    modelTrace q u z (modelStab q u x) = z * modelTrace q u z x := by
  simp only [modelTrace_apply, modelStab, LinearEquiv.symm_apply_apply]
  exact OcneanuTraceAnyRing.tr_markov q u z m _

/-- **Normalisation**: the trace of the unit is `1`. -/
theorem modelTrace_one (m : ℕ) :
    modelTrace q u z (heckeEquiv q u m 1) = 1 := by
  rw [modelTrace_apply, LinearEquiv.symm_apply_apply]
  exact OcneanuTraceAnyRing.tr_one q u z m

/-- **The model is not the degenerate one**: its Riesz weight is non-zero, at every
    level and for every parameter. Contrast `markov_axioms_vacuous_of_weight_zero`. -/
theorem modelWeight_ne_zero (m : ℕ) : modelWeight q u z m ≠ 0 := by
  intro h
  have h1 := modelTrace_one q u z m
  rw [modelTrace, h, frobeniusInner, inner_zero_left] at h1
  exact zero_ne_one h1

/-- **The interface statement, discharged.** The conjunction whose zero-weight form
    is `markov_axioms_vacuous_of_weight_zero`, here for a trace that is non-zero:
    cyclicity against `modelMul`, the Markov property against `modelStab`, and a
    non-zero weight at every level. -/
theorem model_interface :
    (∀ (m : ℕ) (x y : HeckeElement (m + 1)),
        modelTrace q u z (modelMul q u x y) = modelTrace q u z (modelMul q u y x))
      ∧ (∀ (m : ℕ) (x : HeckeElement (m + 1)),
        modelTrace q u z (modelStab q u x) = z * modelTrace q u z x)
      ∧ (∀ m : ℕ, modelWeight q u z m ≠ 0) :=
  ⟨fun _ => modelTrace_cyclic q u z, fun _ => modelTrace_markov q u z,
    modelWeight_ne_zero q u z⟩

end Model

end QOU.HeckeAlgebra.HeckeElementModel
