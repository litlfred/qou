import BraidKnotOctonion.HeckeCharacterTableQuantumIntegers
import BraidKnotOctonion.HeckeFrobeniusFormula
import HeckeTemperleyLieb.MarkovTraceUnique

/-!
# Characters of a split Hecke algebra under change of the ring

Let `[1]_q, …, [n+1]_q` be units of `R`. A splitting of `H_{n+1}(R, q)` over the partitions of `n + 1`
on which the Jucys–Murphy elements act by the contents of the standard tableaux (`ByContents`) exists
by `exists_split_quantum_integers`. Its diagonal matrix units are given by one formula in the
Jucys–Murphy elements, so a ring map `φ : R → S` carries them to those of `H_{n+1}(S, φ q)`, and
`χ_λ(φ x) = φ (χ_λ x)` (`blockChar_heckeMap`). In particular the characters do not depend on the
splitting; over a field of characteristic `0`, with `q` not a root of unity, they are the characters of the seminormal
representations (`blockChar_eq_character`).

An identity between characters that holds over the fractions of `ℤ[t^{±1}, [1]⁻¹, …, [n+1]⁻¹]`
therefore holds over `R`: it descends along an injective map, `exists_univ_hom` sends `t` to `q`, and
the images of the elements over the universal ring span `H_{n+1}(R, q)` (`ext_heckeMap`). A Markov
trace is carried along in the same way (`tr_heckeMap`).
-/

namespace QOU.SchurWeyl.CharTableRing

open Finset QOU.SchurWeyl.HeckeSpecialization QOU.SchurWeyl.HeckeSeparable
open MathlibExt.SymmetricCasimir QOU.SchurWeyl.HeckeInclusion
open QOU.Mathlib (StandardYoungTableau partitionShape)

variable {R S : Type*} [CommRing R] [CommRing S] {q qi : R} {n : ℕ}

/-- The Jucys–Murphy elements act on the vector of a tableau by its contents. -/
def ByContents (e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
    Module.End R (StandardYoungTableau (partitionShape lam) → R)) : Prop :=
  ∀ (s : Tab n), ∀ k ≤ n,
    e (jm q qi n k) s.1 (Pi.single s.2 1) = num q qi (s.content k) • Pi.single s.2 1

variable {e : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
    Module.End R (StandardYoungTableau (partitionShape lam) → R)}

theorem trace_elem {j : Type*} [Fintype j] [DecidableEq j] (s t : j) :
    LinearMap.trace R (j → R) (elem s t) = if s = t then 1 else 0 := by
  rw [elem, LinearMap.trace_smulRight, LinearMap.proj_apply, Pi.single_apply]
  exact if_congr eq_comm rfl rfl

/-- The characters on the matrix units. -/
theorem blockChar_unit (lam mu : Nat.Partition (n + 1))
    (s t : StandardYoungTableau (partitionShape mu)) :
    blockChar e lam (unit e mu s t) = if lam = mu ∧ s = t then 1 else 0 := by
  rw [blockChar_apply, unit, e.apply_symm_apply]
  rcases eq_or_ne lam mu with rfl | h
  · rw [Pi.single_eq_same, trace_elem]; simp
  · rw [Pi.single_eq_of_ne h, map_zero, if_neg fun h' => h h'.1]

/-- A ring map carries the diagonal matrix units to the diagonal matrix units. -/
theorem heckeMap_unit (φ : R →+* S) (hqi : q * qi = 1)
    (hN : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i))) (he : ByContents e)
    {e' : Hecke S (φ q) (φ qi) n ≃ₐ[S] ∀ lam : Nat.Partition (n + 1),
      Module.End S (StandardYoungTableau (partitionShape lam) → S)} (he' : ByContents e')
    (t : Tab n) :
    heckeMap φ q qi n (unit e t.1 t.2 t.2) = unit e' t.1 t.2 t.2 := by
  obtain ⟨l, hl, hsep⟩ := t.exists_sepList
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  have hc : IsUnit (numProd q qi t.content l) := isUnit_numProd u hN fun x hx => (hl x hx).2
  apply (hc.map φ).smul_left_cancel.1
  rw [← heckeMap_smul, ← jmProd_eq_unit he t (fun x hx => (hl x hx).1) hsep, heckeMap_jmProd,
    map_numProd, ← jmProd_eq_unit he' t (fun x hx => (hl x hx).1) hsep]

/-- **The characters commute with a change of the ring.** -/
theorem blockChar_heckeMap (φ : R →+* S) (hqi : q * qi = 1)
    (hN : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i))) (he : ByContents e)
    {e' : Hecke S (φ q) (φ qi) n ≃ₐ[S] ∀ lam : Nat.Partition (n + 1),
      Module.End S (StandardYoungTableau (partitionShape lam) → S)} (he' : ByContents e')
    (lam : Nat.Partition (n + 1)) (x : Hecke R q qi n) :
    blockChar e' lam (heckeMap φ q qi n x) = φ (blockChar e lam x) := by
  have key : ∀ mu s t, blockChar e' lam (heckeMap φ q qi n (unit e mu s t))
      = φ (blockChar e lam (unit e mu s t)) := by
    intro mu s t
    rcases eq_or_ne s t with rfl | hst
    · rw [heckeMap_unit φ hqi hN he he' ⟨mu, s⟩, blockChar_unit, blockChar_unit]
      split_ifs <;> simp
    · have h0 : unit e mu s t * unit e mu s s = 0 := by
        have h := unit_mul_mul e mu s t s s 1
        rw [mul_one, map_one] at h
        rw [h]
        simp [Pi.single_eq_of_ne hst.symm]
      rw [blockChar_unit, if_neg fun h => hst h.2, map_zero, ← unit_mul_unit e mu s s t, map_mul,
        blockChar_cyclic, ← map_mul, h0, map_zero, map_zero]
  conv_lhs => rw [HeckeSplit.eq_sum_unit e x]
  conv_rhs => rw [HeckeSplit.eq_sum_unit e x]
  simp only [map_sum, heckeMap_smul, map_smul, key, smul_eq_mul, map_mul]

/-- The characters do not depend on the splitting. -/
theorem blockChar_eq (hqi : q * qi = 1)
    (hN : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i))) (he : ByContents e)
    {e' : Hecke R q qi n ≃ₐ[R] ∀ lam : Nat.Partition (n + 1),
      Module.End R (StandardYoungTableau (partitionShape lam) → R)} (he' : ByContents e')
    (lam : Nat.Partition (n + 1)) : blockChar e' lam = blockChar e lam := by
  refine LinearMap.ext fun x => ?_
  have h := blockChar_heckeMap (RingHom.id R) hqi hN he he' lam x
  have h1 : heckeMap (RingHom.id R) q qi n x = x :=
    (HeckeCoset.stdBasisAny q qi n).repr.injective
      (Finsupp.ext fun w => heckeMap_repr (RingHom.id R) q qi n x w)
  rwa [h1] at h

/-- **The block characters are the characters of the seminormal representations**, over a field of
characteristic `0` with `q` not a root of unity. -/
theorem blockChar_eq_character {K : Type*} [Field K] [CharZero K] {q qi : K} (hqi : q * qi = 1)
    (hu : GenericParameter.GenericUnits q) {e : Hecke K q qi n ≃ₐ[K] ∀ lam : Nat.Partition (n + 1),
      Module.End K (StandardYoungTableau (partitionShape lam) → K)} (he : ByContents e)
    (lam : Nat.Partition (n + 1)) (x : Hecke K q qi n) :
    blockChar e lam x = HeckeFrobenius.character qi hqi hu n (partitionShape_card_succ lam) x := by
  obtain ⟨e₀, he₀, hσ⟩ := exists_split q qi hqi hu n fun lam lam' h => by
    obtain ⟨m, hm⟩ := contentPowSum_separates q (left_ne_zero_of_mul_eq_one hqi)
      (GenericParameter.notRootOfUnity_iff_genericUnits.2 hu) n lam lam' h
    refine ⟨m, isUnit_iff_ne_zero.2 (sub_ne_zero.2 ?_)⟩
    simpa only [contentPowSumR, GenericParameter.rzpow_eq_zpow] using hm
  have hN : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, q ^ (2 * i)) := fun k h1 _ => by
    refine isUnit_iff_ne_zero.2 fun h0 =>
      GenericParameter.notRootOfUnity_iff_genericUnits.2 hu (2 * k) (by omega) ?_
    have h2 := mul_geom_sum (q ^ 2) k
    simp only [← pow_mul] at h2
    rw [h0, mul_zero] at h2
    exact (sub_eq_zero.1 h2.symm)
  rw [blockChar_eq hqi hN he₀ he, blockChar_apply, HeckeFrobenius.character]
  have h : ((Pi.evalAlgHom K _ lam).comp e₀.toAlgHom : Hecke K q qi n →ₐ[K] _)
      = SeminormalRep.seminormalRepEndOf q qi hqi hu n (partitionShape_card_succ lam) := by
    refine Hecke.hom_ext _ _ _ _ fun i => ?_
    refine (Pi.basisFun K (StandardYoungTableau (partitionShape lam))).ext fun t => funext fun s => ?_
    rw [Pi.basisFun_apply]
    refine (hσ lam i s t).trans ?_
    simp [SeminormalRep.seminormalRepEndOf]
  exact congrArg (LinearMap.trace K _) (AlgHom.congr_fun h x)

/-- `ℤ[t^{±1}, [1]⁻¹, …, [n+1]⁻¹]` maps to every ring in which `q` and the `[k]_q` are units. -/
theorem exists_univ_hom (q qi : R) (hqi : q * qi = 1) (n : ℕ)
    (hN : ∀ m, 1 ≤ m → m ≤ n + 1 → IsUnit (∑ i ∈ range m, q ^ (2 * i))) :
    ∃ ψ : HeckeSplit.Univ n →+* R, ψ (HeckeSplit.tUnit n) = q ∧
      ψ ↑(HeckeSplit.tUnit n)⁻¹ = qi := by
  let u : Rˣ := ⟨q, qi, hqi, (mul_comm qi q).trans hqi⟩
  have hd : IsUnit (evalAt u (HeckeSplit.denom n)) := by
    rw [HeckeSplit.denom, map_prod]
    refine IsUnit.prod_iff.2 fun m hm => ?_
    have h := hN (m + 1) (by omega) (by have := mem_range.1 hm; omega)
    have e : ∀ k : ℕ, ((u ^ (2 * (k : ℤ)) : Rˣ) : R) = q ^ (2 * k) := fun k => by
      rw [show (2 * (k : ℤ)) = ((2 * k : ℕ) : ℤ) by push_cast; ring, zpow_natCast, Units.val_pow_eq_pow_val]
    simpa [evalAt, e] using h
  exact ⟨IsLocalization.Away.lift (HeckeSplit.denom n) hd,
    (IsLocalization.Away.lift_eq (HeckeSplit.denom n) hd _).trans (by simp [evalAt, u]),
    (IsLocalization.Away.lift_eq (HeckeSplit.denom n) hd _).trans (by simp [evalAt, u])⟩

/-- Linear maps that agree on the image of a base change are equal. -/
theorem ext_heckeMap (φ : R →+* S) {M : Type*} [AddCommGroup M] [Module S M]
    {f g : Hecke S (φ q) (φ qi) n →ₗ[S] M}
    (h : ∀ x : Hecke R q qi n, f (heckeMap φ q qi n x) = g (heckeMap φ q qi n x)) : f = g :=
  (HeckeCoset.stdBasisAny (φ q) (φ qi) n).ext fun w => by
    rw [HeckeCoset.stdBasisAny_apply, ← heckeMap_stdElt φ q qi n w]
    exact h _

theorem heckeMap_heckeIncl (φ : R →+* S) (x : Hecke R q qi n) :
    heckeMap φ q qi (n + 1) (heckeIncl R q qi n x)
      = heckeIncl S (φ q) (φ qi) n (heckeMap φ q qi n x) := by
  letI : Algebra R (Hecke S (φ q) (φ qi) (n + 1)) := Algebra.compHom _ φ
  let f : Hecke R q qi n →ₐ[R] Hecke S (φ q) (φ qi) (n + 1) :=
    { (heckeMap φ q qi (n + 1)).comp (heckeIncl R q qi n).toRingHom with
      commutes' := fun r => by
        rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
        change heckeMap φ q qi (n + 1) (heckeIncl R q qi n (r • 1)) = φ r • 1
        rw [map_smul, heckeMap_smul, map_one, map_one] }
  let g : Hecke R q qi n →ₐ[R] Hecke S (φ q) (φ qi) (n + 1) :=
    { (heckeIncl S (φ q) (φ qi) n).toRingHom.comp (heckeMap φ q qi n) with
      commutes' := fun r => by
        rw [Algebra.algebraMap_eq_smul_one, Algebra.algebraMap_eq_smul_one]
        change heckeIncl S (φ q) (φ qi) n (heckeMap φ q qi n (r • 1)) = φ r • 1
        rw [heckeMap_smul, map_smul, map_one, map_one] }
  have h : f = g := Hecke.hom_ext _ _ _ _ fun i => by
    change heckeMap φ q qi (n + 1) (heckeIncl R q qi n _) = heckeIncl S (φ q) (φ qi) n
      (heckeMap φ q qi n _)
    rw [heckeIncl_σ, heckeMap_σ, heckeMap_σ, heckeIncl_σ]
  exact AlgHom.congr_fun h x

open HeckeCoset in
/-- **The Markov traces of parameter `z` and `φ z` correspond under a change of the ring.** -/
theorem tr_heckeMap (φ : R →+* S) {z : R} (T : MarkovTraceFamily R q qi z)
    (T' : MarkovTraceFamily S (φ q) (φ qi) (φ z)) :
    ∀ (n : ℕ) (x : Hecke R q qi n), T'.tr n (heckeMap φ q qi n x) = φ (T.tr n x) := by
  intro n
  induction n with
  | zero =>
    intro x
    have hx : x ∈ Submodule.span R (Set.range (cosetFam (K := R) (q := q) (qi := qi) 0)) := by
      rw [span_cosetFam_eq_top]; trivial
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨p, rfl⟩ := hy
      show T'.tr 0 (heckeMap φ q qi 0 1) = φ (T.tr 0 1)
      rw [map_one, T.tr_one, T'.tr_one, map_one]
    | zero => simp
    | add a b _ _ ha hb => simp only [map_add, ha, hb]
    | smul c a _ ha => rw [heckeMap_smul, map_smul, map_smul, ha, smul_eq_mul, smul_eq_mul, map_mul]
  | succ m ih =>
    intro x
    have hx : x ∈ Submodule.span R
        (Set.range (cosetFam (K := R) (q := q) (qi := qi) (m + 1))) := by
      rw [span_cosetFam_eq_top]; trivial
    induction hx using Submodule.span_induction with
    | mem y hy =>
      obtain ⟨p, rfl⟩ := hy
      rw [cosetFam_succ]
      rcases Nat.eq_zero_or_pos (p.2 : ℕ) with h0 | hp
      · rw [h0, descProd_zero, mul_one, heckeMap_heckeIncl, T.tr_incl, T'.tr_incl, ih]
      · obtain ⟨t, ht⟩ := descProd_eq_last_mul_incl (K := R) (q := q) (qi := qi) m
          (p.2 : ℕ) hp (by have := p.2.isLt; omega)
        rw [ht, map_mul (heckeMap φ q qi (m + 1)), map_mul (heckeMap φ q qi (m + 1)),
          heckeMap_heckeIncl, heckeMap_heckeIncl, heckeMap_σ,
          T.tr_coset, T'.tr_coset, ← map_mul (heckeMap φ q qi m), ih, map_mul φ]
    | zero => simp
    | add a b _ _ ha hb => simp only [map_add, ha, hb]
    | smul c a _ ha => rw [heckeMap_smul, map_smul, map_smul, ha, smul_eq_mul, smul_eq_mul, map_mul]

end QOU.SchurWeyl.CharTableRing
