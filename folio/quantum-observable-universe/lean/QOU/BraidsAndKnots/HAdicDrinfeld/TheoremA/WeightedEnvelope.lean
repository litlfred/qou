import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.FaceWeights
import QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA.WeightInverse

/-!
# The data of the uniqueness proof for `U(L)`

Bean `qou-0klr`. `L` is any Lie algebra over a commutative `ℚ`-algebra `k` and `t ∈ L ⊗ L` is symmetric and
invariant.

* `envelopeData`: `WeightedData` for `U(L)`, from the Eulerian projection `eul`, the weight `wt` and the inverse
  weight `winv`;
* `commute_envelopeTensor`: the image of `t` commutes with every invariant element of `U(L) ⊗ U(L)`, since
  `2 t = Δ(C) − C ⊗ 1 − 1 ⊗ C` with `C` central (`comul_casimir`, `casimir_central`).

Base ring (§7c): an arbitrary commutative `ℚ`-algebra. Sorry-free.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA

open scoped TensorProduct
open QOU.HeckeTemperleyLieb.QuasiYangBaxterFromHexagon

variable {k L : Type*} [CommRing k] [LieRing L] [LieAlgebra k L] [Algebra ℚ k]

local notation "U" => UniversalEnvelopingAlgebra k L
local notation "ιU" => UniversalEnvelopingAlgebra.ι k

section Casimir

variable (t : L ⊗[k] L) (hs : TensorProduct.comm k L L t = t) (ht : ∀ x : L, ⁅x, t⁆ = 0)

local notation "D" => ofLie t hs ht

/-! ## Invariance -/

/-- The adjoint action of `x` on `U^{⊗3}`. -/
noncomputable def ad3 (x : L) : Module.End k (T3 k U) :=
  LinearMap.mulLeft k ((D).coprod3 (ιU x)) - LinearMap.mulRight k ((D).coprod3 (ιU x))

omit [Algebra ℚ k] in
theorem coprod3_ι (x : L) : (D).coprod3 (ιU x) =
    ((ιU x : U) ⊗ₜ[k] 1) ⊗ₜ[k] 1 + (1 ⊗ₜ[k] (ιU x : U)) ⊗ₜ[k] 1 + (1 ⊗ₜ[k] 1) ⊗ₜ[k] (ιU x : U) := by
  have h : (D).Δ = comul k L := rfl
  rw [CasimirData.coprod3, h, comul_ι]
  simp [-UniversalEnvelopingAlgebra.ι_apply, TensorProduct.add_tmul, Algebra.TensorProduct.one_def]

omit [Algebra ℚ k] in
theorem ad3_tmul (x : L) (a b d : U) : ad3 t hs ht x ((a ⊗ₜ[k] b) ⊗ₜ[k] d) =
    ((ιU x * a - a * ιU x) ⊗ₜ[k] b) ⊗ₜ[k] d + (a ⊗ₜ[k] (ιU x * b - b * ιU x)) ⊗ₜ[k] d +
      (a ⊗ₜ[k] b) ⊗ₜ[k] (ιU x * d - d * ιU x) := by
  rw [ad3, LinearMap.sub_apply, LinearMap.mulLeft_apply, LinearMap.mulRight_apply, coprod3_ι]
  simp only [add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
    TensorProduct.sub_tmul, TensorProduct.tmul_sub]
  abel

theorem ad3_wt3 (x : L) (f : T3 k U) : ad3 t hs ht x (wt3 k L f) = wt3 k L (ad3 t hs ht x f) :=
  EulerData.ext3 (f := ad3 t hs ht x ∘ₗ wt3 k L) (g := wt3 k L ∘ₗ ad3 t hs ht x)
    (fun a b d => by
      simp only [LinearMap.comp_apply, wt3_tmul, ad3_tmul, map_add, wt_ad]
      abel) f

/-! ## The weighted data of `U(L)` -/

/-- The Euler data of `U(L)`. -/
noncomputable def envelopeEuler : EulerData (D).Δ where
  e := eul k L
  w := wt k L
  e_one := eul_one
  comul_e := comul_eul
  conv _ := rfl
  comul_w := comul_wt

theorem ad_s (x : L) (f : T3 k U) :
    comul k L (ιU x) * (envelopeEuler t hs ht).s f - (envelopeEuler t hs ht).s f * comul k L (ιU x) =
      (envelopeEuler t hs ht).s (ad3 t hs ht x f) :=
  EulerData.ext3
    (f := (LinearMap.mulLeft k (comul k L (ιU x)) - LinearMap.mulRight k (comul k L (ιU x))) ∘ₗ
      (envelopeEuler t hs ht).s)
    (g := (envelopeEuler t hs ht).s ∘ₗ ad3 t hs ht x)
    (fun a b d => by
      have he : (envelopeEuler t hs ht).e = eul k L := rfl
      simp only [LinearMap.comp_apply, LinearMap.sub_apply, LinearMap.mulLeft_apply,
        LinearMap.mulRight_apply, ad3_tmul, map_add, EulerData.s_tmul, he, eul_ad, comul_ι]
      simp only [add_mul, mul_add, sub_mul, mul_sub, Algebra.TensorProduct.tmul_mul_tmul, one_mul,
        mul_one, TensorProduct.sub_tmul, TensorProduct.tmul_sub, mul_assoc]
      abel) f

/-- **The data of the uniqueness proof for `U(L)`.** -/
noncomputable def envelopeData : WeightedData (D) (counit k L) :=
  WeightedData.ofPolynomials (envelopeEuler t hs ht) (winv k L) counit_eul counit_wt
    (fun f hf => by
      have h : counit3 k L f = Algebra.TensorProduct.lift (counit k L) (counit k L)
          (fun _ _ => Commute.all _ _) (midCounit (counit k L) f) :=
        EulerData.ext3 (f := (counit3 k L).toLinearMap)
          (g := (Algebra.TensorProduct.lift (counit k L) (counit k L)
            (fun _ _ => Commute.all _ _)).toLinearMap ∘ₗ (midCounit (counit k L)).toLinearMap)
          (fun x y z => by simp [counit3]; ring) f
      have h3 := wt3_winv (L := L) f
      rw [h, hf, map_zero, map_zero, sub_zero] at h3
      exact h3)
    (fun f g => by
      obtain ⟨M, hM⟩ := winv_eventually (L := L) f
      obtain ⟨M', hM'⟩ := winv_eventually (L := L) g
      exact ⟨_, (hM _ (le_max_left M M')).symm, (hM' _ (le_max_right M M')).symm⟩)
    (fun f hf => commute_of_ι (comul k L) fun x => by
      have h0 : ad3 t hs ht x f = 0 := by
        rw [ad3, LinearMap.sub_apply, LinearMap.mulLeft_apply, LinearMap.mulRight_apply, (hf _).eq,
          sub_self]
      have h1 : ad3 t hs ht x (winv k L f) = 0 := by
        rw [winv_comm (ad3 t hs ht x) (ad3_wt3 t hs ht x), h0, map_zero]
      have h2 := ad_s t hs ht x (winv k L f)
      rw [h1, map_zero] at h2
      exact (sub_eq_zero.1 h2).symm)

/-! ## The invariant tensor commutes with invariant elements -/

/-- The product `C` of the two legs of a tensor. -/
def casimir : L ⊗[k] L →ₗ[k] U := LinearMap.mul' k U ∘ₗ envelopeTensor

omit [Algebra ℚ k] in
theorem comul_casimir (s : L ⊗[k] L) : comul k L (casimir s) =
    casimir s ⊗ₜ[k] 1 + 1 ⊗ₜ[k] casimir s + envelopeTensor s +
      envelopeTensor (TensorProduct.comm k L L s) := by
  induction s using TensorProduct.induction_on with
  | zero => simp
  | tmul a b =>
    simp only [casimir, LinearMap.comp_apply, envelopeTensor_tmul, LinearMap.mul'_apply, map_mul,
      comul_ι, add_mul, mul_add, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one,
      TensorProduct.comm_tmul]
    abel
  | add a b ha hb =>
    simp only [map_add, ha, hb, TensorProduct.add_tmul, TensorProduct.tmul_add]
    abel

omit [Algebra ℚ k] in
include ht in
theorem casimir_central (a : U) : Commute (casimir t) a := by
  refine commute_of_ι (AlgHom.id k U) (fun x => ?_) a
  have e : ∀ s : L ⊗[k] L, casimir ⁅x, s⁆ = ιU x * casimir s - casimir s * ιU x := fun s => by
    induction s using TensorProduct.induction_on with
    | zero => simp
    | tmul a b =>
      rw [TensorProduct.LieModule.lie_tmul_right, map_add]
      simp only [casimir, LinearMap.comp_apply, envelopeTensor_tmul, LinearMap.mul'_apply,
        LieHom.map_lie, LieRing.of_associative_ring_bracket]
      noncomm_ring
    | add a b ha hb => rw [lie_add, map_add, map_add, ha, hb, mul_add, add_mul]; abel
  have h := e t
  rw [ht, map_zero] at h
  exact (sub_eq_zero.1 h.symm).symm

include hs ht in
/-- **`t` commutes with every invariant element of `U ⊗ U`.** -/
theorem commute_envelopeTensor {X : U ⊗[k] U} (hX : ∀ a, Commute X (comul k L a)) :
    Commute (envelopeTensor t) X := by
  have hl : Commute (casimir t ⊗ₜ[k] (1 : U)) X := by
    clear hX
    induction X using TensorProduct.induction_on with
    | zero => exact Commute.zero_right _
    | tmul a b => exact (casimir_central t ht a).tmul (Commute.one_left b)
    | add x y hx hy => exact hx.add_right hy
  have hr : Commute ((1 : U) ⊗ₜ[k] casimir t) X := by
    clear hX hl
    induction X using TensorProduct.induction_on with
    | zero => exact Commute.zero_right _
    | tmul a b => exact (Commute.one_left a).tmul (casimir_central t ht b)
    | add x y hx hy => exact hx.add_right hy
  have h2 : Commute ((2 : k) • envelopeTensor t) X := by
    have e : (2 : k) • envelopeTensor t =
        comul k L (casimir t) - casimir t ⊗ₜ[k] 1 - 1 ⊗ₜ[k] casimir t := by
      rw [comul_casimir, hs, two_smul]; abel
    rw [e]; exact ((hX _).symm.sub_left hl).sub_left hr
  have h3 := h2.smul_left (algebraMap ℚ k (1 / 2))
  rwa [smul_smul, ← map_ofNat (algebraMap ℚ k) 2, ← map_mul, show (1 / 2 : ℚ) * 2 = 1 by norm_num,
    map_one, one_smul] at h3

end Casimir

end QOU.BraidsAndKnots.HAdicDrinfeld.TheoremA
