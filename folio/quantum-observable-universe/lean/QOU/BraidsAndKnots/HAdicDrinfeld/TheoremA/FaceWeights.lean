import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.UniquenessStep
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.PolynomialInverse

/-!
# Total weights and the faces

Bean `qou-0klr`. For `EulerData` on a cocommutative bialgebra, the total weight on `A^{⊗n}` is the sum of `w` over the
legs. Since `w` is a coderivation with `w(1) = 0`, each face `A^{⊗3} → A^{⊗4}` intertwines the total weights
(`face0_wt … face4_wt`), and so do the leg permutations and `id ⊗ id ⊗ ε`.

`WeightedData.ofPolynomials`: hence an inverse of the total weight that is, on each element, a polynomial in the total
weight has every compatibility that the uniqueness proof needs.

Base ring (§7c): an arbitrary commutative ring. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open Polynomial
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

namespace EulerData

variable {D : CasimirData k A} (H : EulerData D.Δ)

theorem w_one : H.w 1 = 0 := by
  rw [← H.conv, map_one, Algebra.TensorProduct.one_def, TensorProduct.map_tmul, LinearMap.mul'_apply,
    H.e_one, zero_mul]

/-- The total weight on `A ⊗ A`. -/
noncomputable def wtot2 : Module.End k (A ⊗[k] A) :=
  TensorProduct.map H.w LinearMap.id + TensorProduct.map LinearMap.id H.w

theorem wtot2_tmul (x y : A) : H.wtot2 (x ⊗ₜ[k] y) = H.w x ⊗ₜ[k] y + x ⊗ₜ[k] H.w y := by
  simp [wtot2]

theorem wtot_tmul (x y z : A) : H.wtot ((x ⊗ₜ[k] y) ⊗ₜ[k] z) =
    (H.w x ⊗ₜ[k] y) ⊗ₜ[k] z + (x ⊗ₜ[k] H.w y) ⊗ₜ[k] z + (x ⊗ₜ[k] y) ⊗ₜ[k] H.w z := by
  simp [wtot]

theorem wtot_tmul' (p : A ⊗[k] A) (z : A) :
    H.wtot (p ⊗ₜ[k] z) = H.wtot2 p ⊗ₜ[k] z + p ⊗ₜ[k] H.w z := by
  induction p using TensorProduct.induction_on with
  | zero => simp
  | tmul x y => rw [wtot_tmul, wtot2_tmul, TensorProduct.add_tmul]
  | add p q hp hq => simp only [TensorProduct.add_tmul, map_add, hp, hq]; abel

/-- The total weight on `A^{⊗4}`. -/
noncomputable def wtot4 : Module.End k (T4 k A) :=
  TensorProduct.map H.wtot LinearMap.id + TensorProduct.map LinearMap.id H.w

theorem wtot4_tmul (f : T3 k A) (z : A) :
    H.wtot4 (f ⊗ₜ[k] z) = H.wtot f ⊗ₜ[k] z + f ⊗ₜ[k] H.w z := by
  rw [wtot4, LinearMap.add_apply, TensorProduct.map_tmul, TensorProduct.map_tmul, LinearMap.id_apply,
    LinearMap.id_apply]

theorem wtot_assoc (x : A) (T : A ⊗[k] A) :
    H.wtot ((Algebra.TensorProduct.assoc k k k A A A).symm (x ⊗ₜ[k] T)) =
      (Algebra.TensorProduct.assoc k k k A A A).symm (H.w x ⊗ₜ[k] T) +
        (Algebra.TensorProduct.assoc k k k A A A).symm (x ⊗ₜ[k] H.wtot2 T) := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | tmul u v => simp [wtot_tmul, wtot2_tmul, TensorProduct.tmul_add, add_assoc]
  | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]; abel

theorem wtot4_assoc (p : A ⊗[k] A) (T : A ⊗[k] A) :
    H.wtot4 ((Algebra.TensorProduct.assoc k k k (A ⊗[k] A) A A).symm (p ⊗ₜ[k] T)) =
      (Algebra.TensorProduct.assoc k k k (A ⊗[k] A) A A).symm (H.wtot2 p ⊗ₜ[k] T) +
        (Algebra.TensorProduct.assoc k k k (A ⊗[k] A) A A).symm (p ⊗ₜ[k] H.wtot2 T) := by
  induction T using TensorProduct.induction_on with
  | zero => simp
  | tmul u v =>
    simp [wtot4_tmul, wtot_tmul', wtot2_tmul, TensorProduct.tmul_add, TensorProduct.add_tmul, add_assoc]
  | add u v hu hv => simp only [TensorProduct.tmul_add, map_add, hu, hv]; abel

theorem comul_w' (a : A) : D.Δ (H.w a) = H.wtot2 (D.Δ a) := by
  rw [H.comul_w, wtot2, LinearMap.add_apply]

theorem face0_wt (f : T3 k A) : D.face0 (H.wtot f) = H.wtot4 (D.face0 f) :=
  ext3 (f := D.face0.toLinearMap ∘ₗ H.wtot) (g := H.wtot4 ∘ₗ D.face0.toLinearMap)
    (fun x y z => by
      simp [CasimirData.face0, omit1, leg23_tmul, wtot_tmul, wtot4_tmul, w_one, TensorProduct.add_tmul]) f

theorem face1_wt (f : T3 k A) : D.face1 (H.wtot f) = H.wtot4 (D.face1 f) :=
  ext3 (f := D.face1.toLinearMap ∘ₗ H.wtot) (g := H.wtot4 ∘ₗ D.face1.toLinearMap)
    (fun x y z => by
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, wtot_tmul, map_add,
        CasimirData.face1, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, comul_w', wtot4_tmul,
        wtot_tmul', wtot2_tmul, TensorProduct.add_tmul]) f

theorem face2_wt (f : T3 k A) : D.face2 (H.wtot f) = H.wtot4 (D.face2 f) :=
  ext3 (f := D.face2.toLinearMap ∘ₗ H.wtot) (g := H.wtot4 ∘ₗ D.face2.toLinearMap)
    (fun x y z => by
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, wtot_tmul, map_add,
        CasimirData.face2, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply,
        AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, AlgHom.coe_ofClass, AlgEquiv.coe_algHom, comul_w', wtot4_tmul, wtot_assoc,
        TensorProduct.add_tmul]) f

theorem face3_wt (f : T3 k A) : D.face3 (H.wtot f) = H.wtot4 (D.face3 f) :=
  ext3 (f := D.face3.toLinearMap ∘ₗ H.wtot) (g := H.wtot4 ∘ₗ D.face3.toLinearMap)
    (fun x y z => by
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, wtot_tmul', map_add,
        CasimirData.face3, Algebra.TensorProduct.map_tmul, AlgHom.id_apply, AlgHom.comp_apply,
        AlgEquiv.toAlgHom_eq_coe, AlgHom.coe_coe, AlgHom.coe_ofClass, AlgEquiv.coe_algHom, comul_w', wtot4_assoc]) f

theorem face4_wt (f : T3 k A) : D.face4 (H.wtot f) = H.wtot4 (D.face4 f) := by
  simp [CasimirData.face4, omit4, wtot4_tmul, w_one]

theorem tau12_wt (f : T3 k A) : tau12 (H.wtot f) = H.wtot (tau12 f) :=
  ext3 (f := (tau12 : T3 k A →ₐ[k] T3 k A).toLinearMap ∘ₗ H.wtot)
    (g := H.wtot ∘ₗ (tau12 : T3 k A →ₐ[k] T3 k A).toLinearMap)
    (fun x y z => by simp [wtot_tmul]; abel) f

theorem tau23_wt (f : T3 k A) : tau23 (H.wtot f) = H.wtot (tau23 f) :=
  ext3 (f := (tau23 : T3 k A →ₐ[k] T3 k A).toLinearMap ∘ₗ H.wtot)
    (g := H.wtot ∘ₗ (tau23 : T3 k A →ₐ[k] T3 k A).toLinearMap)
    (fun x y z => by simp [wtot_tmul]; abel) f

theorem rightCounit_wt {ε : A →ₐ[k] k} (hw : ∀ a, ε (H.w a) = 0) (f : T3 k A) :
    rightCounit ε (H.wtot f) = H.wtot2 (rightCounit ε f) :=
  ext3 (f := (rightCounit ε).toLinearMap ∘ₗ H.wtot) (g := H.wtot2 ∘ₗ (rightCounit ε).toLinearMap)
    (fun x y z => by simp [wtot_tmul', hw]) f

end EulerData

/-- **`WeightedData` from an inverse weight that is locally a polynomial in the total weight.** -/
noncomputable def WeightedData.ofPolynomials {D : CasimirData k A} {ε : A →ₐ[k] k} (H : EulerData D.Δ)
    (winv : T3 k A →ₗ[k] T3 k A) (counit_e : ∀ a, ε (H.e a) = 0) (counit_w : ∀ a, ε (H.w a) = 0)
    (wtot_winv : ∀ f, midCounit ε f = 0 → H.wtot (winv f) = f)
    (poly : ∀ f g, ∃ Q : k[X], winv f = aeval (H.wtot : Module.End k (T3 k A)) Q f ∧
      winv g = aeval (H.wtot : Module.End k (T3 k A)) Q g)
    (invariant : ∀ f, (∀ a, Commute f (D.coprod3 a)) → ∀ a, Commute (H.s (winv f)) (D.Δ a)) :
    WeightedData D ε where
  toEulerData := H
  winv := winv
  counit_e := counit_e
  wtot_winv := wtot_winv
  winv_tau12 f := by
    obtain ⟨Q, h, h'⟩ := poly f (tau12 f)
    rw [h, h']; exact aeval_intertwine (tau12 : T3 k A →ₐ[k] T3 k A).toLinearMap H.tau12_wt Q f
  winv_tau23 f := by
    obtain ⟨Q, h, h'⟩ := poly f (tau23 f)
    rw [h, h']; exact aeval_intertwine (tau23 : T3 k A →ₐ[k] T3 k A).toLinearMap H.tau23_wt Q f
  winv_face f := by
    obtain ⟨Q, h, -⟩ := poly f f
    rw [h]
    exact ⟨aeval H.wtot4 Q, aeval_intertwine D.face0.toLinearMap H.face0_wt Q f,
      aeval_intertwine D.face1.toLinearMap H.face1_wt Q f,
      aeval_intertwine D.face2.toLinearMap H.face2_wt Q f,
      aeval_intertwine D.face3.toLinearMap H.face3_wt Q f,
      aeval_intertwine D.face4.toLinearMap H.face4_wt Q f⟩
  winv_right f hf := by
    obtain ⟨Q, h, -⟩ := poly f f
    have := aeval_intertwine (rightCounit ε).toLinearMap (H.rightCounit_wt counit_w) Q f
    simp only [AlgHom.toLinearMap_apply] at this
    rw [h, this, hf, map_zero]
  invariant := invariant

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
