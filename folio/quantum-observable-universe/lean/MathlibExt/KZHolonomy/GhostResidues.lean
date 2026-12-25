import MathlibExt.KZHolonomy.BlockFourT
import MathlibExt.KZHolonomy.EquivariantResidues
import MathlibExt.KZHolonomy.ClusterResidueCommute
import MathlibExt.KZHolonomy.SwapSumSpectrum
import QOU.BraidsAndKnots.GLnResidues

/-!
# Residues of strands some of which carry the trivial module

Let the permutations of the strands `ι` act by `P`, and let `p x` be commuting idempotents with
`P(π) p x = p (π x) P(π)`. For the module `ℂ^d ⊕ ℂ` of `𝔤𝔩_d` on every strand, `p x` projects the strand `x` to `ℂ^d`,
and the Casimir tensor acts on two strands by

  `Ω_xy = P(x y) p_x p_y`,

the flip on `ℂ^d ⊗ ℂ^d` and `0` if one of the two factors is trivial.

* `Sites.pairFourT`, `Sites.equivariant`: these residues satisfy the 4T relations and are permuted by `P`;
* `Sites.nonResonant`: for any clusters, `κ Σ_{x ≠ y in one cluster} Ω_xy` is non-resonant if `k − n κ` is a unit for all
  integers `k ≥ 1` and `n`.

*Proof of the last statement.* On the vectors on which every `p x` is `0` or `1`, the residue is the sum of the
transpositions of the strands with `p x = 1`, which is killed by a polynomial with integer roots
(`SwapSum.exists_int_roots`). Split `1 = p x + (1 − p x)` for one strand after the other. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

open Finset Polynomial

namespace KZHolonomy.General

variable {ι : Type*} [DecidableEq ι] {R : Type*} [Ring R]

/-- Commuting idempotents `p x`, one for every strand, permuted by the permutations of the strands. -/
structure Sites (P : Equiv.Perm ι →* R) (p : ι → R) : Prop where
  idem : ∀ x, p x * p x = p x
  comm : ∀ x y, Commute (p x) (p y)
  perm : ∀ π x, P π * p x = p (π x) * P π

/-- The residue `P(x y) p_x p_y`. -/
def gRes (P : Equiv.Perm ι →* R) (p : ι → R) (x y : ι) : R := P (Equiv.swap x y) * (p x * p y)

variable {P : Equiv.Perm ι →* R} {p : ι → R}

namespace Sites

variable (h : Sites P p)

include h

omit [DecidableEq ι] in
theorem idem_left (x : ι) (r : R) : p x * (p x * r) = p x * r := by rw [← mul_assoc, h.idem]

omit [DecidableEq ι] in
theorem comm_left (x y : ι) (r : R) : p x * (p y * r) = p y * (p x * r) := by
  rw [← mul_assoc, (h.comm x y).eq, mul_assoc]

omit [DecidableEq ι] in
theorem perm_two (π : Equiv.Perm ι) (x y : ι) : P π * (p x * p y) = p (π x) * p (π y) * P π := by
  rw [← mul_assoc, h.perm, mul_assoc, h.perm, mul_assoc]

omit [DecidableEq ι] in
theorem two_perm (π : Equiv.Perm ι) (x y : ι) : p x * p y * P π = P π * (p (π⁻¹ x) * p (π⁻¹ y)) := by
  rw [h.perm_two, Equiv.Perm.inv_def, Equiv.apply_symm_apply, Equiv.Perm.inv_def, Equiv.apply_symm_apply]

theorem gRes_eq (x y : ι) : gRes P p x y = p x * p y * P (Equiv.swap x y) := by
  rw [gRes, h.perm_two, Equiv.swap_apply_left, Equiv.swap_apply_right, (h.comm y x).eq]

theorem gRes_symm (x y : ι) : gRes P p x y = gRes P p y x := by
  rw [gRes, gRes, Equiv.swap_comm, (h.comm x y).eq]

theorem mul_gRes (x y : ι) : p x * gRes P p x y = gRes P p x y := by
  rw [h.gRes_eq, mul_assoc, h.idem_left]

theorem gRes_mul (x y : ι) : gRes P p x y * p x = gRes P p x y := by
  rw [gRes, mul_assoc, mul_assoc, (h.comm y x).eq, h.idem_left]

/-- The idempotents commute with the residues. -/
theorem commute_gRes (x y z : ι) : Commute (p z) (gRes P p x y) := by
  by_cases hx : z = x
  · subst hx; exact (h.mul_gRes z y).trans (h.gRes_mul z y).symm
  by_cases hy : z = y
  · subst hy; rw [h.gRes_symm]; exact (h.mul_gRes z x).trans (h.gRes_mul z x).symm
  · refine Commute.mul_right ?_ ((h.comm z x).mul_right (h.comm z y))
    have h1 := h.perm (Equiv.swap x y) z
    rw [Equiv.swap_apply_of_ne_of_ne hx hy] at h1
    exact h1.symm

theorem gRes_mul_gRes (x y z w : ι) : gRes P p x y * gRes P p z w =
    P (Equiv.swap x y) * P (Equiv.swap z w) *
      (p (Equiv.swap z w x) * p (Equiv.swap z w y) * (p z * p w)) := by
  rw [gRes, gRes, mul_assoc, ← mul_assoc (p x * p y), h.two_perm, Equiv.swap_inv]
  simp only [mul_assoc]

/-- **The 4T relations.** -/
theorem pairFourT : PairFourT (gRes P p) where
  symm := h.gRes_symm
  disj x y z w h1 h2 h3 h4 := by
    change _ * _ = _ * _
    rw [h.gRes_mul_gRes, h.gRes_mul_gRes, Equiv.swap_apply_of_ne_of_ne h1 h2, Equiv.swap_apply_of_ne_of_ne h3 h4,
      Equiv.swap_apply_of_ne_of_ne h1.symm h3.symm, Equiv.swap_apply_of_ne_of_ne h2.symm h4.symm]
    have e := (permResid_pairFourT P (0 : ℤ)).disj x y z w h1 h2 h3 h4
    simp only [map_zero, sub_zero] at e
    rw [e.eq, ((h.comm z x).mul_right (h.comm z y)).mul_left ((h.comm w x).mul_right (h.comm w y)) |>.eq]
  tri x y w hxy hyw hxw := by
    change _ * _ = _ * _
    have e := (permResid_pairFourT P (0 : ℤ)).tri x y w hxy hyw hxw
    simp only [map_zero, sub_zero] at e
    have e' := e.eq
    have hc := fun a b => (h.comm a b).eq
    rw [mul_add, add_mul, h.gRes_mul_gRes, h.gRes_mul_gRes, h.gRes_mul_gRes, h.gRes_mul_gRes,
      Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hxy.symm hyw, Equiv.swap_apply_of_ne_of_ne hxy hxw,
      Equiv.swap_apply_left, Equiv.swap_apply_left, Equiv.swap_apply_of_ne_of_ne hxw.symm hyw.symm,
      Equiv.swap_apply_right]
    have f1 : p w * p y * (p x * p w) = p x * (p y * p w) := by
      simp only [mul_assoc, hc, h.comm_left, h.idem]
    have f2 : p x * p w * (p y * p w) = p x * (p y * p w) := by
      simp only [mul_assoc, h.comm_left, h.idem]
    have f3 : p y * p w * (p x * p y) = p x * (p y * p w) := by
      simp only [mul_assoc, hc, h.comm_left, h.idem_left]
    have f4 : p x * p w * (p x * p y) = p x * (p y * p w) := by
      simp only [mul_assoc, hc, h.comm_left, h.idem_left]
    rw [f1, f2, f3, f4, ← add_mul, ← add_mul, ← mul_add, ← add_mul, e']

theorem equivariant : Equivariant P (gRes P p) where
  comm π x y := by
    rw [gRes, ← mul_assoc, ← map_mul, Equiv.mul_swap_eq_swap_mul, map_mul, mul_assoc, h.perm_two, gRes]
    simp only [mul_assoc]

/-! ### Non-resonance -/

section Spectrum

variable {K : Type*} [CommRing K] [Algebra K R] [Fintype ι] {β : Type*} [DecidableEq β]

omit [Ring R] h [Fintype ι] in
/-- A finite family of alternatives `A x ∨ B x` is decided by a finite set. -/
theorem exists_side {A B : ι → Prop} (U : Finset ι) (h : ∀ x ∈ U, A x ∨ B x) :
    ∃ S : Finset ι, ∀ x ∈ U, (x ∈ S → A x) ∧ (x ∉ S → B x) := by
  induction U using Finset.induction_on with
  | empty => exact ⟨∅, fun x hx => absurd hx (Finset.notMem_empty x)⟩
  | insert u U hu ih =>
    obtain ⟨S, hS⟩ := ih fun x hx => h x (Finset.mem_insert_of_mem hx)
    have hne : ∀ x ∈ U, x ≠ u := fun x hx e => hu (e ▸ hx)
    rcases h u (Finset.mem_insert_self u U) with hA | hB
    · refine ⟨insert u S, fun x hx => ?_⟩
      rcases Finset.mem_insert.1 hx with rfl | hx
      · exact ⟨fun _ => hA, fun e => absurd (Finset.mem_insert_self _ _) e⟩
      · exact ⟨fun e => (hS x hx).1 ((Finset.mem_insert.1 e).resolve_left (hne x hx)),
          fun e => (hS x hx).2 fun e' => e (Finset.mem_insert_of_mem e')⟩
    · refine ⟨S.erase u, fun x hx => ?_⟩
      rcases Finset.mem_insert.1 hx with rfl | hx
      · exact ⟨fun e => absurd e (Finset.notMem_erase _ _), fun _ => hB⟩
      · exact ⟨fun e => (hS x hx).1 (Finset.mem_of_mem_erase e),
          fun e => (hS x hx).2 fun e' => e (Finset.mem_erase.2 ⟨hne x hx, e'⟩)⟩

/-- If every `p x` acts on `w` as `0` or `1`, off the strands `T`, the collision residue is killed on `w` by a polynomial
with integer roots. -/
theorem exists_roots (b : ι → β) (T : Finset ι) : ∀ w : R, (∀ x, x ∉ T → p x * w = w ∨ p x * w = 0) →
    ∃ s : Multiset ℤ, aeval (clusterSum b (gRes P p)) (s.map fun n : ℤ => (X - C (n : K))).prod * w = 0 := by
  induction T using Finset.induction_on with
  | empty =>
    intro w hw
    obtain ⟨S, hS⟩ := Sites.exists_side univ fun x _ => hw x (Finset.notMem_empty x)
    let b' : ι → β ⊕ ι := fun x => if x ∈ S then Sum.inl (b x) else Sum.inr x
    set D' : R := ∑ x, ∑ y, if b' x = b' y ∧ x ≠ y then P (Equiv.swap x y) else 0 with hD'
    let W : R → Prop := fun v => ∀ x, (x ∈ S → p x * v = v) ∧ (x ∉ S → p x * v = 0)
    have hb' : ∀ x y, (b' x = b' y ∧ x ≠ y) ↔ (b x = b y ∧ x ≠ y) ∧ x ∈ S ∧ y ∈ S := fun x y => by
      by_cases hx : x ∈ S <;> by_cases hy : y ∈ S <;> simp [b', hx, hy]
    have h1 : ∀ v, W v → clusterSum b (gRes P p) * v = D' * v := fun v hv => by
      rw [clusterSum, hD', Finset.sum_mul, Finset.sum_mul]
      refine Finset.sum_congr rfl fun x _ => ?_
      rw [Finset.sum_mul, Finset.sum_mul]
      refine Finset.sum_congr rfl fun y _ => ?_
      by_cases hxy : b x = b y ∧ x ≠ y
      · rw [if_pos hxy, gRes, mul_assoc, mul_assoc]
        by_cases hy : y ∈ S
        · rw [(hv y).1 hy]
          by_cases hx : x ∈ S
          · rw [(hv x).1 hx, if_pos ((hb' x y).2 ⟨hxy, hx, hy⟩)]
          · rw [(hv x).2 hx, mul_zero, if_neg fun e => hx ((hb' x y).1 e).2.1, zero_mul]
        · rw [(hv y).2 hy, mul_zero, mul_zero, if_neg fun e => hy ((hb' x y).1 e).2.2, zero_mul]
      · rw [if_neg hxy, if_neg fun e => hxy ((hb' x y).1 e).1]
    have h2 : ∀ v, W v → W (D' * v) := fun v hv z => by
      have key : ∀ x y, (b' x = b' y ∧ x ≠ y) → (Equiv.swap x y z ∈ S ↔ z ∈ S) := fun x y e => by
        obtain ⟨-, hx, hy⟩ := (hb' x y).1 e
        rw [Equiv.swap_apply_def]
        split_ifs with e1 e2
        · subst e1; simp [hx, hy]
        · subst e2; simp [hx, hy]
        · rfl
      have hstep : ∀ c : R, (∀ x y, (b' x = b' y ∧ x ≠ y) → p z * (P (Equiv.swap x y) * v) = c * (P (Equiv.swap x y) * v)) →
          p z * (D' * v) = c * (D' * v) := fun c hc => by
        rw [hD', Finset.sum_mul, Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun x _ => ?_
        rw [Finset.sum_mul, Finset.mul_sum, Finset.mul_sum]
        refine Finset.sum_congr rfl fun y _ => ?_
        split_ifs with e
        · exact hc x y e
        · rw [zero_mul, mul_zero, mul_zero]
      have hmove : ∀ x y, p z * (P (Equiv.swap x y) * v) = P (Equiv.swap x y) * (p (Equiv.swap x y z) * v) :=
        fun x y => by rw [← mul_assoc, ← mul_assoc, h.perm, Equiv.swap_apply_self]
      refine ⟨fun hz => ?_, fun hz => ?_⟩
      · rw [hstep 1 fun x y e => by rw [hmove, (hv _).1 ((key x y e).2 hz), one_mul], one_mul]
      · rw [hstep 0 fun x y e => by rw [hmove, (hv _).2 fun e' => hz ((key x y e).1 e'), mul_zero, zero_mul], zero_mul]
    have h3 : ∀ q : K[X], ∀ v, W v → aeval (clusterSum b (gRes P p)) q * v = aeval D' q * v ∧ W (aeval D' q * v) := by
      intro q
      induction q using Polynomial.induction_on' with
      | add q r hq hr =>
        intro v hv
        refine ⟨by rw [map_add, map_add, add_mul, add_mul, (hq v hv).1, (hr v hv).1], fun x => ?_⟩
        rw [map_add, add_mul, mul_add]
        exact ⟨fun hx => by rw [((hq v hv).2 x).1 hx, ((hr v hv).2 x).1 hx],
          fun hx => by rw [((hq v hv).2 x).2 hx, ((hr v hv).2 x).2 hx, add_zero]⟩
      | monomial n c =>
        intro v hv
        have hpow : ∀ n : ℕ, clusterSum b (gRes P p) ^ n * v = D' ^ n * v ∧ W (D' ^ n * v) := by
          intro n
          induction n with
          | zero => simpa using hv
          | succ n ih => rw [pow_succ', pow_succ', mul_assoc, mul_assoc, ih.1]; exact ⟨h1 _ ih.2, h2 _ ih.2⟩
        rw [aeval_monomial, aeval_monomial, mul_assoc, mul_assoc, (hpow n).1]
        refine ⟨rfl, fun x => ?_⟩
        rw [Algebra.left_comm]
        exact ⟨fun hx => by rw [((hpow n).2 x).1 hx], fun hx => by rw [((hpow n).2 x).2 hx, mul_zero]⟩
    obtain ⟨n, m, hm⟩ := SwapSum.exists_int_roots (R := K) P b'
    refine ⟨univ.val.map m, ?_⟩
    rw [(h3 _ w fun x => hS x (Finset.mem_univ x)).1, Multiset.map_map]
    change aeval D' (∏ i, (X - C ((m i : ℤ) : K))) * w = 0
    rw [hm, zero_mul]
  | insert x T hx ih =>
    intro w hw
    have aux : ∀ c : R, (∀ y, Commute (p y) c) → (p x * (c * w) = c * w ∨ p x * (c * w) = 0) →
        ∃ s : Multiset ℤ, aeval (clusterSum b (gRes P p)) (s.map fun n : ℤ => (X - C (n : K))).prod * (c * w) = 0 :=
      fun c hc hx' => ih (c * w) fun y hy => by
        by_cases e : y = x
        · rw [e]; exact hx'
        · rw [← mul_assoc, (hc y).eq, mul_assoc]
          rcases hw y (by simp [e, hy]) with h0 | h0
          · exact Or.inl (by rw [h0])
          · exact Or.inr (by rw [h0, mul_zero])
    obtain ⟨s, hs⟩ := aux (p x) (fun y => h.comm y x) (Or.inl (h.idem_left x w))
    obtain ⟨t, ht⟩ := aux (1 - p x) (fun y => (Commute.one_right _).sub_right (h.comm y x))
      (Or.inr (by rw [← mul_assoc, mul_sub, mul_one, h.idem, sub_self, zero_mul]))
    refine ⟨s + t, ?_⟩
    rw [Multiset.map_add, Multiset.prod_add]
    have e : w = p x * w + (1 - p x) * w := by rw [← add_mul, add_sub_cancel, one_mul]
    rw [e, mul_add]
    nth_rewrite 1 [mul_comm]
    rw [map_mul, map_mul, mul_assoc, mul_assoc, hs, ht, mul_zero, mul_zero, add_zero]

/-- **The collision of any clusters is non-resonant** when `k − n κ` is a unit for `k ≥ 1`. -/
theorem nonResonant (b : ι → β) (κ : K) (hκ : ∀ (k : ℕ) (n : ℤ), 0 < k → IsUnit ((k : K) - n * κ)) :
    QOU.KZ.FuchsianFormal.NonResonant (κ • clusterSum b (gRes P p)) := by
  obtain ⟨s, hs⟩ := h.exists_roots (K := K) b univ 1 fun x hx => absurd (Finset.mem_univ x) hx
  rw [mul_one] at hs
  have e : (s.map fun n : ℤ => (X - C (n : K))).prod = ∏ i : Fin s.toList.length, (X - C ((s.toList.get i : ℤ) : K)) := by
    conv_lhs => rw [← Multiset.coe_toList s, Multiset.map_coe, Multiset.prod_coe]
    exact (Fin.prod_univ_fun_getElem s.toList fun n : ℤ => (X - C (n : K))).symm
  rw [e] at hs
  exact QOU.KZ.GLnResidues.nonResonant_of_int_roots_of_isUnit _ κ hκ _ (QOU.KZ.GLnResidues.aeval_smul_of_roots _ κ _ hs)

end Spectrum

end Sites

end KZHolonomy.General
