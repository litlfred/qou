import QOU.StandardModel.RankTwoProductFormGlue
import QOU.StandardModel.RankTwoColourJunction.DeligneFactor
import Mathlib.LinearAlgebra.DirectSum.Finsupp

/-!
# Transport for the Deligne-factor property of the intended gauge families

Bean `qou-ijqk`, last link. `RankTwoColourIsDeligneFactor` is stated on tensor products of
modules; `RankTwoProductFormGlue.gauge_crossing_product_form` is stated on function spaces
`VV × WW → R`. This module transports the second to the first.

* `funTensor X Y : (X → R) ⊗ (Y → R) ≃ₗ (X × Y → R)`, with `u ⊗ v ↦ (x, y) ↦ u x * v y`.
* `eV`, `eW`: the two-strand flavour and colour spaces as function spaces `VV → R`, `WW → R`.
* `e2`: two quark strands `(V ⊗ W) ⊗ (V ⊗ W)` as `VV × WW → R`.
* `e3`: three quark strands `((V ⊗ W) ⊗ (V ⊗ W)) ⊗ (V ⊗ W)` as `T3 2 × T3 3 → R`.
* `conj_e2_productCrossing`: `X ⊗ Y` on the quark strands becomes `otens X Y`.
* `conj_e3_rTensor`, `conj_e3_lTensor`: the two strand placements of the class's `YangBaxter`
  become the placements `E12`, `E23` of the model.
* `flavourGauge q qi`, `colourGauge p pi`: the `gl₂` generators `K ⊗ K`, `ΔE` and the `gl₃`
  generators `L₀`, `L₁`, `ΔE₁`, `ΔE₂`, carried to the tensor-product spaces.

Everything here is over a commutative ring. The class itself is proved for the two families over
every integral domain in `RankOneSplit.deligneFactor_intended_of_domain`.

-- Ref: [jimbo1986] Jimbo (1986), Lett. Math. Phys. 11, 247-252
-/

namespace QOU.StandardModel.RankTwoColourJunction

open TensorProduct QOU.StandardModel.GaugeCommutantOperatorTensor QOU.StandardModel.GaugeCommutantTensor
  QOU.StandardModel.RankTwoProductFormGlue QOU.StandardModel.RankTwoProductFormModel
open QOU.StandardModel.GaugeCommutantHighestWeight (VV WW mG mH mK mE mL mE₁ mE₂)

section Generic

variable {R : Type*} [CommRing R]

/-- `(X → R) ⊗ (Y → R) ≃ (X × Y → R)`. -/
noncomputable def funTensor (X Y : Type*) [Fintype X] [Fintype Y] :
    (X → R) ⊗[R] (Y → R) ≃ₗ[R] (X × Y → R) :=
  TensorProduct.congr (Finsupp.linearEquivFunOnFinite R R X).symm
      (Finsupp.linearEquivFunOnFinite R R Y).symm ≪≫ₗ
    finsuppTensorFinsupp' R X Y ≪≫ₗ Finsupp.linearEquivFunOnFinite R R (X × Y)

theorem funTensor_tmul {X Y : Type*} [Fintype X] [Fintype Y] (u : X → R) (v : Y → R)
    (z : X × Y) : funTensor X Y (u ⊗ₜ v) z = u z.1 * v z.2 := by
  simp only [funTensor, LinearEquiv.trans_apply, TensorProduct.congr_tmul,
    Finsupp.linearEquivFunOnFinite_apply]
  rw [finsuppTensorFinsupp'_apply_apply]; rfl

/-- `T ⊗ U` on a product vector acts factor by factor. -/
theorem otens_prod {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (T : Module.End R (α → R)) (U : Module.End R (β → R)) (f : α → R) (g : β → R) :
    otens T U (fun z => f z.1 * g z.2) = fun z => T f z.1 * U g z.2 := by
  funext z
  obtain ⟨a, b⟩ := z
  rw [otens_apply]
  have h1 : (fun a' => U (fun b' => f a' * g b') b) = U g b • f := by
    funext a'
    have e : (fun b' => f a' * g b') = f a' • g := rfl
    rw [e, map_smul, Pi.smul_apply, smul_eq_mul, Pi.smul_apply, smul_eq_mul, mul_comm]
  rw [h1, map_smul, Pi.smul_apply, smul_eq_mul, mul_comm]

/-- `otens` of two two-term combinations, expanded. -/
theorem otens_expand {α β : Type*} [Fintype α] [Fintype β] [DecidableEq α] [DecidableEq β]
    (g : Module.End R (α → R)) (h : Module.End R (β → R)) (x₁ x₂ y₁ y₂ : R) :
    otens (x₁ • 1 + x₂ • g) (y₁ • 1 + y₂ • h) =
      (x₁ * y₁) • otens 1 1 + (x₁ * y₂) • otens 1 h + (x₂ * y₁) • otens g 1 +
        (x₂ * y₂) • otens g h := by
  simp only [otens, ← kop_smul, ← kop_add]
  congr 1
  funext a b
  simp only [ktens, kerOf_add, kerOf_smul, Pi.add_apply, Pi.smul_apply, smul_eq_mul]
  ring

end Generic

section Carriers

variable (R : Type*) [CommRing R]

/-- The colour fibre `W = R³`. -/
abbrev Colour := Fin 3 → R

/-- One quark strand `U = V ⊗ W`. -/
abbrev Strand := Fibre R ⊗[R] Colour R

/-- Two flavour strands `V ⊗ V` as functions on `VV`. -/
noncomputable def eV : (Fibre R ⊗[R] Fibre R) ≃ₗ[R] (VV → R) := funTensor (Fin 2) (Fin 2)

/-- Two colour strands `W ⊗ W` as functions on `WW`. -/
noncomputable def eW : (Colour R ⊗[R] Colour R) ≃ₗ[R] (WW → R) := funTensor (Fin 3) (Fin 3)

/-- One quark strand as functions on `Fin 2 × Fin 3`. -/
noncomputable def e1 : Strand R ≃ₗ[R] (Fin 2 × Fin 3 → R) := funTensor (Fin 2) (Fin 3)

/-- Regrouping the indices of two quark strands. -/
def idx2 : VV × WW ≃ (Fin 2 × Fin 3) × (Fin 2 × Fin 3) where
  toFun z := ((z.1.1, z.2.1), (z.1.2, z.2.2))
  invFun y := ((y.1.1, y.2.1), (y.1.2, y.2.2))
  left_inv _ := rfl
  right_inv _ := rfl

/-- Regrouping the indices of three quark strands. -/
def idx3 : T3 2 × T3 3 ≃ (VV × WW) × (Fin 2 × Fin 3) where
  toFun z := (((z.1.1, z.1.2.1), (z.2.1, z.2.2.1)), (z.1.2.2, z.2.2.2))
  invFun y := ((y.1.1.1, y.1.1.2, y.2.1), (y.1.2.1, y.1.2.2, y.2.2))
  left_inv _ := rfl
  right_inv _ := rfl

/-- Two quark strands `(V ⊗ W) ⊗ (V ⊗ W)` as functions on `VV × WW`. -/
noncomputable def e2 : (Strand R ⊗[R] Strand R) ≃ₗ[R] (VV × WW → R) :=
  TensorProduct.congr (e1 R) (e1 R) ≪≫ₗ funTensor _ _ ≪≫ₗ LinearEquiv.funCongrLeft R R (idx2)

/-- Three quark strands `((V ⊗ W) ⊗ (V ⊗ W)) ⊗ (V ⊗ W)` as functions on `T3 2 × T3 3`. -/
noncomputable def e3 : ((Strand R ⊗[R] Strand R) ⊗[R] Strand R) ≃ₗ[R] (T3 2 × T3 3 → R) :=
  TensorProduct.congr (e2 R) (e1 R) ≪≫ₗ funTensor _ _ ≪≫ₗ LinearEquiv.funCongrLeft R R (idx3)

end Carriers

section Transport

variable {R : Type*} [CommRing R]

theorem e1_tmul (u : Fibre R) (w : Colour R) (z : Fin 2 × Fin 3) :
    e1 R (u ⊗ₜ w) z = u z.1 * w z.2 := funTensor_tmul u w z

theorem e2_tmul (m m' : Strand R) (z : VV × WW) :
    e2 R (m ⊗ₜ m') z = e1 R m (z.1.1, z.2.1) * e1 R m' (z.1.2, z.2.2) := by
  simp only [e2, LinearEquiv.trans_apply, TensorProduct.congr_tmul,
    LinearEquiv.funCongrLeft_apply, LinearMap.funLeft_apply]
  rw [funTensor_tmul]; rfl

theorem e3_tmul (t : Strand R ⊗[R] Strand R) (m : Strand R) (z : T3 2 × T3 3) :
    e3 R (t ⊗ₜ m) z =
      e2 R t ((z.1.1, z.1.2.1), (z.2.1, z.2.2.1)) * e1 R m (z.1.2.2, z.2.2.2) := by
  simp only [e3, LinearEquiv.trans_apply, TensorProduct.congr_tmul,
    LinearEquiv.funCongrLeft_apply, LinearMap.funLeft_apply]
  rw [funTensor_tmul]; rfl

theorem e3_assoc_symm (m : Strand R) (t : Strand R ⊗[R] Strand R) (z : T3 2 × T3 3) :
    e3 R ((TensorProduct.assoc R (Strand R) (Strand R) (Strand R)).symm (m ⊗ₜ t)) z =
      e1 R m (z.1.1, z.2.1) * e2 R t ((z.1.2.1, z.1.2.2), (z.2.2.1, z.2.2.2)) := by
  induction t using TensorProduct.induction_on with
  | zero => simp
  | tmul m₂ m₃ =>
    rw [TensorProduct.assoc_symm_tmul, e3_tmul, e2_tmul, e2_tmul]
    ring
  | add s t hs ht =>
    rw [tmul_add, map_add, map_add, Pi.add_apply, hs, ht, map_add, Pi.add_apply, mul_add]

theorem e2_shuffle_symm (s : Fibre R ⊗[R] Fibre R) (t : Colour R ⊗[R] Colour R) (z : VV × WW) :
    e2 R ((shuffle R (Colour R)).symm (s ⊗ₜ t)) z = eV R s z.1 * eW R t z.2 := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | add s s' hs hs' =>
    rw [add_tmul, map_add, map_add, Pi.add_apply, hs, hs', map_add, Pi.add_apply, add_mul]
  | tmul u u' =>
    induction t using TensorProduct.induction_on with
    | zero => simp
    | add t t' ht ht' =>
      rw [tmul_add, map_add, map_add, Pi.add_apply, ht, ht', map_add, Pi.add_apply, mul_add]
    | tmul w w' =>
      simp only [shuffle, tensorTensorTensorComm_symm, tensorTensorTensorComm_tmul]
      rw [e2_tmul, e1_tmul, e1_tmul, eV, eW, funTensor_tmul, funTensor_tmul]
      ring

theorem e2_tmul_tmul (u u' : Fibre R) (w w' : Colour R) (z : VV × WW) :
    e2 R ((u ⊗ₜ w) ⊗ₜ (u' ⊗ₜ w')) z = eV R (u ⊗ₜ u') z.1 * eW R (w ⊗ₜ w') z.2 := by
  rw [← e2_shuffle_symm]
  simp only [shuffle, tensorTensorTensorComm_symm, tensorTensorTensorComm_tmul]

theorem conj_mul {M N : Type*} [AddCommMonoid M] [Module R M] [AddCommMonoid N] [Module R N]
    (e : M ≃ₗ[R] N) (A B : Module.End R M) : e.conj (A * B) = e.conj A * e.conj B :=
  LinearEquiv.conj_comp e B A

/-- **The product crossing becomes `otens`.** -/
theorem conj_e2_productCrossing (X : Module.End R (Fibre R ⊗[R] Fibre R))
    (Y : Module.End R (Colour R ⊗[R] Colour R)) :
    (e2 R).conj (productCrossing R (Colour R) X Y) =
      otens ((eV R).conj X) ((eW R).conj Y) := by
  have key : (e2 R).toLinearMap ∘ₗ productCrossing R (Colour R) X Y =
      otens ((eV R).conj X) ((eW R).conj Y) ∘ₗ (e2 R).toLinearMap := by
    refine TensorProduct.ext_fourfold' fun u w u' w' => ?_
    funext z
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, productCrossing, shuffle,
      tensorTensorTensorComm_tmul, TensorProduct.map_tmul]
    rw [← shuffle, e2_shuffle_symm]
    have hp : e2 R ((u ⊗ₜ w) ⊗ₜ (u' ⊗ₜ w')) =
        fun z => eV R (u ⊗ₜ u') z.1 * eW R (w ⊗ₜ w') z.2 := funext (e2_tmul_tmul u u' w w')
    rw [hp, otens_prod]
    simp only [LinearEquiv.conj_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
      LinearEquiv.symm_apply_apply]
  refine LinearMap.ext fun f => ?_
  have := LinearMap.congr_fun key ((e2 R).symm f)
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this
  rw [LinearEquiv.conj_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  exact this

/-- **Strands one-two of the class are `E12` of the model.** -/
theorem conj_e3_rTensor (S : Module.End R (Strand R ⊗[R] Strand R)) :
    (e3 R).conj (S.rTensor (Strand R)) = E12 ((e2 R).conj S) := by
  have key : (e3 R).toLinearMap ∘ₗ S.rTensor (Strand R) =
      E12 ((e2 R).conj S) ∘ₗ (e3 R).toLinearMap := by
    refine TensorProduct.ext' fun t m => ?_
    funext z
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearMap.rTensor_tmul]
    rw [e3_tmul]
    change _ = (e2 R).conj S (fun w => e3 R (t ⊗ₜ m)
      ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2))) ((z.1.1, z.1.2.1), (z.2.1, z.2.2.1))
    have hv : (fun w : VV × WW => e3 R (t ⊗ₜ m)
        ((w.1.1, w.1.2, z.1.2.2), (w.2.1, w.2.2, z.2.2.2))) =
        e1 R m (z.1.2.2, z.2.2.2) • e2 R t := by
      funext w
      rw [e3_tmul, Pi.smul_apply, smul_eq_mul, mul_comm]
    rw [hv, map_smul, Pi.smul_apply, smul_eq_mul, LinearEquiv.conj_apply, LinearMap.comp_apply,
      LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe,
      LinearEquiv.symm_apply_apply, mul_comm]
  refine LinearMap.ext fun f => ?_
  have := LinearMap.congr_fun key ((e3 R).symm f)
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this
  rw [LinearEquiv.conj_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  exact this

/-- **Strands two-three of the class are `E23` of the model.** -/
theorem conj_e3_lTensor (S : Module.End R (Strand R ⊗[R] Strand R)) :
    (e3 R).conj ((TensorProduct.assoc R (Strand R) (Strand R) (Strand R)).symm.toLinearMap ∘ₗ
      S.lTensor (Strand R) ∘ₗ
        (TensorProduct.assoc R (Strand R) (Strand R) (Strand R)).toLinearMap) =
      E23 ((e2 R).conj S) := by
  have key : (e3 R).toLinearMap ∘ₗ
      ((TensorProduct.assoc R (Strand R) (Strand R) (Strand R)).symm.toLinearMap ∘ₗ
        S.lTensor (Strand R) ∘ₗ
          (TensorProduct.assoc R (Strand R) (Strand R) (Strand R)).toLinearMap) =
      E23 ((e2 R).conj S) ∘ₗ (e3 R).toLinearMap := by
    refine TensorProduct.ext_threefold fun m₁ m₂ m₃ => ?_
    funext z
    simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, TensorProduct.assoc_tmul,
      LinearMap.lTensor_tmul]
    rw [e3_assoc_symm]
    change _ = (e2 R).conj S (fun w => e3 R ((m₁ ⊗ₜ m₂) ⊗ₜ m₃)
      ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2))) ((z.1.2.1, z.1.2.2), (z.2.2.1, z.2.2.2))
    have hv : (fun w : VV × WW => e3 R ((m₁ ⊗ₜ m₂) ⊗ₜ m₃)
        ((z.1.1, w.1.1, w.1.2), (z.2.1, w.2.1, w.2.2))) =
        e1 R m₁ (z.1.1, z.2.1) • e2 R (m₂ ⊗ₜ m₃) := by
      funext w
      simp only [e3_tmul, e2_tmul, Pi.smul_apply, smul_eq_mul]
      ring
    rw [hv, map_smul, Pi.smul_apply, smul_eq_mul, LinearEquiv.conj_apply, LinearMap.comp_apply,
      LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.coe_coe,
      LinearEquiv.symm_apply_apply]
  refine LinearMap.ext fun f => ?_
  have := LinearMap.congr_fun key ((e3 R).symm f)
  simp only [LinearMap.comp_apply, LinearEquiv.coe_coe, LinearEquiv.apply_symm_apply] at this
  rw [LinearEquiv.conj_apply, LinearMap.comp_apply, LinearMap.comp_apply]
  exact this

end Transport

section Intended

variable {R : Type*} [CommRing R]

/-- The `U_q(gl₂)` gauge generators on `V ⊗ V` (Jimbo coproduct): `K ⊗ K` and `ΔE`. -/
noncomputable def flavourGauge (q qi : R) : Fin 2 → Module.End R (Fibre R ⊗[R] Fibre R) :=
  ![(eV R).conj.symm (mK q), (eV R).conj.symm (mE q qi)]

/-- The `U_p(gl₃)` gauge generators on `W ⊗ W`: `L₀`, `L₁`, `ΔE₁`, `ΔE₂`. -/
noncomputable def colourGauge (p pi : R) : Fin 4 → Module.End R (Colour R ⊗[R] Colour R) :=
  ![(eW R).conj.symm (mL p 0), (eW R).conj.symm (mL p 1), (eW R).conj.symm (mE₁ p pi),
    (eW R).conj.symm (mE₂ p pi)]

end Intended

end QOU.StandardModel.RankTwoColourJunction
