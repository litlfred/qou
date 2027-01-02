import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.LocallyFinite
import Mathlib.Topology.Instances.Real.Lemmas
import QOU.Core.ClosedProduct

/-!
# A product with its top glued to its bottom is a quotient of the whole product with the line

* `exists_slab_quotient`: let `ψ` be a homeomorphism of `Z` and `f ≥ 0` continuous, with a sum of at least `1` over `M` steps. Then the part
  `0 ≤ s ≤ f z` of `Z × ℝ` with its top glued to its bottom is the quotient of `Z × ℝ` by `(z, s) ∼ (ψ z, s - f z)`.

Archimedean step: T3 `exists_slab_quotient`
-/

set_option autoImplicit false

namespace QOU.Core.ClosedProduct

open Topology Set

variable {Z : Type*} [TopologicalSpace Z]

/-- **The slab is a fundamental domain** of the slide. -/
theorem exists_slab_quotient (ψ : Z ≃ₜ Z) {f : Z → ℝ} (hc : Continuous f) (hf : ∀ z, 0 ≤ f z) {M : ℕ}
    (hM : ∀ z, 1 ≤ ∑ j ∈ Finset.range M, f ((ψ.toEquiv ^ j) z)) :
    Nonempty (Quot (SlabGlue ψ.toEquiv f) ≃ₜ Quot fun p q : Z × ℝ => q = slide ψ.toEquiv f p) := by
  set T := slide ψ.toEquiv f
  let rel : Z × ℝ → Z × ℝ → Prop := fun p q => q = T p
  have hT : Continuous T := (ψ.continuous.comp continuous_fst).prodMk (continuous_snd.sub (hc.comp continuous_fst))
  have hT' : Continuous T.symm := (ψ.symm.continuous.comp continuous_fst).prodMk
    (continuous_snd.add (hc.comp (ψ.symm.continuous.comp continuous_fst)))
  let H : (Z × ℝ) ≃ₜ (Z × ℝ) := ⟨T, hT, hT'⟩
  have hpow : ∀ k : ℕ, IsClosedMap ⇑(T ^ k) := fun k => by
    induction k with
    | zero => exact IsClosedMap.id
    | succ k ih => rw [pow_succ]; exact ih.comp H.isClosedMap
  have hpow' : ∀ k : ℕ, IsClosedMap ⇑(T⁻¹ ^ k) := fun k => by
    induction k with
    | zero => exact IsClosedMap.id
    | succ k ih => rw [pow_succ]; exact ih.comp H.symm.isClosedMap
  have hz : ∀ k : ℤ, IsClosedMap ⇑(T ^ k) := fun k => by
    cases k with
    | ofNat k => simpa using hpow k
    | negSucc k => rw [zpow_negSucc, ← inv_pow]; exact hpow' _
  -- one class is one orbit
  have horb : ∀ p q, Relation.EqvGen rel p q ↔ ∃ k : ℤ, (T ^ k) p = q := fun p q => by
    constructor
    · intro h
      induction h with
      | rel p q h => exact ⟨1, by rw [zpow_one]; exact h.symm⟩
      | refl p => exact ⟨0, rfl⟩
      | symm p q _ ih => obtain ⟨k, hk⟩ := ih; exact ⟨-k, by rw [zpow_neg, ← hk, Equiv.Perm.inv_def, Equiv.symm_apply_apply]⟩
      | trans p q r _ _ h1 h2 =>
        obtain ⟨k, hk⟩ := h1; obtain ⟨l, hl⟩ := h2
        exact ⟨l + k, by rw [zpow_add, Equiv.Perm.mul_apply, hk, hl]⟩
    · have hn : ∀ (k : ℕ) p, Relation.EqvGen rel p ((T ^ k) p) := fun k => by
        induction k with
        | zero => exact fun p => .refl _
        | succ k ih => intro p; rw [pow_succ, Equiv.Perm.mul_apply]; exact .trans _ _ _ (.rel _ _ rfl) (ih _)
      rintro ⟨k | k, rfl⟩
      · simpa using hn k p
      · have := hn (k + 1) ((T ^ Int.negSucc k) p)
        rw [zpow_negSucc, Equiv.Perm.inv_def, Equiv.apply_symm_apply] at this
        rw [zpow_negSucc]
        exact .symm _ _ this
  -- every orbit meets the slab
  have hmeet : ∀ p : Z × ℝ, ∃ q : slab f, ∃ k : ℤ, (T ^ k) q.1 = p := fun p => by
    obtain ⟨a, ha⟩ := exists_nat_ge (-p.2)
    obtain ⟨b, hb⟩ := exists_nat_gt (p.2 + a)
    -- first go up
    let r := (T ^ (M * a)).symm p
    have hr : (T ^ (M * a)) r = p := Equiv.apply_symm_apply _ _
    have hr0 : 0 ≤ r.2 := by
      have := slide_pow_snd_le (ψ := ψ.toEquiv) hM a r
      rw [show (slide ψ.toEquiv f ^ (M * a)) r = p from hr] at this
      linarith
    obtain ⟨c, hc⟩ := exists_nat_gt r.2
    have hneg : ∃ k : ℕ, ((T ^ k) r).2 < 0 := ⟨M * c, by have := slide_pow_snd_le (ψ := ψ.toEquiv) hM c r; exact this.trans_lt (by linarith)⟩
    obtain ⟨k, hk⟩ : ∃ k, Nat.find hneg = k + 1 := Nat.exists_eq_succ_of_ne_zero fun h => by
      have := Nat.find_spec hneg
      rw [h] at this
      exact absurd hr0 (not_le.2 this)
    have h1 : 0 ≤ ((T ^ k) r).2 := not_lt.1 (Nat.find_min hneg (by omega))
    have h2 := Nat.find_spec hneg
    rw [hk, pow_succ', Equiv.Perm.mul_apply] at h2
    have h3 : (T ((T ^ k) r)).2 = ((T ^ k) r).2 - f ((T ^ k) r).1 := rfl
    refine ⟨⟨(T ^ k) r, h1, by linarith⟩, ((M * a : ℕ) : ℤ) - k, ?_⟩
    rw [zpow_sub, Equiv.Perm.mul_apply, zpow_natCast, zpow_natCast, Equiv.Perm.inv_def, Equiv.symm_apply_apply, hr]
  -- the map
  let φ : Quot (SlabGlue ψ.toEquiv f) → Quot rel := Quot.map Subtype.val fun p q h => (slide_of_glue h).symm
  have hφ : Continuous φ := continuous_quot_lift _ (continuous_quot_mk.comp continuous_subtype_val)
  have hinj : Function.Injective φ := by
    rintro ⟨p⟩ ⟨q⟩ h
    exact Quot.eqvGen_sound ((eqvGen_iff_zpow hf p q).2 ((horb _ _).1 (Quot.eqvGen_exact h)))
  have hsurj : Function.Surjective φ := by
    rintro ⟨p⟩
    obtain ⟨q, k, h⟩ := hmeet p
    exact ⟨Quot.mk _ q, Quot.eqvGen_sound ((horb _ _).2 ⟨k, h⟩)⟩
  have hslab : IsClosed (slab f) := (isClosed_le continuous_const continuous_snd).inter (isClosed_le continuous_snd (hc.comp continuous_fst))
  have hclosed : IsClosedMap φ := fun C hC => by
    rw [← isQuotientMap_quot_mk.isClosed_preimage]
    let D : Set (Z × ℝ) := Subtype.val '' (Quot.mk (SlabGlue ψ.toEquiv f) ⁻¹' C)
    have hD : IsClosed D := hslab.isClosedMap_subtype_val _ (hC.preimage continuous_quot_mk)
    have e : Quot.mk rel ⁻¹' (φ '' C) = ⋃ k : ℤ, (T ^ k) '' D := by
      ext p
      simp only [mem_preimage, mem_image, mem_iUnion]
      constructor
      · rintro ⟨⟨q⟩, hq, h⟩
        obtain ⟨k, hk⟩ := (horb _ _).1 (Quot.eqvGen_exact h)
        exact ⟨k, q.1, ⟨q, hq, rfl⟩, hk⟩
      · rintro ⟨k, _, ⟨q, hq, rfl⟩, h⟩
        exact ⟨Quot.mk _ q, hq, Quot.eqvGen_sound ((horb _ _).2 ⟨k, h⟩)⟩
    rw [e]
    refine LocallyFinite.isClosed_iUnion (fun p => ?_) fun k => hz k _ hD
    obtain ⟨B, hB⟩ := exists_nat_gt |p.2|
    refine ⟨{q | |q.2| < B}, (isOpen_lt (continuous_abs.comp continuous_snd) continuous_const).mem_nhds hB, ?_⟩
    refine (Set.finite_Icc (-((M * B : ℕ) : ℤ)) (M * B : ℕ)).subset ?_
    rintro k ⟨_, ⟨_, ⟨q, -, rfl⟩, rfl⟩, hq⟩
    have hq : |((T ^ k) q.1).2| < B := hq
    obtain ⟨l1, l2⟩ := abs_lt.1 hq
    constructor
    · by_contra hlt
      obtain ⟨j, hj⟩ : ∃ j : ℕ, k = -((j + M * B : ℕ) : ℤ) := ⟨(-k - (M * B : ℕ)).toNat, by omega⟩
      have h1 : (T ^ (j + M * B)) ((T ^ k) q.1) = q.1 := by
        rw [hj, zpow_neg, zpow_natCast, Equiv.Perm.inv_def, Equiv.apply_symm_apply]
      have h2 := slide_pow_snd_anti (ψ := ψ.toEquiv) hf j ((T ^ (M * B)) ((T ^ k) q.1))
      have h3 := slide_pow_snd_le (ψ := ψ.toEquiv) hM B ((T ^ k) q.1)
      rw [← Equiv.Perm.mul_apply, ← pow_add] at h2
      have h4 := q.2.1
      rw [← h1] at h4
      linarith [h4.trans h2]
    · by_contra hlt
      obtain ⟨j, hj⟩ : ∃ j : ℕ, k = ((j + M * B + 1 : ℕ) : ℤ) := ⟨(k - (M * B : ℕ) - 1).toNat, by omega⟩
      have h1 : (T q.1).2 ≤ 0 := sub_nonpos.2 q.2.2
      have h2 := slide_pow_snd_anti (ψ := ψ.toEquiv) hf j ((T ^ (M * B)) (T q.1))
      have h3 := slide_pow_snd_le (ψ := ψ.toEquiv) hM B (T q.1)
      rw [← Equiv.Perm.mul_apply, ← Equiv.Perm.mul_apply, show slide ψ.toEquiv f = T from rfl, ← pow_add, ← pow_succ, ← zpow_natCast, ← hj] at h2
      linarith [l1.trans_le h2]
  exact ⟨(Equiv.ofBijective φ ⟨hinj, hsurj⟩).toHomeomorphOfContinuousClosed hφ hclosed⟩

end QOU.Core.ClosedProduct
