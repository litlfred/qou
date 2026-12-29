import MathlibExt.BringSiegelFixedLine
import Mathlib.RingTheory.PowerSeries.Basic
import Mathlib.Algebra.BigOperators.Finprod
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Data.Int.Interval
import Mathlib.Data.Set.Finite.Lemmas
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FinCases

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The Schottky relation on Bring's half-plane

Riera and Rodríguez restrict the Schottky relation of genus 4, `√r₁ = √r₂ + √r₃` between three
products of eight theta constants, to the period matrices `τP`, `Im τ > 0`, fixed by `S₅`
(`BringSiegelFixedLine`). Their Theorem 3 says that it becomes a non-trivial algebraic equation in
the theta constants of one variable at `5τ` and `τ`. This file proves both parts, for the
expansions in `s = exp (πiτ / 4)`, which are power series with integer coefficients.

* `theta4`, `theta1`: the theta constants of genus 4 at `τP`, and those of one variable;
* `r₁_formula`, `r₂_formula`, `r₃_formula`: the three products as polynomials in the theta
  constants of one variable at `5τ` and `τ`;
* `coeff_schottky`: the rationalised relation `norm3 r₁ r₂ r₃` begins with `-65536 q²⁰`,
  `q = exp (πiτ)`;
* `sqrt_relation_ne`: no choice of the square roots satisfies the relation identically.

## Why

The group `S₅` permutes the characteristics, so the 24 theta constants reduce to six: three with
`e = 0` and three with `e = (1, 1, 1, 1)`. For these, the orthogonal matrix `H / 2`, with `H` a
Hadamard matrix whose last row is the vector `e` of `P = 5 - e eᵀ`, takes `P` to the diagonal form
`(5, 5, 5, 1)`. It takes `ℤ⁴` to a lattice given by a congruence modulo 4 (`inL`). A change of
    one or
two signs of the coordinates replaces the congruence by characters, so twice the theta constant is a
sum of products of four theta constants of one variable (`even_case`, `half_case`, `full_case`).
The first 81 coefficients of these are finite sums, and the leading term follows by multiplication
of polynomials.

-- Ref: [riera-rodriguez-1992] Riera, Rodríguez, The period matrix of Bring's curve, Pacific J.
--   Math. 154 (1992) 179–200, Theorem 3.
-/

set_option autoImplicit false

namespace BringSchottkyRelation

open PowerSeries BringSiegelFixedLine

section General

variable {V W : Type*}

/-- The theta series `∑ᵥ S v · s ^ Q v`. -/
noncomputable def qs (S : V → ℤ) (Q : V → ℕ) : PowerSeries ℤ :=
  PowerSeries.mk fun N => ∑ᶠ v ∈ {v | Q v = N}, S v

theorem coeff_qs (S : V → ℤ) (Q : V → ℕ) (N : ℕ) :
    coeff N (qs S Q) = ∑ᶠ v ∈ {v | Q v = N}, S v := coeff_mk _ _

theorem qs_equiv (g : V ≃ W) {S : V → ℤ} {Q : V → ℕ} {S' : W → ℤ} {Q' : W → ℕ}
    (hS : ∀ v, S v = S' (g v)) (hQ : ∀ v, Q v = Q' (g v)) : qs S Q = qs S' Q' := by
  ext N
  rw [coeff_qs, coeff_qs]
  refine finsum_mem_eq_of_bijOn g ⟨fun v hv => ?_, g.injective.injOn, fun w hw => ?_⟩
    fun v _ => hS v
  · simpa [← hQ] using hv
  · exact ⟨g.symm w, by simpa [hQ] using hw, by simp⟩

theorem qs_embed (g : V → W) (hg : Function.Injective g) {S : V → ℤ} {Q : V → ℕ} {S' : W → ℤ}
    {Q' : W → ℕ} (hS : ∀ v, S v = S' (g v)) (hQ : ∀ v, Q v = Q' (g v))
    (h0 : ∀ w, w ∉ Set.range g → S' w = 0) : qs S Q = qs S' Q' := by
  ext N
  rw [coeff_qs, coeff_qs]
  have h1 : ∑ᶠ w ∈ {w | Q' w = N}, S' w = ∑ᶠ w ∈ g '' {v | Q v = N}, S' w := by
    refine finsum_mem_inter_support_eq' _ _ _ fun w hw => ?_
    obtain ⟨v, rfl⟩ := not_not.1 fun h => hw (h0 w h)
    simp [hg.eq_iff, hQ]
  rw [h1]
  refine finsum_mem_eq_of_bijOn g ⟨fun v hv => ⟨v, hv, rfl⟩, hg.injOn, fun w hw => hw⟩
    fun v _ => hS v

theorem qs_add {S T : V → ℤ} {Q : V → ℕ} (hQ : ∀ N, {v | Q v = N}.Finite) :
    qs S Q + qs T Q = qs (fun v => S v + T v) Q := by
  ext N
  rw [map_add, coeff_qs, coeff_qs, coeff_qs, finsum_mem_add_distrib (hQ N)]

theorem qs_neg {S : V → ℤ} {Q : V → ℕ} : qs (fun v => - S v) Q = - qs S Q := by
  ext N
  rw [map_neg, coeff_qs, coeff_qs]
  simp only [finsum_neg_distrib]

theorem finite_prod {Q : V → ℕ} {Q' : W → ℕ} (hQ : ∀ N, {v | Q v = N}.Finite)
    (hQ' : ∀ N, {v | Q' v = N}.Finite) (N : ℕ) :
    {p : V × W | Q p.1 + Q' p.2 = N}.Finite := by
  have h : ∀ (R : V → ℕ), (∀ N, {v | R v = N}.Finite) → {v | R v ≤ N}.Finite := fun R hR =>
    ((Set.finite_Iic N).biUnion fun k _ => hR k).subset fun v hv => by simpa using hv
  have h' : ∀ (R : W → ℕ), (∀ N, {v | R v = N}.Finite) → {v | R v ≤ N}.Finite := fun R hR =>
    ((Set.finite_Iic N).biUnion fun k _ => hR k).subset fun v hv => by simpa using hv
  refine ((h Q hQ).prod (h' Q' hQ')).subset fun p hp => ?_
  simp only [Set.mem_setOf_eq, Set.mem_prod] at hp ⊢
  omega

theorem qs_mul {S : V → ℤ} {Q : V → ℕ} {T : W → ℤ} {Q' : W → ℕ}
    (hQ : ∀ N, {v | Q v = N}.Finite) (hQ' : ∀ N, {v | Q' v = N}.Finite) :
    qs S Q * qs T Q' = qs (fun p : V × W => S p.1 * T p.2) fun p => Q p.1 + Q' p.2 := by
  ext N
  rw [coeff_mul, coeff_qs]
  have h : {p : V × W | Q p.1 + Q' p.2 = N} =
      ⋃ a ∈ (Finset.antidiagonal N : Set (ℕ × ℕ)), {v | Q v = a.1} ×ˢ {w | Q' w = a.2} := by
    ext p
    simp only [Set.mem_setOf_eq, Set.mem_iUnion, Set.mem_prod, Finset.mem_coe,
      Finset.mem_antidiagonal, exists_prop]
    exact ⟨fun hp => ⟨(Q p.1, Q' p.2), hp, rfl, rfl⟩, fun ⟨a, ha, h1, h2⟩ => by rw [h1, h2, ha]⟩
  rw [h, finsum_mem_biUnion ?_ (Finset.finite_toSet _) fun a _ => (hQ _).prod (hQ' _),
    finsum_mem_coe_finset]
  · refine Finset.sum_congr rfl fun a _ => ?_
    rw [coeff_qs, coeff_qs, finsum_mem_eq_finite_toFinset_sum _ (hQ a.1),
      finsum_mem_eq_finite_toFinset_sum _ (hQ' a.2), Finset.sum_mul_sum,
      finsum_mem_eq_finite_toFinset_sum _ ((hQ a.1).prod (hQ' a.2)), ← Finset.sum_product']
    exact Finset.sum_congr (by ext p; simp) fun _ _ => rfl
  · intro a _ b _ hab
    refine Set.disjoint_left.2 fun p hp hq => hab ?_
    simp only [Set.mem_prod, Set.mem_setOf_eq] at hp hq
    exact Prod.ext (hp.1.symm.trans hq.1) (hp.2.symm.trans hq.2)

end General

/-- The sign `(-1) ^ k`. -/
def sgn (k : ℤ) : ℤ := if k % 2 = 0 then 1 else -1

/-- The theta constant of genus 4 with characteristics `e`, `h`, at the period matrix `τP`, as a
series in `s = exp (πiτ / 4)`: the sum of `(-1) ^ (h · n) · s ^ ((2n + e) P (2n + e))`. -/
noncomputable def theta4 (e h : Fin 4 → ℤ) : PowerSeries ℤ :=
  qs (fun n : Fin 4 → ℤ => sgn (∑ i, h i * n i)) fun n =>
    (∑ i, ∑ j, (2 * n i + e i) * polT i j * (2 * n j + e j)).toNat

/-- The theta constant of one variable with characteristics `ε`, `δ`, at `mτ`, as a series in
`s = exp (πiτ / 4)`: the sum of `(-1) ^ (δn) · s ^ (m (2n + ε) ^ 2)`. -/
noncomputable def theta1 (ε δ m : ℤ) : PowerSeries ℤ :=
  qs (fun n : ℤ => sgn (δ * n)) fun n => (m * (2 * n + ε) ^ 2).toNat

theorem theta4_eq {e h e' h' : Fin 4 → ℤ} (g g' : (Fin 4 → ℤ) → Fin 4 → ℤ)
    (h1 : ∀ n, g' (g n) = n) (h2 : ∀ n, g (g' n) = n)
    (hS : ∀ n, sgn (∑ i, h i * n i) = sgn (∑ i, h' i * g n i))
    (hQ : ∀ n, ∑ i, ∑ j, (2 * n i + e i) * polT i j * (2 * n j + e j) =
      ∑ i, ∑ j, (2 * g n i + e' i) * polT i j * (2 * g n j + e' j)) :
    theta4 e h = theta4 e' h' :=
  qs_equiv ⟨g, g', h1, h2⟩ hS fun n => congrArg Int.toNat (hQ n)

theorem theta4_neg {e h e' h' : Fin 4 → ℤ} (g g' : (Fin 4 → ℤ) → Fin 4 → ℤ)
    (h1 : ∀ n, g' (g n) = n) (h2 : ∀ n, g (g' n) = n)
    (hS : ∀ n, sgn (∑ i, h i * n i) = - sgn (∑ i, h' i * g n i))
    (hQ : ∀ n, ∑ i, ∑ j, (2 * n i + e i) * polT i j * (2 * n j + e j) =
      ∑ i, ∑ j, (2 * g n i + e' i) * polT i j * (2 * g n j + e' j)) :
    theta4 e h = - theta4 e' h' := by
  rw [theta4, theta4, ← qs_neg]
  exact qs_equiv ⟨g, g', h1, h2⟩ hS fun n => congrArg Int.toNat (hQ n)

/-- Checks the four conditions of `theta4_eq` and `theta4_neg` for explicit maps. -/
macro "char_tac" : tactic => `(tactic| (
  intro n
  first
  | (funext i; fin_cases i <;> simp <;> ring1)
  | (simp [Fin.sum_univ_four, polT]; ring1)
  | (simp only [Fin.sum_univ_four, sgn, Matrix.cons_val]; split_ifs <;> omega)))

theorem r1_001 : theta4 ![0, 0, 0, 0] ![0, 0, 1, 0] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![n 2 + n 3, -n 3, n 0 - n 3, n 1 + n 3])
    (fun n => ![-n 1 + n 2, n 1 + n 3, n 0 + n 1, -n 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r1_010 : theta4 ![0, 0, 0, 0] ![0, 1, 0, 0] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![-n 0, n 0 + n 1, n 0 + n 2, -n 0 + n 3])
    (fun n => ![-n 0, n 0 + n 1, n 0 + n 2, -n 0 + n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r1_011 : theta4 ![0, 0, 0, 0] ![0, 1, 1, 0] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![-n 2, n 1, -n 0, n 3])
    (fun n => ![-n 2, n 1, -n 0, n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r1_100 : theta4 ![0, 0, 0, 0] ![1, 0, 0, 0] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![n 0 + n 1, -n 1, -n 1 + n 2, n 1 + n 3])
    (fun n => ![n 0 + n 1, -n 1, -n 1 + n 2, n 1 + n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r1_101 : theta4 ![0, 0, 0, 0] ![1, 0, 1, 0] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![n 0, n 2, n 1, n 3])
    (fun n => ![n 0, n 2, n 1, n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r1_111 : theta4 ![0, 0, 0, 0] ![1, 1, 1, 0] =
    theta4 ![0, 0, 0, 0] ![1, 1, 1, 1] := by
  refine theta4_eq (fun n => ![n 0 - n 3, n 1 + n 3, n 2 + n 3, -n 3])
    (fun n => ![n 0 - n 3, n 1 + n 3, n 2 + n 3, -n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_000 : theta4 ![0, 0, 0, 1] ![0, 0, 0, 0] =
    theta4 ![1, 1, 1, 1] ![0, 0, 0, 0] := by
  refine theta4_eq (fun n => ![n 0 - n 3 - 1, n 1 + n 3, n 2 + n 3, -n 3 - 1])
    (fun n => ![n 0 - n 3, n 1 + n 3 + 1, n 2 + n 3 + 1, -n 3 - 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_001 : theta4 ![0, 0, 0, 1] ![0, 0, 1, 0] =
    -theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by
  refine theta4_neg (fun n => ![n 2 + n 3, -n 3 - 1, n 0 - n 3 - 1, n 1 + n 3])
    (fun n => ![-n 1 + n 2, n 1 + n 3 + 1, n 0 + n 1 + 1, -n 1 - 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_010 : theta4 ![0, 0, 0, 1] ![0, 1, 0, 0] =
    -theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by
  refine theta4_neg (fun n => ![-n 3 - 1, n 1 + n 3, n 2 + n 3, n 0 - n 3 - 1])
    (fun n => ![-n 0 + n 3, n 0 + n 1 + 1, n 0 + n 2 + 1, -n 0 - 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_011 : theta4 ![0, 0, 0, 1] ![0, 1, 1, 0] =
    -theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by
  refine theta4_neg (fun n => ![n 1 + n 3, -n 2 - n 3 - 1, n 0 - n 3 - 1, n 3])
    (fun n => ![n 2 + n 3 + 1, n 0 - n 3, -n 1 - n 3 - 1, n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_100 : theta4 ![0, 0, 0, 1] ![1, 0, 0, 0] =
    -theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by
  refine theta4_neg (fun n => ![n 0 - n 3 - 1, n 3, n 2 + n 3, -n 1 - n 3 - 1])
    (fun n => ![n 0 + n 1 + 1, -n 1 - n 3 - 1, -n 1 + n 2, n 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_101 : theta4 ![0, 0, 0, 1] ![1, 0, 1, 0] =
    -theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by
  refine theta4_neg (fun n => ![n 0 - n 3 - 1, n 2 + n 3, n 1 + n 3, -n 3 - 1])
    (fun n => ![n 0 - n 3, n 2 + n 3 + 1, n 1 + n 3 + 1, -n 3 - 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_110 : theta4 ![0, 0, 0, 1] ![1, 1, 0, 0] =
    -theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by
  refine theta4_neg (fun n => ![n 0 - n 3 - 1, n 1 + n 3, n 2 + n 3, -n 3 - 1])
    (fun n => ![n 0 - n 3, n 1 + n 3 + 1, n 2 + n 3 + 1, -n 3 - 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r2_111 : theta4 ![0, 0, 0, 1] ![1, 1, 1, 0] =
    theta4 ![1, 1, 1, 1] ![1, 1, 1, 1] := by
  refine theta4_eq (fun n => ![n 0 - n 3 - 1, n 1 + n 3, n 2 + n 3, -n 3 - 1])
    (fun n => ![n 0 - n 3, n 1 + n 3 + 1, n 2 + n 3 + 1, -n 3 - 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_000 : theta4 ![0, 0, 0, 0] ![0, 0, 0, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![-n 2 - n 3, n 2, n 0 + n 2, n 1 - n 2])
    (fun n => ![-n 1 + n 2, n 1 + n 3, n 1, -n 0 - n 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_001 : theta4 ![0, 0, 0, 0] ![0, 0, 1, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![-n 2, -n 3, -n 0, -n 1])
    (fun n => ![-n 2, -n 3, -n 0, -n 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_010 : theta4 ![0, 0, 0, 0] ![0, 1, 0, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![n 3, n 1, n 2, n 0])
    (fun n => ![n 3, n 1, n 2, n 0]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_011 : theta4 ![0, 0, 0, 0] ![0, 1, 1, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 1, 1] := by
  refine theta4_eq (fun n => ![-n 0, n 0 + n 1, n 0 + n 2, -n 0 + n 3])
    (fun n => ![-n 0, n 0 + n 1, n 0 + n 2, -n 0 + n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_100 : theta4 ![0, 0, 0, 0] ![1, 0, 0, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] := by
  refine theta4_eq (fun n => ![n 0, -n 3, n 2, -n 1])
    (fun n => ![n 0, -n 3, n 2, -n 1]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_101 : theta4 ![0, 0, 0, 0] ![1, 0, 1, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 1, 1] := by
  refine theta4_eq (fun n => ![n 0 + n 1, -n 1, -n 1 + n 2, n 1 + n 3])
    (fun n => ![n 0 + n 1, -n 1, -n 1 + n 2, n 1 + n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

theorem r3_110 : theta4 ![0, 0, 0, 0] ![1, 1, 0, 1] =
    theta4 ![0, 0, 0, 0] ![1, 1, 1, 1] := by
  refine theta4_eq (fun n => ![n 0 + n 2, n 1 - n 2, -n 2, n 2 + n 3])
    (fun n => ![n 0 + n 2, n 1 - n 2, -n 2, n 2 + n 3]) ?_ ?_ ?_ ?_
    <;> char_tac

/-- The weight of `y` in the theta constant of one variable, summed over `y = 2n + ε`. -/
def wt (ε δ y : ℤ) : ℤ := if (y - ε) % 2 = 0 then sgn (δ * ((y - ε) / 2)) else 0

/-- The value of `wt` depends only on `y mod 4`. -/
theorem wt_mod (ε δ y : ℤ) (hδ : δ = 0 ∨ δ = 1) (hε : ε = 0 ∨ ε = 1) :
    wt ε δ y = wt ε δ (y % 4) := by
  rcases hδ with rfl | rfl <;> rcases hε with rfl | rfl <;>
    simp only [wt, sgn] <;> split_ifs <;> omega

theorem theta1_eq (ε δ m : ℤ) :
    theta1 ε δ m = qs (wt ε δ) fun y : ℤ => (m * y ^ 2).toNat := by
  refine qs_embed (fun n => 2 * n + ε) (fun a b h => by simpa using h) (fun n => ?_)
    (fun n => rfl) fun y hy => ?_
  · have h1 : 2 * n + ε - ε = 2 * n := by ring
    simp only [wt, h1]
    rw [if_pos (by omega), show 2 * n / 2 = n by omega]
  · refine if_neg fun h => hy ⟨(y - ε) / 2, ?_⟩
    simp only
    omega

theorem finite_sq {m : ℤ} (hm : 0 < m) (N : ℕ) : {y : ℤ | (m * y ^ 2).toNat = N}.Finite := by
  refine (Set.finite_Icc (-(N : ℤ)) N).subset fun y hy => ?_
  have h1 : m * y ^ 2 = N := by
    have h2 : 0 ≤ m * y ^ 2 := by positivity
    have h3 : (m * y ^ 2).toNat = N := hy
    omega
  have h4 : y ^ 2 ≤ N := by nlinarith [sq_nonneg y]
  constructor <;> nlinarith [sq_nonneg y, sq_nonneg (y - 1), sq_nonneg (y + 1)]

/-- The diagonal form `(5, 5, 5, 1)`. -/
def dq (y : ℤ × ℤ × ℤ × ℤ) : ℕ :=
  (5 * y.1 ^ 2).toNat + ((5 * y.2.1 ^ 2).toNat + ((5 * y.2.2.1 ^ 2).toNat + (1 *
      y.2.2.2 ^ 2).toNat))

theorem finite_dq (N : ℕ) : {y | dq y = N}.Finite :=
  finite_prod (finite_sq (by norm_num)) (finite_prod (finite_sq (by norm_num))
    (finite_prod (finite_sq (by norm_num)) (finite_sq (by norm_num)))) N

/-- The product of four theta constants of one variable, at `5τ, 5τ, 5τ, τ`. -/
theorem prod_eq (a b c d a' b' c' d' : ℤ) :
    theta1 a a' 5 * (theta1 b b' 5 * (theta1 c c' 5 * theta1 d d' 1)) =
      qs (fun y : ℤ × ℤ × ℤ × ℤ =>
        wt a a' y.1 * (wt b b' y.2.1 * (wt c c' y.2.2.1 * wt d d' y.2.2.2))) dq := by
  rw [theta1_eq, theta1_eq, theta1_eq, theta1_eq,
    qs_mul (finite_sq (by norm_num)) (finite_sq (by norm_num)),
    qs_mul (finite_sq (by norm_num)) (finite_prod (finite_sq (by norm_num))
      (finite_sq (by norm_num))),
    qs_mul (finite_sq (by norm_num)) (finite_prod (finite_sq (by norm_num))
      (finite_prod (finite_sq (by norm_num)) (finite_sq (by norm_num))))]
  rfl

/-- The orthogonal change of coordinates `y = H (2n + d (1, 1, 1, 1)) / 2`. -/
def had (d : ℤ) (n : Fin 4 → ℤ) : ℤ × ℤ × ℤ × ℤ :=
  (n 0 + n 1 + n 2 + n 3 + 2 * d, n 0 - n 1 + n 2 - n 3, n 0 + n 1 - n 2 - n 3,
    n 0 - n 1 - n 2 + n 3)

theorem had_injective (d : ℤ) : Function.Injective (had d) := fun n m h => by
  simp only [had, Prod.mk.injEq] at h
  funext i
  fin_cases i <;> simp <;> omega

/-- The image of `had`: coordinates of the same parity, with sum `2d` modulo 4. -/
def inL (d a b c e : ℤ) : Prop :=
  a % 2 = b % 2 ∧ a % 2 = c % 2 ∧ a % 2 = e % 2 ∧ (a + b + c + e - 2 * d) % 4 = 0

instance (d a b c e : ℤ) : Decidable (inL d a b c e) := by unfold inL; infer_instance

theorem had_quad {d : ℤ} (n : Fin 4 → ℤ) :
    (∑ i, ∑ j, (2 * n i + ![d, d, d, d] i) * polT i j * (2 * n j + ![d, d, d, d] j)).toNat =
      dq (had d n) := by
  simp only [dq, had]
  rw [← Int.toNat_add (by positivity) (by positivity),
    ← Int.toNat_add (by positivity) (by positivity),
    ← Int.toNat_add (by positivity) (by positivity)]
  congr 1
  simp [Fin.sum_univ_four, polT]
  ring

/-- A theta constant of genus 4 as a sum over the lattice `inL`, and its double as a sum of
products, if the weights agree modulo 4 after adding the two summands exchanged by `f`. -/
theorem two_theta4 {d : ℤ} {h : Fin 4 → ℤ} (S T : ℤ → ℤ → ℤ → ℤ → ℤ) (σ : ℤ)
    (hσ : σ = 1 ∨ σ = -1)
    (h1 : ∀ n : Fin 4 → ℤ, sgn (∑ i, h i * n i) =
      S ((had d n).1 % 4) ((had d n).2.1 % 4) ((had d n).2.2.1 % 4) ((had d n).2.2.2 % 4))
    (h2 : ∀ a b c e : ℤ, ¬ inL d a b c e → S (a % 4) (b % 4) (c % 4) (e % 4) = 0)
    (h3 : ∀ a b c e : ℤ, S (a % 4) (b % 4) (c % 4) (e % 4) +
      S (-a % 4) (σ * b % 4) (c % 4) (e % 4) = T a b c e) :
    2 * theta4 ![d, d, d, d] h = qs (fun y => T y.1 y.2.1 y.2.2.1 y.2.2.2) dq := by
  have e1 : theta4 ![d, d, d, d] h =
      qs (fun y => S (y.1 % 4) (y.2.1 % 4) (y.2.2.1 % 4) (y.2.2.2 % 4)) dq := by
    refine qs_embed (had d) (had_injective d) h1 (fun n => had_quad n) fun y hy => h2 _ _ _ _ ?_
    rintro ⟨p, q, r, s⟩
    refine hy ⟨![(y.1 + y.2.1 + y.2.2.1 + y.2.2.2 - 2 * d) / 4,
      (y.1 - y.2.1 + y.2.2.1 - y.2.2.2 - 2 * d) / 4, (y.1 + y.2.1 - y.2.2.1 - y.2.2.2 - 2 * d) / 4,
      (y.1 - y.2.1 - y.2.2.1 + y.2.2.2 - 2 * d) / 4], ?_⟩
    obtain ⟨a, b, c, e⟩ := y
    simp only [had, Matrix.cons_val, Prod.mk.injEq] at *
    omega
  have e2 : theta4 ![d, d, d, d] h =
      qs (fun y => S (-y.1 % 4) (σ * y.2.1 % 4) (y.2.2.1 % 4) (y.2.2.2 % 4)) dq := by
    rw [e1]
    have hs : σ * σ = 1 := by rcases hσ with rfl | rfl <;> norm_num
    refine qs_equiv ⟨fun y => (-y.1, σ * y.2.1, y.2.2.1, y.2.2.2),
      fun y => (-y.1, σ * y.2.1, y.2.2.1, y.2.2.2), fun y => ?_, fun y => ?_⟩ (fun y => ?_)
      fun y => ?_
    · simp [← mul_assoc, hs]
    · simp [← mul_assoc, hs]
    · simp [← mul_assoc, hs]
    · simp only [dq, Equiv.coe_fn_mk]
      rw [mul_pow σ, neg_sq, sq σ, hs, one_mul (y.2.1 ^ 2)]
  rw [two_mul]
  nth_rw 1 [e1]
  rw [e2, qs_add finite_dq]
  exact congrArg (qs · dq) (funext fun y => h3 _ _ _ _)

theorem qs_smul {V : Type*} (k : ℤ) (S : V → ℤ) (Q : V → ℕ) :
    qs (fun v => k * S v) Q = k • qs S Q := by
  ext N
  rw [map_zsmul, coeff_qs, coeff_qs, smul_eq_mul]
  simp only [← smul_eq_mul, smul_finsum]

/-- `ϑ[0,0](mτ)`, the sum of `q ^ (m n²)`. -/
noncomputable abbrev tA (m : ℤ) : PowerSeries ℤ := theta1 0 0 m

/-- `ϑ[0,1](mτ)`, the sum of `(-1)ⁿ q ^ (m n²)`. -/
noncomputable abbrev tB (m : ℤ) : PowerSeries ℤ := theta1 0 1 m

/-- `ϑ[1,0](mτ)`, the sum of `q ^ (m (n + 1/2)²)`. -/
noncomputable abbrev tC (m : ℤ) : PowerSeries ℤ := theta1 1 0 m

/-- The weight of the lattice sum with sign `sgn t`. -/
def lw (d t a b c e : ℤ) : ℤ := if inL d a b c e then sgn t else 0

theorem even_case {d : ℤ} (hd : d = 0 ∨ d = 1) :
    2 * theta4 ![d, d, d, d] ![0, 0, 0, 0] =
      tA 5 ^ 3 * tA 1 + (1 - 2 * d) • (tB 5 ^ 3 * tB 1) + tC 5 ^ 3 * tC 1 := by
  rw [two_theta4 (S := lw d 0) (T := fun a b c e =>
      wt 0 0 a * (wt 0 0 b * (wt 0 0 c * wt 0 0 e)) +
      (1 - 2 * d) * (wt 0 1 a * (wt 0 1 b * (wt 0 1 c * wt 0 1 e))) +
      wt 1 0 a * (wt 1 0 b * (wt 1 0 c * wt 1 0 e))) 1 (.inl rfl) ?_ ?_ ?_]
  · rw [← qs_add finite_dq, ← qs_add finite_dq, qs_smul, ← prod_eq, ← prod_eq, ← prod_eq]
    simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  · intro n
    simp only [Fin.sum_univ_four, Matrix.cons_val, had, lw, inL]
    rw [if_pos (by omega)]
    simp
  · intro a b c e h
    exact if_neg fun h' => h (by unfold inL at h' ⊢; omega)
  · intro a b c e
    have key : ∀ a ∈ Finset.Icc (0 : ℤ) 3, ∀ b ∈ Finset.Icc (0 : ℤ) 3, ∀ c ∈ Finset.Icc (0 : ℤ) 3,
        ∀ e ∈ Finset.Icc (0 : ℤ) 3, ∀ d ∈ Finset.Icc (0 : ℤ) 1,
        lw d 0 a b c e + lw d 0 (-a % 4) b c e =
        wt 0 0 a * (wt 0 0 b * (wt 0 0 c * wt 0 0 e)) +
        (1 - 2 * d) * (wt 0 1 a * (wt 0 1 b * (wt 0 1 c * wt 0 1 e))) +
        wt 1 0 a * (wt 1 0 b * (wt 1 0 c * wt 1 0 e)) := by decide +kernel
    have := key (a % 4) (by simp; omega) (b % 4) (by simp; omega) (c % 4) (by simp; omega)
      (e % 4) (by simp; omega) d (by simp; omega)
    simp only [← wt_mod _ _ _ (.inl rfl) (.inl rfl), ← wt_mod _ _ _ (.inr rfl) (.inl rfl),
      ← wt_mod _ _ _ (.inl rfl) (.inr rfl)] at this
    rw [show -(a % 4) % 4 = -a % 4 by omega] at this
    simp only [one_mul]
    exact this

theorem full_case {d : ℤ} (hd : d = 0 ∨ d = 1) :
    2 * theta4 ![d, d, d, d] ![1, 1, 1, 1] =
      tA 5 ^ 3 * tA 1 + (1 - 2 * d) • (tB 5 ^ 3 * tB 1) + (-1 : ℤ) • (tC 5 ^ 3 * tC 1) := by
  rw [two_theta4 (S := fun a => lw d a a) (T := fun a b c e =>
      wt 0 0 a * (wt 0 0 b * (wt 0 0 c * wt 0 0 e)) +
      (1 - 2 * d) * (wt 0 1 a * (wt 0 1 b * (wt 0 1 c * wt 0 1 e))) +
      (-1) * (wt 1 0 a * (wt 1 0 b * (wt 1 0 c * wt 1 0 e)))) 1 (.inl rfl) ?_ ?_ ?_]
  · rw [← qs_add finite_dq, ← qs_add finite_dq, qs_smul, qs_smul, ← prod_eq, ← prod_eq, ← prod_eq]
    simp only [pow_succ, pow_zero, one_mul, mul_assoc]
  · intro n
    simp only [Fin.sum_univ_four, Matrix.cons_val, had, lw, inL]
    rw [if_pos (by omega)]
    simp only [sgn]
    split_ifs <;> omega
  · intro a b c e h
    exact if_neg fun h' => h (by unfold inL at h' ⊢; omega)
  · intro a b c e
    have key : ∀ a ∈ Finset.Icc (0 : ℤ) 3, ∀ b ∈ Finset.Icc (0 : ℤ) 3, ∀ c ∈ Finset.Icc (0 : ℤ) 3,
        ∀ e ∈ Finset.Icc (0 : ℤ) 3, ∀ d ∈ Finset.Icc (0 : ℤ) 1,
        lw d a a b c e + lw d (-a % 4) (-a % 4) b c e =
        wt 0 0 a * (wt 0 0 b * (wt 0 0 c * wt 0 0 e)) +
        (1 - 2 * d) * (wt 0 1 a * (wt 0 1 b * (wt 0 1 c * wt 0 1 e))) +
        (-1) * (wt 1 0 a * (wt 1 0 b * (wt 1 0 c * wt 1 0 e))) := by decide +kernel
    have := key (a % 4) (by simp; omega) (b % 4) (by simp; omega) (c % 4) (by simp; omega)
      (e % 4) (by simp; omega) d (by simp; omega)
    simp only [← wt_mod _ _ _ (.inl rfl) (.inl rfl), ← wt_mod _ _ _ (.inr rfl) (.inl rfl),
      ← wt_mod _ _ _ (.inl rfl) (.inr rfl)] at this
    rw [show -(a % 4) % 4 = -a % 4 by omega] at this
    simp only [one_mul]
    exact this

theorem half_case {d : ℤ} (hd : d = 0 ∨ d = 1) :
    2 * theta4 ![d, d, d, d] ![1, 1, 0, 0] =
      (1 - 2 * d) • (tB 5 ^ 2 * tA 5 * tA 1) + tA 5 ^ 2 * tB 5 * tB 1 := by
  rw [two_theta4 (S := fun a b c => lw d ((a + c) / 2 - d) a b c) (T := fun a b c e =>
      (1 - 2 * d) * (wt 0 1 a * (wt 0 0 b * (wt 0 1 c * wt 0 0 e))) +
      wt 0 0 a * (wt 0 1 b * (wt 0 0 c * wt 0 1 e))) (-1) (.inr rfl) ?_ ?_ ?_]
  · rw [← qs_add finite_dq, qs_smul, ← prod_eq, ← prod_eq]
    congr 1
    · congr 1; ring
    · ring
  · intro n
    simp only [Fin.sum_univ_four, Matrix.cons_val, had, lw, inL]
    rw [if_pos (by omega)]
    simp only [sgn]
    split_ifs <;> omega
  · intro a b c e h
    exact if_neg fun h' => h (by unfold inL at h' ⊢; omega)
  · intro a b c e
    have key : ∀ a ∈ Finset.Icc (0 : ℤ) 3, ∀ b ∈ Finset.Icc (0 : ℤ) 3, ∀ c ∈ Finset.Icc (0 : ℤ) 3,
        ∀ e ∈ Finset.Icc (0 : ℤ) 3, ∀ d ∈ Finset.Icc (0 : ℤ) 1,
        lw d ((a + c) / 2 - d) a b c e + lw d ((-a % 4 + c) / 2 - d) (-a % 4) (-1 * b % 4) c e =
        (1 - 2 * d) * (wt 0 1 a * (wt 0 0 b * (wt 0 1 c * wt 0 0 e))) +
        wt 0 0 a * (wt 0 1 b * (wt 0 0 c * wt 0 1 e)) := by decide +kernel
    have := key (a % 4) (by simp; omega) (b % 4) (by simp; omega) (c % 4) (by simp; omega)
      (e % 4) (by simp; omega) d (by simp; omega)
    simp only [← wt_mod _ _ _ (.inl rfl) (.inl rfl), ← wt_mod _ _ _ (.inr rfl) (.inl rfl)] at this
    rw [show -(a % 4) % 4 = -a % 4 by omega,
      show -1 * (b % 4) % 4 = -1 * b % 4 by omega] at this
    exact this

/-! ### Truncated series -/

/-- The polynomial with the given list of coefficients. -/
noncomputable def ofL : List ℤ → PowerSeries ℤ
  | [] => 0
  | a :: l => C a + X * ofL l

/-- The sum of two lists of coefficients. -/
def addL : List ℤ → List ℤ → List ℤ
  | [], k => k
  | l, [] => l
  | a :: l, b :: k => (a + b) :: addL l k

/-- The product of two lists of coefficients. -/
def mulL : List ℤ → List ℤ → List ℤ
  | [], _ => []
  | a :: l, k => if a = 0 then 0 :: mulL l k else addL (k.map (a * ·)) (0 :: mulL l k)

theorem ofL_add (l k : List ℤ) : ofL (addL l k) = ofL l + ofL k := by
  induction l generalizing k with
  | nil => simp [addL, ofL]
  | cons a l ih =>
    cases k with
    | nil => simp [addL, ofL]
    | cons b k => simp only [addL, ofL, ih, map_add]; ring

theorem ofL_smul (a : ℤ) (l : List ℤ) : ofL (l.map (a * ·)) = C a * ofL l := by
  induction l with
  | nil => simp [ofL]
  | cons b l ih => simp only [List.map_cons, ofL, ih, map_mul]; ring

theorem ofL_mul (l k : List ℤ) : ofL (mulL l k) = ofL l * ofL k := by
  induction l with
  | nil => simp [mulL, ofL]
  | cons a l ih =>
    rw [mulL]
    split_ifs with h
    · simp only [ofL, ih, h, map_zero]; ring
    · simp only [ofL_add, ofL_smul, ofL, ih, map_zero]; ring

theorem coeff_ofL (l : List ℤ) (N : ℕ) : coeff N (ofL l) = l.getD N 0 := by
  induction l generalizing N with
  | nil => simp [ofL]
  | cons a l ih =>
    cases N with
    | zero => simp [ofL]
    | succ N =>
      rw [ofL, map_add, coeff_succ_X_mul, ih, coeff_C, if_neg (Nat.succ_ne_zero N), zero_add,
        List.getD_cons_succ]

/-- `f` has the coefficients `l` up to the exponent 80. -/
def Rep (f : PowerSeries ℤ) (l : List ℤ) : Prop := X ^ 81 ∣ f - ofL l

theorem rep_iff {f : PowerSeries ℤ} {l : List ℤ} :
    Rep f l ↔ ∀ N < 81, coeff N f = l.getD N 0 := by
  rw [Rep, X_pow_dvd_iff]
  exact forall₂_congr fun N _ => by rw [map_sub, coeff_ofL, sub_eq_zero]

theorem Rep.cut {f : PowerSeries ℤ} {l : List ℤ} (h : Rep f l) : Rep f (l.take 81) := by
  rw [rep_iff] at h ⊢
  intro N hN
  rw [h N hN, List.getD_eq_getElem?_getD, List.getD_eq_getElem?_getD, List.getElem?_take_of_lt hN]

theorem Rep.add {f g : PowerSeries ℤ} {l k : List ℤ} (hf : Rep f l) (hg : Rep g k) :
    Rep (f + g) (addL l k) := by
  rw [Rep, ofL_add]
  convert dvd_add hf hg using 1
  ring

theorem Rep.mul {f g : PowerSeries ℤ} {l k : List ℤ} (hf : Rep f l) (hg : Rep g k) :
    Rep (f * g) ((mulL l k).take 81) := by
  refine Rep.cut ?_
  rw [Rep, ofL_mul]
  convert dvd_add (hf.mul_right g) (hg.mul_left (ofL l)) using 1
  ring

theorem Rep.zsmul {f : PowerSeries ℤ} {l : List ℤ} (c : ℤ) (hf : Rep f l) :
    Rep (c • f) (l.map (c * ·)) := by
  rw [Rep, ofL_smul, zsmul_eq_mul, show (c : PowerSeries ℤ) = C c from (map_intCast (C (R := ℤ))
      c).symm,
    ← mul_sub]
  exact hf.mul_left _

/-- The first 81 coefficients of a theta constant of one variable. -/
def th (ε δ m : ℤ) : List ℤ :=
  (List.range 81).map fun N : ℕ => ∑ y ∈ Finset.Icc (-9 : ℤ) 9, if m *
      y ^ 2 = N then wt ε δ y else 0

theorem rep_theta1 (ε δ : ℤ) {m : ℤ} (hm : 0 < m) : Rep (theta1 ε δ m) (th ε δ m) := by
  rw [rep_iff]
  intro N hN
  have e1 : (th ε δ m).getD N 0 =
      ∑ y ∈ Finset.Icc (-9 : ℤ) 9, if m * y ^ 2 = N then wt ε δ y else 0 := by
    simp [th, List.getD_eq_getElem?_getD, hN]
  rw [e1, theta1_eq, coeff_qs, ← Finset.sum_filter, ← finsum_mem_coe_finset]
  refine congrArg (fun A : Set ℤ => ∑ᶠ y ∈ A, wt ε δ y) (Set.ext fun y => ?_)
  have h2 : 0 ≤ m * y ^ 2 := by positivity
  simp only [Set.mem_setOf_eq, Finset.coe_filter, Finset.mem_Icc]
  constructor
  · intro h
    have h1 : m * y ^ 2 = N := by omega
    have h4 : y ^ 2 ≤ 80 := by nlinarith [sq_nonneg y]
    exact ⟨⟨by nlinarith, by nlinarith⟩, h1⟩
  · rintro ⟨-, h⟩
    omega

/-! ### The Schottky relation -/

/-- The three products of eight theta constants in the Schottky relation. -/
noncomputable def r₁ : PowerSeries ℤ :=
  ∏ i ∈ ({0, 1} : Finset ℤ), ∏ j ∈ ({0, 1} : Finset ℤ), ∏ k ∈ ({0, 1} : Finset ℤ),
    theta4 ![0, 0, 0, 0] ![i, j, k, 0]

@[inherit_doc r₁]
noncomputable def r₂ : PowerSeries ℤ :=
  ∏ i ∈ ({0, 1} : Finset ℤ), ∏ j ∈ ({0, 1} : Finset ℤ), ∏ k ∈ ({0, 1} : Finset ℤ),
    theta4 ![0, 0, 0, 1] ![i, j, k, 0]

@[inherit_doc r₁]
noncomputable def r₃ : PowerSeries ℤ :=
  ∏ i ∈ ({0, 1} : Finset ℤ), ∏ j ∈ ({0, 1} : Finset ℤ), ∏ k ∈ ({0, 1} : Finset ℤ),
    theta4 ![0, 0, 0, 0] ![i, j, k, 1]

/-- The polynomial that vanishes when a square root of `a` is the sum of square roots of `b`
and `c`. -/
def norm3 {R : Type*} [CommRing R] (a b c : R) : R :=
  a ^ 2 + b ^ 2 + c ^ 2 - 2 * (a * b + b * c + c * a)

theorem norm3_sq {R : Type*} [CommRing R] (x y z : R) :
    norm3 (x ^ 2) (y ^ 2) (z ^ 2) = (x + y + z) * (x + y - z) * (x - y + z) * (x - y - z) := by
  rw [norm3]; ring

theorem r₁_eq : r₁ = theta4 ![0, 0, 0, 0] ![0, 0, 0, 0] * theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] ^ 6 *
    theta4 ![0, 0, 0, 0] ![1, 1, 1, 1] := by
  simp only [r₁, Finset.prod_pair (zero_ne_one (α := ℤ)), r1_001, r1_010, r1_011, r1_100, r1_101,
    r1_111]
  ring

theorem r₂_eq : r₂ = theta4 ![1, 1, 1, 1] ![0, 0, 0, 0] * theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] ^ 6 *
    theta4 ![1, 1, 1, 1] ![1, 1, 1, 1] := by
  simp only [r₂, Finset.prod_pair (zero_ne_one (α := ℤ)), r2_000, r2_001, r2_010, r2_011, r2_100,
    r2_101, r2_110, r2_111]
  ring

theorem r₃_eq : r₃ = theta4 ![0, 0, 0, 0] ![1, 1, 0, 0] ^ 4 *
    theta4 ![0, 0, 0, 0] ![1, 1, 1, 1] ^ 4 := by
  simp only [r₃, Finset.prod_pair (zero_ne_one (α := ℤ)), r3_000, r3_001, r3_010, r3_011, r3_100,
    r3_101, r3_110]
  ring

/-- `r₁` in the theta constants of one variable at `5τ` and `τ`. -/
theorem r₁_formula : 2 ^ 8 * r₁ =
    (tA 5 ^ 3 * tA 1 + tB 5 ^ 3 * tB 1 + tC 5 ^ 3 * tC 1) *
      (tB 5 ^ 2 * tA 5 * tA 1 + tA 5 ^ 2 * tB 5 * tB 1) ^ 6 *
      (tA 5 ^ 3 * tA 1 + tB 5 ^ 3 * tB 1 - tC 5 ^ 3 * tC 1) := by
  have h0 := even_case (.inl rfl)
  have h2 := half_case (.inl rfl)
  have h4 := full_case (.inl rfl)
  norm_num at h0 h2 h4
  rw [sub_eq_add_neg, ← h0, ← h2, ← h4, r₁_eq]
  ring

/-- `r₂` in the theta constants of one variable at `5τ` and `τ`. -/
theorem r₂_formula : 2 ^ 8 * r₂ =
    (tA 5 ^ 3 * tA 1 - tB 5 ^ 3 * tB 1 + tC 5 ^ 3 * tC 1) *
      (tA 5 ^ 2 * tB 5 * tB 1 - tB 5 ^ 2 * tA 5 * tA 1) ^ 6 *
      (tA 5 ^ 3 * tA 1 - tB 5 ^ 3 * tB 1 - tC 5 ^ 3 * tC 1) := by
  have h0 := even_case (.inr rfl)
  have h2 := half_case (.inr rfl)
  have h4 := full_case (.inr rfl)
  norm_num at h0 h2 h4
  have e0 : tA 5 ^ 3 * tA 1 - tB 5 ^ 3 * tB 1 + tC 5 ^ 3 * tC 1 =
      2 * theta4 ![1, 1, 1, 1] ![0, 0, 0, 0] := by rw [h0]; ring
  have e2 : tA 5 ^ 2 * tB 5 * tB 1 - tB 5 ^ 2 * tA 5 * tA 1 =
      2 * theta4 ![1, 1, 1, 1] ![1, 1, 0, 0] := by rw [h2]; ring
  have e4 : tA 5 ^ 3 * tA 1 - tB 5 ^ 3 * tB 1 - tC 5 ^ 3 * tC 1 =
      2 * theta4 ![1, 1, 1, 1] ![1, 1, 1, 1] := by rw [h4]; ring
  rw [e0, e2, e4, r₂_eq]
  ring

/-- `r₃` in the theta constants of one variable at `5τ` and `τ`. -/
theorem r₃_formula : 2 ^ 8 * r₃ =
    (tB 5 ^ 2 * tA 5 * tA 1 + tA 5 ^ 2 * tB 5 * tB 1) ^ 4 *
      (tA 5 ^ 3 * tA 1 + tB 5 ^ 3 * tB 1 - tC 5 ^ 3 * tC 1) ^ 4 := by
  have h2 := half_case (.inl rfl)
  have h4 := full_case (.inl rfl)
  norm_num at h2 h4
  rw [sub_eq_add_neg, ← h2, ← h4, r₃_eq]
  ring

/-- Product of truncated lists. -/
def mt (l k : List ℤ) : List ℤ := (mulL l k).take 81

/-- The list of coefficients of `2 ^ 16 · norm3 r₁ r₂ r₃`. -/
def lst : List ℤ :=
  let A := th 0 0 5; let a := th 0 0 1; let B := th 0 1 5; let b := th 0 1 1
  let c := mt (mt (mt (th 1 0 5) (th 1 0 5)) (th 1 0 5)) (th 1 0 1)
  let AA := mt A A; let BB := mt B B; let p := mt (mt AA A) a; let r := mt (mt BB B) b
  let x := mt (mt BB A) a; let y := mt (mt AA B) b
  let c' := c.map ((-1) * ·)
  let u := addL x y; let v := addL y (x.map ((-1) * ·)); let q := r.map ((-1) * ·)
  let uu := mt u u; let vv := mt v v; let u4 := mt uu uu
  let w := addL (addL p r) c'; let ww := mt w w
  let R := mt (mt (addL (addL p r) c) (mt u4 uu)) w
  let S := mt (mt (addL (addL p q) c) (mt (mt vv vv) vv)) (addL (addL p q) c')
  let T := mt u4 (mt ww ww)
  addL (addL (mt R R) (addL (mt S S) (mt T T)))
    ((addL (mt R S) (addL (mt S T) (mt T R))).map ((-2) * ·))

theorem rep_lst : Rep (2 ^ 16 * norm3 r₁ r₂ r₃) lst := by
  have hA := rep_theta1 0 0 (m := 5) (by norm_num)
  have ha := rep_theta1 0 0 (m := 1) (by norm_num)
  have hB := rep_theta1 0 1 (m := 5) (by norm_num)
  have hb := rep_theta1 0 1 (m := 1) (by norm_num)
  have hC := rep_theta1 1 0 (m := 5) (by norm_num)
  have hc := ((hC.mul hC).mul hC).mul (rep_theta1 1 0 (m := 1) (by norm_num))
  have hp := ((hA.mul hA).mul hA).mul ha
  have hr := ((hB.mul hB).mul hB).mul hb
  have hx := ((hB.mul hB).mul hA).mul ha
  have hy := ((hA.mul hA).mul hB).mul hb
  have hc' := hc.zsmul (-1)
  have hu := hx.add hy
  have hv := hy.add (hx.zsmul (-1))
  have hq := hr.zsmul (-1)
  have hu4 := (hu.mul hu).mul (hu.mul hu)
  have hw := (hp.add hr).add hc'
  have hR := (((hp.add hr).add hc).mul (hu4.mul (hu.mul hu))).mul hw
  have hS := (((hp.add hq).add hc).mul (((hv.mul hv).mul (hv.mul hv)).mul (hv.mul hv))).mul
    ((hp.add hq).add hc')
  have hT := hu4.mul ((hw.mul hw).mul (hw.mul hw))
  have h := ((hR.mul hR).add ((hS.mul hS).add (hT.mul hT))).add
    (((hR.mul hS).add ((hS.mul hT).add (hT.mul hR))).zsmul (-2))
  have e : 2 ^ 16 * norm3 r₁ r₂ r₃ = norm3 (2 ^ 8 * r₁) (2 ^ 8 * r₂) (2 ^ 8 * r₃) := by
    rw [norm3, norm3]; ring
  rw [e, r₁_formula, r₂_formula, r₃_formula]
  refine Eq.mp (congrArg (Rep · _) ?_) h
  simp only [norm3, zsmul_eq_mul, Int.cast_neg, Int.cast_one, Int.cast_ofNat]
  ring

/-- **The Schottky relation is not trivial on Bring's half-plane.** Its expansion begins with
`-65536 q²⁰`, `q = s ^ 4 = exp (πiτ)`. -/
theorem coeff_schottky : coeff 80 (norm3 r₁ r₂ r₃) = -65536 := by
  have h := rep_iff.1 rep_lst 80 (by norm_num)
  have h1 : lst.getD 80 0 = 2 ^ 16 * -65536 := by decide +kernel
  have h2 : (2 : PowerSeries ℤ) ^ 16 * norm3 r₁ r₂ r₃ = (2 ^ 16 : ℤ) • norm3 r₁ r₂ r₃ := by
    rw [zsmul_eq_mul]; norm_num
  rw [h1, h2, map_zsmul, smul_eq_mul] at h
  linarith

theorem schottky_ne_zero : norm3 r₁ r₂ r₃ ≠ 0 := fun h => by
  have := coeff_schottky
  rw [h, map_zero] at this
  norm_num at this

/-- No choice of square roots satisfies the Schottky relation `√r₁ = √r₂ + √r₃` identically
in `τ`, in any commutative ring that contains the series.

Cited result: pjm-v154-n1-p09-s#theorem:3 (part; `BringSchottkyZeros.schottky_ne` and
`schottky_zeros` give the statement on the half-plane, with one zero modulo `Γ₀(5)`, and
`GammaZeroFiveQuotient.exists_epi` the subgroup `N`. The printed statement that the relation with
square roots is a differential form for `N` is false: `BringSchottkyZeros.no_holomorphic_root`.
The theorem is `RiemannSurfaceField.exists_bring_schottky`) -/
theorem sqrt_relation_ne {R : Type*} [CommRing R] (φ : PowerSeries ℤ →+* R)
    (hφ : Function.Injective φ) {x y z : R} (hx : x ^ 2 = φ r₁) (hy : y ^ 2 = φ r₂)
    (hz : z ^ 2 = φ r₃) : x ≠ y + z := by
  intro h
  refine schottky_ne_zero (hφ ?_)
  have e : φ (norm3 r₁ r₂ r₃) = norm3 (x ^ 2) (y ^ 2) (z ^ 2) := by
    simp only [norm3, hx, hy, hz, map_sub, map_add, map_mul, map_pow, map_ofNat]
  rw [e, norm3_sq, h, map_zero]
  ring

end BringSchottkyRelation
