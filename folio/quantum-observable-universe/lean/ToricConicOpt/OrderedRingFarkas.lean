import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Farkas' lemma over an ordered commutative ring

Let `a₀, …, a_{n-1}, b` be vectors over a linearly ordered commutative ring. If every `x` with
`aᵢ · x ≥ 0` for all `i` has `b · x ≥ 0`, then a positive multiple of `b` is a combination of the
`aᵢ` with nonnegative coefficients. No division is used, so the statement holds over `ℤ`; over an
ordered field the multiple can be taken to be `1`, which is the usual form.

The proof is Bartl's induction on `n`: if the last inequality is needed, some `x₀` violates it,
and one projects along `x₀` onto the hyperplane `a_n · x = 0`.

* `farkas`: the lemma.
* `exists_pos_of_no_certificate`: Motzkin's form. A system `pⱼ · x > 0` for all `j`, `h_v · x = 0`
  for all `v`, has a solution unless a nonzero nonnegative combination of the `pⱼ` is a
  combination of the `h_v`.
-/

namespace ToricConicOpt.OrderedRing

variable {R ι : Type*} [CommRing R] [Fintype ι]

/-- The pairing `Σ aᵢ xᵢ`. -/
def dot (a x : ι → R) : R := ∑ i, a i * x i

theorem dot_add_left (a b x : ι → R) : dot (a + b) x = dot a x + dot b x := by
  simp [dot, add_mul, Finset.sum_add_distrib]

theorem dot_smul_left (c : R) (a x : ι → R) : dot (fun i => c * a i) x = c * dot a x := by
  simp [dot, Finset.mul_sum, mul_assoc]

theorem dot_comb_left (c d : R) (a b x : ι → R) :
    dot (fun i => c * a i + d * b i) x = c * dot a x + d * dot b x := by
  simp [dot, Finset.mul_sum, add_mul, Finset.sum_add_distrib, mul_assoc]

theorem dot_comb_right (c d : R) (a x y : ι → R) :
    dot a (fun i => c * x i + d * y i) = c * dot a x + d * dot a y := by
  simp only [dot, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ => by ring

theorem dot_sum_right {κ : Type*} (s : Finset κ) (a : ι → R) (x : κ → ι → R) :
    dot a (fun i => ∑ k ∈ s, x k i) = ∑ k ∈ s, dot a (x k) := by
  simp only [dot, Finset.mul_sum]
  exact Finset.sum_comm

theorem dot_single [DecidableEq ι] (a : ι → R) (i : ι) : dot a (Pi.single i 1) = a i := by
  simp [dot, Pi.single_apply]

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **Farkas' lemma** over a linearly ordered commutative ring. -/
theorem farkas (n : ℕ) (a : Fin n → ι → R) (b : ι → R)
    (H : ∀ x : ι → R, (∀ i, 0 ≤ dot (a i) x) → 0 ≤ dot b x) :
    ∃ c : R, 0 < c ∧ ∃ u : Fin n → R, (∀ i, 0 ≤ u i) ∧ ∀ j, c * b j = ∑ i, u i * a i j := by
  induction n generalizing b with
  | zero =>
    refine ⟨1, one_pos, fun _ => 0, fun _ => le_rfl, fun j => ?_⟩
    have h := H (fun i => -b i) (fun i => i.elim0)
    have h0 : ∑ i, b i * b i = 0 := by
      refine le_antisymm ?_ (Finset.sum_nonneg fun i _ => mul_self_nonneg _)
      simpa [dot] using h
    have := (Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg (b i)).1 h0 j
      (Finset.mem_univ j)
    simpa using this
  | succ n ih =>
    by_cases hn : ∀ x : ι → R, (∀ i : Fin n, 0 ≤ dot (a i.castSucc) x) → 0 ≤ dot b x
    · obtain ⟨c, hc, u, hu, h⟩ := ih (fun i => a i.castSucc) b hn
      refine ⟨c, hc, Fin.snoc u 0, fun i => ?_, fun j => ?_⟩
      · refine Fin.lastCases ?_ (fun i => ?_) i
        · simp
        · simpa using hu i
      · simp [Fin.sum_univ_castSucc, h j]
    · push_neg at hn
      obtain ⟨x₀, hx₀, hb⟩ := hn
      have hl : dot (a (Fin.last n)) x₀ < 0 := by
        by_contra hcon
        exact absurd (H x₀ (Fin.lastCases (not_lt.1 hcon) hx₀)) (not_le.2 hb)
      obtain ⟨c, hc, u, hu, h⟩ := ih
        (fun i j => -dot (a (Fin.last n)) x₀ * a i.castSucc j
          + dot (a i.castSucc) x₀ * a (Fin.last n) j)
        (fun j => -dot (a (Fin.last n)) x₀ * b j + dot b x₀ * a (Fin.last n) j) (by
          intro x hx
          have key : ∀ v : ι → R, dot v (fun i => -dot (a (Fin.last n)) x₀ * x i
              + dot (a (Fin.last n)) x * x₀ i)
              = -dot (a (Fin.last n)) x₀ * dot v x + dot v x₀ * dot (a (Fin.last n)) x := by
            intro v; rw [dot_comb_right]; ring
          rw [dot_comb_left, ← key]
          refine H _ (Fin.lastCases ?_ fun i => ?_)
          · rw [key]; exact le_of_eq (by ring)
          · rw [key, ← dot_comb_left]; exact hx i)
      refine ⟨c * -dot (a (Fin.last n)) x₀, mul_pos hc (neg_pos.2 hl),
        Fin.snoc (fun i => u i * -dot (a (Fin.last n)) x₀)
          (c * -dot b x₀ + ∑ i, u i * dot (a (Fin.castSucc i)) x₀), fun i => ?_, fun j => ?_⟩
      · refine Fin.lastCases ?_ (fun i => ?_) i
        · simp only [Fin.snoc_last]
          exact add_nonneg (mul_nonneg hc.le (neg_nonneg.2 hb.le))
            (Finset.sum_nonneg fun i _ => mul_nonneg (hu i) (hx₀ i))
        · simp only [Fin.snoc_castSucc]
          exact mul_nonneg (hu i) (neg_nonneg.2 hl.le)
      · have hj := h j
        simp only [mul_add, Finset.sum_add_distrib] at hj
        simp only [Fin.sum_univ_castSucc, Fin.snoc_castSucc, Fin.snoc_last, add_mul, Finset.sum_mul]
        have e1 : ∑ i, u i * (-dot (a (Fin.last n)) x₀ * a (Fin.castSucc i) j)
            = ∑ i, u i * -dot (a (Fin.last n)) x₀ * a (Fin.castSucc i) j :=
          Finset.sum_congr rfl fun i _ => by ring
        have e2 : ∑ i, u i * (dot (a (Fin.castSucc i)) x₀ * a (Fin.last n) j)
            = ∑ i, u i * dot (a (Fin.castSucc i)) x₀ * a (Fin.last n) j :=
          Finset.sum_congr rfl fun i _ => by ring
        rw [e1, e2] at hj
        linear_combination hj

/-- Farkas' lemma for a family over any finite index type. -/
theorem farkas_fintype {κ : Type*} [Fintype κ] (a : κ → ι → R) (b : ι → R)
    (H : ∀ x : ι → R, (∀ i, 0 ≤ dot (a i) x) → 0 ≤ dot b x) :
    ∃ c : R, 0 < c ∧ ∃ u : κ → R, (∀ i, 0 ≤ u i) ∧ ∀ j, c * b j = ∑ i, u i * a i j := by
  obtain ⟨c, hc, u, hu, h⟩ := farkas (Fintype.card κ) (fun i => a ((Fintype.equivFin κ).symm i)) b
    fun x hx => H x fun i => by simpa using hx (Fintype.equivFin κ i)
  refine ⟨c, hc, fun i => u (Fintype.equivFin κ i), fun i => hu _, fun j => ?_⟩
  rw [h j]
  exact (Equiv.sum_comp (Fintype.equivFin κ) fun i => u i * a ((Fintype.equivFin κ).symm i) j
    ).symm.trans (Finset.sum_congr rfl fun i _ => by simp)

/-- **Motzkin's transposition lemma** over a linearly ordered commutative ring: if no nonzero
nonnegative combination of the `pⱼ` is a combination of the `h_v`, then some `x` satisfies
`pⱼ · x > 0` for all `j` and `h_v · x = 0` for all `v`. -/
theorem exists_pos_of_no_certificate {J V : Type*} [Fintype J] [DecidableEq J] [Fintype V]
    (p : J → ι → R) (h : V → ι → R)
    (H : ∀ (u : J → R) (y : V → R), (∀ j, 0 ≤ u j) →
      (∀ i, ∑ j, u j * p j i = ∑ v, y v * h v i) → ∀ j, u j = 0) :
    ∃ x : ι → R, (∀ j, 0 < dot (p j) x) ∧ ∀ v, dot (h v) x = 0 := by
  have step : ∀ j₀, ∃ x : ι → R, (∀ j, 0 ≤ dot (p j) x) ∧ (∀ v, dot (h v) x = 0) ∧
      0 < dot (p j₀) x := by
    intro j₀
    by_contra hcon
    push_neg at hcon
    obtain ⟨c, hc, u, hu, hE⟩ := farkas_fintype
      (Sum.elim p (Sum.elim h fun v i => -1 * h v i)) (fun i => -1 * p j₀ i) (by
        intro x hx
        rw [dot_smul_left]
        have h0 : ∀ v, dot (h v) x = 0 := fun v => by
          have h1 := hx (.inr (.inl v))
          have h2 := hx (.inr (.inr v))
          simp only [Sum.elim_inr, Sum.elim_inl, dot_smul_left] at h1 h2
          linarith
        have := hcon x (fun j => hx (.inl j)) h0
        linarith)
    have := H (fun j => u (.inl j) + if j = j₀ then c else 0)
      (fun v => u (.inr (.inr v)) - u (.inr (.inl v)))
      (fun j => add_nonneg (hu _) (by split_ifs <;> simp [hc.le])) (fun i => by
        have hi := hE i
        simp only [Fintype.sum_sum_type, Sum.elim_inl, Sum.elim_inr] at hi
        have e : ∑ v, u (.inr (.inr v)) * (-1 * h v i) = -∑ v, u (.inr (.inr v)) * h v i := by
          rw [← Finset.sum_neg_distrib]; exact Finset.sum_congr rfl fun v _ => by ring
        rw [e] at hi
        simp only [add_mul, sub_mul, Finset.sum_add_distrib, Finset.sum_sub_distrib, ite_mul,
          zero_mul, Finset.sum_ite_eq', Finset.mem_univ, if_true]
        linear_combination -hi) j₀
    have h1 := hu (.inl j₀)
    simp at this
    linarith
  choose x hx hx0 hxp using step
  refine ⟨fun i => ∑ j, x j i, fun j => ?_, fun v => ?_⟩
  · rw [dot_sum_right]
    exact Finset.sum_pos' (fun k _ => hx k j) ⟨j, Finset.mem_univ j, hxp j⟩
  · rw [dot_sum_right]
    exact Finset.sum_eq_zero fun k _ => hx0 k v

/-- **Farkas and Motzkin, every item of the page.** Over a linearly ordered commutative ring `R`
and a finite index type `ι`: Farkas for a numbered family and for any finite family; its form
where positive elements are invertible, `b = ∑ (uᵢ/c) aᵢ`; Motzkin's transposition lemma; and over
`ℤ` the vector `(1)` is no non-negative multiple of `(2)`, while `2 (1) = 1 (2)`. -/
theorem farkas_motzkin_every_item {κ J V : Type*} [Fintype κ] [Fintype J] [DecidableEq J]
    [Fintype V] :
    (∀ (n : ℕ) (a : Fin n → ι → R) (b : ι → R),
      (∀ x : ι → R, (∀ i, 0 ≤ dot (a i) x) → 0 ≤ dot b x) →
      ∃ c : R, 0 < c ∧ ∃ u : Fin n → R, (∀ i, 0 ≤ u i) ∧ ∀ j, c * b j = ∑ i, u i * a i j) ∧
    (∀ (a : κ → ι → R) (b : ι → R),
      (∀ x : ι → R, (∀ i, 0 ≤ dot (a i) x) → 0 ≤ dot b x) →
      ∃ c : R, 0 < c ∧ ∃ u : κ → R, (∀ i, 0 ≤ u i) ∧ ∀ j, c * b j = ∑ i, u i * a i j) ∧
    ((∀ c : R, 0 < c → IsUnit c) → ∀ (a : κ → ι → R) (b : ι → R),
      (∀ x : ι → R, (∀ i, 0 ≤ dot (a i) x) → 0 ≤ dot b x) →
      ∃ u : κ → R, (∀ i, 0 ≤ u i) ∧ ∀ j, b j = ∑ i, u i * a i j) ∧
    (∀ (p : J → ι → R) (h : V → ι → R),
      (∀ (u : J → R) (y : V → R), (∀ j, 0 ≤ u j) →
        (∀ i, ∑ j, u j * p j i = ∑ v, y v * h v i) → ∀ j, u j = 0) →
      ∃ x : ι → R, (∀ j, 0 < dot (p j) x) ∧ ∀ v, dot (h v) x = 0) ∧
    ((¬ ∃ u : ℤ, 0 ≤ u ∧ (1 : ℤ) = u * 2) ∧ (2 : ℤ) * 1 = 1 * 2) := by
  refine ⟨fun n a b H => farkas n a b H, fun a b H => farkas_fintype a b H, fun hF a b H => ?_,
    fun p h H => exists_pos_of_no_certificate p h H, ?_, by norm_num⟩
  · obtain ⟨c, hc, u, hu, h⟩ := farkas_fintype a b H
    obtain ⟨d, hd⟩ := (hF c hc).exists_right_inv
    have hd0 : 0 < d := pos_of_mul_pos_right (by rw [hd]; exact zero_lt_one) hc.le
    refine ⟨fun i => d * u i, fun i => mul_nonneg hd0.le (hu i), fun j => ?_⟩
    calc b j = d * (c * b j) := by rw [← mul_assoc, mul_comm d c, hd, one_mul]
      _ = ∑ i, d * u i * a i j := by
        rw [h j, Finset.mul_sum]; exact Finset.sum_congr rfl fun i _ => (mul_assoc _ _ _).symm
  · rintro ⟨u, _, h⟩; omega

end ToricConicOpt.OrderedRing
