import BraidKnotOctonion.ExplicitCentralIdempotentCentreBasis
import HeckeTemperleyLieb.BarAntiInvolution
import HeckeTemperleyLieb.QJucysMurphy

/-!
# The central projections of the Hecke algebra

`H = H_{n+1}(q)` with `q ≠ 0` not a root of unity, and `S` an anti-involution of the kind `σ_i ↦ σ_i⁻¹`, semilinear for a
ring map `τ` with `τ q = q⁻¹`. The central primitive idempotents `e_λ` satisfy `S e_λ = e_λ`. So they are pairwise
orthogonal central projections with sum `1`, and the central projections are exactly their partial sums. These are also the
projections `p` for which the left annihilator of a two-sided ideal is `H p`.

The part that does not mention the Hecke algebra (`central_idempotents`, `annihilator_projection`) holds in every ring.
-/

namespace QOU.BraidKnot.CentralProjections

open QOU.SchurWeyl QOU.BraidKnot.ExplicitCentralIdempotentGeneral QOU.BraidKnot.CentralIdempotentInvolution
open QOU.BraidKnot.ExplicitCentralIdempotentCentreBasis HeckeTemperleyLieb.BarAntiInvolution

section Rings

variable {A ι : Type*} [Ring A] [Fintype ι]

/-- In any ring, if every product of a central idempotent `f` with a member of a complete family is `0` or that member, then
`f` is a partial sum of the family. -/
theorem central_idempotents {e : ι → A} (hs : ∑ i, e i = 1) {f : A} (hf : ∀ i, f * e i = 0 ∨ f * e i = e i) :
    ∃ Λ : Finset ι, f = ∑ i ∈ Λ, e i := by
  have H : ∀ i, ∃ b : Bool, f * e i = if b then e i else 0 := fun i =>
    (hf i).elim (fun h => ⟨false, by simp [h]⟩) fun h => ⟨true, by simp [h]⟩
  choose b hb using H
  refine ⟨Finset.univ.filter fun i => b i = true, ?_⟩
  rw [Finset.sum_filter, ← mul_one f, ← hs, Finset.mul_sum]
  exact Finset.sum_congr rfl fun i _ => hb i

omit [Fintype ι] in
/-- A partial sum of central orthogonal idempotents is a central idempotent. -/
theorem partial_sum [DecidableEq ι] {e : ι → A} (ho : ∀ i j, e i * e j = if i = j then e i else 0)
    (hc : ∀ i x, e i * x = x * e i) (Λ : Finset ι) :
    (∑ i ∈ Λ, e i) * (∑ i ∈ Λ, e i) = ∑ i ∈ Λ, e i ∧ ∀ x, (∑ i ∈ Λ, e i) * x = x * ∑ i ∈ Λ, e i := by
  refine ⟨?_, fun x => by rw [Finset.sum_mul, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => hc i x⟩
  rw [Finset.sum_mul]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Finset.mul_sum]
  simp only [ho]
  simp [hi]

/-- Let `S` be additive, reverse products and fix `p`, with `p p = p`. If `A p` is the left annihilator of a two-sided ideal
`I`, then `p` is central. -/
theorem annihilator_projection {S : A → A} (hm : ∀ x y, S (x * y) = S y * S x) (hi : ∀ x, S (S x) = x) {p : A} (hp : p * p = p)
    (hS : S p = p) {I : Set A} (hI : ∀ s ∈ I, ∀ x, x * s ∈ I) (hA : ∀ x, (∀ s ∈ I, x * s = 0) ↔ ∃ y, x = y * p) (x : A) :
    p * x = x * p := by
  have k : ∀ x, p * x = p * x * p := fun x => by
    obtain ⟨y, hy⟩ := (hA (p * x)).1 fun s hs => by
      rw [mul_assoc]; exact (hA p).2 ⟨1, (one_mul p).symm⟩ _ (hI s hs x)
    rw [hy, mul_assoc, hp]
  have k' := congrArg S (k (S x))
  simp only [hm, hS, hi] at k'
  rw [k x, k', mul_assoc]

end Rings

variable {U : Type*} [CommRing U] [IsDomain U] (q : FractionRing U) (hq0 : q ≠ 0) (hq2 : GenericParameter.NotRootOfUnity q) (n : ℕ)

/-- The reversal of words fixes the Jucys–Murphy elements `J_1 = 1`, `J_{k+1} = σ_k J_k σ_k`. -/
theorem rev_qJM : ∀ k, rev (qJM (FractionRing U) q q⁻¹ n k) = qJM (FractionRing U) q q⁻¹ n k
  | 0 => by rw [qJM_zero, rev_one]
  | k + 1 => by
    by_cases hk : k < n
    · rw [qJM_succ _ q q⁻¹ n hk, rev_mul, rev_mul, rev_sigma, rev_qJM k, mul_assoc]
    · have h1 : qJM (FractionRing U) q q⁻¹ n (k + 1) = qJM (FractionRing U) q q⁻¹ n k := by simp only [qJM, dif_neg hk]
      rw [h1, rev_qJM k]

/-- The reversal of words fixes every polynomial in the Jucys–Murphy elements, because they commute. -/
theorem rev_adjoin {x : Hecke (FractionRing U) q q⁻¹ n}
    (hx : x ∈ Algebra.adjoin (FractionRing U) (Set.range (qJM (FractionRing U) q q⁻¹ n))) : rev x = x := by
  have comm : ∀ a ∈ Set.range (qJM (FractionRing U) q q⁻¹ n), ∀ b ∈ Set.range (qJM (FractionRing U) q q⁻¹ n), a * b = b * a := by
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact qJM_commute_proved _ q q⁻¹ n i j
  letI := Algebra.adjoinCommRingOfComm (FractionRing U) comm
  induction hx using Algebra.adjoin_induction with
  | mem x h => obtain ⟨k, rfl⟩ := h; exact rev_qJM q n k
  | algebraMap c => rw [Algebra.algebraMap_eq_smul_one, rev_smul, rev_one]
  | add x y _ _ hx hy => rw [rev_add, hx, hy]
  | mul x y mx my hx hy =>
    rw [rev_mul, hx, hy]
    exact congrArg Subtype.val (mul_comm (⟨y, my⟩ : Algebra.adjoin (FractionRing U) (Set.range (qJM (FractionRing U) q q⁻¹ n))) ⟨x, mx⟩)

include hq0 hq2 in
theorem rev_centralIdem (lam : Nat.Partition (n + 1)) : rev (centralIdem q n lam) = centralIdem q n lam := by
  refine rev_adjoin q n ?_
  unfold centralIdem
  refine Subalgebra.sum_mem _ fun T _ => ?_
  rw [← mulProj_eq_proj q hq0 hq2 n T, mulProj]
  refine Subalgebra.list_prod_mem _ fun x hx => ?_
  obtain ⟨k, -, rfl⟩ := List.mem_map.1 hx
  refine Subalgebra.list_prod_mem _ fun y hy => ?_
  obtain ⟨d, -, rfl⟩ := List.mem_map.1 hy
  exact Subalgebra.smul_mem _ (Subalgebra.sub_mem _ (Algebra.subset_adjoin (Set.mem_range_self k)) (Subalgebra.algebraMap_mem _ _)) _

include hq0 hq2 in
/-- **The central projections of `H_{n+1}(q)`.** -/
theorem central_projections_every_item (τ : FractionRing U →+* FractionRing U) (hτ : τ q = q⁻¹)
    (S : Hecke (FractionRing U) q q⁻¹ n → Hecke (FractionRing U) q q⁻¹ n) (hS : IsBarAnti τ S) (hS1 : S 1 = 1)
    (hSS : ∀ x, S (S x) = x) :
    -- every `e_λ` is a central projection, and they are orthogonal with sum `1`
    (∀ lam, S (centralIdem q n lam) = centralIdem q n lam ∧ centralIdem q n lam * centralIdem q n lam = centralIdem q n lam ∧
      centralIdem q n lam ≠ 0 ∧ ∀ x, centralIdem q n lam * x = x * centralIdem q n lam) ∧
    (∀ lam mu, lam ≠ mu → centralIdem q n lam * centralIdem q n mu = 0) ∧ ∑ lam, centralIdem q n lam = 1 ∧
    -- the bar map `x ↦ S (rev x)` fixes `e_λ`, the sign twist takes it to `e_{λ'}`
    (∀ lam, S (rev (centralIdem q n lam)) = centralIdem q n lam ∧
      hashMap q hq0 n (centralIdem q n lam) = centralIdem q n (conjPart n lam)) ∧
    -- the central projections, and the central idempotents, are the partial sums
    (∀ f, ((∀ x, f * x = x * f) ∧ f * f = f ∧ S f = f) ↔ ∃ Λ : Finset (Nat.Partition (n + 1)), f = ∑ lam ∈ Λ, centralIdem q n lam) ∧
    (∀ f, ((∀ x, f * x = x * f) ∧ f * f = f) ↔ ∃ Λ : Finset (Nat.Partition (n + 1)), f = ∑ lam ∈ Λ, centralIdem q n lam) ∧
    -- they are the projections of the left annihilators of two-sided ideals
    (∀ p, ((p * p = p ∧ S p = p) ∧ ∃ I : TwoSidedIdeal (Hecke (FractionRing U) q q⁻¹ n), ∀ x, (∀ s ∈ I, x * s = 0) ↔ ∃ y, x = y * p) ↔
      ∃ Λ : Finset (Nat.Partition (n + 1)), p = ∑ lam ∈ Λ, centralIdem q n lam) := by
  obtain ⟨c1, c2, -, c4, -, c6, c7, c8⟩ := explicit_central_idempotent_cross_checks_all q hq0 hq2 n
  have S0 : S 0 = 0 := by have h := hS.smul 0 0; rwa [zero_smul, map_zero, zero_smul] at h
  let φ : Hecke (FractionRing U) q q⁻¹ n →+* Hecke (FractionRing U) q q⁻¹ n :=
    { toFun := fun x => S (rev x)
      map_one' := by rw [rev_one, hS1]
      map_mul' := fun x y => by rw [rev_mul, hS.mul]
      map_zero' := by rw [show rev (0 : Hecke (FractionRing U) q q⁻¹ n) = 0 by simp [rev], S0]
      map_add' := fun x y => by rw [rev_add, hS.add] }
  have bar : IsBar q n τ φ :=
    { tau_q := hτ
      map_scalar := fun a => by
        change S (rev _) = _
        rw [Algebra.algebraMap_eq_smul_one, rev_smul, rev_one, hS.smul, hS1, ← Algebra.algebraMap_eq_smul_one]
      map_sigma := fun i => by change S (rev _) = _; rw [rev_sigma, hS.sigma] }
  have fx : ∀ lam, S (rev (centralIdem q n lam)) = centralIdem q n lam := fun lam => IsBar.fixes_centralIdem q hq0 hq2 n bar lam
  have sf : ∀ lam, S (centralIdem q n lam) = centralIdem q n lam := fun lam => by
    have := fx lam; rwa [rev_centralIdem q hq0 hq2 n lam] at this
  have sums : ∀ Λ : Finset (Nat.Partition (n + 1)), S (∑ lam ∈ Λ, centralIdem q n lam) = ∑ lam ∈ Λ, centralIdem q n lam := fun Λ => by
    let s : Hecke (FractionRing U) q q⁻¹ n →+ Hecke (FractionRing U) q q⁻¹ n := { toFun := S, map_zero' := S0, map_add' := hS.add }
    exact (map_sum s _ _).trans (Finset.sum_congr rfl fun lam _ => sf lam)
  have cen : ∀ f, ((∀ x, f * x = x * f) ∧ f * f = f) ↔
      ∃ Λ : Finset (Nat.Partition (n + 1)), f = ∑ lam ∈ Λ, centralIdem q n lam := fun f => by
    constructor
    · rintro ⟨hc, hi⟩; exact central_idempotents c1 (c8 f hc hi)
    · rintro ⟨Λ, rfl⟩; exact ⟨(partial_sum c2 c6 Λ).2, (partial_sum c2 c6 Λ).1⟩
  refine ⟨fun lam => ⟨sf lam, by rw [c2, if_pos rfl], c7 lam, c6 lam⟩, fun lam mu h => by rw [c2, if_neg h], c1,
    fun lam => ⟨fx lam, c4 lam⟩, fun f => ⟨fun h => (cen f).1 ⟨h.1, h.2.1⟩, ?_⟩, cen, fun p => ⟨?_, ?_⟩⟩
  · rintro ⟨Λ, rfl⟩
    have := (cen _).2 ⟨Λ, rfl⟩
    exact ⟨this.1, this.2, sums Λ⟩
  · rintro ⟨⟨hp, hs⟩, I, hI⟩
    exact (cen p).1 ⟨annihilator_projection (I := {s | s ∈ I}) hS.mul hSS hp hs (fun s hs x => I.mul_mem_left x s hs) hI, hp⟩
  · rintro ⟨Λ, rfl⟩
    obtain ⟨hc, hi⟩ := (cen _).2 ⟨Λ, rfl⟩
    refine ⟨⟨hi, sums Λ⟩, ?_⟩
    set p := ∑ lam ∈ Λ, centralIdem q n lam
    refine ⟨TwoSidedIdeal.mk' {s | p * s = 0} (mul_zero p) (fun {x y} hx hy => ?_) (fun {x} hx => ?_) (fun {x y} hy => ?_)
      (fun {x y} hx => ?_), fun x => ?_⟩
    · change p * (x + y) = 0; rw [mul_add, show p * x = 0 from hx, show p * y = 0 from hy, add_zero]
    · change p * -x = 0; rw [mul_neg, show p * x = 0 from hx, neg_zero]
    · change p * (x * y) = 0; rw [← mul_assoc, hc, mul_assoc, show p * y = 0 from hy, mul_zero]
    · change p * (x * y) = 0; rw [← mul_assoc, show p * x = 0 from hx, zero_mul]
    · simp only [TwoSidedIdeal.mem_mk', Set.mem_setOf_eq]
      constructor
      · intro h
        have := h (1 - p) (by rw [mul_sub, mul_one, hi, sub_self])
        exact ⟨x, by rw [mul_sub, mul_one] at this; exact sub_eq_zero.1 this⟩
      · rintro ⟨y, rfl⟩ s hs
        rw [mul_assoc, hs, mul_zero]

end QOU.BraidKnot.CentralProjections
