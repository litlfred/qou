import QOU.BraidsAndKnots.CasimirConnectionFlatness
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.TrivSqZeroExt
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.RingTheory.TensorProduct.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic

/-!
# The type-A Casimir connection is flat, for every number of strands

Let `R` be a commutative ring and `h ∈ R` (for the formal connection, `R = ℂ[[h]]`). Let `S` be a
commutative `R`-algebra with elements `z_i`, inverses `u_{ij} = (z_i − z_j)⁻¹` for `i ≠ j`, and
commuting derivations `∂_i` with `∂_i z_j = δ_{ij}`: the functions on the configuration space of
`n` distinct points. Let `M` be a module over an `R`-algebra `A` containing elements `x_{ij}` with
the `𝔤𝔩_n` commutation relations, and `K_{ij} = x_{ij} x_{ji} + x_{ji} x_{ij}`. The Casimir
connection on `S ⊗ M` is

  `∇_i = ∂_i − h Σ_{j ≠ i} (z_i − z_j)⁻¹ K_{ij}`.

`nabla_commute` proves `∇_i ∇_j = ∇_j ∇_i` for all `i, j`: the connection is flat. The proof has
two halves. The terms of first order in `h` cancel because `∂_i u_{ji} = u_{ij}² = ∂_j u_{ij}`
(the forms `d log(z_i − z_j)` are closed). The terms of second order are, for each third index
`m`, one commutator times `u_{ij} u_{jm} + u_{im} u_{ji} − u_{im} u_{jm} = 0` (Arnold), by the
holonomy relations `casimirK_commute_A2` and `casimirK_commute_of_disjoint`.

`Conf R n` is the universal such `S`, the localisation of `R[z_1,…,z_n]` at `∏ (z_i − z_j)`, with
its derivations `Conf.der` (`Conf.nabla_commute`).

What is not here: parallel transport and the monodromy representation of the braid group, and
Toledano Laredo's theorem comparing it with the quantum Weyl group. Bean `qou-t3cm`.

-- Ref: [kohno1987] Kohno, "Monodromy representations of braid groups and Yang–Baxter equations"
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open Finset TensorProduct

/-! ### The commutator computation in a ring -/

section Abstract

variable {ι E : Type*} [DecidableEq ι] [Fintype ι] [Ring E]

private lemma lie_mul_mul {a b x y : E} (hab : Commute a b) (hay : Commute a y)
    (hbx : Commute b x) : ⁅a * x, b * y⁆ = a * b * ⁅x, y⁆ := by
  rw [Ring.lie_def, Ring.lie_def, mul_sub]
  congr 1
  · rw [mul_assoc, ← mul_assoc x, ← hbx.eq]; noncomm_ring
  · rw [mul_assoc, ← mul_assoc y, ← hay.eq, hab.eq]; noncomm_ring

/-- **Second-order terms.** `Σ_{k≠i} u_{ik} K_{ik}` and `Σ_{l≠j} u_{jl} K_{jl}` commute. -/
theorem residue_commute {U K : ι → ι → E} (hUU : ∀ i j k l, Commute (U i j) (U k l))
    (hUK : ∀ i j k l, Commute (U i j) (K k l)) (hK : ∀ i j, K i j = K j i)
    (harnold : ∀ i j m, i ≠ j → i ≠ m → j ≠ m →
      U i j * U j m + U i m * U j i - U i m * U j m = 0)
    (hdisj : ∀ i j k l, i ≠ k → i ≠ l → j ≠ k → j ≠ l → Commute (K i j) (K k l))
    (hA2 : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → Commute (K i j) (K i j + K j k + K i k))
    {i j : ι} (hij : i ≠ j) :
    ⁅∑ k ∈ univ.erase i, U i k * K i k, ∑ l ∈ univ.erase j, U j l * K j l⁆ = 0 := by
  have hi : univ.erase i = insert j ((univ.erase i).erase j) :=
    (insert_erase (by simp [hij.symm])).symm
  have hj : univ.erase j = insert i ((univ.erase i).erase j) := by
    rw [erase_right_comm]; exact (insert_erase (by simp [hij])).symm
  have hm : ∀ m ∈ (univ.erase i).erase j, i ≠ m ∧ j ≠ m := fun m h => by
    simp only [mem_erase, mem_univ, and_true] at h; exact ⟨h.2.symm, h.1.symm⟩
  rw [hi, hj, sum_insert (by simp), sum_insert (by simp)]
  have L := fun a b c d a' b' c' d' => lie_mul_mul (hUU a b c d) (hUK a b c' d') (hUK c d a' b')
  rw [add_lie, lie_add, lie_add, L, hK j i, lie_self, mul_zero, zero_add, lie_sum, sum_lie, sum_lie,
    ← sum_add_distrib, ← sum_add_distrib]
  refine sum_eq_zero fun m hmem => ?_
  obtain ⟨him, hjm⟩ := hm m hmem
  rw [lie_sum, sum_eq_single_of_mem m hmem, L, L, L]
  · have h1 : ⁅K i j, K j m⁆ = -⁅K i j, K i m⁆ := by
      have := (hA2 i j m hij him hjm).lie_eq
      rw [lie_add, lie_add, lie_self, zero_add] at this
      exact eq_neg_of_add_eq_zero_left this
    have h2 : ⁅K j m, K i m⁆ = -⁅K j m, K i j⁆ := by
      have := (hA2 j m i hjm hij.symm him.symm).lie_eq
      rw [lie_add, lie_add, lie_self, zero_add, hK m i, hK j i] at this
      exact eq_neg_of_add_eq_zero_left this
    have h3 : ⁅K i m, K i j⁆ = ⁅K i j, K j m⁆ := by rw [h1, lie_skew]
    have h4 : ⁅K i m, K j m⁆ = -⁅K i j, K j m⁆ := by
      rw [← lie_skew, h2, neg_neg, ← lie_skew]
    rw [h3, h4, mul_neg, ← add_assoc, ← sub_eq_add_neg, ← add_mul, ← sub_mul,
      harnold i j m hij him hjm, zero_mul]
  · intro l hl hlm
    obtain ⟨hil, hjl⟩ := hm l hl
    rw [L, (hdisj i m j l hij hil hjm.symm hlm.symm).lie_eq, mul_zero]

/-- **Flatness, in a ring**: `d_i − h Σ_j u_{ij} K_{ij}` commute for all `i`. -/
theorem connection_commute {U K : ι → ι → E} {d : ι → E} {h : E}
    (hUU : ∀ i j k l, Commute (U i j) (U k l))
    (hUK : ∀ i j k l, Commute (U i j) (K k l)) (hK : ∀ i j, K i j = K j i)
    (hanti : ∀ i j, i ≠ j → U j i = -U i j)
    (harnold : ∀ i j m, i ≠ j → i ≠ m → j ≠ m →
      U i j * U j m + U i m * U j i - U i m * U j m = 0)
    (hdisj : ∀ i j k l, i ≠ k → i ≠ l → j ≠ k → j ≠ l → Commute (K i j) (K k l))
    (hA2 : ∀ i j k, i ≠ j → i ≠ k → j ≠ k → Commute (K i j) (K i j + K j k + K i k))
    (hdd : ∀ i j, Commute (d i) (d j)) (hdK : ∀ i j k, Commute (d i) (K j k))
    (hdU : ∀ i j l, i ≠ j → j ≠ l → ⁅d i, U j l⁆ = if l = i then U j l * U j l else 0)
    (hhd : ∀ i, Commute h (d i)) (hhU : ∀ i j, Commute h (U i j)) (hhK : ∀ i j, Commute h (K i j))
    (i j : ι) :
    Commute (d i - h * ∑ k ∈ univ.erase i, U i k * K i k)
      (d j - h * ∑ l ∈ univ.erase j, U j l * K j l) := by
  rcases eq_or_ne i j with rfl | hij
  · exact Commute.refl _
  have hS : ∀ i, Commute h (∑ k ∈ univ.erase i, U i k * K i k) := fun i =>
    Commute.sum_right _ _ _ fun k _ => (hhU i k).mul_right (hhK i k)
  have hdS : ∀ i j, i ≠ j → ⁅d i, ∑ l ∈ univ.erase j, U j l * K j l⁆ = U i j * U i j * K i j := by
    intro i j hij
    have e : ∀ l ∈ univ.erase j, ⁅d i, U j l * K j l⁆ =
        if l = i then U i j * U i j * K i j else 0 := by
      intro l hl
      have hjl : j ≠ l := (ne_of_mem_erase hl).symm
      have : ⁅d i, U j l * K j l⁆ = ⁅d i, U j l⁆ * K j l := by
        rw [Ring.lie_def, Ring.lie_def, sub_mul, mul_assoc, mul_assoc, mul_assoc, (hdK i j l).eq]
      rw [this, hdU i j l hij hjl]
      split_ifs with hl
      · subst hl; rw [hanti l j hij, neg_mul_neg, hK j l]
      · exact zero_mul _
    rw [lie_sum, sum_congr rfl e, sum_ite_eq', if_pos (by simp [hij])]
  rw [commute_iff_lie_eq, sub_lie, lie_sub, lie_sub, (hdd i j).lie_eq]
  have e1 : ⁅d i, h * ∑ l ∈ univ.erase j, U j l * K j l⁆ = h * (U i j * U i j * K i j) := by
    rw [← hdS i j hij, Ring.lie_def, Ring.lie_def, mul_sub, ← mul_assoc, ← (hhd i).eq]
    noncomm_ring
  have e2 : ⁅h * ∑ l ∈ univ.erase i, U i l * K i l, d j⁆ = -(h * (U i j * U i j * K i j)) := by
    have h1 := hdS j i hij.symm
    rw [hanti i j hij, neg_mul_neg, hK j i] at h1
    rw [← lie_skew, ← h1, Ring.lie_def, Ring.lie_def, mul_sub, ← mul_assoc, ← (hhd j).eq]
    noncomm_ring
  have e3 := lie_mul_mul (Commute.refl h) (hS j) (hS i)
  rw [residue_commute hUU hUK hK harnold hdisj hA2 hij, mul_zero] at e3
  rw [e1, e2, e3]
  abel

end Abstract

/-! ### The Casimir connection -/

section Connection

variable {ι R S A M : Type*} [DecidableEq ι] [Fintype ι] [CommRing R] [CommRing S] [Algebra R S]
  [Ring A] [Algebra R A] [AddCommGroup M] [Module R M] [Module A M] [IsScalarTower R A M]

/-- `s ⊗ m ↦ t s ⊗ m`. -/
def scal (t : S) : Module.End R (S ⊗[R] M) := TensorProduct.map (LinearMap.mulLeft R t) 1

/-- `s ⊗ m ↦ s ⊗ a m`. -/
def act (a : A) : Module.End R (S ⊗[R] M) := TensorProduct.map 1 (Algebra.lsmul R R M a)

/-- `∂ ⊗ 1`. -/
def partialD (D : Derivation R S S) : Module.End R (S ⊗[R] M) := TensorProduct.map D.toLinearMap 1

/-- The Casimir connection `∇_i = ∂_i − h Σ_{j ≠ i} u_{ij} K_{ij}` on `S ⊗ M`. -/
def nabla (D : ι → Derivation R S S) (u : ι → ι → S) (x : ι → ι → A) (h : R) (i : ι) :
    Module.End R (S ⊗[R] M) :=
  partialD (D i) - algebraMap R (Module.End R (S ⊗[R] M)) h *
    ∑ j ∈ univ.erase i, scal (u i j) * act (casimirK x i j)

lemma act_mul (a b : A) : (act (a * b) : Module.End R (S ⊗[R] M)) = act a * act b := by
  ext s m; simp [act]

lemma act_add (a b : A) : (act (a + b) : Module.End R (S ⊗[R] M)) = act a + act b := by
  ext s m; simp [act, tmul_add]

lemma act_commute {a b : A} (h : Commute a b) :
    Commute (act a : Module.End R (S ⊗[R] M)) (act b) := by
  rw [Commute, SemiconjBy, ← act_mul, ← act_mul, h.eq]

lemma scal_mul (a b : S) : (scal (a * b) : Module.End R (S ⊗[R] M)) = scal a * scal b := by
  ext s m; simp [scal]

lemma scal_add (a b : S) : (scal (a + b) : Module.End R (S ⊗[R] M)) = scal a + scal b := by
  ext s m; simp [scal, add_mul, add_tmul]

lemma scal_zero : (scal (0 : S) : Module.End R (S ⊗[R] M)) = 0 := by
  ext s m; simp [scal]

lemma scal_neg (a : S) : (scal (-a) : Module.End R (S ⊗[R] M)) = -scal a := by
  rw [eq_neg_iff_add_eq_zero, ← scal_add, neg_add_cancel, scal_zero]

/-- **The Casimir connection is flat**, for every number of strands: `[∇_i, ∇_j] = 0`. -/
theorem nabla_commute {D : ι → Derivation R S S} {z : ι → S} {u : ι → ι → S} {x : ι → ι → A}
    (hx : GLRelations x) (hu : ∀ i j, i ≠ j → u i j * (z i - z j) = 1)
    (hz : ∀ i j, D i (z j) = if i = j then 1 else 0)
    (hD : ∀ i j s, D i (D j s) = D j (D i s)) (h : R) (i j : ι) :
    Commute (nabla D u x h i : Module.End R (S ⊗[R] M)) (nabla D u x h j) := by
  have hanti : ∀ i j, i ≠ j → u j i = -u i j := fun i j hij => by
    linear_combination (-u j i) * hu i j hij - u i j * hu j i hij.symm
  have hDu : ∀ i j l, i ≠ j → j ≠ l → D i (u j l) = if l = i then u j l * u j l else 0 := by
    intro i j l hij hjl
    have h1 := congrArg (D i) (hu j l hjl)
    rw [Derivation.leibniz, Derivation.map_one_eq_zero, map_sub, hz, hz, if_neg hij] at h1
    simp only [smul_eq_mul] at h1
    split_ifs with hl
    · subst hl; rw [if_pos rfl] at h1
      linear_combination u j l * h1 - D l (u j l) * hu j l hjl
    · rw [if_neg (Ne.symm hl)] at h1
      linear_combination u j l * h1 - D i (u j l) * hu j l hjl
  refine connection_commute (U := fun i j => scal (u i j)) (K := fun i j => act (casimirK x i j))
    (d := fun i => partialD (D i)) ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_ i j
  · intro i j k l
    rw [Commute, SemiconjBy, ← scal_mul, ← scal_mul, mul_comm]
  · intro i j k l
    change _ = _
    ext s m; simp [scal, act]
  · intro i j; dsimp only; rw [casimirK_symm]
  · intro i j hij; dsimp only; rw [hanti i j hij, scal_neg]
  · intro i j m hij him hjm
    dsimp only
    rw [← scal_mul, ← scal_mul, ← scal_mul, sub_eq_add_neg, ← scal_neg, ← scal_add, ← scal_add,
      ← scal_zero (R := R)]
    congr 1
    rw [hanti i j hij]
    linear_combination (-(u i j * u j m)) * hu i m him + u i m * u j m * hu i j hij +
      u i m * u i j * hu j m hjm
  · intro i j k l hik hil hjk hjl
    exact act_commute (casimirK_commute_of_disjoint hx hik hil hjk hjl)
  · intro i j k hij hik hjk
    simp only [← act_add]
    exact act_commute (casimirK_commute_A2 hx hij hik hjk)
  · intro i j
    change _ = _
    ext s m; simp [partialD, hD i j]
  · intro i j k
    change _ = _
    ext s m; simp [partialD, act]
  · intro i j l hij hjl
    dsimp only
    rw [← scal_mul, ← scal_zero (R := R), ← apply_ite scal, ← hDu i j l hij hjl, Ring.lie_def]
    ext s m
    simp [partialD, scal, add_tmul, mul_comm]
  · intro i; exact Algebra.commutes _ _
  · intro i j; exact Algebra.commutes _ _
  · intro i j; exact Algebra.commutes _ _

end Connection

/-! ### The universal case: functions on configuration space -/

section Conf

open MvPolynomial

variable (R : Type*) [CommRing R] (n : ℕ)

/-- `∏_{i ≠ j} (z_i − z_j)`. -/
noncomputable def disc : MvPolynomial (Fin n) R :=
  ∏ i, ∏ j ∈ univ.erase i, (X i - X j)

/-- Functions on the space of `n` distinct points: `R[z_1,…,z_n]` with every `z_i − z_j`,
`i ≠ j`, inverted. -/
abbrev Conf := Localization.Away (disc R n)

namespace Conf

/-- The coordinate `z_i`. -/
noncomputable def z (i : Fin n) : Conf R n := algebraMap (MvPolynomial (Fin n) R) _ (X i)

lemma isUnit_sub {i j : Fin n} (hij : i ≠ j) : IsUnit (z R n i - z R n j) := by
  have h := IsLocalization.Away.algebraMap_isUnit (S := Conf R n) (disc R n)
  rw [z, z, ← map_sub]
  refine isUnit_of_dvd_unit (map_dvd _ ?_) h
  exact (dvd_prod_of_mem (fun j => X i - X j) (mem_erase.mpr ⟨hij.symm, mem_univ j⟩)).trans
    (dvd_prod_of_mem (fun i => ∏ j ∈ univ.erase i, (X i - X j : MvPolynomial (Fin n) R))
      (mem_univ i))

/-- `(z_i − z_j)⁻¹`. -/
noncomputable def u (i j : Fin n) : Conf R n := Ring.inverse (z R n i - z R n j)

/-- `f ↦ f + (∂_i f) ε` on polynomials, with values in the dual numbers over `Conf`. -/
noncomputable def liftPoly (i : Fin n) :
    MvPolynomial (Fin n) R →ₐ[R] TrivSqZeroExt (Conf R n) (Conf R n) :=
  aeval fun j => TrivSqZeroExt.inl (z R n j) + TrivSqZeroExt.inr (if i = j then 1 else 0)

lemma fst_liftPoly (i : Fin n) (f : MvPolynomial (Fin n) R) :
    (liftPoly R n i f).fst = algebraMap _ (Conf R n) f := by
  have : (TrivSqZeroExt.fstHom R (Conf R n) (Conf R n)).comp (liftPoly R n i) =
      IsScalarTower.toAlgHom R (MvPolynomial (Fin n) R) (Conf R n) := by
    ext j; simp [liftPoly, z]
  exact DFunLike.congr_fun this f

/-- The extension of `liftPoly` to `Conf`. -/
noncomputable def lift (i : Fin n) : Conf R n →ₐ[R] TrivSqZeroExt (Conf R n) (Conf R n) :=
  IsLocalization.liftAlgHom (M := Submonoid.powers (disc R n)) (f := liftPoly R n i) fun y => by
    rw [TrivSqZeroExt.isUnit_iff_isUnit_fst, fst_liftPoly]
    exact IsLocalization.map_units _ y

lemma lift_algebraMap (i : Fin n) (f : MvPolynomial (Fin n) R) :
    lift R n i (algebraMap _ _ f) = liftPoly R n i f := by
  simp [lift]

lemma fst_lift (i : Fin n) (s : Conf R n) : (lift R n i s).fst = s := by
  have : (TrivSqZeroExt.fstHom R (Conf R n) (Conf R n)).comp (lift R n i) = AlgHom.id R _ := by
    refine IsLocalization.algHom_ext (Submonoid.powers (disc R n)) ?_
    ext j
    change (lift R n i (algebraMap _ _ (X j))).fst = algebraMap _ _ (X j)
    rw [lift_algebraMap, fst_liftPoly]
  exact DFunLike.congr_fun this s

/-- The partial derivative `∂_i` on functions on configuration space. -/
noncomputable def der (i : Fin n) : Derivation R (Conf R n) (Conf R n) :=
  Derivation.mk'
    { toFun := fun s => (lift R n i s).snd
      map_add' := fun a b => by simp
      map_smul' := fun r a => by simp }
    fun a b => by simp [fst_lift, mul_comm]

lemma der_z (i j : Fin n) : der R n i (z R n j) = if i = j then 1 else 0 := by
  change (lift R n i (z R n j)).snd = _
  rw [z, lift_algebraMap]
  simp [liftPoly]

lemma der_ext {D D' : Derivation R (Conf R n) (Conf R n)} (h : ∀ j, D (z R n j) = D' (z R n j)) :
    D = D' := by
  have h1 : ∀ f : MvPolynomial (Fin n) R, D (algebraMap _ _ f) = D' (algebraMap _ _ f) := by
    intro f
    have := MvPolynomial.derivation_ext (R := R) (D₁ := D.compAlgebraMap (MvPolynomial (Fin n) R))
      (D₂ := D'.compAlgebraMap (MvPolynomial (Fin n) R)) h
    exact DFunLike.congr_fun this f
  ext s
  obtain ⟨⟨f, m⟩, hs⟩ := IsLocalization.surj (Submonoid.powers (disc R n)) s
  have hm := IsLocalization.map_units (Conf R n) m
  have e := congrArg D hs
  have e' := congrArg D' hs
  rw [Derivation.leibniz, h1] at e
  rw [Derivation.leibniz, ← h1 (f, m).1, ← e] at e'
  exact (hm.mul_right_inj.mp (by simpa using e')).symm

lemma der_comm (i j : Fin n) (s : Conf R n) :
    der R n i (der R n j s) = der R n j (der R n i s) := by
  let B : Derivation R (Conf R n) (Conf R n) :=
    Derivation.mk' ((der R n i).toLinearMap ∘ₗ (der R n j).toLinearMap -
      (der R n j).toLinearMap ∘ₗ (der R n i).toLinearMap) fun a b => by
        simp [Derivation.leibniz]; ring
  have : B = 0 := der_ext R n fun k => by
    change der R n i (der R n j (z R n k)) - der R n j (der R n i (z R n k)) = 0
    rw [der_z, der_z]
    split_ifs <;> simp
  exact sub_eq_zero.mp (DFunLike.congr_fun this s)

variable {R n} {A M : Type*} [Ring A] [Algebra R A] [AddCommGroup M] [Module R M] [Module A M]
  [IsScalarTower R A M]

/-- **The Casimir connection on the configuration space of `n` distinct points is flat**
(Kohno's lemma, type A, every `n`). -/
theorem nabla_commute {x : Fin n → Fin n → A} (hx : GLRelations x) (h : R) (i j : Fin n) :
    Commute (nabla (der R n) (u R n) x h i : Module.End R (Conf R n ⊗[R] M))
      (nabla (der R n) (u R n) x h j) :=
  CasimirFlatness.nabla_commute hx
    (fun _ _ hij => Ring.inverse_mul_cancel _ (isUnit_sub R n hij)) (der_z R n) (der_comm R n) h i j

/-- The elementary endomorphism `e_{ij} = (single i) ∘ (proj j)` of `Rⁿ`. -/
def unitEnd (i j : Fin n) : Module.End R (Fin n → R) :=
  LinearMap.single R (fun _ => R) i ∘ₗ LinearMap.proj j

lemma unitEnd_mul (i j k l : Fin n) :
    unitEnd i j * unitEnd k l = if j = k then unitEnd (R := R) i l else 0 := by
  ext v m
  by_cases hjk : j = k
  · subst hjk; simp [unitEnd, Pi.single_apply]
  · simp [unitEnd, Pi.single_apply, hjk]

/-- The hypotheses are met: `e_{ij}` satisfy the `𝔤𝔩_n` relations. -/
theorem unitEnd_relations : GLRelations (unitEnd (R := R) (n := n)) := by
  intro i j k l
  rw [unitEnd_mul, unitEnd_mul]

/-- The connection on functions with values in the defining representation `Rⁿ`. -/
theorem nabla_commute_defining (h : R) (i j : Fin n) :
    Commute (nabla (der R n) (u R n) (unitEnd (R := R)) h i :
        Module.End R (Conf R n ⊗[R] (Fin n → R)))
      (nabla (der R n) (u R n) (unitEnd (R := R)) h j) :=
  nabla_commute unitEnd_relations h i j

end Conf

end Conf

end QOU.BraidsAndKnots.CasimirFlatness
