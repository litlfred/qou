import QOU.BraidsAndKnots.CasimirConnectionFlatness
import Mathlib.Algebra.Lie.OfAssociative
import Mathlib.Algebra.TrivSqZeroExt.Basic
import Mathlib.Algebra.MvPolynomial.Funext
import Mathlib.RingTheory.Derivation.Basic
import Mathlib.Algebra.MvPolynomial.Derivation
import Mathlib.RingTheory.Localization.Away.Basic
import Mathlib.Tactic.LinearCombination

/-!
# The type-A Casimir connection is flat, for every number of strands

Let `S` be a commutative ring of functions with elements `z_i`, inverses
`u_{ij} = (z_i − z_j)⁻¹` for `i ≠ j`, and derivations `∂_i` with `∂_i z_j = δ_{ij}`: the functions
on the configuration space of `n` distinct points. Let `E` be a ring of operators containing `S`,
operators `d_i` with `d_i s = s d_i + ∂_i(s)` that commute with each other, a central parameter
`h`, and elements `x_{ij}` that commute with `S` and with the `d_i` and satisfy the `𝔤𝔩_n`
commutation relations. For an `𝔤𝔩_n`-module `V` this is `E = End(S ⊗ V)`, and for the formal
connection the base ring contains `h`. With `K_{ij} = x_{ij} x_{ji} + x_{ji} x_{ij}` the Casimir
connection is

  `∇_i = d_i − h Σ_{j ≠ i} (z_i − z_j)⁻¹ K_{ij}`.

`nabla_commute` proves `∇_i ∇_j = ∇_j ∇_i` for all `i, j`: the connection is flat. The proof has
two halves. The terms of first order in `h` cancel because `∂_i u_{ji} = u_{ij}² = ∂_j u_{ij}`
(the forms `d log(z_i − z_j)` are closed). The terms of second order are, for each third index
`m`, one commutator times `u_{ij} u_{jm} + u_{im} u_{ji} − u_{im} u_{jm} = 0` (Arnold), by the
holonomy relations `casimirK_commute_A2` and `casimirK_commute_of_disjoint`.

`Conf R n` is the universal such `S`, the localisation of `R[z_1,…,z_n]` at `∏ (z_i − z_j)`, with
its derivations `Conf.der`; `Conf.nabla_commute_defining` is the connection on `Rⁿ`-valued functions
on it, so the hypotheses above are met for every `n`.

Parallel transport and the monodromy representation of the braid group, numerical and over formal
power series in `h`, are in `QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.RepZero` and
`FormalHalfTurn`. Toledano Laredo's theorem, which compares that representation with the quantum
Weyl group action, is `KZHolonomy.toledano_laredo_orbit`.

-- Ref: [kohno1987] Kohno, "Monodromy representations of braid groups and Yang–Baxter equations"
-- Ref: [toledano-laredo2000] Toledano Laredo, arXiv math/0009181, Theorem 2.2.
-/

namespace QOU.BraidsAndKnots.CasimirFlatness

open Finset

attribute [local instance 100] LieRing.ofAssociativeRing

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

variable {ι R S E : Type*} [DecidableEq ι] [Fintype ι] [CommRing R] [CommRing S] [Algebra R S]
  [Ring E]

/-- The Casimir connection `∇_i = d_i − h Σ_{j ≠ i} u_{ij} K_{ij}` in a ring of operators `E`. -/
def nabla (σ : S →+* E) (d : ι → E) (u : ι → ι → S) (x : ι → ι → E) (h : E) (i : ι) : E :=
  d i - h * ∑ j ∈ univ.erase i, σ (u i j) * casimirK x i j

/-- **The Casimir connection is flat**, for every number of strands: `[∇_i, ∇_j] = 0`.

Cited result: arxiv-math-0009181v3#theorem:2.2 (part; missing: the simple Lie algebras other than `𝔰𝔩_n`) -/
theorem nabla_commute {σ : S →+* E} {d : ι → E} {D : ι → Derivation R S S} {z : ι → S}
    {u : ι → ι → S} {x : ι → ι → E} {h : E}
    (hx : GLRelations x) (hu : ∀ i j, i ≠ j → u i j * (z i - z j) = 1)
    (hz : ∀ i j, D i (z j) = if i = j then 1 else 0)
    (hdσ : ∀ i s, d i * σ s = σ s * d i + σ (D i s)) (hdd : ∀ i j, Commute (d i) (d j))
    (hσx : ∀ s i j, Commute (σ s) (x i j)) (hdx : ∀ i j k, Commute (d i) (x j k))
    (hhd : ∀ i, Commute h (d i)) (hhσ : ∀ s, Commute h (σ s)) (hhx : ∀ i j, Commute h (x i j))
    (i j : ι) : Commute (nabla σ d u x h i) (nabla σ d u x h j) := by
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
  have hcK : ∀ {a : E}, (∀ i j, Commute a (x i j)) → ∀ i j, Commute a (casimirK x i j) :=
    fun ha i j => ((ha i j).mul_right (ha j i)).add_right ((ha j i).mul_right (ha i j))
  refine connection_commute (U := fun i j => σ (u i j)) (K := casimirK x) ?_
    (fun i j => hcK (hσx _)) (casimirK_symm x) ?_ ?_
    (fun i j k l => casimirK_commute_of_disjoint hx) (fun i j k => casimirK_commute_A2 hx)
    hdd (fun i => hcK (hdx i)) ?_ hhd (fun i j => hhσ _) (hcK hhx) i j
  · exact fun i j k l => (Commute.all (u i j) (u k l)).map σ
  · intro i j hij; (try dsimp only); rw [hanti i j hij, map_neg]
  · intro i j m hij him hjm
    simp only [← map_mul, ← map_add, ← map_sub]
    rw [← map_zero σ, hanti i j hij]
    congr 1
    linear_combination (-(u i j * u j m)) * hu i m him + u i m * u j m * hu i j hij +
      u i m * u i j * hu j m hjm
  · intro i j l hij hjl
    try dsimp only
    rw [Ring.lie_def, hdσ, add_sub_cancel_left, hDu i j l hij hjl, apply_ite σ, map_mul, map_zero]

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
    Derivation.mk'
      { toFun := fun s => der R n i (der R n j s) - der R n j (der R n i s)
        map_add' := fun a b => by simp only [map_add]; ring
        map_smul' := fun r a => by simp [smul_sub] }
      fun a b => by simp [Derivation.leibniz]; ring
  have : B = 0 := der_ext R n fun k => by
    change der R n i (der R n j (z R n k)) - der R n j (der R n i (z R n k)) = 0
    rw [der_z, der_z]
    split_ifs <;> simp
  exact sub_eq_zero.mp (DFunLike.congr_fun this s)

/-! #### `Rⁿ`-valued functions on configuration space -/

variable {R n}

/-- Operators on `Rⁿ`-valued functions on configuration space. -/
abbrev Op (R : Type*) [CommRing R] (n : ℕ) := AddMonoid.End (Fin n → Conf R n)

/-- Multiplication by a function. -/
noncomputable def mulOp : Conf R n →+* Op R n where
  toFun s := { toFun := fun v k => s * v k
               map_zero' := by ext; simp
               map_add' := fun v w => by ext; simp [mul_add] }
  map_one' := AddMonoidHom.ext fun v => funext fun k => one_mul (v k)
  map_mul' a b := AddMonoidHom.ext fun v => funext fun k => mul_assoc a b (v k)
  map_zero' := AddMonoidHom.ext fun v => funext fun k => zero_mul (v k)
  map_add' a b := AddMonoidHom.ext fun v => funext fun k => add_mul a b (v k)

/-- `∂_i` applied to each component. -/
noncomputable def derOp (i : Fin n) : Op R n where
  toFun v k := der R n i (v k)
  map_zero' := by ext; simp
  map_add' v w := by ext; simp

/-- The elementary endomorphism `e_{ij}` of `Rⁿ`, applied pointwise. -/
noncomputable def unitOp (i j : Fin n) : Op R n where
  toFun v := Pi.single i (v j)
  map_zero' := by simp
  map_add' v w := by simp [Pi.single_add]

/-- The pointwise `e_{ij}` satisfy the `𝔤𝔩_n` relations. -/
theorem unitOp_relations : GLRelations (unitOp (R := R) (n := n)) := by
  have hm : ∀ i j k l : Fin n,
      unitOp i j * unitOp k l = if j = k then unitOp (R := R) i l else 0 := by
    intro i j k l
    refine AddMonoidHom.ext fun v => ?_
    change (Pi.single i ((Pi.single k (v l) : Fin n → Conf R n) j) : Fin n → Conf R n) = _
    by_cases hjk : j = k
    · subst hjk; rw [Pi.single_eq_same, if_pos rfl]; rfl
    · rw [Pi.single_eq_of_ne hjk, if_neg hjk, Pi.single_zero]; rfl
  intro i j k l
  rw [hm, hm]

/-- **The Casimir connection on the configuration space of `n` distinct points is flat**, on
functions with values in the defining representation `Rⁿ` of `𝔤𝔩_n`, for every parameter `h ∈ R`. -/
theorem nabla_commute_defining (h : R) (i j : Fin n) :
    Commute (nabla mulOp derOp (u R n) unitOp (mulOp (algebraMap R (Conf R n) h)) i)
      (nabla mulOp derOp (u R n) unitOp (mulOp (algebraMap R (Conf R n) h)) j) := by
  have hσx : ∀ (s : Conf R n) i j, Commute (mulOp s) (unitOp i j) := by
    intro s i j
    refine AddMonoidHom.ext fun v => funext fun k => ?_
    change s * (Pi.single i (v j) : Fin n → Conf R n) k =
      (Pi.single i (s * v j) : Fin n → Conf R n) k
    simp only [Pi.single_apply]; split_ifs <;> simp
  have hdσ : ∀ i (s : Conf R n), derOp i * mulOp s = mulOp s * derOp i + mulOp (der R n i s) := by
    intro i s
    refine AddMonoidHom.ext fun v => funext fun k => ?_
    change der R n i (s * v k) = s * der R n i (v k) + der R n i s * v k
    rw [Derivation.leibniz, smul_eq_mul, smul_eq_mul, mul_comm (v k)]
  refine CasimirFlatness.nabla_commute (D := der R n) unitOp_relations
    (fun _ _ hij => Ring.inverse_mul_cancel _ (isUnit_sub R n hij)) (der_z R n) hdσ ?_ hσx ?_ ?_
    (fun s => (Commute.all _ s).map mulOp) (hσx _) i j
  · exact fun i j => AddMonoidHom.ext fun v => funext fun k => der_comm R n i j (v k)
  · intro i j k
    refine AddMonoidHom.ext fun v => funext fun l => ?_
    change der R n i ((Pi.single j (v k) : Fin n → Conf R n) l) =
      (Pi.single j (der R n i (v k)) : Fin n → Conf R n) l
    simp only [Pi.single_apply]; split_ifs <;> simp
  · intro i
    refine AddMonoidHom.ext fun v => funext fun k => ?_
    change algebraMap R (Conf R n) h * der R n i (v k) = der R n i (algebraMap R (Conf R n) h * v k)
    rw [Derivation.leibniz, Derivation.map_algebraMap, smul_zero, add_zero, smul_eq_mul]

end Conf

end Conf

end QOU.BraidsAndKnots.CasimirFlatness
