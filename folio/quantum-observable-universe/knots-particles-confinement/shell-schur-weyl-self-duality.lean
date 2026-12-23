import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import BraidKnotOctonion.ExplicitCentralIdempotentCentreBasis
import BraidKnotOctonion.HashBlockIdempotent
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.LinearAlgebra.Finsupp.LinearCombination
import Mathlib.Algebra.Algebra.Hom
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Tactic

/-!
# QOU.BraidKnot.ShellSchurWeylSelfDuality

`prop:shell-schur-weyl-self-duality`.

Transposition of partitions comes from the algebra automorphism `#` of the Iwahori–Hecke
algebra `H_n(q) = Hecke K q qi n` (relation `σ_i² = (q − qi)σ_i + q·qi`), `σ_i ↦ h − σ_i`
with `h = q − qi`; when `q·qi = 1` this is `σ_i ↦ −σ_i⁻¹`.

* `hashGen_quadratic`, `hashGen_braid`, `hashGen_commute`: `h − σ` again satisfies the Hecke
  quadratic, the braid relation and far commutation;
* `hash`: the algebra endomorphism of `H_n(q)` they define (universal property `Hecke.lift`);
* `hash_hash`: `# ∘ # = id`, because `h − (h − σ_i) = σ_i`; so `hashEquiv` is an automorphism;
* `linearIndependent_of_orthogonal_idempotents`: nonzero orthogonal idempotents are linearly
  independent over `K` when `A` has no zero `K`-divisors;
* `fixed_iff_coeff_symm`: if an algebra map permutes a linearly independent family by an
  involution `τ`, then `Σ x_λ e_λ` is fixed iff `x_λ = x_{τ λ}`;
* `hash_centralIdem`: `#e_λ = e_{λ*}` for the central idempotents at generic `q`, from
  `CentralIdempotentInvolution.IsHash.map_centralIdem`;
* `hash_blockIdem`, `linearIndependent_blockIdem`: `#e_λ = e_{λ*}` and the linear independence of the
  `e_λ` over any commutative ring in which `q` and `1 + q² + ⋯ + q^{2(k-1)}`, `1 ≤ k ≤ n`, are units;
* `blockIdem_eq_centralIdem`: over a field, for `q` not a root of unity, these `e_λ` are the explicit
  Murphy–Lagrange idempotents `centralIdem`;
* `shell_schur_weyl_self_duality`: the statement of the block. Nothing is assumed.
-- Ref: [mathas1999] Iwahori–Hecke algebras and Schur algebras, Ch. 3
-- Ref: [dipper-james1986]
-/

namespace QOU.BraidKnot.ShellSchurWeylSelfDuality

section Generator
variable {k A : Type*} [CommRing k] [Ring A] [Algebra k A]

/-- The image of a Hecke generator under `#`: `σ ↦ h − σ`. -/
def hashGen (h : k) (a : A) : A := algebraMap k A h - a

theorem hashGen_quadratic (h c : k) (a : A) (ha : a * a = h • a + c • 1) :
    hashGen h a * hashGen h a = h • hashGen h a + c • 1 := by
  simp only [hashGen, Algebra.algebraMap_eq_smul_one]
  rw [sub_mul, mul_sub, mul_sub, ha]
  simp only [smul_mul_assoc, mul_smul_comm, one_mul, mul_one, smul_smul, smul_sub]
  abel

theorem hashGen_braid (h c : k) (a b : A) (ha : a * a = h • a + c • 1)
    (hb : b * b = h • b + c • 1) (hab : a * b * a = b * a * b) :
    hashGen h a * hashGen h b * hashGen h a
      = hashGen h b * hashGen h a * hashGen h b := by
  simp only [hashGen, Algebra.algebraMap_eq_smul_one]
  have key : ((h • (1 : A)) - a) * (h • 1 - b) * (h • 1 - a)
      - (h • 1 - b) * (h • 1 - a) * (h • 1 - b)
      = (h * h) • (b - a) + h • (a * a - b * b) - (a * b * a - b * a * b) := by
    simp only [sub_mul, mul_sub, smul_mul_assoc, mul_smul_comm, one_mul, mul_one,
      smul_smul, smul_sub]
    noncomm_ring
  rw [ha, hb, hab] at key
  rw [← sub_eq_zero, key]
  simp only [add_sub_add_right_eq_sub, ← smul_sub, smul_smul, sub_self]
  rw [sub_zero, ← smul_add]; simp

theorem hashGen_commute (h : k) (a b : A) (hab : a * b = b * a) :
    hashGen h a * hashGen h b = hashGen h b * hashGen h a := by
  simp only [hashGen, Algebra.algebraMap_eq_smul_one, sub_mul, mul_sub, smul_mul_assoc,
    mul_smul_comm, one_mul, mul_one, smul_sub, hab]
  abel

theorem hashGen_hashGen (h : k) (a : A) : hashGen h (hashGen h a) = a := by
  simp [hashGen]
end Generator

section HashAutomorphism
open QOU.SchurWeyl

variable (K : Type*) [CommRing K] (q qi : K) (n : ℕ)

/-- **The automorphism `#` of `H_n(q)`** on generators: `σ_i ↦ (q − qi) − σ_i`, extended by
the universal property of the Hecke algebra. -/
noncomputable def hash : Hecke K q qi n →ₐ[K] Hecke K q qi n :=
  Hecke.lift K q qi n (fun i => hashGen (q - qi) (Hecke.σ K q qi n i))
    (fun i => hashGen_quadratic _ _ _ (Hecke.σ_quadratic K q qi n i))
    (fun i hi => hashGen_braid _ _ _ _ (Hecke.σ_quadratic K q qi n i)
      (Hecke.σ_quadratic K q qi n _) (Hecke.σ_braid K q qi n i hi))
    (fun i j hij => hashGen_commute _ _ _ (Hecke.σ_commute K q qi n i j hij))

@[simp] theorem hash_σ (i : Fin n) :
    hash K q qi n (Hecke.σ K q qi n i) = algebraMap K _ (q - qi) - Hecke.σ K q qi n i :=
  Hecke.lift_σ K q qi n _ _ _ _ i

/-- **`# ∘ # = id`.** On a generator, `h − (h − σ_i) = σ_i`. -/
theorem hash_hash : (hash K q qi n).comp (hash K q qi n) = AlgHom.id K _ := by
  apply Hecke.hom_ext
  intro i
  simp only [AlgHom.comp_apply, hash_σ, map_sub, AlgHom.commutes, AlgHom.id_apply]
  abel

/-- `#` as an algebra automorphism of `H_n(q)` (it is its own inverse). -/
noncomputable def hashEquiv : Hecke K q qi n ≃ₐ[K] Hecke K q qi n :=
  AlgEquiv.ofAlgHom (hash K q qi n) (hash K q qi n) (hash_hash K q qi n) (hash_hash K q qi n)

end HashAutomorphism

section Fixed
variable {k A ι : Type*} [CommRing k] [Ring A] [Algebra k A] [Fintype ι]

/-- Nonzero pairwise orthogonal idempotents are linearly independent, when `A` has no zero
`k`-divisors (for instance `k` a field). -/
theorem linearIndependent_of_orthogonal_idempotents [DecidableEq ι] [NoZeroSMulDivisors k A]
    (e : ι → A) (hmul : ∀ i j, e i * e j = if i = j then e i else 0) (hne : ∀ i, e i ≠ 0) :
    LinearIndependent k e := by
  rw [Fintype.linearIndependent_iff]
  intro g hg j
  have h1 : (∑ i, g i • e i) * e j = g j • e j := by
    rw [Finset.sum_mul]
    simp only [smul_mul_assoc, hmul]
    simp
  rw [hg, zero_mul] at h1
  exact (smul_eq_zero.mp h1.symm).resolve_right (hne j)

theorem fixed_iff_coeff_symm (φ : A →ₐ[k] A) (e : ι → A) (he : LinearIndependent k e)
    (τ : ι ≃ ι) (hτ : ∀ i, τ (τ i) = i) (hφ : ∀ i, φ (e i) = e (τ i)) (x : ι → k) :
    φ (∑ i, x i • e i) = ∑ i, x i • e i ↔ ∀ i, x i = x (τ i) := by
  have hmap : φ (∑ i, x i • e i) = ∑ j, x (τ j) • e j := by
    rw [map_sum]
    simp only [map_smul, hφ]
    exact Fintype.sum_equiv τ _ _ fun i => by rw [hτ]
  rw [hmap]
  constructor
  · intro hfix
    have h0 : ∑ j, (x (τ j) - x j) • e j = 0 := by
      simp only [sub_smul, Finset.sum_sub_distrib, hfix, sub_self]
    intro i
    have := Fintype.linearIndependent_iff.mp he _ h0 i
    exact (sub_eq_zero.mp this).symm
  · intro hx
    exact Finset.sum_congr rfl fun j _ => by rw [← hx j]
end Fixed

section Main
open QOU.SchurWeyl QOU.BraidKnot.ExplicitCentralIdempotentGeneral
  QOU.BraidKnot.CentralIdempotentInvolution

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- `#` is the sign twist `σ_i ↦ −σ_i⁻¹` of `CentralIdempotentInvolution`. -/
theorem isHash_hash : IsHash q n (hash K q q⁻¹ n) :=
  ⟨fun i => by
    rw [hash_σ, Hecke.σInv, Algebra.algebraMap_eq_smul_one]
    abel⟩

include hq0 hq2 in
/-- **`#e_λ = e_{λ*}`** for every `λ ⊢ n + 1`. -/
theorem hash_centralIdem (lam : Nat.Partition (n + 1)) :
    hash K q q⁻¹ n (centralIdem q n lam) = centralIdem q n (conjPart n lam) :=
  IsHash.map_centralIdem q hq0 hq2 n (isHash_hash q n) lam

/-- Conjugating a partition twice gives it back. -/
theorem conjPart_conjPart (lam : Nat.Partition (n + 1)) : conjPart n (conjPart n lam) = lam :=
  QOU.Mathlib.partitionShape_injective (by
    rw [partitionShape_conjPart, partitionShape_conjPart, YoungDiagram.transpose_transpose])

include hq0 hq2 in
/-- The central idempotents `e_λ` are linearly independent. -/
theorem linearIndependent_centralIdem : LinearIndependent K (centralIdem q n) := by
  refine linearIndependent_of_orthogonal_idempotents _ (fun lam mu => ?_)
    (fun lam => centralIdem_ne_zero q hq0 hq2 n lam)
  split_ifs with h
  · subst h; exact centralIdem_idem q hq0 hq2 n lam
  · exact centralIdem_orth q hq0 hq2 n h

end Main

section Ring
open QOU.SchurWeyl QOU.SchurWeyl.UniformSplitting QOU.SchurWeyl.HashBlock QOU.Mathlib
  QOU.BraidKnot.ExplicitCentralIdempotentGeneral QOU.BraidKnot.CentralIdempotentInvolution

variable {R : Type*} [CommRing R] {q : Rˣ} {m : ℕ}

theorem hash_eq : ShellSchurWeylSelfDuality.hash R (q : R) ((q⁻¹ : Rˣ) : R) m = HashBlock.hash q m := by
  apply Hecke.hom_ext
  intro i
  rw [hash_σ, HashBlock.hash_σ, Hecke.σInv, Algebra.algebraMap_eq_smul_one, neg_sub]

/-- **`#e_λ = e_{λ*}`** over a commutative ring. -/
theorem hash_blockIdem (h : QIntUnits q (m + 1)) (lam : Nat.Partition (m + 1)) :
    ShellSchurWeylSelfDuality.hash R (q : R) ((q⁻¹ : Rˣ) : R) m (blockIdem h lam)
      = blockIdem h (conjPart m lam) := by
  rw [hash_eq]; exact HashBlock.hash_blockIdem h lam

theorem linearIndependent_blockIdem (h : QIntUnits q (m + 1)) :
    LinearIndependent R (blockIdem h) := by
  have h1 := (blockBasis h).linearIndependent.map' (Subalgebra.val _).toLinearMap
    (LinearMap.ker_eq_bot.2 Subtype.val_injective)
  exact (funext fun lam => congrArg Subtype.val (blockBasis_apply h lam) :
    (Subalgebra.val _).toLinearMap ∘ (blockBasis h) = blockIdem h) ▸ h1

/-! ### Over a field, the block idempotents are the explicit central idempotents -/

section Explicit
open QOU.SchurWeyl.JMProjector QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable
  QOU.BraidKnot.SeminormalGeneral
open QOU.SchurWeyl.SemisimpleCriterion (exists_cont_ne exists_cell_ne Blocks)

variable {K : Type*} [Field K] (q : K) (hq0 : q ≠ 0)
  (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

include hq2 in
/-- For `q` not a root of unity in a field, every `1 + q² + ⋯ + q^{2(k-1)}`, `k ≥ 1`, is a unit. -/
theorem qIntUnits_of_notRootOfUnity (N : ℕ) : QIntUnits (Units.mk0 q hq0) N := by
  intro k h1 _
  rw [isUnit_iff_ne_zero]
  intro h0
  have h := geom_sum_mul (q ^ 2) k
  rw [show ∑ i ∈ Finset.range k, (q ^ 2) ^ i = 0 from h0, zero_mul, ← pow_mul] at h
  exact hq2 (2 * k) (by omega) (sub_eq_zero.1 h.symm)

include hq2 in
theorem qz_eq_qInt2 (c : ℤ) : qz (Units.mk0 q hq0) c = qInt2 q c := by
  have hs : q ^ 2 - 1 ≠ 0 := sub_ne_zero.mpr (GenericParameter.sq_ne_one hq2)
  refine mul_left_cancel₀ hs ?_
  rw [sq_sub_one_mul_qInt2 q hq0]
  refine (sq_sub_one_mul_qz (Units.mk0 q hq0) c).trans ?_
  simp [QOU.BraidKnot.SeminormalGeneral.qpow2]

include hq0 in
theorem jm_eq_smul_jmAdd : ∀ k, jm q q⁻¹ n k = q • jmAdd q n k
  | 0 => by simp [jm, jmAdd, jmAddIn]
  | k + 1 => by
      by_cases hk : k < n
      · rw [jm, dif_pos hk, jm_eq_smul_jmAdd k,
          show jmAdd q n (k + 1) = _ from jmAddIn_succ q _ hk, smul_add, smul_smul,
          mul_inv_cancel₀ hq0, one_smul, mul_smul_comm, smul_mul_assoc, add_comm]
      · rw [jm, dif_neg hk, jm_eq_smul_jmAdd k,
          show jmAdd q n (k + 1) = _ from jmAddIn_succ_of_le q _ (by omega)]

include hq0 hq2 in
theorem jmAdd_mul_proj {lam : Nat.Partition (n + 1)}
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) {k : ℕ} (hk : k ≤ n) :
    jmAdd q n k * proj q n T = qInt2 q (contentVec T k) • proj q n T := by
  refine (AnyChar.heckeWedderburnF q hq0 hq2 n).injective ?_
  rw [map_mul, map_smul, proj_eq_symm q hq0 hq2 n, AlgEquiv.apply_symm_apply]
  funext nu
  rw [Pi.mul_apply, Pi.smul_apply]
  by_cases hn : nu = lam
  · subst hn
    rw [Pi.single_eq_same]
    have e : AnyChar.heckeWedderburnF q hq0 hq2 n (jmAdd q n k) nu
        = seminormalRep q hq0 hq2 n (partitionShape_card_succ nu) (jmAdd q n k) := rfl
    rw [e, seminormalRep_jmAdd q hq0 hq2 n _ k hk]
    ext S U
    rw [Matrix.diagonal_mul, Matrix.smul_apply, smul_eq_mul]
    by_cases hS : T = S
    · rw [hS]
    · rw [Matrix.single_apply_of_row_ne hS, mul_zero, mul_zero]
  · rw [Pi.single_eq_of_ne hn, mul_zero, smul_zero]

/-- The explicit projector of a tableau of shape `λ` vanishes on `V_μ`, `μ ≠ λ`. -/
theorem rep_proj_of_ne {lam mu : Nat.Partition (n + 1)} (hne : mu ≠ lam)
    (T : QOU.Mathlib.StandardYoungTableau (partitionShape lam)) :
    rep (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) (partitionShape mu) (proj q n T) = 0 := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)
  refine LinearMap.ext fun f => funext fun S => ?_
  let T' := SeminormalBridge.sytEquivFilling (partitionShape_card_succ lam) T
  obtain ⟨k, hk0, hkn⟩ := exists_cont_ne T'.2 S.2
    (exists_cell_ne partitionShape_injective (U := ⟨lam, T'⟩) (V := ⟨mu, S⟩)
      fun he => hne (congrArg Sigma.fst he).symm)
  have hu : IsUnit (qz (Units.mk0 q hq0) (cont (T'.1 k).1) - qz (Units.mk0 q hq0) (cont (S.1 k).1)) := by
    rw [qz_sub]; exact (isUnit_qpow2 _ _).mul (h.isUnit hk0 hkn)
  have hc : cont (T'.1 k).1 = contentVec T k := rfl
  have h1 : jm q q⁻¹ n k * proj q n T = (q * qz (Units.mk0 q hq0) (cont (T'.1 k).1)) • proj q n T := by
    rw [jm_eq_smul_jmAdd q hq0 n, smul_mul_assoc, jmAdd_mul_proj q hq0 hq2 n T (Nat.lt_succ_iff.1 k.2),
      smul_smul, hc, qz_eq_qInt2 q hq0 hq2]
  have h2 := congrArg (fun y => rep h (partitionShape mu) y f S) h1
  have h3 : rep h (partitionShape mu) (jm q q⁻¹ n k * proj q n T) f S
      = q * qz (Units.mk0 q hq0) (cont (S.1 k).1) * rep h (partitionShape mu) (proj q n T) f S := by
    rw [map_mul, Module.End.mul_apply]
    exact rep_jm h _ k k.2 _ S
  have h4 : rep h (partitionShape mu)
        ((q * qz (Units.mk0 q hq0) (cont (T'.1 k).1)) • proj q n T) f S
      = q * qz (Units.mk0 q hq0) (cont (T'.1 k).1) * rep h (partitionShape mu) (proj q n T) f S := by
    rw [map_smul]; rfl
  have h5 : (q * (qz (Units.mk0 q hq0) (cont (T'.1 k).1) - qz (Units.mk0 q hq0) (cont (S.1 k).1)))
      * rep h (partitionShape mu) (proj q n T) f S = 0 := by
    linear_combination h3 - h4 - h2
  exact ((isUnit_iff_ne_zero.2 hq0).mul hu).mul_right_eq_zero.1 h5

/-- **The block idempotents are the explicit central idempotents**, over a field and for `q` not a
root of unity. -/
theorem blockIdem_eq_centralIdem (lam : Nat.Partition (n + 1)) :
    blockIdem (qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)) lam = centralIdem q n lam := by
  set h := qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1)
  have hz : ∀ nu mu, mu ≠ nu → rep h (partitionShape mu) (centralIdem q n nu) = 0 := fun nu mu hne => by
    rw [centralIdem, map_sum]
    exact Finset.sum_eq_zero fun T _ => rep_proj_of_ne q hq0 hq2 n hne T
  refine ext_rep h fun mu => ?_
  rw [rep_blockIdem]
  split_ifs with hm
  · subst hm
    have e := congrArg (rep h (partitionShape mu)) (sum_centralIdem q hq0 hq2 n)
    rw [map_sum, Finset.sum_eq_single mu (fun nu _ hn => hz nu mu hn.symm)
      (fun hS => absurd (Finset.mem_univ mu) hS)] at e
    exact (e.trans (map_one _)).symm
  · exact (hz lam mu hm).symm

end Explicit

/-- **`prop:shell-schur-weyl-self-duality`.**

1. Over any commutative ring, `σ_i ↦ (q − qi) − σ_i` defines an algebra endomorphism `#` of
   `H_n(q)` with `# ∘ # = id`.
2. Over a commutative ring in which `q` and `1 + q² + ⋯ + q^{2(k-1)}`, `1 ≤ k ≤ n`, are units, let
   `e_λ` act as `1` on the block `λ` and as `0` on the others. Then `#(e_λ) = e_{λ*}`, and
   `#(Σ x_λ e_λ) = Σ x_λ e_λ ↔ ∀ λ, x_λ = x_{λ*}`.
3. Over a field, for `q ≠ 0` not a root of unity, the hypothesis of 2 holds and the `e_λ` are the
   central idempotents given by the explicit formula `centralIdem`. -/
theorem shell_schur_weyl_self_duality :
    (∀ (R : Type*) [CommRing R] (q qi : R) (n : ℕ),
      (∀ i, hash R q qi n (Hecke.σ R q qi n i) = algebraMap R _ (q - qi) - Hecke.σ R q qi n i) ∧
      (hash R q qi n).comp (hash R q qi n) = AlgHom.id R _) ∧
    (∀ (R : Type*) [CommRing R] (q : Rˣ) (m : ℕ) (h : QIntUnits q (m + 1)),
      (∀ lam mu, rep h (partitionShape mu) (blockIdem h lam) = if mu = lam then 1 else 0) ∧
      (∀ lam, hash R (q : R) ((q⁻¹ : Rˣ) : R) m (blockIdem h lam) = blockIdem h (conjPart m lam)) ∧
      ∀ x : Nat.Partition (m + 1) → R,
        hash R (q : R) ((q⁻¹ : Rˣ) : R) m (∑ lam, x lam • blockIdem h lam)
            = ∑ lam, x lam • blockIdem h lam ↔ ∀ lam, x lam = x (conjPart m lam)) ∧
    (∀ (K : Type*) [Field K] (q : K) (hq0 : q ≠ 0), GenericParameter.NotRootOfUnity q → ∀ n : ℕ,
      ∃ h : QIntUnits (Units.mk0 q hq0) (n + 1), ∀ lam, blockIdem h lam = centralIdem q n lam) :=
  ⟨fun R _ q qi n => ⟨hash_σ R q qi n, hash_hash R q qi n⟩,
    fun _ _ _ m h => ⟨rep_blockIdem h, hash_blockIdem h, fun x =>
      fixed_iff_coeff_symm _ _ (linearIndependent_blockIdem h)
        ⟨conjPart m, conjPart m, conjPart_conjPart m, conjPart_conjPart m⟩
        (conjPart_conjPart m) (hash_blockIdem h) x⟩,
    fun _ _ q hq0 hq2 n =>
      ⟨qIntUnits_of_notRootOfUnity q hq0 hq2 (n + 1), blockIdem_eq_centralIdem q hq0 hq2 n⟩⟩

end Ring
end QOU.BraidKnot.ShellSchurWeylSelfDuality
