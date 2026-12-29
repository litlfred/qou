import BraidKnotOctonion.HeckeCellDatum
import BraidKnotOctonion.Sl3AltIwahori

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# When the Hecke algebra of the symmetric group splits (Mathas, Corollary 3.40)

Let `K` be a commutative ring, `Q` a unit of `K` and `H = H_{n+1}(Q)` the Iwahori–Hecke algebra of
the symmetric group on `n + 1` letters, with `T_i² = (Q - 1) T_i + Q`. Write
`[k]_Q = 1 + Q + ⋯ + Q^{k-1}`. `hecke_split_tfae`: the following are equivalent.

1. `H` splits: it is a product of finitely many endomorphism algebras of free `K`-modules of finite
   rank.
2. The Gram form of the cell module `S^λ` is a perfect pairing, for every partition `λ` of `n + 1`.
3. `[k]_Q` is a unit of `K` for `1 ≤ k ≤ n + 1`.

Over a field this is Mathas' Corollary 3.40 (`hecke_split_tfae_field`): condition 2 says that the
radical of every `S^λ` is zero, so that `S^λ = D^λ`, and condition 3 says that `e > n + 1`, where `e`
is the least `k ≥ 1` with `[k]_Q = 0`. The value `Q = 1`, all characteristics, roots of unity and
units without a square root are included.

## Proof

(1 ⇒ 3) Let `x = Σ_w T_w`. It is central and `x² = P x` with `P = [1]_Q [2]_Q ⋯ [n+1]_Q`. Let `𝔪` be a
maximal ideal of `K`. In a split algebra there is `X` with `x X x ≡ x` modulo `𝔪`, so
`P · X x ≡ x`. The coefficient of `x` at `T_1` is `1`. So `P` is not in `𝔪`. This holds for every `𝔪`,
so `P` is a unit.

(3 ⇒ 2) A form is a perfect pairing if it is nondegenerate over an extension `k` of every residue field
of `K`. Take `k` algebraically closed. Then `Q` has a square root in `k`, and the seminormal form
splits the algebra over `k`. In an algebra that splits over a field every `z` is some `z X z`. If `v`
is in the radical of `S^λ` and `z = Σ_s v_s m_{st}`, then `z X z` lies in the ideal of the larger
shapes for every `X`. So `z` lies there, and `v = 0`.

(2 ⇒ 1) If all forms are perfect pairings, the algebra acts on the cell modules through all their
endomorphisms, and the ranks agree.

-- Ref: [mathas1999] A. Mathas, Iwahori–Hecke algebras and Schur algebras of the symmetric group,
--   Corollary 3.40.
-- Ref: [grahamlehrer1996] J. Graham, G. Lehrer, Cellular algebras, Theorem 3.8.
-/

set_option autoImplicit false

namespace QOU.BraidKnot.HeckeSplitCriterion

open Finset
open QOU.Hecke.TwBasis
open QOU.BraidKnot.HeckeCellDatum
open QOU.BraidKnot.TrivialCentralIdempotent (x poincare x_mul_x x_mem_center orbitMap_x_one)
open QOU.BraidKnot.MurphyCellular
open QOU.BraidKnot.MurphyGram

universe u

variable {n : ℕ} (K : Type u) [CommRing K] (Q : K)

/-- `[1]_Q ⋯ [n+1]_Q` is a unit exactly when every factor is. -/
theorem isUnit_poincare_iff : IsUnit (poincare K Q n) ↔
    ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, Q ^ i) := by
  rw [QOU.SchurWeyl.SemisimpleCriterion.poincare_eq_qFactGeo,
    QOU.SchurWeyl.SemisimpleCriterion.isUnit_qFactGeo_iff]
  refine ⟨fun h k h1 hk => ?_, fun h k h2 hk => h k (by omega) hk⟩
  rcases Nat.lt_or_ge k 2 with h3 | h3
  · obtain rfl : k = 1 := by omega
    simp
  · exact h k h3 hk

/-- **(1 ⇒ 3)** If the Hecke algebra splits, the quantum integers `[1]_Q, …, [n+1]_Q` are units. -/
theorem isUnit_poincare_of_split (h : IsSplit K (QOU.Hecke.IwahoriHecke K Q n)) :
    IsUnit (poincare K Q n) := by
  by_contra hP
  obtain ⟨I, hI, hPI⟩ := exists_max_ideal_of_mem_nonunits hP
  obtain ⟨X, hX⟩ := h.exists_regular I hI (x K Q n)
  have e : x K Q n * X * x K Q n = poincare K Q n • (X * x K Q n) := by
    rw [← x_mem_center, mul_assoc, x_mul_x, mul_smul_comm]
  rw [e] at hX
  have h1 := Submodule.mem_map_of_mem
    (f := (Finsupp.lapply (1 : Equiv.Perm (Fin (n + 1)))).comp (orbitMap K Q n)) hX
  rw [Submodule.map_smul''] at h1
  have h2 : ∀ y ∈ I • (Submodule.map ((Finsupp.lapply (1 : Equiv.Perm (Fin (n + 1)))).comp
      (orbitMap K Q n)) ⊤), y ∈ I := fun y hy =>
    (Submodule.smul_le.2 fun r hr m _ => I.mul_mem_right m hr) hy
  have h3 := h2 _ h1
  rw [map_sub, map_smul] at h3
  have h4 : ((Finsupp.lapply (1 : Equiv.Perm (Fin (n + 1)))).comp (orbitMap K Q n)) (x K Q n)
      = (1 : K) := orbitMap_x_one
  rw [h4, smul_eq_mul] at h3
  have h5 := (Submodule.sub_mem_iff_right I (I.mul_mem_right _ hPI)).1 h3
  exact hI.ne_top ((Ideal.eq_top_iff_one I).2 h5)

/-- Over a ring in which `Q` is the square of a unit, the Hecke algebra splits when the quantum
integers are units. -/
theorem isSplit_of_sq (c ci : K) (hc : ci * c = 1)
    (h : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, (c ^ 2) ^ i)) :
    IsSplit K (QOU.Hecke.IwahoriHecke K (c ^ 2) n) := by
  obtain ⟨e, -⟩ := QOU.SchurWeyl.HeckeSplit.exists_split_quantum_integers ci c hc n (by
    intro m h1 hm
    have h2 : c ^ (2 * (m - 1)) * ∑ i ∈ range m, ci ^ (2 * i) = ∑ i ∈ range m, (c ^ 2) ^ i := by
      rw [← sum_range_reflect, mul_sum]
      refine sum_congr rfl fun i hi => ?_
      have hi := mem_range.1 hi
      obtain ⟨j, hj⟩ : ∃ j, m - 1 = i + j := ⟨m - 1 - i, by omega⟩
      rw [show m - 1 - i = j by omega, hj, ← pow_mul, show 2 * (i + j) = 2 * i + 2 * j by ring,
        pow_add, mul_assoc, ← mul_pow, mul_comm c ci, hc, one_pow, mul_one]
    exact isUnit_of_mul_isUnit_right (h2 ▸ h m h1 hm))
  exact IsSplit.of_equiv ((QOU.BraidKnot.Sl3AltIwahori.toIwahoriSq K n hc).symm.trans e)

/-- **(3 ⇒ 2)** If the quantum integers are units, the form of every cell module is perfect. -/
theorem bijective_formL [Invertible Q]
    (h : ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, Q ^ i)) (l : Shape n) :
    Function.Bijective ((murphyDatum (n := n) K Q).formL l) := by
  refine (murphyDatum K Q).bijective_formL_of_residue l fun I hI => ?_
  letI : Field (K ⧸ I) := Ideal.Quotient.field I
  let k := AlgebraicClosure (K ⧸ I)
  let ι : K →+* k := (algebraMap (K ⧸ I) k).comp (Ideal.Quotient.mk I)
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (ι Q) (n := 2) two_pos
  have hu : IsUnit (c ^ 2) := by rw [hc]; exact (isUnit_of_invertible Q).map ι
  have hc0 : c ≠ 0 := by
    rintro rfl
    rw [zero_pow two_ne_zero] at hu
    exact not_isUnit_zero hu
  letI : Invertible (c ^ 2) := hu.invertible
  have hs : IsSplit k (QOU.Hecke.IwahoriHecke k (c ^ 2) n) := by
    refine isSplit_of_sq k c c⁻¹ (inv_mul_cancel₀ hc0) fun m h1 hm => ?_
    have := (h m h1 hm).map ι
    rwa [map_sum, Finset.sum_congr rfl fun i _ => (map_pow ι Q i).trans (by rw [← hc])] at this
  refine ⟨k, inferInstance, inferInstance, ι, (murphyDatum k (c ^ 2)).formL l, fun r hr => ?_,
    (murphyDatum k (c ^ 2)).injective_formL_of_split (Field.toIsField k) hs l, fun v t => ?_⟩
  · show algebraMap _ _ (Ideal.Quotient.mk I r) = 0
    rw [Ideal.Quotient.eq_zero_iff_mem.2 hr, map_zero]
  · exact Finset.sum_congr rfl fun s _ => by rw [form_base ι Q (c ^ 2) hc.symm]

/-- **When the Hecke algebra splits, over a commutative ring.** For a unit `Q` of `K`, equivalent are:
`H_{n+1}(Q)` is a product of endomorphism algebras of free modules of finite rank; the form of every
cell module is a perfect pairing; the quantum integers `[1]_Q, …, [n+1]_Q` are units. -/
theorem hecke_split_tfae [Invertible Q] :
    List.TFAE [IsSplit K (QOU.Hecke.IwahoriHecke K Q n),
      ∀ l : Nat.Partition (n + 1), Function.Bijective (gram K Q (n := n) l),
      ∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, Q ^ i)] := by
  tfae_have 1 → 3 := fun h => (isUnit_poincare_iff K Q).1 (isUnit_poincare_of_split K Q h)
  tfae_have 3 → 2 := fun h l => (bijective_gram_iff K Q l).2 (bijective_formL K Q h l)
  tfae_have 2 → 1 := fun h =>
    IsSplit.of_equiv (AlgEquiv.ofBijective _ ((murphyDatum (n := n) K Q).bijective_cellHom
      fun l => (bijective_gram_iff K Q l).1 (h l)))
  tfae_finish

/-- **Mathas, Corollary 3.40.** Let `K` be a field and `Q ≠ 0`. Equivalent are:

1. `H = H_{n+1}(Q)` is split semisimple: a product of finitely many algebras `End_K(K^d)`;
2. `S^λ = D^λ` for every partition `λ` of `n + 1`: the radical of the Gram form of `S^λ` is zero;
3. `e > n + 1`: no `[k]_Q = 1 + Q + ⋯ + Q^{k-1}` with `1 ≤ k ≤ n + 1` is zero.

The field may have any characteristic, `Q = 1` is allowed, and `Q` needs no square root.

Cited result: hecke-alg#corollary:3.40 -/
theorem hecke_split_tfae_field (hK : IsField K) [Invertible Q] :
    List.TFAE [IsSplit K (QOU.Hecke.IwahoriHecke K Q n),
      ∀ l : Nat.Partition (n + 1), radical K Q (n := n) l = ⊥,
      ∀ k, 1 ≤ k → k ≤ n + 1 → ∑ i ∈ range k, Q ^ i ≠ 0] := by
  letI := hK.toField
  have hu : (∀ k, 1 ≤ k → k ≤ n + 1 → IsUnit (∑ i ∈ range k, Q ^ i)) ↔
      ∀ k, 1 ≤ k → k ≤ n + 1 → ∑ i ∈ range k, Q ^ i ≠ 0 := by
    simp only [isUnit_iff_ne_zero]
  tfae_have 1 → 3 := fun h => hu.1 ((isUnit_poincare_iff K Q).1 (isUnit_poincare_of_split K Q h))
  tfae_have 3 → 2 := fun h l => (radical_eq_bot_iff K Q l).2 (bijective_formL K Q (hu.2 h) l).1
  tfae_have 2 → 1 := fun h => by
    refine IsSplit.of_equiv (AlgEquiv.ofBijective _ ((murphyDatum (n := n) K Q).bijective_cellHom
      fun l => ?_))
    have hi := (radical_eq_bot_iff K Q l).1 (h l)
    exact ⟨hi, LinearMap.surjective_of_injective hi⟩
  tfae_finish

end QOU.BraidKnot.HeckeSplitCriterion
