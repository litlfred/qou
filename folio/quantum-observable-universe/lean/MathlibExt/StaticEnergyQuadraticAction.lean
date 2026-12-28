import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Algebra.Order.BigOperators.Ring.Finset
import Mathlib.Algebra.Order.Field.Basic
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Bounds.Basic
import Mathlib.Order.Interval.Finset.Nat
import Mathlib.Tactic.Abel
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

set_option autoImplicit false

/-!
# A gauge action quadratic in the field gives no pull in three space dimensions

Links carry a field with values in an ordered field `K`. Time is a finite set `τ` with a cyclic
shift `σ`; space is an abelian group `G` with steps `s 0`, `s 1`, `s 2`. The field strength of the
plaquette spanned by the time step and the step `s i` is

  `elec A₀ A σ s t x i = A₀ t x + A (σ t) x i - A₀ t (x + s i) - A t x i`.

The action is `b ∑ elec ^ 2` plus further nonnegative terms, which are dropped. A static charge `g`
at `x` adds the source `2 g ∑ t, A₀ t x`. The energy of a source is the supremum over the fields of
(source - action), and the pull between two charges is the growth of this energy, per unit of time,
with their distance.

* `static_charge_le`: one charge has energy at most `2 g² / b` per time step.
* `static_pair_le`: a charge `g` at `x` and `-g` at `y` have energy at most `8 g² / b` per time step,
  **whatever `x` and `y` are**. So the energy does not grow with the distance, and there is no pull.
* `ramp_energy`: with one space dimension the same action gives at least `g² R / b` per time step at
  distance `R`. There the pull exists, so the dimension matters and the bound is not vacuous.

## Why it holds

Send a unit of flux from the charge outwards along the steps `s 0`, `s 1`, `s 2` by Polya's urn: from
the point `(a, b, c)` a part `(a + 1) / (n + 3)` goes on along `s 0`, where `n = a + b + c`, and
similarly for the others. Then the flux is spread evenly over the `(n + 1)(n + 2) / 2` points of the
layer `n`, so the sum of its squares over the layer is at most `2 / ((n + 1)(n + 2))`. These numbers
add up to at most `2` (`urn_bound`). In one dimension the flux cannot spread.

No measured value and no analysis enters.
-/

namespace StaticEnergyQuadraticAction

open Finset

variable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]

/-- The sum over the points with `a + b + c = n`. -/
def layer (n : ℕ) (φ : ℕ → ℕ → ℕ → K) : K :=
  ∑ p ∈ antidiagonal n, ∑ r ∈ antidiagonal p.2, φ p.1 r.1 r.2

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem layer_add (n : ℕ) (φ ψ : ℕ → ℕ → ℕ → K) :
    layer n (fun a b c => φ a b c + ψ a b c) = layer n φ + layer n ψ := by
  simp only [layer, sum_add_distrib]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem layer_mul (n : ℕ) (k : K) (φ : ℕ → ℕ → ℕ → K) :
    layer n (fun a b c => k * φ a b c) = k * layer n φ := by simp only [layer, mul_sum]

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem layer_congr {n : ℕ} {φ ψ : ℕ → ℕ → ℕ → K}
    (h : ∀ a b c, a + b + c = n → φ a b c = ψ a b c) : layer n φ = layer n ψ := by
  refine sum_congr rfl fun p hp => sum_congr rfl fun r hr => h _ _ _ ?_
  rw [mem_antidiagonal] at hp hr
  omega

theorem layer_le {n : ℕ} {φ ψ : ℕ → ℕ → ℕ → K}
    (h : ∀ a b c, a + b + c = n → φ a b c ≤ ψ a b c) : layer n φ ≤ layer n ψ := by
  refine sum_le_sum fun p hp => sum_le_sum fun r hr => h _ _ _ ?_
  rw [mem_antidiagonal] at hp hr
  omega

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem shift_one (n : ℕ) (g : ℕ → ℕ → K) :
    ∑ p ∈ antidiagonal n, ((p.1 : K) + 1) * g (p.1 + 1) p.2 =
      ∑ p ∈ antidiagonal (n + 1), (p.1 : K) * g p.1 p.2 := by
  rw [Nat.sum_antidiagonal_succ]; simp

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem shift_two (n : ℕ) (g : ℕ → ℕ → K) :
    ∑ p ∈ antidiagonal n, ((p.2 : K) + 1) * g p.1 (p.2 + 1) =
      ∑ p ∈ antidiagonal (n + 1), (p.2 : K) * g p.1 p.2 := by
  rw [Nat.sum_antidiagonal_succ']; simp

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The steps out of the layer `n`, weighted as in the urn, cover the layer `n + 1` evenly. -/
theorem layer_succ (n : ℕ) (φ : ℕ → ℕ → ℕ → K) :
    layer n (fun a b c => ((a : K) + 1) * φ (a + 1) b c + ((b : K) + 1) * φ a (b + 1) c +
      ((c : K) + 1) * φ a b (c + 1)) = ((n : K) + 1) * layer (n + 1) φ := by
  have h1 : layer n (fun a b c => ((a : K) + 1) * φ (a + 1) b c) =
      layer (n + 1) fun a b c => (a : K) * φ a b c := by
    simp only [layer, ← mul_sum]
    exact shift_one n fun a m => ∑ r ∈ antidiagonal m, φ a r.1 r.2
  have h2 : layer n (fun a b c => ((b : K) + 1) * φ a (b + 1) c + ((c : K) + 1) * φ a b (c + 1)) =
      layer (n + 1) fun a b c => ((b : K) + c) * φ a b c := by
    simp only [layer, sum_add_distrib, shift_one _ (φ _), shift_two _ (φ _)]
    rw [← sum_add_distrib, Nat.sum_antidiagonal_succ' (n := n)]
    simp [← sum_add_distrib, add_mul]
  have h3 : layer (n + 1) (fun a b c => (a : K) * φ a b c + ((b : K) + c) * φ a b c) =
      layer (n + 1) fun a b c => ((n : K) + 1) * φ a b c := layer_congr fun a b c h => by
    have : (a : K) + b + c = n + 1 := by exact_mod_cast congrArg (Nat.cast (R := K)) h
    rw [← this]; ring
  rw [← layer_mul, ← h3, layer_add n, layer_add n, h1, layer_add (n + 1), ← h2, layer_add n,
    add_assoc]

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Twice the number of points of a layer. -/
theorem two_mul_layer_one (n : ℕ) : 2 * layer n (fun _ _ _ => (1 : K)) = (n + 1) * (n + 2) := by
  induction n with
  | zero => simp [layer]
  | succ n ih =>
    have h : layer (n + 1) (fun _ _ _ => (1 : K)) = layer n (fun _ _ _ => (1 : K)) + (n + 2) := by
      simp only [layer, sum_const, Nat.card_antidiagonal, nsmul_eq_mul, mul_one]
      rw [Nat.sum_antidiagonal_succ]; push_cast; ring
    rw [h, mul_add, ih]; push_cast; ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The mean over a layer changes by the urn flux times the differences. -/
theorem mean_step [CharZero K] (n : ℕ) (φ : ℕ → ℕ → ℕ → K) {k : K}
    (hk : k * ((n + 1) * (n + 2) * (n + 3)) = 2) :
    2 / (((n : K) + 1) * (n + 2)) * layer n φ -
        2 / (((n : K) + 1 + 1) * (n + 1 + 2)) * layer (n + 1) φ =
      layer n fun a b c => k * (a + 1) * (φ a b c - φ (a + 1) b c) +
        k * (b + 1) * (φ a b c - φ a (b + 1) c) + k * (c + 1) * (φ a b c - φ a b (c + 1)) := by
  have n1 : (n : K) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero n
  have n2 : (n : K) + 2 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero (n + 1)
  have n3 : (n : K) + 3 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero (n + 2)
  have n2' : (n : K) + 1 + 1 ≠ 0 := by rwa [add_assoc, one_add_one_eq_two]
  have n3' : (n : K) + 1 + 2 ≠ 0 := by rwa [add_assoc, show (1 : K) + 2 = 3 by norm_num]
  have c1 : 2 / (((n : K) + 1) * (n + 2)) = k * (n + 3) := by
    rw [div_eq_iff (mul_ne_zero n1 n2)]; linear_combination -hk
  have c2 : 2 / (((n : K) + 1 + 1) * (n + 1 + 2)) = k * (n + 1) := by
    rw [div_eq_iff (mul_ne_zero n2' n3')]; linear_combination -hk
  rw [c1, c2, mul_assoc k ((n : K) + 1), ← layer_succ, ← layer_mul, ← layer_mul,
    sub_eq_iff_eq_add, ← layer_add]
  refine layer_congr fun a b c h => ?_
  have : (n : K) = a + b + c := by rw [← h]; push_cast; ring
  rw [this]; ring

/-- The cost of one layer. -/
theorem layer_cost {C : K} (hC : 0 ≤ C) (φ q₀ q₁ q₂ : ℕ → ℕ → ℕ → K)
    (h₀ : ∀ a b c f, 2 * f * (φ a b c - φ (a + 1) b c) ≤ C * f ^ 2 + q₀ a b c)
    (h₁ : ∀ a b c f, 2 * f * (φ a b c - φ a (b + 1) c) ≤ C * f ^ 2 + q₁ a b c)
    (h₂ : ∀ a b c f, 2 * f * (φ a b c - φ a b (c + 1)) ≤ C * f ^ 2 + q₂ a b c) (n : ℕ) (k : K) :
    2 * layer n (fun a b c => k * (a + 1) * (φ a b c - φ (a + 1) b c) +
        k * (b + 1) * (φ a b c - φ a (b + 1) c) + k * (c + 1) * (φ a b c - φ a b (c + 1))) ≤
      C * k ^ 2 * (n + 3) ^ 2 * layer n (fun _ _ _ => (1 : K)) +
        layer n fun a b c => q₀ a b c + q₁ a b c + q₂ a b c := by
  rw [← layer_mul, ← layer_mul, ← layer_add]
  refine layer_le fun a b c h => ?_
  have hab : (n : K) = a + b + c := by rw [← h]; push_cast; ring
  have ha : (0 : K) ≤ a := Nat.cast_nonneg a
  have hb : (0 : K) ≤ b := Nat.cast_nonneg b
  have hc : (0 : K) ≤ c := Nat.cast_nonneg c
  have hsq : ((a : K) + 1) ^ 2 + (b + 1) ^ 2 + (c + 1) ^ 2 ≤ ((n : K) + 3) ^ 2 := by
    rw [hab]; nlinarith [mul_nonneg ha hb, mul_nonneg ha hc, mul_nonneg hb hc]
  have hw := mul_le_mul_of_nonneg_left hsq (mul_nonneg hC (sq_nonneg k))
  have t₀ := h₀ a b c (k * (a + 1))
  have t₁ := h₁ a b c (k * (b + 1))
  have t₂ := h₂ a b c (k * (c + 1))
  linear_combination hw + t₀ + t₁ + t₂

/-- **Urn bound.** Let `q₀`, `q₁`, `q₂` bound the differences of `φ` along the three steps in the sense
that `2 f (difference) ≤ C f² + q` for every `f`. If `φ` vanishes on the layer `N`, then `2 φ(0)` is at
most `2 C` plus the total of the `q`. -/
theorem urn_bound {C : K} (hC : 0 ≤ C) (φ q₀ q₁ q₂ : ℕ → ℕ → ℕ → K)
    (h₀ : ∀ a b c f, 2 * f * (φ a b c - φ (a + 1) b c) ≤ C * f ^ 2 + q₀ a b c)
    (h₁ : ∀ a b c f, 2 * f * (φ a b c - φ a (b + 1) c) ≤ C * f ^ 2 + q₁ a b c)
    (h₂ : ∀ a b c f, 2 * f * (φ a b c - φ a b (c + 1)) ≤ C * f ^ 2 + q₂ a b c)
    {N : ℕ} (hN : ∀ a b c, a + b + c = N → φ a b c = 0) :
    2 * φ 0 0 0 ≤ 2 * C + ∑ n ∈ range N, layer n fun a b c => q₀ a b c + q₁ a b c + q₂ a b c := by
  have key : ∀ M : ℕ, 2 * φ 0 0 0 ≤ 2 * C * (1 - 1 / (M + 1)) +
      ∑ n ∈ range M, layer n (fun a b c => q₀ a b c + q₁ a b c + q₂ a b c) +
        2 * (2 / ((M + 1) * (M + 2)) * layer M φ) := by
    intro M
    induction M with
    | zero => simp [layer]
    | succ n ih =>
      refine ih.trans ?_
      have n1 : (n : K) + 1 ≠ 0 := by positivity
      have n2 : (n : K) + 2 ≠ 0 := by positivity
      have n3 : (n : K) + 3 ≠ 0 := by positivity
      have n2' : (n : K) + 1 + 1 ≠ 0 := by positivity
      obtain ⟨k, hk⟩ : ∃ k : K, k * ((n + 1) * (n + 2) * (n + 3)) = 2 :=
        ⟨2 / ((n + 1) * (n + 2) * (n + 3)), div_mul_cancel₀ _ (by positivity)⟩
      have hpt := layer_cost hC φ q₀ q₁ q₂ h₀ h₁ h₂ n k
      rw [← mean_step n φ hk] at hpt
      have hcount : C * k ^ 2 * (n + 3) ^ 2 * layer n (fun _ _ _ => (1 : K)) =
          2 * C * (1 / (n + 1) - 1 / (n + 1 + 1)) := by
        have h2 := two_mul_layer_one (K := K) n
        have e : (1 : K) / (n + 1) - 1 / (n + 1 + 1) = 1 / ((n + 1) * (n + 2)) := by
          rw [div_sub_div _ _ n1 n2', div_eq_div_iff (mul_ne_zero n1 n2') (mul_ne_zero n1 n2)]; ring
        rw [e, mul_one_div, eq_div_iff (mul_ne_zero n1 n2)]
        have hk2 : k ^ 2 * (n + 3) ^ 2 * ((n + 1) * (n + 2)) ^ 2 = 4 := by
          linear_combination (k * ((n + 1) * (n + 2) * (n + 3)) + 2) * hk
        have : 2 * (C * k ^ 2 * (n + 3) ^ 2 * layer n (fun _ _ _ => (1 : K)) *
            ((n + 1) * (n + 2))) = 2 * (2 * C) := by
          linear_combination C * k ^ 2 * (n + 3) ^ 2 * ((n + 1) * (n + 2)) * h2 + C * hk2
        exact mul_left_cancel₀ two_ne_zero this
      rw [hcount] at hpt
      rw [sum_range_succ]
      push_cast
      linarith
  have h := key N
  have h0 : layer N φ = 0 := by
    have : layer N φ = layer N fun _ _ _ => 0 := layer_congr hN
    rw [this]; simp [layer]
  rw [h0, mul_zero, mul_zero, add_zero] at h
  have hp : 0 ≤ C * (1 / ((N : K) + 1)) := by positivity
  linarith

/-! ### The gauge field -/

variable {τ G : Type*} [Fintype τ] [AddCommGroup G]

/-- The field strength of the plaquette spanned by the time step at `(t, x)` and the step `s i`. -/
def elec {ι : Type*} (A₀ : τ → G → K) (A : τ → G → ι → K) (σ : Equiv.Perm τ) (s : ι → G) (t : τ)
    (x : G) (i : ι) : K := A₀ t x + A (σ t) x i - A₀ t (x + s i) - A t x i

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- Summed over a period, the space components cancel. -/
theorem sum_elec {ι : Type*} (A₀ : τ → G → K) (A : τ → G → ι → K) (σ : Equiv.Perm τ) (s : ι → G)
    (x : G) (i : ι) :
    ∑ t, elec A₀ A σ s t x i = ∑ t, A₀ t x - ∑ t, A₀ t (x + s i) := by
  simp only [elec, sum_sub_distrib, sum_add_distrib]
  rw [Equiv.sum_comp σ fun t => A t x i]; ring

/-- The point `x + a s₀ + b s₁ + c s₂`. -/
def pt (s : Fin 3 → G) (x : G) (a b c : ℕ) : G := x + a • s 0 + b • s 1 + c • s 2

/-- **One static charge has bounded energy.** `Λ` is any finite set of plaquettes outside which the
field strength vanishes. -/
theorem static_charge_le [DecidableEq τ] [DecidableEq G] (A₀ : τ → G → K) (A : τ → G → Fin 3 → K)
    (σ : Equiv.Perm τ) (s : Fin 3 → G) (x : G)
    (hs : ∀ a b c a' b' c', pt s x a b c = pt s x a' b' c' → a = a' ∧ b = b' ∧ c = c')
    (hfin : {y | ∃ t, A₀ t y ≠ 0}.Finite) (Λ : Finset (G × Fin 3))
    (hΛ : ∀ t y i, elec A₀ A σ s t y i ≠ 0 → (y, i) ∈ Λ) {b : K} (hb : 0 < b) (g : K) :
    2 * g * ∑ t, A₀ t x ≤ 2 * (g ^ 2 / b * Fintype.card τ) +
      b * ∑ t, ∑ p ∈ Λ, elec A₀ A σ s t p.1 p.2 ^ 2 := by
  classical
  set q : Fin 3 → ℕ → ℕ → ℕ → K := fun i k l m => b * ∑ t, elec A₀ A σ s t (pt s x k l m) i ^ 2
  have hedge : ∀ i y f, 2 * f * (g * ∑ t, A₀ t y - g * ∑ t, A₀ t (y + s i)) ≤
      g ^ 2 / b * Fintype.card τ * f ^ 2 + b * ∑ t, elec A₀ A σ s t y i ^ 2 := by
    intro i y f
    rw [← mul_sub, ← sum_elec A₀ A σ s]
    have : ∀ t, 2 * f * g * elec A₀ A σ s t y i ≤
        g ^ 2 / b * f ^ 2 + b * elec A₀ A σ s t y i ^ 2 := by
      intro t
      have h := mul_nonneg hb.le (sq_nonneg (g * f / b - elec A₀ A σ s t y i))
      have e : b * (g * f / b - elec A₀ A σ s t y i) ^ 2 = g ^ 2 / b * f ^ 2 +
          b * elec A₀ A σ s t y i ^ 2 - 2 * f * g * elec A₀ A σ s t y i := by field_simp; ring
      linarith
    have h := sum_le_sum fun t (_ : t ∈ (univ : Finset τ)) => this t
    rw [← mul_sum, sum_add_distrib, sum_const, card_univ, nsmul_eq_mul, ← mul_sum] at h
    linarith
  obtain ⟨N, hN⟩ : ∃ N : ℕ, ∀ k l m, k + l + m = N → ∀ t, A₀ t (pt s x k l m) = 0 := by
    have hinj : Function.Injective fun v : ℕ × ℕ × ℕ => pt s x v.1 v.2.1 v.2.2 := by
      rintro ⟨a, b, c⟩ ⟨a', b', c'⟩ h
      obtain ⟨rfl, rfl, rfl⟩ := hs _ _ _ _ _ _ h; rfl
    have hf := hfin.preimage (hinj.injOn (s := (fun v : ℕ × ℕ × ℕ => pt s x v.1 v.2.1 v.2.2) ⁻¹'
      {y | ∃ t, A₀ t y ≠ 0}))
    obtain ⟨B, hB⟩ := (hf.image fun v : ℕ × ℕ × ℕ => v.1 + v.2.1 + v.2.2).bddAbove
    refine ⟨B + 1, fun k l m h t => ?_⟩
    by_contra hne
    have := hB ⟨(k, l, m), ⟨t, hne⟩, rfl⟩
    simp only at this
    omega
  have hC : 0 ≤ g ^ 2 / b * Fintype.card τ := by positivity
  have h := urn_bound hC (fun k l m => g * ∑ t, A₀ t (pt s x k l m)) (q 0) (q 1) (q 2)
    (fun k l m f => by
      have e : pt s x (k + 1) l m = pt s x k l m + s 0 := by simp only [pt, add_smul, one_smul]; abel
      simpa only [e] using hedge 0 (pt s x k l m) f)
    (fun k l m f => by
      have e : pt s x k (l + 1) m = pt s x k l m + s 1 := by simp only [pt, add_smul, one_smul]; abel
      simpa only [e] using hedge 1 (pt s x k l m) f)
    (fun k l m f => by
      have e : pt s x k l (m + 1) = pt s x k l m + s 2 := by simp only [pt, add_smul, one_smul]; abel
      simpa only [e] using hedge 2 (pt s x k l m) f)
    (N := N) (fun k l m h => by simp [hN k l m h])
  have hx : pt s x 0 0 0 = x := by simp [pt]
  simp only [hx] at h
  -- the plaquettes of the urn are distinct
  have hcost : ∑ n ∈ range N, layer n (fun k l m => q 0 k l m + q 1 k l m + q 2 k l m) ≤
      b * ∑ t, ∑ p ∈ Λ, elec A₀ A σ s t p.1 p.2 ^ 2 := by
    set F : G × Fin 3 → K := fun p => b * ∑ t, elec A₀ A σ s t p.1 p.2 ^ 2
    have hF : ∀ p, 0 ≤ F p := fun p => mul_nonneg hb.le (sum_nonneg fun t _ => sq_nonneg _)
    have hF0 : ∀ p ∉ Λ, F p = 0 := fun p hp => by
      simp only [F]
      rw [sum_eq_zero fun t _ => ?_, mul_zero]
      by_contra hne
      exact hp (hΛ t p.1 p.2 fun h0 => hne (by rw [h0]; ring))
    let I : Finset ((_ : ℕ) × (_ : ℕ × ℕ) × (ℕ × ℕ)) :=
      (range N).sigma fun n => (antidiagonal n).sigma fun p => antidiagonal p.2
    have e1 : ∑ n ∈ range N, layer n (fun k l m => q 0 k l m + q 1 k l m + q 2 k l m) =
        ∑ v ∈ I ×ˢ (univ : Finset (Fin 3)),
          F (pt s x v.1.2.1.1 v.1.2.2.1 v.1.2.2.2, v.2) := by
      rw [sum_product, sum_sigma]
      refine sum_congr rfl fun n _ => ?_
      rw [layer, sum_sigma]
      refine sum_congr rfl fun p _ => sum_congr rfl fun r _ => ?_
      rw [Fin.sum_univ_three]
    have hinj : Set.InjOn (fun v : ((_ : ℕ) × (_ : ℕ × ℕ) × (ℕ × ℕ)) × Fin 3 =>
        (pt s x v.1.2.1.1 v.1.2.2.1 v.1.2.2.2, v.2)) (I ×ˢ (univ : Finset (Fin 3)) : Finset _) := by
      rintro ⟨⟨n, ⟨a, m⟩, b, c⟩, i⟩ hv ⟨⟨n', ⟨a', m'⟩, b', c'⟩, i'⟩ hv' h
      simp only [I, coe_product, Set.mem_prod, mem_coe, mem_sigma, mem_antidiagonal, mem_range,
        mem_univ, and_true] at hv hv'
      simp only [Prod.mk.injEq] at h
      obtain ⟨h1, rfl⟩ := h
      obtain ⟨rfl, rfl, rfl⟩ := hs _ _ _ _ _ _ h1
      obtain ⟨-, h2, h3⟩ := hv
      obtain ⟨-, h2', h3'⟩ := hv'
      obtain rfl : m = m' := by omega
      obtain rfl : n = n' := by omega
      rfl
    rw [e1, ← sum_image (f := F) (g := fun v : ((_ : ℕ) × (_ : ℕ × ℕ) × (ℕ × ℕ)) × Fin 3 =>
        (pt s x v.1.2.1.1 v.1.2.2.1 v.1.2.2.2, v.2)) hinj, sum_comm, mul_sum]
    calc _ ≤ ∑ p ∈ Λ, F p := by
          rw [← sum_filter_add_sum_filter_not _ (· ∈ Λ),
            sum_eq_zero (s := filter (¬ · ∈ Λ) _) fun p hp => hF0 p (mem_filter.1 hp).2, add_zero]
          exact sum_le_sum_of_subset_of_nonneg (fun p hp => (mem_filter.1 hp).2) fun p _ _ => hF p
      _ = _ := rfl
  linarith

/-- **No pull.** The energy of a charge `g` at `x` and a charge `-g` at `y` is at most `8 g² / b` per
time step, for all `x` and `y`. The bound does not depend on their distance. -/
theorem static_pair_le [DecidableEq τ] [DecidableEq G] (A₀ : τ → G → K) (A : τ → G → Fin 3 → K)
    (σ : Equiv.Perm τ) (s : Fin 3 → G) (x y : G)
    (hs : ∀ z a b c a' b' c', pt s z a b c = pt s z a' b' c' → a = a' ∧ b = b' ∧ c = c')
    (hfin : {y | ∃ t, A₀ t y ≠ 0}.Finite) (Λ : Finset (G × Fin 3))
    (hΛ : ∀ t y i, elec A₀ A σ s t y i ≠ 0 → (y, i) ∈ Λ) {b : K} (hb : 0 < b) (g : K) :
    2 * g * (∑ t, A₀ t x - ∑ t, A₀ t y) - b * ∑ t, ∑ p ∈ Λ, elec A₀ A σ s t p.1 p.2 ^ 2 ≤
      8 * g ^ 2 / b * Fintype.card τ := by
  have h1 := static_charge_le A₀ A σ s x (hs x) hfin Λ hΛ (half_pos hb) g
  have h2 := static_charge_le A₀ A σ s y (hs y) hfin Λ hΛ (half_pos hb) (-g)
  have e : g ^ 2 / (b / 2) = 2 * g ^ 2 / b := by field_simp
  have e' : 8 * g ^ 2 / b * (Fintype.card τ : K) = 4 * (2 * g ^ 2 / b * Fintype.card τ) := by ring
  rw [neg_sq, e] at h2
  rw [e] at h1
  rw [e']
  linarith

/-- The steps `e₁, e₂, e₃` of `ℤ³`. With the time step they span the lattice `ℤ⁴`, and equally the
lattice `A₄*`, whose five neighbour vectors add up to zero: any four of them are a basis. The
plaquettes that contain the fifth vector only add nonnegative terms to the action. -/
theorem pt_injective (z : Fin 3 → ℤ) (a b c a' b' c' : ℕ)
    (h : pt (fun i => Pi.single i 1) z a b c = pt (fun i => Pi.single i 1) z a' b' c') :
    a = a' ∧ b = b' ∧ c = c' := by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp [pt] at h0 h1 h2
  exact ⟨h0, h1, h2⟩

/-! ### One space dimension -/

/-- The natural numbers inside `ℤ`. -/
def natEmb : ℕ ↪ ℤ := ⟨fun n => n, fun _ _ h => Int.ofNat.inj h⟩

theorem natEmb_apply (n : ℕ) : natEmb n = (n : ℤ) := rfl

/-- A potential that falls by `h` on each of the `R` links between the charges. -/
def ramp (h : K) (R : ℕ) (x : ℤ) : K := h * ((R - (min (max x 0) R).toNat : ℕ) : K)

omit [LinearOrder K] [IsStrictOrderedRing K] in
theorem ramp_step (h : K) (R : ℕ) (x : ℤ) :
    ramp h R x - ramp h R (x + 1) = if x ∈ (range R).map natEmb then h else 0 := by
  split_ifs with hx
  · simp only [mem_map, mem_range, natEmb_apply] at hx
    obtain ⟨n, hn, rfl⟩ := hx
    have e1 : R - (min (max (n : ℤ) 0) R).toNat = (R - (n + 1)) + 1 := by omega
    have e2 : R - (min (max ((n : ℤ) + 1) 0) R).toNat = R - (n + 1) := by omega
    rw [ramp, ramp, e1, e2]; push_cast; ring
  · have : R - (min (max x 0) R).toNat = R - (min (max (x + 1) 0) R).toNat := by
      by_contra hne
      refine hx (mem_map.2 ⟨x.toNat, mem_range.2 (by omega), ?_⟩)
      simp only [natEmb_apply]; omega
    rw [ramp, ramp, this, sub_self]

omit [IsStrictOrderedRing K] in
/-- **With one space dimension there is a pull.** The same action allows a field whose value of
(source - action) is `g² R / b` per time step at distance `R`. -/
theorem ramp_energy (σ : Equiv.Perm τ) (R : ℕ) {b : K} (hb : 0 < b) (g : K) :
    2 * g * (∑ _t : τ, ramp (g / b) R 0 - ∑ _t : τ, ramp (g / b) R R) -
      b * ∑ t, ∑ x ∈ (range R).map natEmb,
        elec (fun _ => ramp (g / b) R) (fun _ _ _ => 0) σ (fun _ : Unit => (1 : ℤ)) t x () ^ 2 =
      g ^ 2 * R / b * Fintype.card τ := by
  have h0 : ramp (g / b) R 0 = g / b * R := by simp [ramp]
  have hR : ramp (g / b) R R = 0 := by simp [ramp]
  have hE : ∀ t : τ, ∑ x ∈ (range R).map natEmb,
      elec (fun _ => ramp (g / b) R) (fun _ _ _ => 0) σ (fun _ : Unit => (1 : ℤ)) t x () ^ 2 =
        R * (g / b) ^ 2 := by
    intro t
    rw [sum_congr rfl fun x hx => by
      rw [elec, add_zero, sub_zero, ramp_step, if_pos hx], sum_const, card_map, card_range,
      nsmul_eq_mul]
  simp only [hE, h0, hR, sum_const, card_univ, nsmul_eq_mul]
  field_simp; ring

end StaticEnergyQuadraticAction
