import HeckeTemperleyLieb.SchurWeyl.HeckeAlgebra
import BraidKnotOctonion.ExplicitCentralIdempotentCentreBasis
import BraidKnotOctonion.HeckeSplitQuantumIntegers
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
* `hash_jm_mul`: `#(L̃_k) L_k = -L̃_k` for the Jucys–Murphy elements `L_k = 1 + (q - q⁻¹)L̃_k`;
* `hash_unit`: `#` sends the diagonal matrix unit of a tableau to that of the transposed tableau;
* `hash_blockIdem`: `#e_λ = e_{λ*}` for the block idempotents, over every commutative ring in which
  the quantum integers `[1], …, [n+1]` are units;
* `hash_centralIdem`: over a field, with `q` not a root of unity, the same for the central
  idempotents given by the Jucys–Murphy formula;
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

section Blocks
open QOU.SchurWeyl QOU.SchurWeyl.HeckeSeparable QOU.BraidKnot.CentralIdempotentInvolution
open MathlibExt.SymmetricCasimir Finset
open QOU.Mathlib (partitionShape)

variable {R : Type*} [CommRing R] {q qi : R} {n : ℕ}

theorem hash_σ_mul_σ (hqi : q * qi = 1) (i : Fin n) :
    hash R q qi n (Hecke.σ R q qi n i) * Hecke.σ R q qi n i = -1 := by
  rw [hash_σ, sub_mul, Hecke.σ_quadratic, hqi, one_smul, ← Algebra.smul_def]
  abel

/-- `#(L̃_k) L_k = -L̃_k`, where `L_k = 1 + (q - q⁻¹) L̃_k` is the multiplicative Jucys–Murphy
element. So `#` replaces the eigenvalue `q^c [c]` of `L̃_k` by `q^{-c} [-c]`. -/
theorem hash_jm_mul (hqi : q * qi = 1) :
    ∀ k, hash R q qi n (jm q qi n k) * (1 + (q - qi) • jm q qi n k) = -jm q qi n k
  | 0 => by simp [jm]
  | k + 1 => by
    have ih := hash_jm_mul hqi k
    simp only [jm]
    split_ifs with hk
    · set s := Hecke.σ R q qi n ⟨k, hk⟩
      set x := jm q qi n k
      set y := hash R q qi n x
      have h1 : hash R q qi n s * s = -1 := hash_σ_mul_σ hqi _
      have h2 : hash R q qi n s = (q - qi) • 1 - s := by
        rw [hash_σ, Algebra.algebraMap_eq_smul_one]
      have h3 : s * s = (q - qi) • s + 1 := by rw [Hecke.σ_quadratic, hqi, one_smul]
      set t := hash R q qi n s
      have h4 : 1 + (q - qi) • (s + s * x * s) = s * (1 + (q - qi) • x) * s := by
        rw [mul_add, add_mul, mul_one, h3, mul_smul_comm, smul_mul_assoc, smul_add]; abel
      rw [map_add, map_mul, map_mul, h4]
      calc (t + t * y * t) * (s * (1 + (q - qi) • x) * s)
          = t * s * (1 + (q - qi) • x) * s + t * y * (t * s) * (1 + (q - qi) • x) * s := by
            simp only [add_mul, mul_assoc]
        _ = -((1 + (q - qi) • x) * s) - t * (y * (1 + (q - qi) • x)) * s := by
            rw [h1]
            simp only [mul_neg, neg_mul, one_mul, mul_one, mul_assoc]
            abel
        _ = -(s + s * x * s) := by
            rw [ih, h2]
            simp only [add_mul, sub_mul, mul_neg, neg_mul, one_mul, smul_mul_assoc]
            abel
    · exact ih

variable {e : Hecke R q qi n ≃ₐ[R]
    ∀ lam : Nat.Partition (n + 1), Module.End R (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → R)}

/-- The Jucys–Murphy elements act on the vector of a tableau by its contents:
`L̃_k v_s = q^c [c] v_s`, with `c` the content of the cell of `s` that holds `k + 1`. -/
def ActsByContents (e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
    Module.End R (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → R)) : Prop :=
  ∀ (s : Tab n), ∀ k ≤ n,
    e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1

/-- The transposed tableau, together with its shape. -/
noncomputable def transposeTab (t : Tab n) : Tab n := ⟨conjPart n t.1, tr n t.2⟩

theorem content_transposeTab (t : Tab n) {k : ℕ} (hk : k ≤ n) :
    (transposeTab t).content k = -t.content k :=
  contentVec_tr n t.2 (mem_range.2 (by omega))

/-- Conjugating a partition twice gives it back. -/
theorem conjPart_conjPart (n : ℕ) (lam : Nat.Partition (n + 1)) :
    conjPart n (conjPart n lam) = lam :=
  QOU.Mathlib.partitionShape_injective (by
    rw [partitionShape_conjPart, partitionShape_conjPart, YoungDiagram.transpose_transpose])

theorem transposeTab_surjective : Function.Surjective (transposeTab (n := n)) := by
  rintro ⟨mu, s⟩
  obtain ⟨lam, rfl⟩ : ∃ lam, conjPart n lam = mu := ⟨_, conjPart_conjPart n mu⟩
  obtain ⟨t, rfl⟩ := (tr_bijective n lam).2 s
  exact ⟨⟨lam, t⟩, rfl⟩

/-- The idempotent of the block `λ` of a split Hecke algebra: the element that acts as the identity
on the block `λ` and as `0` on the others. -/
noncomputable def blockIdem (e : Hecke R q qi n ≃ₐ[R]
    ∀ lam : Nat.Partition (n + 1), Module.End R (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → R))
    (lam : Nat.Partition (n + 1)) : Hecke R q qi n := e.symm (Pi.single lam 1)

theorem blockIdem_eq_sum (lam : Nat.Partition (n + 1)) :
    blockIdem e lam = ∑ t, unit e lam t t := by
  rw [blockIdem, ← sum_elem]
  simp only [unit, ← map_sum]
  congr 1
  exact map_sum (LinearMap.single R (fun lam : Nat.Partition (n + 1) =>
    Module.End R (QOU.Mathlib.StandardYoungTableau (partitionShape lam) → R)) lam) _ _

/-- The block idempotents are linearly independent: `x_λ` is read off on any tableau of shape
`λ`. -/
theorem linearIndependent_blockIdem : LinearIndependent R (blockIdem e) := by
  rw [Fintype.linearIndependent_iff]
  intro g hg lam
  obtain ⟨t⟩ : Nonempty (QOU.Mathlib.StandardYoungTableau (partitionShape lam)) := inferInstance
  have h := congrArg (fun x => e x lam (Pi.single t 1) t) hg
  simp only [map_sum, map_smul, blockIdem, e.apply_symm_apply, Finset.sum_apply, Pi.smul_apply,
    LinearMap.sum_apply, LinearMap.smul_apply, map_zero, Pi.zero_apply, LinearMap.zero_apply] at h
  rw [sum_eq_single lam (fun m _ hm => by rw [Pi.single_eq_of_ne hm.symm]; simp)
    (fun h => absurd (mem_univ _) h), Pi.single_eq_same] at h
  simpa using h

variable (hqi : q * qi = 1)
  (he : ActsByContents e)

include hqi he in
/-- On the vector of a tableau with contents `c`, `#(L̃_k)` acts by `q^{-c} [-c]`. -/
theorem hash_jm_apply (s : Tab n) {k : ℕ} (hk : k ≤ n) :
    e (hash R q qi n (jm q qi n k)) s.1 (Pi.single s.2 1)
      = num q qi (-s.content k) • Pi.single s.2 1 := by
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  set c := s.content k
  set v : QOU.Mathlib.StandardYoungTableau (partitionShape s.1) → R := Pi.single s.2 1
  set Y := e (hash R q qi n (jm q qi n k)) s.1
  have h1 : (q - qi) * num q qi c = ↑(u ^ (2 * c)) - 1 := sub_mul_num u c
  have h2 : (↑(u ^ (2 * c)) : R) * num q qi (-c) = -num q qi c := HeckeSplit.num_neg_mul u c
  have h3 := congrArg (fun x => e x s.1 v) (hash_jm_mul (n := n) hqi k)
  simp only [map_mul, map_add, map_one, map_smul, map_neg, Pi.mul_apply, Pi.add_apply,
    Pi.one_apply, Pi.smul_apply, Pi.neg_apply, Module.End.mul_apply, LinearMap.add_apply,
    LinearMap.neg_apply, LinearMap.smul_apply, Module.End.one_apply] at h3
  rw [he s k hk, map_smul] at h3
  change Y v + (q - qi) • num q qi c • Y v = -(num q qi c • v) at h3
  rw [← map_smul, ← map_smul, ← map_add] at h3
  change Y (v + (q - qi) • num q qi c • v) = -(num q qi c • v) at h3
  have h4 : v + (q - qi) • num q qi c • v = (↑(u ^ (2 * c)) : R) • v := by
    rw [smul_smul, h1, sub_smul, one_smul]; abel
  rw [h4, map_smul, ← neg_smul, ← h2, mul_smul] at h3
  exact (u ^ (2 * c)).isUnit.smul_left_cancel.1 h3

variable (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i)))

include hqi he hN in
/-- **`#` transposes the tableaux**: it sends the diagonal matrix unit of `t` to that of the
transposed tableau. -/
theorem hash_unit (t : Tab n) :
    hash R q qi n (unit e t.1 t.2 t.2)
      = unit e (transposeTab t).1 (transposeTab t).2 (transposeTab t).2 := by
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  obtain ⟨l, hl, hsep⟩ := t.exists_sepList
  have hu : IsUnit (numProd q qi t.content l) :=
    isUnit_numProd u hN fun x hx => (hl x hx).2
  apply hu.smul_left_cancel.1
  rw [← map_smul, ← jmProd_eq_unit he t (fun x hx => (hl x hx).1) hsep]
  apply e.injective
  rw [map_smul, unit, e.apply_symm_apply]
  funext mu
  refine (Pi.basisFun R (QOU.Mathlib.StandardYoungTableau (partitionShape mu))).ext fun s => ?_
  rw [Pi.basisFun_apply]
  have h := jmProd_apply (((Pi.evalAlgHom R _ mu)).comp (e.toAlgHom.comp (hash R q qi n)))
    (Pi.single s 1) (fun k => -Tab.content ⟨mu, s⟩ k) l
    fun x hx => hash_jm_apply hqi he ⟨mu, s⟩ (hl x hx).1
  refine h.trans ?_
  by_cases hst : (⟨mu, s⟩ : Tab n) = transposeTab t
  · have hc : numProd q qi (fun k => -Tab.content ⟨mu, s⟩ k) l = numProd q qi t.content l := by
      unfold numProd
      congr 1
      refine List.map_congr_left fun x hx => ?_
      change num q qi (-Tab.content ⟨mu, s⟩ x.1) - _ = _
      rw [hst, content_transposeTab t (hl x hx).1, neg_neg]
    rw [hc]
    generalize transposeTab t = t' at hst
    subst hst
    simp only [Pi.smul_apply, Pi.single_eq_same, LinearMap.smul_apply, elem_apply, one_smul]
  · have hz : numProd q qi (fun k => -Tab.content ⟨mu, s⟩ k) l = 0 := by
      obtain ⟨s', hs'⟩ : ∃ s' : Tab n, transposeTab s' = ⟨mu, s⟩ := transposeTab_surjective _
      obtain ⟨x, hx, h⟩ := hsep s' (fun h => hst (by rw [← hs', h]))
      refine numProd_eq_zero _ _ ⟨x, hx, ?_⟩
      rw [← hs', content_transposeTab s' (hl x hx).1, neg_neg, h]
    rw [hz, zero_smul]
    generalize transposeTab t = t' at hst
    obtain ⟨lam, t'⟩ := t'
    rcases eq_or_ne mu lam with rfl | hm
    · have hs : t' ≠ s := fun h => hst (by rw [h])
      simp only [Pi.smul_apply, Pi.single_eq_same, LinearMap.smul_apply, elem_apply,
        Pi.single_eq_of_ne hs, zero_smul, smul_zero]
    · simp only [Pi.smul_apply, Pi.single_eq_of_ne hm, smul_zero, LinearMap.zero_apply]

include hqi he hN in
/-- **`#e_λ = e_{λ*}`** for the block idempotents, over a commutative ring. -/
theorem hash_blockIdem (lam : Nat.Partition (n + 1)) :
    hash R q qi n (blockIdem e lam) = blockIdem e (conjPart n lam) := by
  rw [blockIdem_eq_sum, blockIdem_eq_sum, map_sum]
  exact Fintype.sum_bijective _ (tr_bijective n lam) _ _ fun t => hash_unit hqi he hN ⟨lam, t⟩

end Blocks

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

include hq0 hq2 in
/-- The central idempotents `e_λ` are linearly independent. -/
theorem linearIndependent_centralIdem : LinearIndependent K (centralIdem q n) := by
  refine linearIndependent_of_orthogonal_idempotents _ (fun lam mu => ?_)
    (fun lam => centralIdem_ne_zero q hq0 hq2 n lam)
  split_ifs with h
  · subst h; exact centralIdem_idem q hq0 hq2 n lam
  · exact centralIdem_orth q hq0 hq2 n h

/-- **`prop:shell-schur-weyl-self-duality`.**

1. Over any commutative ring, `σ_i ↦ (q − qi) − σ_i` defines an algebra endomorphism `#` of
   `H_n(q)` with `# ∘ # = id`.
2. Let `q·qi = 1` and let the quantum integers `[1], …, [n+1]` be units of the commutative ring
   `R`; `q = 1` and roots of unity of large order are allowed. Then `H_{n+1}(q)` splits into blocks
   on which the Jucys–Murphy elements act by the contents, and for every such splitting `#` sends
   the block idempotent `e_λ` to `e_{λ*}`, and `#(Σ x_λ e_λ) = Σ x_λ e_λ ↔ ∀ λ, x_λ = x_{λ*}`.
3. Over a field, for `q ≠ 0` not a root of unity, the same holds for the central idempotents given
   by the Jucys–Murphy formula. -/
theorem shell_schur_weyl_self_duality :
    (∀ (R : Type*) [CommRing R] (q qi : R) (n : ℕ),
      (∀ i, hash R q qi n (Hecke.σ R q qi n i) = algebraMap R _ (q - qi) - Hecke.σ R q qi n i) ∧
      (hash R q qi n).comp (hash R q qi n) = AlgHom.id R _) ∧
    (∀ (R : Type*) [CommRing R] (q qi : R) (n : ℕ), q * qi = 1 →
      (∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ Finset.range m, q ^ (2 * i))) →
      (∃ e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
          Module.End R (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam) → R),
        ActsByContents e) ∧
      ∀ e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
          Module.End R (QOU.Mathlib.StandardYoungTableau (QOU.Mathlib.partitionShape lam) → R),
        ActsByContents e →
        (∀ lam, hash R q qi n (blockIdem e lam) = blockIdem e (conjPart n lam)) ∧
        ∀ x : Nat.Partition (n + 1) → R,
          hash R q qi n (∑ lam, x lam • blockIdem e lam) = ∑ lam, x lam • blockIdem e lam
            ↔ ∀ lam, x lam = x (conjPart n lam)) ∧
    (∀ (K : Type*) [Field K] (q : K), q ≠ 0 → GenericParameter.NotRootOfUnity q → ∀ n : ℕ,
      (∀ lam, hash K q q⁻¹ n (centralIdem q n lam) = centralIdem q n (conjPart n lam)) ∧
      ∀ x : Nat.Partition (n + 1) → K,
        hash K q q⁻¹ n (∑ lam, x lam • centralIdem q n lam) = ∑ lam, x lam • centralIdem q n lam
          ↔ ∀ lam, x lam = x (conjPart n lam)) :=
  ⟨fun R _ q qi n => ⟨hash_σ R q qi n, hash_hash R q qi n⟩,
    fun R _ q qi n hqi hN => ⟨HeckeSplit.exists_split_quantum_integers q qi hqi n hN, fun e he =>
      ⟨hash_blockIdem hqi he hN, fun x =>
        fixed_iff_coeff_symm (hash R q qi n) _ linearIndependent_blockIdem
          ⟨conjPart n, conjPart n, conjPart_conjPart n, conjPart_conjPart n⟩
          (conjPart_conjPart n) (hash_blockIdem hqi he hN) x⟩⟩,
    fun K _ q hq0 hq2 n => ⟨hash_centralIdem q hq0 hq2 n, fun x =>
      fixed_iff_coeff_symm (hash K q q⁻¹ n) _ (linearIndependent_centralIdem q hq0 hq2 n)
        ⟨conjPart n, conjPart n, conjPart_conjPart n, conjPart_conjPart n⟩
        (conjPart_conjPart n) (hash_centralIdem q hq0 hq2 n) x⟩⟩

end Main
end QOU.BraidKnot.ShellSchurWeylSelfDuality
