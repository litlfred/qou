import QOU.BraidsAndKnots.HAdicDrinfeld.FormCasimir
import QOU.BraidsAndKnots.HAdicDrinfeld.ModuleDeformation
import QOU.BraidsAndKnots.AssociatorLaws.StrandOrthogonal

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Drinfeld's braids for `so(N)` and `sp(N)` satisfy the BMW relations

Bean `qou-kzjb`. Let `B` be a symmetric (`s = 1`) or alternating (`s = −1`) form on a `k`-module `V`
with dual families `e`, `f` (`FormDual`), and `so(B)` its Lie algebra. In the h-adic Drinfeld category
of `so(B)`, for every formal associator, `V` is its own dual, and on `V^{⊗(n+1)}` the crossings and the
corrected cups and caps satisfy the relations of the Birman–Murakami–Wenzl algebra.

* `formPairing`: `V` is its own dual in the symmetric category of representations.
* `IsBMWObject`: `V` carries the Birman–Murakami–Wenzl relations with given parameters, on all its
  tensor powers.
* `isBMWRep_form`: **the theorem**, for every loop value `∑ B(e_i, f_i)` with `δ₀` and `1 + δ₀`
  invertible.
* `isBMWRep_orthogonal`, `isBMWRep_symplectic`: a free module `V` of rank `d ≠ 0`, with a symmetric form,
  or with an alternating one and `d ≠ 1`, that represents every functional. The invariant tensor acts
  by `P − s Q`, and `z = E(c) − E(−c)`, `r = E(c (1 − d))` for `so(d)`, `r = −E(−c (1 + d))` for
  `sp(d)`.

The associator is arbitrary and no monodromy is computed.

Base ring (§7c): an arbitrary commutative `ℚ`-algebra `k`, with `c ^ N = 0`. Sorry-free.

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2–3
-- Ref: [birmanwenzl1989] Trans. Amer. Math. Soc. 313 (1989) 249–273
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

open CategoryTheory MonoidalCategory
open QOU.BraidsAndKnots.RationalAssociator QOU.KohnoBCD
open QOU.KZ.AssociatorLaws (Deformed multiples NilIdeal isBMWRep_drinfeld)
open QOU.HeckeTemperleyLieb.BraidedTensorPowerAction
open scoped TensorProduct

universe u

/-- The counit of a Casimir datum on an enveloping algebra kills the Lie algebra. -/
theorem CounitData.ε_ι {k L : Type*} [CommRing k] [LieRing L] [LieAlgebra k L] {t : L ⊗[k] L}
    {hs : TensorProduct.comm k L L t = t} {ht : ∀ x : L, ⁅x, t⁆ = 0} (U : CounitData (ofLie t hs ht))
    (x : L) : U.ε (UniversalEnvelopingAlgebra.ι k x) = 0 := by
  have h := U.counit_left (UniversalEnvelopingAlgebra.ι k x)
  change Algebra.TensorProduct.lid k _ (Algebra.TensorProduct.map U.ε (AlgHom.id k _)
    (comul k L (UniversalEnvelopingAlgebra.ι k x))) = _ at h
  rw [comul_ι, map_add, map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul,
    map_one, Algebra.TensorProduct.lid_tmul, Algebra.TensorProduct.lid_tmul, map_one, one_smul,
    AlgHom.id_apply, add_eq_right] at h
  have := congrArg (counit k L) h
  rwa [map_smul, map_one, map_zero, smul_eq_mul, mul_one] at this

namespace Rep

section Pairing

variable {k V : Type u} {ι : Type*} [CommRing k] [AddCommGroup V] [Module k V] [Fintype ι]
  {B : LinearMap.BilinForm k V} {s : k} {e f : ι → V} (H : FormDual B s e f) {c : k}
  (U : CounitData (formData H c))

/-- The action of an element of the Lie algebra on `V ⊗ V`. -/
theorem formRep_tensor_ι (x : skewAdjointLieSubalgebra B) :
    (tensorObj (formRep H c) (formRep H c)).ρ (UniversalEnvelopingAlgebra.ι k x) =
      TensorProduct.map (x : Module.End k V) LinearMap.id +
        TensorProduct.map LinearMap.id (x : Module.End k V) := by
  rw [tensorObj_ρ]
  change pairAction _ _ (comul k _ (UniversalEnvelopingAlgebra.ι k x)) = _
  rw [comul_ι, map_add, pairAction_tmul, pairAction_tmul, formRep_ι, map_one]
  rfl

variable [Algebra ℚ k]
  [Algebra ℚ (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
  [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]

theorem unit_ι (x : skewAdjointLieSubalgebra B) :
    (unit U).ρ (UniversalEnvelopingAlgebra.ι k x) = 0 :=
  LinearMap.ext fun (r : k) => by
    rw [unit_ρ_apply, CounitData.ε_ι U x, zero_mul]; rfl

/-- The cap: the form. -/
noncomputable def formCap : tensorObj (formRep H c) (formRep H c) ⟶ unit U :=
  ⟨TensorProduct.lift B, intertwine_of_ι _ _ _ fun x => by
    have hx := (skew_iff _).1 x.2
    rw [formRep_tensor_ι, unit_ι]
    refine TensorProduct.ext' fun (v w : V) => ?_
    change TensorProduct.lift B (((x : Module.End k V) v) ⊗ₜ[k] w + v ⊗ₜ[k] ((x : Module.End k V) w)) = 0
    rw [map_add, TensorProduct.lift.tmul, TensorProduct.lift.tmul, hx, neg_add_cancel]⟩

/-- The cup: `∑ e_i ⊗ f_i`. -/
noncomputable def formCup : unit U ⟶ tensorObj (formRep H c) (formRep H c) :=
  ⟨(LinearMap.toSpanSingleton k (V ⊗[k] V) (cupVector e f)), intertwine_of_ι _ _ _ fun x => by
    have hx := (skew_iff _).1 x.2
    rw [formRep_tensor_ι, unit_ι]
    refine LinearMap.ext_ring ?_
    change LinearMap.toSpanSingleton k (V ⊗[k] V) (cupVector e f) 0 =
      (TensorProduct.map (x : Module.End k V) LinearMap.id +
        TensorProduct.map LinearMap.id (x : Module.End k V) : V ⊗[k] V →ₗ[k] V ⊗[k] V)
          (LinearMap.toSpanSingleton k (V ⊗[k] V) (cupVector e f) 1)
    rw [map_zero, LinearMap.toSpanSingleton_apply, one_smul, LinearMap.add_apply, cupVector, map_sum,
      map_sum]
    exact (H.sum_skew (TensorProduct.mk k V V) hx).symm⟩

/-- The vector representation, as an object of the symmetric category. -/
noncomputable abbrev formObj : Plain (formData H c) U := formRep H c

/-- The cup `∑ e_i ⊗ f_i` in the symmetric category. -/
noncomputable def cup : 𝟙_ (Plain (formData H c) U) ⟶ formObj H U ⊗ formObj H U := formCup H U

/-- The cap `B` in the symmetric category. -/
noncomputable def cap : formObj H U ⊗ formObj H U ⟶ 𝟙_ (Plain (formData H c) U) := formCap H U

/-- Every endomorphism of the unit object is a scalar. -/
theorem unit_end (g : 𝟙_ (Plain (formData H c) U) ⟶ 𝟙_ (Plain (formData H c) U)) :
    ∃ a : k, g = a • 𝟙 _ := by
  let g' : k →ₗ[k] k := g.f
  refine ⟨g' 1, hom_ext (?_ : g' = g' 1 • LinearMap.id)⟩
  exact LinearMap.ext_ring (by simp)

/-- **The vector representation is its own dual.** -/
noncomputable def formPairing : ExactPairing (formObj H U) (formObj H U) where
  coevaluation' := cup H U
  evaluation' := cap H U
  coevaluation_evaluation' := by
    refine hom_ext (TensorProduct.ext' fun (x : V) (r : k) => ?_)
    have h1 : ∀ w : V ⊗[k] (V ⊗[k] V),
        (α_ (formObj H U) (formObj H U) (formObj H U)).inv.f w =
          (TensorProduct.assoc k V V V).symm w := fun w => by
      have h2 := LinearMap.congr_fun (congrArg Hom.f
        (α_ (formObj H U) (formObj H U) (formObj H U)).hom_inv_id) ((TensorProduct.assoc k V V V).symm w)
      have h3 := LinearMap.congr_fun (Plain.associator_f U (formObj H U) (formObj H U) (formObj H U))
        ((TensorProduct.assoc k V V V).symm w)
      exact (congrArg _ (h3.trans ((TensorProduct.assoc k V V V).apply_symm_apply w))).symm.trans h2
    change TensorProduct.map (TensorProduct.lift B) LinearMap.id
      ((α_ (formObj H U) (formObj H U) (formObj H U)).inv.f
        (x ⊗ₜ[k] (r • cupVector (k := k) e f))) =
      (TensorProduct.lid k V).symm (TensorProduct.rid k V (x ⊗ₜ[k] r))
    rw [h1, cupVector, Finset.smul_sum, TensorProduct.tmul_sum, map_sum, map_sum,
      TensorProduct.rid_tmul, TensorProduct.lid_symm_apply]
    conv_rhs => rw [← H.dual_right x, Finset.smul_sum, TensorProduct.tmul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [TensorProduct.tmul_smul (R := k) (M := V) (N := V ⊗[k] V), map_smul, map_smul,
      TensorProduct.assoc_symm_tmul,
      TensorProduct.map_tmul, TensorProduct.lift.tmul, LinearMap.id_apply, TensorProduct.tmul_smul,
      ← TensorProduct.smul_tmul, smul_eq_mul, mul_one]
  evaluation_coevaluation' := by
    refine hom_ext (TensorProduct.ext' fun (r : k) (x : V) => ?_)
    change TensorProduct.map LinearMap.id (TensorProduct.lift B)
      ((α_ (formObj H U) (formObj H U) (formObj H U)).hom.f
        ((r • cupVector (k := k) e f) ⊗ₜ[k] x)) =
      (TensorProduct.rid k V).symm (TensorProduct.lid k V (r ⊗ₜ[k] x))
    rw [Plain.associator_f]
    change TensorProduct.map LinearMap.id (TensorProduct.lift B) (TensorProduct.assoc k V V V _) = _
    rw [cupVector, Finset.smul_sum, TensorProduct.sum_tmul, map_sum, map_sum,
      TensorProduct.lid_tmul, TensorProduct.rid_symm_apply]
    conv_rhs => rw [← H.dual x, Finset.smul_sum, TensorProduct.sum_tmul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← TensorProduct.smul_tmul', map_smul, map_smul, TensorProduct.assoc_tmul,
      TensorProduct.map_tmul, TensorProduct.lift.tmul, LinearMap.id_apply, ← TensorProduct.smul_tmul',
      TensorProduct.smul_tmul, smul_eq_mul, mul_one]

theorem formPairing_loop :
    cup H U ≫ cap H U = (∑ i, B (e i) (f i)) • 𝟙 _ := by
  refine hom_ext (LinearMap.ext_ring ?_)
  change TensorProduct.lift B ((1 : k) • cupVector e f) = (∑ i, B (e i) (f i)) • (1 : k)
  rw [one_smul, cupVector, map_sum, smul_eq_mul, mul_one]
  rfl

theorem formCup_braiding :
    cup H U ≫ (β_ (formObj H U) (formObj H U)).hom = s • cup H U := by
  refine hom_ext (LinearMap.ext_ring ?_)
  change (β_ (formObj H U) (formObj H U)).hom.f ((1 : k) • cupVector (k := k) e f) =
    s • ((1 : k) • cupVector (k := k) e f)
  rw [Plain.braiding_f]
  change TensorProduct.comm k V V _ = _
  rw [one_smul, cupVector, map_sum]
  exact H.sum_flip (TensorProduct.mk k V V)

theorem infBraiding_form : ((infBraiding U).t (formObj H U) (formObj H U)).asHom =
      (-(2 * c)) • ((β_ (formObj H U) (formObj H U)).hom - s • (cap H U ≫ cup H U)) := by
  refine hom_ext ((formRep_t H c).trans ?_)
  change _ = (-(2 * c)) • ((β_ (formObj H U) (formObj H U)).hom.f -
    s • ((cup H U).f ∘ₗ (cap H U).f))
  rw [Plain.braiding_f]
  rfl

end Pairing

section Main

variable {k V : Type u} {ι : Type*} [CommRing k] [AddCommGroup V] [Module k V] [Fintype ι]
  {B : LinearMap.BilinForm k V} {s : k} {e f : ι → V} [Algebra ℚ k]
  [Algebra ℚ (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
  [IsScalarTower ℚ k (UniversalEnvelopingAlgebra k (skewAdjointLieSubalgebra B))]
  (H : FormDual B s e f) {c : k}

/-- The vector representation carries, in the Drinfeld category, the relations of the
Birman–Murakami–Wenzl algebra with parameters `z`, `r`, `δ`: there is a self-duality `D` of `V` in that
category, with the cup `∑ e_i ⊗ f_i` and a cap `≡ B` modulo the scale, such that the crossings and the
cups and caps on `V^{⊗(n+1)}` satisfy the relations, for every `n`. -/
def IsBMWObject (P : BraidData (formData H c)) (z : k) (r : kˣ) (δ : k) : Prop :=
  ∃ D : ExactPairing (C := Deformed (deformation P)) (formObj H P.U) (formObj H P.U),
    (show 𝟙_ (Plain (formData H c) P.U) ⟶ formObj H P.U ⊗ formObj H P.U from D.coevaluation') =
      cup H P.U ∧
    (show formObj H P.U ⊗ formObj H P.U ⟶ 𝟙_ (Plain (formData H c) P.U) from D.evaluation') -
      cap H P.U ∈ (NilIdeal.ofNilpotent (Plain (formData H c) P.U) P.c ⟨P.N, P.hc⟩).J _ _ ∧
    ∀ n : ℕ, IsBMWRep (K := k)
      (A := End (strandPow (C := Deformed (deformation P)) (formObj H P.U) (n + 1)))
      n z r ((r⁻¹ : kˣ) : k) δ (crossing (C := Deformed (deformation P)) (formObj H P.U) n)
      (@capCupAt (Deformed (deformation P)) _ _ (formObj H P.U) D n)

/-- **Drinfeld's braids on the vector representation of `so(B)` satisfy the BMW relations**, for every
formal associator and every number of strands. The invariant tensor acts on `V ⊗ V` by
`−2c (P − s Q)`, the scale is `P.c`, and the loop is `δ ≡ ∑ B(e_i, f_i)` modulo the scale. -/
theorem isBMWRep_form (P : BraidData (formData H c)) (h0 : IsUnit (∑ i, B (e i) (f i)))
    (h1 : IsUnit (1 + ∑ i, B (e i) (f i))) :
    ∃ (r : kˣ) (δ : k),
      (r : k) = s * eval (P.c * (-(2 * c) * (s * (1 - ∑ i, B (e i) (f i))))) 0 P.E ∧
      δ - ∑ i, B (e i) (f i) ∈ multiples k P.c ∧
      IsBMWObject H P (eval (P.c * -(2 * c)) 0 P.E - eval (-(P.c * -(2 * c))) 0 P.E) r δ := by
  letI := formPairing H P.U
  obtain ⟨D, r, δ, hr, hδ, h1, h2, h⟩ := isBMWRep_drinfeld P.hE P.assoc (infBraiding P.U) P.hc (X := formObj H P.U) (s := s)
    (l := -(2 * c)) H.sq (formCup_braiding H P.U) (formPairing_loop H P.U) h0 h1
    (unit_end H P.U) (infBraiding_form H P.U)
  exact ⟨r, δ, hr, hδ, D, h1, h2, h⟩

/-- **The orthogonal case.** `V` is free of rank `d ≠ 0`, with a symmetric form that represents every
functional. The invariant tensor acts by `P − Q`. The Birman–Murakami–Wenzl parameters are
`z = E(c) − E(−c)`, `r = E(c (1 − d))` and `δ ≡ d`. -/
theorem isBMWRep_orthogonal (b : Module.Basis ι k V) (hB : ∀ x y, B x y = B y x)
    (hs : Function.Surjective B) [Nonempty ι] :
    ∃ (f : ι → V) (H : FormDual B 1 b f), ∀ P : BraidData (formData H (algebraMap ℚ k (-1 / 2))),
      ∃ (r : kˣ) (δ : k), (r : k) = eval (P.c * (1 - Fintype.card ι)) 0 P.E ∧
        δ - Fintype.card ι ∈ multiples k P.c ∧
        IsBMWObject H P (eval P.c 0 P.E - eval (-P.c) 0 P.E) r δ := by
  obtain ⟨f, H, hl⟩ := exists_dual (s := (1 : k)) (one_mul 1) (fun x y => by rw [one_mul, hB]) b hs
  refine ⟨f, H, fun P => ?_⟩
  have hn : ∀ q : ℚ, q ≠ 0 → IsUnit (algebraMap ℚ k q) := fun q h => (IsUnit.mk0 q h).map _
  obtain ⟨r, δ, hr, hδ, h⟩ := isBMWRep_form H P
    (by rw [hl, one_mul]; simpa using hn (Fintype.card ι) (by simp))
    (by rw [hl, one_mul]; simpa using hn (1 + Fintype.card ι) (by positivity))
  have hc : -(2 * algebraMap ℚ k (-1 / 2)) = 1 := by
    rw [← map_ofNat (algebraMap ℚ k) 2, ← map_mul, ← map_neg, ← map_one (algebraMap ℚ k)]
    norm_num
  rw [hc, mul_one] at h
  rw [hc, hl, one_mul, one_mul, one_mul, one_mul] at hr
  rw [hl, one_mul] at hδ
  exact ⟨r, δ, hr, hδ, h⟩

/-- **The symplectic case.** `V` is free of rank `d ≠ 0, 1`, with a form `B(x, y) = −B(y, x)` that
represents every functional. The invariant tensor acts by `P + Q`. The Birman–Murakami–Wenzl
parameters are `z = E(c) − E(−c)`, `r = −E(−c (1 + d))` and `δ ≡ −d`. -/
theorem isBMWRep_symplectic (b : Module.Basis ι k V) (hB : ∀ x y, B x y = -B y x)
    (hs : Function.Surjective B) [Nontrivial ι] :
    ∃ (f : ι → V) (H : FormDual B (-1) b f),
      ∀ P : BraidData (formData H (algebraMap ℚ k (-1 / 2))),
      ∃ (r : kˣ) (δ : k), (r : k) = -eval (-(P.c * (1 + Fintype.card ι))) 0 P.E ∧
        δ + Fintype.card ι ∈ multiples k P.c ∧
        IsBMWObject H P (eval P.c 0 P.E - eval (-P.c) 0 P.E) r δ := by
  obtain ⟨f, H, hl⟩ := exists_dual (s := (-1 : k)) (by ring) (fun x y => by rw [neg_one_mul, hB]) b hs
  refine ⟨f, H, fun P => ?_⟩
  have hn : ∀ q : ℚ, q ≠ 0 → IsUnit (algebraMap ℚ k q) := fun q h => (IsUnit.mk0 q h).map _
  have h2 : (1 : ℚ) < Fintype.card ι := by exact_mod_cast Fintype.one_lt_card
  obtain ⟨r, δ, hr, hδ, h⟩ := isBMWRep_form H P
    (by rw [hl, neg_one_mul]; simpa using hn (Fintype.card ι) (by linarith))
    (by rw [hl, neg_one_mul]; simpa [sub_eq_add_neg] using hn (1 - Fintype.card ι) (by linarith))
  have hc : -(2 * algebraMap ℚ k (-1 / 2)) = 1 := by
    rw [← map_ofNat (algebraMap ℚ k) 2, ← map_mul, ← map_neg, ← map_one (algebraMap ℚ k)]
    norm_num
  rw [hc, mul_one] at h
  rw [hc, hl, neg_one_mul, neg_one_mul, neg_one_mul, one_mul, sub_neg_eq_add, mul_neg] at hr
  rw [hl, neg_one_mul, sub_neg_eq_add] at hδ
  exact ⟨r, δ, hr, hδ, h⟩

end Main

end Rep

end QOU.BraidsAndKnots.HAdicDrinfeld
