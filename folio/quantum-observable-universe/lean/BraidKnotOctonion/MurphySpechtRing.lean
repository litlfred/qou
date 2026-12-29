/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import BraidKnotOctonion.MurphyBlockCount
import BraidKnotOctonion.MurphyBlockSum
import BraidKnotOctonion.MurphyCellularSimple
import BraidKnotOctonion.MurphyPoincareYoung
import BraidKnotOctonion.SeminormalColumnReading
import BraidKnotOctonion.SeminormalIrreducibles
import BraidKnotOctonion.HeckeSemisimpleCriterion
import BraidKnotOctonion.Sl3FaithfulAnyRing

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Murphy cell module `S^λ` is the seminormal module `S(λ')`, over a ring

Step 3 of the ring-level Specht form (issue #20185). `R` is a commutative ring, `q` an element with
inverse `qi`, and every `1 − q^m`, `m ≠ 0`, a unit (`GenericUnits q`). Let `p` be a partition of
`n + 1` with shape `ν`, `S^ν` its Murphy cell module in `H(qi²)`, and `S(ν')` the seminormal
module of the transposed shape, a module over `H(qi²)` through `C ≃ H(qi²)` (`SN`).

* `idealAbove_smul`: the Murphy ideal `H^{>ν}` kills `S(ν')` (brick 3, `MurphyBlockCount`); the
  cancellation it needs holds because `a(d) + qi` is a unit for `d ≠ −1` (`isUnit_param_add`).
* `σ_smul_f₀`: the vector `f₀ = e_{t₀}` of the column-reading tableau of `ν'` is fixed up to `qi²`
  by every in-block `T_i` (step 2), so `x_ν f₀ = P_ν(qi²) f₀` (step 1), and `P_ν(qi²)` is a unit
  because `P(qi²) = [1] [2] ⋯ [n+1]` is (`isUnit_poincareComp`).
* `cellModule_equiv`: `h x_ν ↦ h x_ν f₀` is an isomorphism `S^ν ≅ S(ν')`. It is onto: the
  seminormal representation is onto the endomorphisms (`seminormalRepEndOf_surjective`), so
  `H f₀` is everything, and `f₀ = P_ν⁻¹ x_ν f₀` lies in the image. A surjective map between free
  modules of the same finite rank is bijective.

No field: every step is over the commutative ring `R`.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Theorem 3.36
-/

namespace QOU.BraidKnot.MurphySpechtRing

-- One `Fintype` instance on standard tableaux: the one `seminormalRepEndOf` is stated with.
attribute [-instance] QOU.BraidKnot.SeminormalCharacterConnector.instFintypeSYT

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.Seminormal
open QOU.BraidKnot.MurphyCellular (cellModule idealAboveL cellBasis)
open QOU.BraidKnot.MurphySpanning (idealAbove)
open QOU.BraidKnot.HeckeCellularYoungBridge (rowComp)
open QOU.BraidKnot.MurphyXSigmaEigen (compBlk)
open QOU.BraidKnot.SeminormalColumnReading (colReading card_transpose)
open QOU.BraidKnot.MurphyPoincareYoung (poincareComp)
open QOU.BraidKnot.CompositionYoung (youngOfComp)

variable {R : Type*} [CommRing R] (q qi : R) (hqi : q * qi = 1)
  (hgu : GenericParameter.GenericUnits q)

/-! ### The cancellation of brick 3 -/

include hqi hgu in
/-- **`a(d) + qi` is a unit for `d ≠ −1`.** At `d = 0` it is `qi`; otherwise it is
`q (1 − q^{−2d−2}) / (1 − q^{−2d})`. -/
theorem isUnit_param_add {d : ℤ} (hd : d ≠ -1) : IsUnit (seminormalParam q d + qi) := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := GenericParameter.inverse_eq_of_mul_eq_one hqi
  by_cases h0 : d = 0
  · subst h0
    simp only [seminormalParam, mul_zero, GenericParameter.rzpow_zero, sub_self,
      Ring.inverse_zero, zero_add]
    exact IsUnit.of_mul_eq_one (a := qi) q (by rw [mul_comm]; exact hqi)
  set A := GenericParameter.rzpow q (-2 * d)
  set B := GenericParameter.rzpow q (-2 * d - 2)
  have hu : IsUnit (1 - A) := hgu (-2 * d) (by omega)
  have hv : IsUnit (1 - B) := hgu (-2 * d - 2) (by omega)
  set w := Ring.inverse (1 - A)
  have huw : (1 - A) * w = 1 := Ring.mul_inverse_cancel _ hu
  have hA : A = B * (q * q) := by
    have := GenericParameter.rzpow_add hq (-2 * d - 2) 2
    have h2 : GenericParameter.rzpow q 2 = q ^ 2 := GenericParameter.rzpow_natCast q 2
    rw [show -2 * d - 2 + 2 = -2 * d by ring, h2] at this
    rw [show A = _ from this]; ring
  have he : seminormalParam q d + qi = w * q * (1 - B) := by
    simp only [seminormalParam, hinv]
    linear_combination (-(w * q * B)) * hqi - qi * huw - (w * qi) * hA
  rw [he]
  exact ((IsUnit.of_mul_eq_one (a := w) (1 - A) (by rw [mul_comm]; exact huw)).mul hq).mul hv

include hqi hgu in
theorem hnzd : ∀ d : ℤ, d ≠ -1 → ∀ x : R, (seminormalParam q d - (-qi)) * x = 0 → x = 0 :=
  fun d hd x hx => (isUnit_param_add q qi hqi hgu hd).mul_right_eq_zero.1 (by
    rwa [sub_neg_eq_add] at hx)

/-! ### The seminormal module `S(ν')` over `H(qi²)` -/

variable {n : ℕ} (p : Nat.Partition (n + 1))

theorem card_transpose_shape : ((MurphyCellular.shape p).1.transpose).cells.card = n + 1 :=
  card_transpose (MurphyCellular.shape p).1 (MurphyCellular.shape p).2

/-- The action of `H(qi²)` on `S(ν')`: the seminormal representation after `H(qi²) ≃ C`. -/
noncomputable abbrev ρ : QOU.Hecke.IwahoriHecke R (qi ^ 2) n →ₐ[R]
    Module.End R (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R) :=
  (seminormalRepEndOf q qi hqi hgu n (card_transpose_shape p)).comp
    (Sl3AltIwahori.toIwahoriSq R n hqi).symm.toAlgHom

/-- **The seminormal module `S(ν')`**, as a module over `H(qi²)`. -/
@[nolint unusedArguments]
def SN (q qi : R) (_hqi : q * qi = 1) (_hgu : GenericParameter.GenericUnits q)
    (p : Nat.Partition (n + 1)) : Type _ := QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R

noncomputable instance : AddCommGroup (SN q qi hqi hgu p) :=
  inferInstanceAs (AddCommGroup (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R))

noncomputable instance : Module R (SN q qi hqi hgu p) :=
  inferInstanceAs (Module R (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R))

noncomputable instance : Module (QOU.Hecke.IwahoriHecke R (qi ^ 2) n) (SN q qi hqi hgu p) :=
  Module.compHom (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R)
    (ρ q qi hqi hgu p).toRingHom

theorem smul_def (h : QOU.Hecke.IwahoriHecke R (qi ^ 2) n) (v : SN q qi hqi hgu p) :
    h • v = ρ q qi hqi hgu p h v := rfl

instance : IsScalarTower R (QOU.Hecke.IwahoriHecke R (qi ^ 2) n) (SN q qi hqi hgu p) where
  smul_assoc r h v := by
    rw [smul_def, smul_def, map_smul]
    rfl

/-- **`H^{>ν}` kills `S(ν')`.** -/
theorem idealAbove_smul [DecidableEq R] {y : QOU.Hecke.IwahoriHecke R (qi ^ 2) n}
    (hy : y ∈ idealAbove R (qi ^ 2) (MurphyCellular.shape p)) (v : SN q qi hqi hgu p) : y • v = 0 := by
  have h0 := QOU.BraidKnot.MurphyBlockCount.seminormalRepOf_eq_zero_of_mem_idealAbove hqi hgu
    (card_transpose_shape p) (hnzd q qi hqi hgu) (MurphyCellular.shape p)
    (Or.inl (YoungDiagram.transpose_transpose _)) hy
  rw [smul_def]
  change seminormalRepEndOf q qi hqi hgu n (card_transpose_shape p)
    ((Sl3AltIwahori.toIwahoriSq R n hqi).symm y) v = 0
  simp [seminormalRepEndOf, h0, LinearMap.zero_apply]

/-! ### The vector of the column-reading tableau -/

/-- `f₀ = e_{t₀}`, `t₀` the column-reading tableau of `ν'`. -/
noncomputable def f₀ : SN q qi hqi hgu p :=
  (Pi.single (colReading (MurphyCellular.shape p).1) (1 : R) :
    QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R)

/-- **Every in-block `T_i` fixes `f₀` up to `qi²`.** -/
theorem σ_smul_f₀ [DecidableEq R] (i : Fin n)
    (hb : (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2).index i.castSucc
      = (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2).index i.succ) :
    QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i • f₀ q qi hqi hgu p
      = (qi ^ 2) • f₀ q qi hqi hgu p := by
  have hq : IsUnit q := IsUnit.of_mul_eq_one (a := q) qi hqi
  have hinv : Ring.inverse q = qi := GenericParameter.inverse_eq_of_mul_eq_one hqi
  have hb' : compBlk (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2) ((i : ℕ) + 1)
      = compBlk (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2) ((i : ℕ) + 1 + 1) := by
    unfold compBlk
    rw [dif_pos (by omega), dif_pos (by omega)]
    exact congrArg Fin.val (by simpa [Fin.castSucc, Fin.succ, Fin.castAdd, Fin.castLE] using hb)
  have hN := card_transpose_shape p
  have hg := QOU.BraidKnot.SeminormalColumnReading.genMat_mulVec_single_colReading
    (MurphyCellular.shape p).1 (MurphyCellular.shape p).2 q (k := (i : ℕ) + 1) (by omega) (by have := i.isLt; omega) hb'
  have ha : seminormalParam q (-1) = -qi := by
    rw [seminormalParam_neg_one_of_isUnit q hq (hgu (-2 * -1) (by norm_num)), hinv]
  rw [smul_def]
  change seminormalRepEndOf q qi hqi hgu n hN
    ((Sl3AltIwahori.toIwahoriSq R n hqi).symm (QOU.Hecke.IwahoriHecke.σ R (qi ^ 2) n i))
      (f₀ q qi hqi hgu p) = _
  rw [Sl3FaithfulAnyRing.toIwahoriSq_symm_σ hqi n i, map_smul, seminormalRepEndOf_σ,
    LinearMap.smul_apply]
  have h2 : (LinearMap.toMatrixAlgEquiv'.symm (seminormalGen q n hN i))
      (f₀ q qi hqi hgu p) = seminormalParam q (-1) • f₀ q qi hqi hgu p := by
    exact hg
  rw [h2, ha, smul_smul]
  congr 1
  ring

/-- **`x_ν f₀ = P_ν(qi²) f₀`.** -/
theorem xl_smul_f₀ [DecidableEq R] :
    MurphySandwich.xl R (qi ^ 2) p • f₀ q qi hqi hgu p
      = poincareComp R (qi ^ 2) (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2) • f₀ q qi hqi hgu p :=
  MurphyPoincareYoung.xComp_smul_of_eigen R (qi ^ 2) _ _ fun i hb => σ_smul_f₀ q qi hqi hgu p i hb

include hqi hgu in
/-- **`P_ν(qi²)` is a unit.** -/
theorem isUnit_poincare_shape :
    IsUnit (poincareComp R (qi ^ 2) (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2)) := by
  refine MurphyPoincareYoung.isUnit_poincareComp R (qi ^ 2) _ ?_
  rw [SemisimpleCriterion.poincare_eq_qFactGeo, SemisimpleCriterion.isUnit_qFactGeo_iff]
  intro k hk _
  have hinv : Ring.inverse q = qi := GenericParameter.inverse_eq_of_mul_eq_one hqi
  have hu : IsUnit (1 - (qi ^ 2) ^ k) := by
    have := hgu (-((2 * k : ℕ) : ℤ)) (by omega)
    rwa [GenericParameter.rzpow_neg_natCast, hinv, pow_mul] at this
  rw [← mul_neg_geom_sum] at hu
  exact isUnit_of_mul_isUnit_right hu

/-! ### The isomorphism -/

/-- `h x_ν ↦ h x_ν f₀`. -/
noncomputable def toSN [DecidableEq R] [Invertible (qi ^ 2)] :
    cellModule R (qi ^ 2) p →ₗ[QOU.Hecke.IwahoriHecke R (qi ^ 2) n] SN q qi hqi hgu p :=
  MurphySimple.cellToModule R (qi ^ 2) p (f₀ q qi hqi hgu p)
    fun _ hy => idealAbove_smul q qi hqi hgu p hy _

theorem toSN_cellGen [DecidableEq R] [Invertible (qi ^ 2)] :
    toSN q qi hqi hgu p (MurphySimple.cellGen R (qi ^ 2) p)
      = poincareComp R (qi ^ 2) (rowComp (MurphyCellular.shape p).1 (MurphyCellular.shape p).2) • f₀ q qi hqi hgu p := by
  rw [toSN, MurphySimple.cellToModule_apply R (qi ^ 2) p _ _ _ rfl, xl_smul_f₀]

theorem toSN_surjective [DecidableEq R] [Invertible (qi ^ 2)] :
    Function.Surjective (toSN q qi hqi hgu p) := by
  intro w
  have hN := card_transpose_shape p
  let E : Module.End R (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R) :=
    (LinearMap.proj (colReading (MurphyCellular.shape p).1) :
      (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R) →ₗ[R] R).smulRight
      (show QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R from w)
  obtain ⟨x, hx⟩ := seminormalRepEndOf_surjective q qi hqi hgu n hN E
  obtain ⟨u, hu⟩ := isUnit_poincare_shape q qi hqi hgu p
  refine ⟨(↑u⁻¹ : R) • (Sl3AltIwahori.toIwahoriSq R n hqi x • MurphySimple.cellGen R (qi ^ 2) p), ?_⟩
  rw [LinearMap.map_smul_of_tower, LinearMap.map_smul, toSN_cellGen, ← hu, smul_comm,
    smul_smul, Units.inv_mul, one_smul, smul_def]
  change seminormalRepEndOf q qi hqi hgu n hN
    ((Sl3AltIwahori.toIwahoriSq R n hqi).symm (Sl3AltIwahori.toIwahoriSq R n hqi x)) _ = w
  rw [AlgEquiv.symm_apply_apply, hx]
  funext T
  simp [E, f₀]

/-- Reading an `S^ν`-vector in the cell basis and pulling it back along a surjection of tableaux:
an injective map `S^ν → S(ν')`. -/
theorem syt_eq_of_entry {μ : YoungDiagram} {T₁ T₂ : QOU.Mathlib.StandardYoungTableau μ}
    (h : ∀ i j, T₁.entry i j = T₂.entry i j) : T₁ = T₂ := by
  have hssyt : T₁.toSsyt = T₂.toSsyt := SemistandardYoungTableau.ext h
  cases T₁; cases T₂; cases hssyt; rfl

/-- `T ↦ Tᵀ`, from the tableaux of `ν'` onto those of `ν`. -/
def trBack (T : QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose) :
    QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1 :=
  (YoungDiagram.transpose_transpose (MurphyCellular.shape p).1) ▸ SeminormalCharacterConnector.transpose T

theorem trBack_surjective : Function.Surjective (trBack p) := fun S =>
  ⟨SeminormalCharacterConnector.transpose S, syt_eq_of_entry fun i j => by
    rw [trBack, SeminormalCharacterConnector.entry_cast]; rfl⟩

theorem toSN_injective [DecidableEq R] [Invertible (qi ^ 2)] :
    Function.Injective (toSN q qi hqi hgu p) := by
  haveI : Module.Finite R (SN q qi hqi hgu p) :=
    inferInstanceAs (Module.Finite R (QOU.Mathlib.StandardYoungTableau (MurphyCellular.shape p).1.transpose → R))
  let i : cellModule R (qi ^ 2) p →ₗ[R] SN q qi hqi hgu p :=
    (LinearMap.funLeft R R (trBack p)).comp (cellBasis R (qi ^ 2) p).equivFun.toLinearMap
  have hi : Function.Injective i :=
    (LinearMap.funLeft_injective_of_surjective R R _ (trBack_surjective p)).comp
      (cellBasis R (qi ^ 2) p).equivFun.injective
  exact OrzechProperty.injective_of_surjective_of_injective i
    ((toSN q qi hqi hgu p).restrictScalars R) hi (toSN_surjective q qi hqi hgu p)

/-- **`S^ν ≅ S(ν')` over a ring.** -/
noncomputable def cellModuleEquiv [DecidableEq R] [Invertible (qi ^ 2)] :
    cellModule R (qi ^ 2) p ≃ₗ[QOU.Hecke.IwahoriHecke R (qi ^ 2) n] SN q qi hqi hgu p :=
  LinearEquiv.ofBijective (toSN q qi hqi hgu p)
    ⟨toSN_injective q qi hqi hgu p, toSN_surjective q qi hqi hgu p⟩

end QOU.BraidKnot.MurphySpechtRing
