import MathlibExt.QuantumCasimir.PreModule
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.Localization.Integer

/-!
# Cartan matrices of finite type

`FinType a d`: the integer matrix `a` has diagonal entries `2`, the integers `d_i > 0` symmetrise it, and
the form `∑_{ij} d_i a_{ij} n_i n_j` is positive on `ℤ^I ∖ 0`. These are the Cartan matrices of the complex
semisimple Lie algebras, all types `A` to `G` and their sums, once `a_{ij} ≤ 0` for `i ≠ j`; that last
condition is not used here.

* `FinType.perm`: a word is determined up to order by its weight;
* `FinType.exists_pos`: for a word `w ≠ ∅` of weight `β` there is `i` with `β_i > 0`;
* `FinType.exists_ht`: there is an additive height function that is positive on the simple roots.

-- Ref: [humphreys1972introduction] Humphreys, "Introduction to Lie Algebras", §11.4
-/

namespace QuantumWeight

variable {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {d : I → ℕ}

/-- A Cartan matrix of finite type with its symmetrising integers. -/
structure FinType (a : I → I → ℤ) (d : I → ℕ) : Prop where
  diag : ∀ i, a i i = 2
  pos_d : ∀ i, 0 < d i
  symm : ∀ i j, (d i : ℤ) * a i j = d j * a j i
  pos : ∀ n : I → ℤ, n ≠ 0 → 0 < ∑ i, (d i : ℤ) * (n i * ∑ j, a i j * n j)

lemma rt_eq_sum (a : I → I → ℤ) (w : List I) (i : I) : rt a w i = ∑ j, a i j * (w.count j : ℤ) := by
  induction w with
  | nil => simp
  | cons k w ih =>
    rw [rt_cons, Pi.add_apply, ih, root]
    simp only [List.count_cons, Nat.cast_add, mul_add, Finset.sum_add_distrib]
    simp [add_comm]

namespace FinType

variable (h : FinType a d)
include h

omit [DecidableEq I] in
lemma eq_zero {n : I → ℤ} (hn : ∀ i, ∑ j, a i j * n j = 0) : n = 0 := by
  by_contra h0
  have h1 := h.pos n h0
  simp [hn] at h1

/-- A word is determined up to order by its weight. -/
lemma perm (u w : List I) (huw : rt a u = rt a w) : u.Perm w := by
  have h1 : (fun j => (u.count j : ℤ) - w.count j) = 0 := h.eq_zero fun i => by
    have h2 := congrFun huw i
    rw [rt_eq_sum, rt_eq_sum] at h2
    simp only [mul_sub, Finset.sum_sub_distrib, h2, sub_self]
  rw [List.perm_iff_count]
  intro j
  have h2 := congrFun h1 j
  simp only [Pi.zero_apply] at h2
  omega

/-- A nonempty word has a weight with a positive entry. -/
lemma exists_pos (w : List I) (hw : w ≠ []) : ∃ i, 0 < rt a w i := by
  by_contra hc
  push_neg at hc
  have h1 : (fun j => (w.count j : ℤ)) ≠ 0 := by
    obtain ⟨i, u, rfl⟩ := List.exists_cons_of_ne_nil hw
    intro h0
    have h2 := congrFun h0 i
    simp at h2
    omega
  refine absurd (h.pos _ h1) (not_lt.mpr (Finset.sum_nonpos fun i _ => ?_))
  rw [← rt_eq_sum]
  exact mul_nonpos_of_nonneg_of_nonpos (by positivity)
    (mul_nonpos_of_nonneg_of_nonpos (by positivity) (hc i))

/-- There is a height function: additive, and positive on the simple roots. -/
lemma exists_ht : ∃ ht : (I → ℤ) →+ ℤ, ∀ i, 0 < ht (root a i) := by
  let L : (I → ℚ) →ₗ[ℚ] (I → ℚ) := LinearMap.pi fun i => ∑ j, (a i j : ℚ) • LinearMap.proj j
  have hL : ∀ n i, L n i = ∑ j, (a i j : ℚ) * n j := fun n i => by
    simp [L, LinearMap.sum_apply]
  have hinj : Function.Injective L := by
    rw [injective_iff_map_eq_zero]
    intro n hn
    obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors ℤ) n
    choose m hm using hb
    have hb0 : ((b : ℤ) : ℚ) ≠ 0 := Int.cast_ne_zero.mpr (nonZeroDivisors.coe_ne_zero b)
    have hm' : ∀ i, (m i : ℚ) = (b : ℤ) * n i := fun i => by
      have := hm i
      simpa [Algebra.smul_def] using this
    have h1 : m = 0 := h.eq_zero fun i => by
      have h2 : ((∑ j, a i j * m j : ℤ) : ℚ) = (b : ℤ) * L n i := by
        rw [hL, Finset.mul_sum]; push_cast
        exact Finset.sum_congr rfl fun j _ => by rw [hm']; ring
      rw [hn, Pi.zero_apply, mul_zero] at h2
      exact_mod_cast h2
    funext i
    have h2 := hm' i
    rw [h1, Pi.zero_apply, Int.cast_zero, eq_comm, mul_eq_zero] at h2
    exact h2.resolve_left hb0
  obtain ⟨n, hn⟩ := (LinearMap.injective_iff_surjective.mp hinj) 1
  obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors ℤ) n
  choose m hm using hb
  have hb0 : (b : ℤ) ≠ 0 := nonZeroDivisors.coe_ne_zero b
  have hm' : ∀ i, (m i : ℚ) = (b : ℤ) * n i := fun i => by
    have := hm i
    simpa [Algebra.smul_def] using this
  have h1 : ∀ i, ∑ j, a i j * m j = b := fun i => by
    have h2 : ((∑ j, a i j * m j : ℤ) : ℚ) = (b : ℤ) * L n i := by
      rw [hL, Finset.mul_sum]; push_cast
      exact Finset.sum_congr rfl fun j _ => by rw [hm']; ring
    rw [hn, Pi.one_apply, mul_one] at h2
    exact_mod_cast h2
  refine ⟨(b : ℤ) • ∑ j, ((d j : ℤ) * m j) • Pi.evalAddMonoidHom (fun _ => ℤ) j, fun i => ?_⟩
  have h2 : ((b : ℤ) • ∑ j, ((d j : ℤ) * m j) • Pi.evalAddMonoidHom (fun _ : I => ℤ) j) (root a i)
      = b * ((d i : ℤ) * b) := by
    rw [← h1 i, AddMonoidHom.smul_apply, AddMonoidHom.finset_sum_apply, smul_eq_mul, h1 i]
    congr 1
    rw [← h1 i, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [AddMonoidHom.smul_apply, Pi.evalAddMonoidHom_apply, root, smul_eq_mul]
    linear_combination m j * h.symm j i
  rw [h2]
  have := h.pos_d i
  have h3 : 0 < (b : ℤ) * b := mul_self_pos.mpr hb0
  nlinarith [mul_pos (Int.natCast_pos.mpr this) h3]

end FinType

end QuantumWeight
