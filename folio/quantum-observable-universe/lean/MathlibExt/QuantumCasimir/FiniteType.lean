import MathlibExt.QuantumCasimir.PreModule
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.RingTheory.Localization.Integer
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Tactic.GCongr
import Mathlib.Tactic.Positivity

/-!
# Cartan matrices of finite type

`FinType a d`: the integer matrix `a` has diagonal entries `2`, the integers `d_i > 0` symmetrise it, and
the form `∑_{ij} d_i a_{ij} n_i n_j` is positive on `ℤ^I ∖ 0`. These are the Cartan matrices of the complex
semisimple Lie algebras, all types `A` to `G` and their sums, once `a_{ij} ≤ 0` for `i ≠ j`; that last
condition is not used here.

* `FinType.perm`: a word is determined up to order by its weight;
* `FinType.exists_pos`: for a word `w ≠ ∅` of weight `β` there is `i` with `β_i > 0`;
* `FinType.exists_bound`: the vectors `n ≥ 0` with `(n, n) ≤ 2 (λ, n)` are bounded;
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

omit [DecidableEq I] in
/-- A multiple of every weight is a combination of simple roots, for the transposed matrix. -/
lemma exists_solution (y : I → ℤ) : ∃ (b : ℤ) (m : I → ℤ), b ≠ 0 ∧ ∀ i, ∑ j, a i j * m j = b * y i := by
  let L : (I → ℚ) →ₗ[ℚ] (I → ℚ) := LinearMap.pi fun i => ∑ j, (a i j : ℚ) • LinearMap.proj j
  have hL : ∀ n i, L n i = ∑ j, (a i j : ℚ) * n j := fun n i => by
    simp [L, LinearMap.sum_apply]
  have hclear : ∀ n : I → ℚ, ∃ (b : ℤ) (m : I → ℤ), b ≠ 0 ∧ (∀ i, (m i : ℚ) = b * n i) ∧
      ∀ i, ((∑ j, a i j * m j : ℤ) : ℚ) = b * L n i := fun n => by
    obtain ⟨b, hb⟩ := IsLocalization.exist_integer_multiples_of_finite (nonZeroDivisors ℤ) n
    choose m hm using hb
    have hm' : ∀ i, (m i : ℚ) = (b : ℤ) * n i := fun i => by
      have := hm i
      simpa [Algebra.smul_def] using this
    refine ⟨b, m, nonZeroDivisors.coe_ne_zero b, hm', fun i => ?_⟩
    rw [hL, Finset.mul_sum]; push_cast
    exact Finset.sum_congr rfl fun j _ => by rw [hm']; ring
  have hinj : Function.Injective L := by
    rw [injective_iff_map_eq_zero]
    intro n hn
    obtain ⟨b, m, hb0, hm, hLm⟩ := hclear n
    have h1 : m = 0 := h.eq_zero fun i => by
      have h2 := hLm i
      rw [hn, Pi.zero_apply, mul_zero] at h2
      exact_mod_cast h2
    funext i
    have h2 := hm i
    rw [h1, Pi.zero_apply, Int.cast_zero, eq_comm, mul_eq_zero] at h2
    exact h2.resolve_left (Int.cast_ne_zero.mpr hb0)
  obtain ⟨n, hn⟩ := (LinearMap.injective_iff_surjective.mp hinj) fun i => (y i : ℚ)
  obtain ⟨b, m, hb0, -, hLm⟩ := hclear n
  refine ⟨b, m, hb0, fun i => ?_⟩
  have h2 := hLm i
  simp only [hn] at h2
  exact_mod_cast h2

/-- There is a height function: additive, and positive on the simple roots. -/
lemma exists_ht : ∃ ht : (I → ℤ) →+ ℤ, ∀ i, 0 < ht (root a i) := by
  obtain ⟨b, m, hb0, h1⟩ := h.exists_solution 1
  refine ⟨b • ∑ j, ((d j : ℤ) * m j) • Pi.evalAddMonoidHom (fun _ => ℤ) j, fun i => ?_⟩
  have h2 : (b • ∑ j, ((d j : ℤ) * m j) • Pi.evalAddMonoidHom (fun _ : I => ℤ) j) (root a i)
      = b * ((d i : ℤ) * b) := by
    have h3 := h1 i
    rw [Pi.one_apply, mul_one] at h3
    rw [AddMonoidHom.smul_apply, AddMonoidHom.finset_sum_apply, smul_eq_mul]
    congr 1
    rw [← h3, Finset.mul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [AddMonoidHom.smul_apply, Pi.evalAddMonoidHom_apply, root, smul_eq_mul]
    linear_combination m j * h.symm j i
  rw [h2]
  have := h.pos_d i
  have h3 : 0 < b * b := mul_self_pos.mpr hb0
  nlinarith [mul_pos (Int.natCast_pos.mpr this) h3]

omit h in
/-- The form `(m, n) = ∑_{ij} d_i a_{ij} m_i n_j`. -/
def bil (a : I → I → ℤ) (d : I → ℕ) (m n : I → ℤ) : ℤ := ∑ i, (d i : ℤ) * (m i * ∑ j, a i j * n j)

omit h [DecidableEq I] in
lemma bil_comb (m n n' : I → ℤ) (s t : ℤ) :
    bil a d m (s • n + t • n') = s * bil a d m n + t * bil a d m n' := by
  simp only [bil, Finset.mul_sum, ← Finset.sum_add_distrib]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]; ring

omit [DecidableEq I] in
lemma bil_symm (m n : I → ℤ) : bil a d m n = bil a d n m := by
  simp only [bil, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  linear_combination m j * n i * h.symm j i

omit [DecidableEq I] in
/-- The Cauchy–Schwarz inequality. -/
lemma bil_sq_le (u n : I → ℤ) : bil a d u n ^ 2 ≤ bil a d u u * bil a d n n := by
  by_cases h0 : n = 0
  · subst h0
    simp [bil]
  have hn : 0 < bil a d n n := h.pos n h0
  set x : I → ℤ := bil a d n n • u + (-bil a d u n) • n
  have hx : 0 ≤ bil a d x x := by
    by_cases h1 : x = 0
    · rw [h1]; simp [bil]
    · exact (h.pos x h1).le
  have e : bil a d x x = bil a d n n * (bil a d u u * bil a d n n - bil a d u n ^ 2) := by
    rw [bil_comb, h.bil_symm x, h.bil_symm x, bil_comb, bil_comb, h.bil_symm n u]; ring
  rw [e] at hx
  have := nonneg_of_mul_nonneg_right hx hn
  linarith

/-- The vectors `n ≥ 0` with `(n, n) ≤ 2 ∑ d_i λ_i n_i` are bounded. -/
lemma exists_bound (lam : I → ℤ) : ∃ B : ℕ, ∀ n : I → ℕ,
    bil a d (fun i => (n i : ℤ)) (fun i => (n i : ℤ)) ≤ 2 * ∑ i, (d i : ℤ) * lam i * n i →
    ∀ i, n i ≤ B := by
  choose b u hb hu using fun i : I => h.exists_solution (Pi.single i 1)
  have hun : ∀ i (n : I → ℤ), bil a d n (u i) = d i * b i * n i := fun i n => by
    simp only [bil, hu]
    rw [Finset.sum_eq_single i]
    · simp; ring
    · intro j _ hj; simp [hj]
    · simp
  have hu0 : ∀ i, 0 ≤ bil a d (u i) (u i) := fun i => by
    by_cases h1 : u i = 0
    · rw [h1]; simp [bil]
    · exact (h.pos _ h1).le
  set C : ℤ := (∑ i, bil a d (u i) (u i)) * (2 * ∑ j, (d j : ℤ) * |lam j|)
  have hC : 0 ≤ C := mul_nonneg (Finset.sum_nonneg fun i _ => hu0 i)
    (mul_nonneg two_pos.le (Finset.sum_nonneg fun j _ => by positivity))
  refine ⟨C.toNat, fun n hn i => ?_⟩
  haveI : Nonempty I := ⟨i⟩
  obtain ⟨i₀, hi₀⟩ := Finite.exists_max n
  refine (hi₀ i).trans ?_
  set N : ℤ := (n i₀ : ℤ) with hNdef
  have hN : 0 ≤ N := Int.natCast_nonneg _
  -- the bound for the largest entry
  have h1 : 2 * ∑ j, (d j : ℤ) * lam j * n j ≤ (2 * ∑ j, (d j : ℤ) * |lam j|) * N := by
    rw [mul_assoc, Finset.sum_mul]
    refine mul_le_mul_of_nonneg_left (Finset.sum_le_sum fun j _ => ?_) two_pos.le
    have h2 : (n j : ℤ) ≤ N := Int.ofNat_le.mpr (hi₀ j)
    calc (d j : ℤ) * lam j * n j ≤ (d j : ℤ) * |lam j| * n j := by
          gcongr; exact le_abs_self _
      _ ≤ _ := by gcongr
  have h3 := h.bil_sq_le (u i₀) (fun i => (n i : ℤ))
  rw [h.bil_symm, hun] at h3
  have h4 : N ^ 2 ≤ C * N := by
    have h5 : N ^ 2 ≤ (d i₀ * b i₀ * N) ^ 2 := by
      have h6 : (1 : ℤ) ≤ (d i₀ * b i₀) ^ 2 := by
        have h7 : (d i₀ : ℤ) * b i₀ ≠ 0 :=
          mul_ne_zero (by have := h.pos_d i₀; omega) (hb i₀)
        have := pow_pos (abs_pos.mpr h7) 2
        rw [sq_abs] at this; omega
      rw [mul_pow]; nlinarith [sq_nonneg N]
    have h6 : bil a d (u i₀) (u i₀) ≤ ∑ i, bil a d (u i) (u i) :=
      Finset.single_le_sum (fun i _ => hu0 i) (Finset.mem_univ i₀)
    have h7 : (0 : ℤ) ≤ (2 * ∑ j, (d j : ℤ) * |lam j|) * N :=
      mul_nonneg (mul_nonneg two_pos.le (Finset.sum_nonneg fun j _ => by positivity)) hN
    calc N ^ 2 ≤ _ := h5
      _ ≤ _ := h3
      _ ≤ bil a d (u i₀) (u i₀) * ((2 * ∑ j, (d j : ℤ) * |lam j|) * N) :=
          mul_le_mul_of_nonneg_left (hn.trans h1) (hu0 i₀)
      _ ≤ (∑ i, bil a d (u i) (u i)) * ((2 * ∑ j, (d j : ℤ) * |lam j|) * N) :=
          mul_le_mul_of_nonneg_right h6 h7
      _ = _ := by simp only [C]; ring
  have h5 : N ≤ C := by
    rcases hN.eq_or_lt with h0 | h0
    · rw [← h0]; exact hC
    · nlinarith
  rw [hNdef] at h5
  omega

end FinType

end QuantumWeight
