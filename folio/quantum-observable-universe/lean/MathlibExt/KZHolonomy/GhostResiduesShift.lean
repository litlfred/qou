import MathlibExt.KZHolonomy.GhostResidues

/-!
# Residues with trivial strands, for any normalisation of the Casimir tensor

The Casimir tensor of `𝔤𝔩_d` acts on `ℂ^d ⊗ ℂ^d` by the flip, and that of `𝔰𝔩_d` by the flip minus `1/d`. With trivial
strands (`Sites P p`, see `GhostResidues`) the residues are

  `Ω_xy = P(x y) p_x p_y − c p_x p_y`.

* `Sites.sRes_pairFourT`, `Sites.sRes_equivariant`: the 4T relations and equivariance;
* `Sites.sRes_nonResonant`: the collision of any clusters is non-resonant if `k − l` is a unit for all integers `k ≥ 1`
  and all `l` in a group containing `κ` and `κ c`.

*Proof of the last statement.* Say that `A` has roots in a group `L ⊂ K` if it is killed by a product of factors `X − l`,
`l ∈ L` (`RootsIn`). The sum of two commuting elements with roots in `L` has roots in `L` (`RootsIn.add`). The residue is
the sum of `κ Σ P(x y) p_x p_y`, which has roots in `κℤ`, and of multiples `−κ c p_x p_y` of commuting idempotents. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

open Finset Polynomial

namespace KZHolonomy.General

section Roots

variable {K R : Type*} [CommRing K] [Ring R] [Algebra K R]

/-- A product of linear factors in `A`, applied to `w`. -/
noncomputable def linProd (A : R) (s : Multiset K) : R := aeval A (s.map fun a => X - C a).prod

theorem linProd_zero (A : R) : linProd A (0 : Multiset K) = 1 := by simp [linProd]

theorem linProd_cons (A : R) (a : K) (s : Multiset K) :
    linProd A (a ::ₘ s) = linProd A s * (A - algebraMap K R a) := by
  rw [linProd, Multiset.map_cons, Multiset.prod_cons, mul_comm, map_mul, map_sub, aeval_X, aeval_C]; rfl

theorem linProd_add (A : R) (s t : Multiset K) : linProd A (s + t) = linProd A s * linProd A t := by
  rw [linProd, Multiset.map_add, Multiset.prod_add, map_mul]; rfl

theorem commute_linProd {A B : R} (h : Commute B A) (s : Multiset K) : Commute B (linProd A s) := by
  induction s using Multiset.induction_on with
  | empty => rw [linProd_zero]; exact Commute.one_right B
  | cons a s ih => rw [linProd_cons]; exact ih.mul_right (h.sub_right (Algebra.commutes a B).symm)

theorem linProd_shift {A B : R} (h : Commute A B) (a : K) (t : Multiset K) : ∀ v : R,
    (A - algebraMap K R a) * v = 0 → linProd B t * v = 0 → linProd (A + B) (t.map (a + ·)) * v = 0 := by
  induction t using Multiset.induction_on with
  | empty => intro v _ hv; rwa [Multiset.map_zero, linProd_zero, ← linProd_zero (K := K) B]
  | cons b t ih =>
    intro v h1 h2
    rw [linProd_cons, mul_assoc] at h2
    have e : (A + B - algebraMap K R (a + b)) * v = (B - algebraMap K R b) * v := by
      rw [map_add, show A + B - (algebraMap K R a + algebraMap K R b) =
        (A - algebraMap K R a) + (B - algebraMap K R b) by abel, add_mul, h1, zero_add]
    rw [Multiset.map_cons, linProd_cons, mul_assoc, e]
    refine ih _ ?_ h2
    have hc : Commute (A - algebraMap K R a) (B - algebraMap K R b) :=
      (h.sub_right (Algebra.commutes b A).symm).sub_left (Algebra.commutes a _)
    rw [← mul_assoc, hc.eq, mul_assoc, h1, mul_zero]

theorem linProd_product {A B : R} (h : Commute A B) (s t : Multiset K) : ∀ w : R,
    linProd A s * w = 0 → linProd B t * w = 0 → linProd (A + B) ((s ×ˢ t).map fun x => x.1 + x.2) * w = 0 := by
  induction s using Multiset.induction_on with
  | empty => intro w hw _; rw [linProd_zero, one_mul] at hw; rw [hw, mul_zero]
  | cons a s ih =>
    intro w h1 h2
    rw [linProd_cons, mul_assoc] at h1
    have hA : ∀ {Z : R}, Commute A Z → Commute (A - algebraMap K R a) Z := fun hZ =>
      hZ.sub_left (Algebra.commutes a _)
    have h3 := ih _ h1 (by
      rw [← mul_assoc, ← (hA (commute_linProd h t)).eq, mul_assoc, h2, mul_zero])
    have hAB : Commute A (A + B) := (Commute.refl A).add_right h
    rw [← mul_assoc, ← (hA (commute_linProd hAB _)).eq, mul_assoc] at h3
    rw [Multiset.cons_product, Multiset.map_add, linProd_add, Multiset.map_map, mul_assoc]
    refine linProd_shift h a t _ h3 ?_
    have hB : Commute (linProd B t) (linProd (A + B) ((s ×ˢ t).map fun x => x.1 + x.2)) :=
      commute_linProd ((commute_linProd h t).symm.add_right (commute_linProd (Commute.refl B) t).symm) _
    rw [← mul_assoc, hB.eq, mul_assoc, h2, mul_zero]

theorem linProd_neg (B : R) (t : Multiset K) (h : linProd B t = 0) : linProd (-B) (t.map fun a => -a) = 0 := by
  have : ∃ ε : K, linProd (-B) (t.map fun a => -a) = ε • linProd B t := by
    clear h
    induction t using Multiset.induction_on with
    | empty => exact ⟨1, by simp [linProd_zero]⟩
    | cons a t ih =>
      obtain ⟨ε, he⟩ := ih
      refine ⟨-ε, ?_⟩
      rw [Multiset.map_cons, linProd_cons, linProd_cons, he, map_neg, sub_neg_eq_add, neg_add_eq_sub, ← neg_sub,
        mul_neg, smul_mul_assoc, neg_smul]
  obtain ⟨ε, he⟩ := this
  rw [he, h, smul_zero]

/-- `A` is killed by a product of factors `X − l` with `l ∈ L`. -/
def RootsIn (L : AddSubgroup K) (A : R) : Prop := ∃ s : Multiset K, (∀ a ∈ s, a ∈ L) ∧ linProd A s = 0

namespace RootsIn

variable {L : AddSubgroup K} {A B : R}

/-- **The sum of two commuting elements with roots in `L` has roots in `L`.** -/
theorem add (hA : RootsIn L A) (hB : RootsIn L B) (h : Commute A B) : RootsIn L (A + B) := by
  obtain ⟨s, hs, hA⟩ := hA
  obtain ⟨t, ht, hB⟩ := hB
  refine ⟨(s ×ˢ t).map fun x => x.1 + x.2, fun a ha => ?_, ?_⟩
  · obtain ⟨x, hx, rfl⟩ := Multiset.mem_map.1 ha
    have hx' := Multiset.mem_product.1 hx
    exact L.add_mem (hs _ hx'.1) (ht _ hx'.2)
  · have := linProd_product h s t 1 (by rw [hA, zero_mul]) (by rw [hB, zero_mul])
    rwa [mul_one] at this

theorem zero : RootsIn L (0 : R) := ⟨{0}, fun a ha => by rw [Multiset.mem_singleton.1 ha]; exact L.zero_mem, by
  rw [← Multiset.cons_zero, linProd_cons, linProd_zero, map_zero, sub_zero, mul_zero]⟩

theorem sum {ι : Type*} [DecidableEq ι] (f : ι → R) (hf : ∀ i j, Commute (f i) (f j)) (h : ∀ i, RootsIn L (f i))
    (s : Finset ι) : RootsIn L (∑ i ∈ s, f i) := by
  induction s using Finset.induction_on with
  | empty => rw [Finset.sum_empty]; exact zero
  | insert i s hi ih =>
    rw [Finset.sum_insert hi]
    exact (h i).add ih (Commute.sum_right _ _ _ fun j _ => hf i j)

/-- A multiple of an idempotent. -/
theorem smul_idem {l : K} (hl : l ∈ L) {e : R} (he : e * e = e) : RootsIn L (l • e) := by
  refine ⟨{0, l}, fun a ha => ?_, ?_⟩
  · rcases Multiset.mem_cons.1 ha with rfl | ha
    · exact L.zero_mem
    · rwa [Multiset.mem_singleton.1 ha]
  · change linProd _ (0 ::ₘ {l}) = 0
    rw [linProd_cons, ← Multiset.cons_zero, linProd_cons, linProd_zero, one_mul, map_zero, sub_zero, sub_mul,
      smul_mul_smul_comm, he, ← Algebra.smul_def, smul_smul, sub_self]

/-- **Non-resonance.** -/
theorem nonResonant (hA : RootsIn L A) (hL : ∀ (k : ℕ), ∀ l ∈ L, 0 < k → IsUnit ((k : K) - l)) :
    QOU.KZ.FuchsianFormal.NonResonant A := by
  intro k hk
  obtain ⟨s, hs, hA⟩ := hA
  have h1 : RootsIn L (LinearMap.mulLeft K A) := ⟨s, hs, by
    rw [linProd, QOU.KZ.GLnResidues.aeval_mulLeft]
    exact (congrArg _ hA).trans (LinearMap.mulLeft_zero_eq_zero K R)⟩
  have h2 : RootsIn L (-LinearMap.mulRight K A) := ⟨s.map fun a => -a, fun a ha => by
      obtain ⟨b, hb, rfl⟩ := Multiset.mem_map.1 ha; exact L.neg_mem (hs b hb), by
    refine linProd_neg _ s ?_
    rw [linProd, QOU.KZ.GLnResidues.aeval_mulRight]
    exact (congrArg _ hA).trans (LinearMap.mulRight_zero_eq_zero K R)⟩
  obtain ⟨t, ht, h⟩ := h1.add h2 ((LinearMap.commute_mulLeft_right (R := K) A A).neg_right)
  have hu := QOU.KZ.GLnResidues.isUnit_algebraMap_sub_of_aeval_of_isUnit _ _ h (k : K) <| by
    rw [eval_multiset_prod, Multiset.map_map]
    have : ∀ t : Multiset K, (∀ a ∈ t, a ∈ L) →
        IsUnit (t.map (eval (k : K) ∘ fun a => X - C a)).prod := fun t => by
      induction t using Multiset.induction_on with
      | empty => intro _; rw [Multiset.map_zero, Multiset.prod_zero]; exact isUnit_one
      | cons a t ih =>
        intro ht
        rw [Multiset.map_cons, Multiset.prod_cons, Function.comp_apply, eval_sub, eval_X, eval_C]
        exact (hL k a (ht a (Multiset.mem_cons_self a t)) hk).mul (ih fun b hb => ht b (Multiset.mem_cons_of_mem hb))
    exact this t ht
  have e : QOU.KZ.FuchsianFormal.indicial A k = ⇑(algebraMap K (Module.End K R) (k : K) -
      (LinearMap.mulLeft K A + -LinearMap.mulRight K A)) := by
    funext X
    rw [← sub_eq_add_neg, LinearMap.sub_apply, Module.algebraMap_end_apply, Nat.cast_smul_eq_nsmul, nsmul_eq_mul]
    rfl
  rw [e]
  exact (Module.End.isUnit_iff _).1 hu

end RootsIn

end Roots

variable {ι : Type*} [DecidableEq ι] {K R : Type*} [CommRing K] [Ring R] [Algebra K R]

/-- The residue `P(x y) p_x p_y − c p_x p_y`. -/
def sRes (P : Equiv.Perm ι →* R) (p : ι → R) (c : K) (x y : ι) : R := gRes P p x y - c • (p x * p y)

variable {P : Equiv.Perm ι →* R} {p : ι → R}

namespace Sites

variable (h : Sites P p)

include h

theorem commute_sRes (c : K) (x y z : ι) : Commute (p z) (sRes P p c x y) :=
  (h.commute_gRes x y z).sub_right (((h.comm z x).mul_right (h.comm z y)).smul_right c)

theorem sRes_pairFourT (c : K) : PairFourT (sRes P p c) := by
  have hz : ∀ x y z w, Commute (c • (p x * p y)) (gRes P p z w) := fun x y z w =>
    ((h.commute_gRes z w x).mul_left (h.commute_gRes z w y)).smul_left c
  have hzz : ∀ x y z w, Commute (c • (p x * p y)) (c • (p z * p w)) := fun x y z w =>
    ((((h.comm x z).mul_right (h.comm x w)).mul_left ((h.comm y z).mul_right (h.comm y w))).smul_left c).smul_right c
  refine ⟨fun x y => ?_, fun x y z w h1 h2 h3 h4 => ?_, fun x y w h1 h2 h3 => ?_⟩
  · rw [sRes, sRes, h.gRes_symm, (h.comm x y).eq]
  · exact ((h.pairFourT.disj x y z w h1 h2 h3 h4).sub_right (hz z w x y).symm).sub_left
      ((hz x y z w).sub_right (hzz x y z w))
  · change Commute (gRes P p x y - _) (gRes P p x w - _ + (gRes P p y w - _))
    rw [sub_add_sub_comm]
    exact ((h.pairFourT.tri x y w h1 h2 h3).sub_right ((hz x w x y).symm.add_right (hz y w x y).symm)).sub_left
      (((hz x y x w).add_right (hz x y y w)).sub_right ((hzz x y x w).add_right (hzz x y y w)))

theorem sRes_equivariant (c : K) : Equivariant P (sRes P p c) where
  comm π x y := by
    rw [sRes, mul_sub, h.equivariant.comm, mul_smul_comm, h.perm_two, sRes, sub_mul, smul_mul_assoc]

variable [Fintype ι] {β : Type*} [DecidableEq β]

/-- **The collision of any clusters is non-resonant.** -/
theorem sRes_nonResonant (b : ι → β) (κ c : K) (L : AddSubgroup K) (h1 : κ ∈ L) (h2 : κ * c ∈ L)
    (hL : ∀ (k : ℕ), ∀ l ∈ L, 0 < k → IsUnit ((k : K) - l)) :
    QOU.KZ.FuchsianFormal.NonResonant (κ • clusterSum b (sRes P p c)) := by
  have hg : ∀ x y, Commute (clusterSum b (gRes P p)) (p x * p y) := fun x y =>
    Commute.sum_left _ _ _ fun z _ => Commute.sum_left _ _ _ fun w _ => by
      split_ifs
      · exact ((h.commute_gRes z w x).mul_left (h.commute_gRes z w y)).symm
      · exact Commute.zero_left _
  have hD : RootsIn L (κ • clusterSum b (gRes P p)) := by
    obtain ⟨s, hs⟩ := h.exists_roots (K := K) b univ 1 fun x hx => absurd (Finset.mem_univ x) hx
    rw [mul_one] at hs
    refine ⟨s.map fun n : ℤ => (n : K) * κ, fun a ha => ?_, ?_⟩
    · obtain ⟨n, -, rfl⟩ := Multiset.mem_map.1 ha
      rw [← zsmul_eq_mul]; exact L.zsmul_mem h1 n
    · have : ∀ s : Multiset ℤ, linProd (κ • clusterSum b (gRes P p)) (s.map fun n : ℤ => (n : K) * κ) =
          κ ^ Multiset.card s • linProd (clusterSum b (gRes P p)) (s.map fun n : ℤ => (n : K)) := fun s => by
        induction s using Multiset.induction_on with
        | empty => simp [linProd_zero]
        | cons n s ih =>
          rw [Multiset.map_cons, Multiset.map_cons, linProd_cons, linProd_cons, ih, Multiset.card_cons, pow_succ,
            smul_mul_assoc, mul_smul, ← mul_smul_comm κ, smul_sub, mul_comm (n : K), map_mul, ← Algebra.smul_def]
      rw [this]
      have e : linProd (clusterSum b (gRes P p)) (s.map fun n : ℤ => (n : K)) = 0 := by
        rw [linProd, Multiset.map_map]; exact hs
      rw [e, smul_zero]
  have hpp : ∀ x y z w, Commute (p x * p y) (p z * p w) := fun x y z w =>
    ((h.comm x z).mul_right (h.comm x w)).mul_left ((h.comm y z).mul_right (h.comm y w))
  have hZ : RootsIn L (∑ x : ι × ι, if b x.1 = b x.2 ∧ x.1 ≠ x.2 then (-(κ * c)) • (p x.1 * p x.2) else 0) := by
    refine RootsIn.sum _ (fun x y => ?_) (fun x => ?_) _
    · split_ifs
      · exact ((hpp _ _ _ _).smul_left _).smul_right _
      · exact Commute.zero_right _
      · exact Commute.zero_left _
      · exact Commute.zero_left _
    · split_ifs
      · refine RootsIn.smul_idem (L.neg_mem h2) ?_
        rw [mul_assoc, h.comm_left x.2, h.idem, h.idem_left]
      · exact RootsIn.zero
  have e : κ • clusterSum b (sRes P p c) = κ • clusterSum b (gRes P p) +
      ∑ x : ι × ι, if b x.1 = b x.2 ∧ x.1 ≠ x.2 then (-(κ * c)) • (p x.1 * p x.2) else 0 := by
    rw [Fintype.sum_prod_type, clusterSum, clusterSum, smul_sum, smul_sum, ← sum_add_distrib]
    refine Finset.sum_congr rfl fun x _ => ?_
    rw [smul_sum, smul_sum, ← sum_add_distrib]
    refine Finset.sum_congr rfl fun y _ => ?_
    split_ifs
    · rw [sRes, smul_sub, smul_smul, neg_smul, sub_eq_add_neg]
    · rw [smul_zero, zero_add]
  rw [e]
  refine (hD.add hZ ?_).nonResonant hL
  refine (Commute.sum_right _ _ _ fun x _ => ?_).smul_left κ
  split_ifs
  · exact (hg _ _).smul_right _
  · exact Commute.zero_right _

end Sites

end KZHolonomy.General
