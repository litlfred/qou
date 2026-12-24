import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Tactic

/-!
# The adjoint solutions of the generalised q-hypergeometric equation

-- Ref: [garoufalidis-wheeler-modular] §3.2–§3.3 (the duality of the Wronskian, used in the proof of Theorem 1.4).

At `t = 0` the equation has solutions with coefficients `coeffA j m`, one for each point `1/b_j`. The adjoint
solutions have coefficients `coeffH j n`. The pairing of the two families is `1/(1 - t)` for the shift `σ⁰` and `0`
for `σ¹, …, σ^{r-1}`; this file proves it coefficient by coefficient, for all `r`, over any field. The proof is
Lagrange interpolation at the points `q^{m+1}/b_j`, evaluated at `0`.
-/

set_option autoImplicit false

namespace QCalculus.HeineAdjoint

open Finset Polynomial

variable {k ι : Type*} [Field k] [DecidableEq ι]

/-- **Interpolation at `0`.** For distinct nonzero nodes and a polynomial of degree below their number. -/
theorem sum_eval_div_prod {κ : Type*} [DecidableEq κ] (s : Finset κ) (x : κ → k) (hx : Set.InjOn x s)
    (h0 : ∀ i ∈ s, x i ≠ 0) (P : k[X]) (hP : P.degree < s.card) :
    ∑ i ∈ s, P.eval (x i) / ∏ l ∈ s.erase i, (1 - x i / x l) = P.eval 0 := by
  conv_rhs => rw [Lagrange.eq_interpolate hx hP]
  rw [Lagrange.interpolate_apply, eval_finset_sum]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [eval_mul, eval_C, div_eq_mul_inv, Lagrange.basis, eval_prod, ← Finset.prod_inv_distrib]
  congr 1
  refine Finset.prod_congr rfl fun l hl => ?_
  have hl' := Finset.mem_erase.1 hl
  have h1 := h0 l hl'.2
  have h2 : x i - x l ≠ 0 := sub_ne_zero.2 fun h => hl'.1 (hx hi hl'.2 h).symm
  have h3 : x l - x i ≠ 0 := fun h => h2 (by linear_combination -h)
  have h4 : 1 - x i / x l ≠ 0 := by rw [one_sub_div h1]; exact div_ne_zero h3 h1
  rw [Lagrange.basisDivisor]
  simp only [eval_mul, eval_C, eval_sub, eval_X, zero_sub]
  rw [one_sub_div h1, inv_div]
  field_simp
  ring

variable (q : k) (a b : ι → k) (S : Finset ι)

/-- Coefficient of `t^m` in the solution at `1/b_j`. -/
def coeffA (j : ι) (m : ℕ) : k :=
  ∏ i ∈ S, ∏ s ∈ range m, ((1 - a i / b j * q ^ (s + 1)) / (1 - b i / b j * q ^ (s + 1)))

/-- Coefficient of `t^n` in the adjoint solution at `1/b_j`. -/
def coeffH (j : ι) (n : ℕ) : k :=
  ∏ i ∈ S, ∏ s ∈ range n, ((1 - a i / b j / q ^ s) / (1 - b i / b j / q ^ (s + 1)))

/-- The nodes `q^{m+1}/b_j`. -/
def node (p : ι × ℕ) : k := q ^ (p.2 + 1) / b p.1

variable {q a b S}

/-- No two nodes agree: `b_i ≠ q^m b_j` unless `i = j`, `m = 0`. -/
def Generic (q : k) (b : ι → k) (S : Finset ι) : Prop :=
  q ≠ 0 ∧ (∀ i ∈ S, b i ≠ 0) ∧ (∀ m : ℕ, q ^ (m + 1) ≠ 1) ∧
    ∀ i ∈ S, ∀ j ∈ S, i ≠ j → ∀ m : ℤ, b i ≠ b j * q ^ m

omit [DecidableEq ι] in
theorem node_ne_zero (h : Generic q b S) {p : ι × ℕ} (hp : p.1 ∈ S) : node q b p ≠ 0 :=
  div_ne_zero (pow_ne_zero _ h.1) (h.2.1 _ hp)

omit [DecidableEq ι] in
theorem pow_injective (h : Generic q b S) : Function.Injective fun m : ℕ => q ^ m := by
  have key : ∀ m d : ℕ, q ^ m ≠ q ^ (m + (d + 1)) := fun m d he => h.2.2.1 d (by
    rw [pow_add] at he
    exact (mul_left_cancel₀ (pow_ne_zero m h.1) (by rw [mul_one]; exact he)).symm)
  intro m m' he
  rcases lt_trichotomy m m' with hl | hl | hl
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hl; exact absurd he (by simpa [add_assoc] using key m d)
  · exact hl
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_lt hl; exact absurd he.symm (by simpa [add_assoc] using key m' d)

theorem node_injOn (h : Generic q b S) (T : Finset ℕ) : Set.InjOn (node q b) (S ×ˢ T : Finset (ι × ℕ)) := by
  rintro ⟨i, m⟩ hp ⟨j, m'⟩ hp' he
  have hi := (Finset.mem_product.1 hp).1
  have hj := (Finset.mem_product.1 hp').1
  simp only at hi hj
  unfold node at he
  simp only at he
  rw [div_eq_div_iff (h.2.1 i hi) (h.2.1 j hj)] at he
  by_cases hij : i = j
  · subst hij
    have := pow_injective h (mul_right_cancel₀ (h.2.1 i hi) he)
    simp only [Prod.mk.injEq, true_and]; omega
  · exfalso
    refine h.2.2.2 i hi j hj hij ((m : ℤ) - m') ?_
    have hq := h.1
    rw [zpow_sub₀ hq, zpow_natCast, zpow_natCast]
    have : q ^ (m' + 1) ≠ 0 := pow_ne_zero _ hq
    field_simp
    apply mul_left_cancel₀ hq
    linear_combination -he

/-- The polynomial of the pairing: `x^e Π_i Π_{l=1}^{N} (1 - a_i x q^{-l})`. -/
noncomputable def pairPoly (q : k) (a : ι → k) (S : Finset ι) (N e : ℕ) : k[X] :=
  X ^ e * ∏ i ∈ S, ∏ l ∈ range N, (1 - C (a i / q ^ (l + 1)) * X)

omit [DecidableEq ι] in
theorem pairPoly_degree (N e : ℕ) (he : e < S.card) :
    (pairPoly q a S N e).degree < (S ×ˢ range (N + 1)).card := by
  have h1 : (∏ i ∈ S, ∏ l ∈ range N, (1 - C (a i / q ^ (l + 1)) * X)).natDegree ≤ S.card * N := by
    refine (natDegree_prod_le _ _).trans ((Finset.sum_le_card_nsmul _ _ N fun i _ => ?_).trans (by simp))
    refine (natDegree_prod_le _ _).trans ((Finset.sum_le_card_nsmul _ _ 1 fun l _ => ?_).trans (by simp))
    compute_degree
  have h2 : (pairPoly q a S N e).natDegree ≤ e + S.card * N :=
    natDegree_mul_le.trans (add_le_add (natDegree_X_pow_le e) h1)
  refine (natDegree_le_iff_degree_le.1 h2).trans_lt ?_
  rw [card_product, card_range]
  exact_mod_cast (by nlinarith : e + S.card * N < S.card * (N + 1))

theorem prod_split {M : Type*} [CommMonoid M] (f : ℕ → M) {m N : ℕ} (hm : m ≤ N) :
    ∏ l ∈ range N, f l = (∏ s ∈ range m, f (m - 1 - s)) * ∏ s ∈ range (N - m), f (m + s) := by
  obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
  rw [prod_range_add, Nat.add_sub_cancel_left, prod_range_reflect]

omit [DecidableEq ι] in
/-- Numerators of the pairing. -/
theorem eval_pairPoly (h : Generic q b S) {j : ι} (hj : j ∈ S) {m N : ℕ} (hm : m ≤ N) (e : ℕ) :
    (pairPoly q a S N e).eval (node q b (j, m)) = (q ^ (m + 1) / b j) ^ e *
      ∏ i ∈ S, ((∏ s ∈ range m, (1 - a i / b j * q ^ (s + 1))) *
        ∏ s ∈ range (N - m), (1 - a i / b j / q ^ s)) := by
  have hq := h.1
  have hb := h.2.1 j hj
  simp only [pairPoly, eval_mul, eval_pow, eval_X, eval_prod, eval_sub, eval_one, eval_C, node]
  congr 1
  refine prod_congr rfl fun i _ => ?_
  rw [prod_split _ hm]
  congr 1
  · refine prod_congr rfl fun s hs => ?_
    have hs' := mem_range.1 hs
    have e1 : m + 1 = (m - 1 - s + 1) + (s + 1) := by omega
    rw [e1, pow_add q (m - 1 - s + 1)]
    have := pow_ne_zero (m - 1 - s + 1) hq
    congr 1; field_simp
  · refine prod_congr rfl fun s _ => ?_
    have e1 : m + s + 1 = (m + 1) + s := by omega
    rw [e1, pow_add]
    have h1 := pow_ne_zero (m + 1) hq
    have h2 := pow_ne_zero s hq
    congr 1; field_simp

/-- Denominators of the pairing. -/
theorem prod_nodes (h : Generic q b S) {j : ι} (hj : j ∈ S) {m N : ℕ} (hm : m ≤ N) :
    ∏ p ∈ (S ×ˢ range (N + 1)).erase (j, m), (1 - node q b (j, m) / node q b p) =
      (∏ i ∈ S.erase j, (1 - b i / b j)) *
      ∏ i ∈ S, ((∏ s ∈ range m, (1 - b i / b j * q ^ (s + 1))) *
        ∏ s ∈ range (N - m), (1 - b i / b j / q ^ (s + 1))) := by
  have hq := h.1
  have hb := h.2.1 j hj
  -- the factor of the node `(i, l)`
  have hf : ∀ i ∈ S, ∀ l, 1 - node q b (j, m) / node q b (i, l) = 1 - b i / b j * (q ^ m / q ^ l) := by
    intro i hi l
    have := h.2.1 i hi
    have h1 := pow_ne_zero l hq
    simp only [node, pow_succ]; field_simp
  have row : ∀ (g : ℕ → k), ∏ l ∈ range (N + 1), g l
      = g m * ((∏ s ∈ range m, g (m - 1 - s)) * ∏ s ∈ range (N - m), g (m + 1 + s)) := by
    intro g
    obtain ⟨n, rfl⟩ := Nat.exists_eq_add_of_le hm
    rw [show m + n + 1 = (m + 1) + n by omega, prod_range_add, prod_range_succ, Nat.add_sub_cancel_left,
      prod_range_reflect]
    ring
  have part : ∀ i ∈ S, (∏ s ∈ range m, (1 - b i / b j * (q ^ m / q ^ (m - 1 - s)))) *
      ∏ s ∈ range (N - m), (1 - b i / b j * (q ^ m / q ^ (m + 1 + s)))
      = (∏ s ∈ range m, (1 - b i / b j * q ^ (s + 1))) *
        ∏ s ∈ range (N - m), (1 - b i / b j / q ^ (s + 1)) := by
    intro i _
    congr 1
    · refine prod_congr rfl fun s hs => ?_
      have hs' := mem_range.1 hs
      have e1 : q ^ m = q ^ (m - 1 - s) * q ^ (s + 1) := by rw [← pow_add]; congr 1; omega
      rw [e1, mul_div_cancel_left₀ _ (pow_ne_zero _ hq)]
    · refine prod_congr rfl fun s _ => ?_
      have e1 : q ^ (m + 1 + s) = q ^ m * q ^ (s + 1) := by rw [← pow_add]; congr 1; omega
      have h1 := pow_ne_zero m hq
      have h2 := pow_ne_zero (s + 1) hq
      rw [e1]; congr 1; field_simp
  have hsplit : (S ×ˢ range (N + 1)).erase (j, m)
      = ((S.erase j) ×ˢ range (N + 1)) ∪ ({j} ×ˢ (range (N + 1)).erase m) := by
    ext ⟨i, l⟩
    simp only [mem_erase, mem_product, mem_union, mem_singleton, ne_eq, Prod.mk.injEq, not_and]
    constructor
    · rintro ⟨h1, h2, h3⟩
      by_cases hij : i = j
      · exact Or.inr ⟨hij, h1 hij, h3⟩
      · exact Or.inl ⟨⟨hij, h2⟩, h3⟩
    · rintro (⟨⟨h1, h2⟩, h3⟩ | ⟨h1, h2, h3⟩)
      · exact ⟨fun h => absurd h h1, h2, h3⟩
      · exact ⟨fun _ => h2, h1 ▸ hj, h3⟩
  have hdisj : Disjoint ((S.erase j) ×ˢ range (N + 1)) ({j} ×ˢ (range (N + 1)).erase m) := by
    rw [Finset.disjoint_left]
    rintro ⟨i, l⟩ h1 h2
    simp only [mem_product, mem_erase, mem_singleton] at h1 h2
    exact h1.1.1 h2.1
  rw [hsplit, prod_union hdisj, prod_product, prod_product, prod_singleton]
  have hmem : m ∈ range (N + 1) := mem_range.2 (by omega)
  have hown : ∏ l ∈ (range (N + 1)).erase m, (1 - node q b (j, m) / node q b (j, l))
      = (∏ s ∈ range m, (1 - b j / b j * q ^ (s + 1))) *
        ∏ s ∈ range (N - m), (1 - b j / b j / q ^ (s + 1)) := by
    rw [prod_congr rfl fun l _ => hf j hj l, ← part j hj]
    have key := row fun l => if l = m then 1 else 1 - b j / b j * (q ^ m / q ^ l)
    rw [if_pos rfl, one_mul, ← mul_prod_erase _ _ hmem, if_pos rfl, one_mul] at key
    rw [prod_congr rfl fun l hl => (if_neg (mem_erase.1 hl).1).symm, key]
    congr 1
    · exact prod_congr rfl fun s hs => if_neg (by have := mem_range.1 hs; omega)
    · exact prod_congr rfl fun s _ => if_neg (by omega)
  rw [hown, ← mul_prod_erase S _ hj]
  have hoth : ∀ i ∈ S.erase j, ∏ l ∈ range (N + 1), (1 - node q b (j, m) / node q b (i, l))
      = (1 - b i / b j) * ((∏ s ∈ range m, (1 - b i / b j * q ^ (s + 1))) *
        ∏ s ∈ range (N - m), (1 - b i / b j / q ^ (s + 1))) := by
    intro i hi
    have hi' := mem_of_mem_erase hi
    rw [prod_congr rfl fun l _ => hf i hi' l, row, ← part i hi', div_self (pow_ne_zero m hq), mul_one]
  rw [prod_congr rfl hoth, prod_mul_distrib]
  ring

/-- **The pairing of the solutions with the adjoint solutions**, coefficient of `t^N`: it is `1` for the shift
`σ⁰` and `0` for `σ^e`, `0 < e < r`. -/
theorem pairing_coeff (h : Generic q b S) (N : ℕ) {e : ℕ} (he : e < S.card) :
    ∑ j ∈ S, (∏ i ∈ S.erase j, (1 - b i / b j))⁻¹ * ∑ m ∈ range (N + 1),
      (q ^ (m + 1) / b j) ^ e * coeffA q a b S j m * coeffH q a b S j (N - m) = if e = 0 then 1 else 0 := by
  have key := sum_eval_div_prod (S ×ˢ range (N + 1)) (node q b) (node_injOn h _)
    (fun p hp => node_ne_zero h (mem_product.1 hp).1) (pairPoly q a S N e) (pairPoly_degree N e he)
  have h0 : (pairPoly q a S N e).eval 0 = if e = 0 then 1 else 0 := by
    simp only [pairPoly, eval_mul, eval_pow, eval_X, eval_prod, eval_sub, eval_one, eval_C, mul_zero, sub_zero,
      prod_const_one, mul_one]
    split_ifs with h' <;> simp [h']
  rw [← h0, ← key, sum_product]
  refine sum_congr rfl fun j hj => ?_
  rw [mul_sum]
  refine sum_congr rfl fun m hm => ?_
  have hm' : m ≤ N := by have := mem_range.1 hm; omega
  rw [eval_pairPoly h hj hm', prod_nodes h hj hm']
  simp only [coeffA, coeffH, prod_div_distrib, prod_mul_distrib]
  simp only [div_eq_mul_inv, mul_inv]
  ring

end QCalculus.HeineAdjoint
