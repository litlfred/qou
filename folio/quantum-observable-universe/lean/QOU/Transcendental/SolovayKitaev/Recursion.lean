import Mathlib.Algebra.Order.Archimedean.Basic
import Mathlib.Algebra.Group.Commutator
import Mathlib.Analysis.Normed.Ring.Basic
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# The Solovay–Kitaev recursion

C. M. Dawson and M. A. Nielsen, *The Solovay–Kitaev algorithm*, arXiv:quant-ph/0505030; A. Yu.
Kitaev, A. H. Shen and M. N. Vyalyi, *Classical and Quantum Computation*, Section 8.3.

Why it holds. Suppose every element has an approximation `w` by a word of length `ℓ`, with error
`δ ^ 2`. The remaining factor `g w⁻¹` is close to the identity, so it is nearly a product of
commutators of elements of size `δ`. Replacing those elements by their own approximations changes a
commutator only by the product of the error and the size, that is by order `δ ^ 3`. So a word a
constant number of times longer has error of order `δ ^ 3` in place of `δ ^ 2`. The number of
correct digits grows geometrically with the number of rounds, and so does the length, which makes
the length a power of the number of digits.

Archimedean step: T3 `solovay_kitaev`
-/

namespace QOU.InformationTheory

open scoped commutatorElement

/-- The Solovay–Kitaev theorem in abstract form. Let `ρ` be a homomorphism from a group into the unit
ball of a normed ring, and `L n` the elements given by words of length at most `n`. Suppose that
words form nets at every scale, and that every element at distance `δ ^ 2` from the identity is, up
to an error of order `δ ^ 3`, a product of `M` commutators of elements at distance of order `δ`.
Then `2 ^ (-n)`-approximations by words of length `c (n + 1) ^ d` exist, with `c` and `d`
independent of the element. -/
theorem solovay_kitaev {𝓡 G : Type*} [NormedRing 𝓡] [Group G] (ρ : G →* 𝓡)
    (hρ : ∀ g, ‖ρ g‖ ≤ 1) (L : ℕ → Set G) (h1 : ∀ n, 1 ∈ L n)
    (hmul : ∀ {a b : ℕ} {g h : G}, g ∈ L a → h ∈ L b → g * h ∈ L (a + b))
    (hinv : ∀ {a : ℕ} {g : G}, g ∈ L a → g⁻¹ ∈ L a)
    (hnet : ∀ r : ℝ, 0 < r → ∃ n, ∀ g, ∃ w ∈ L n, ‖ρ g - ρ w‖ ≤ r)
    {M : ℕ} {K : ℝ}
    (hcomm : ∀ δ : ℝ, 0 < δ → δ ≤ 1 → ∀ g, ‖ρ g - 1‖ ≤ δ ^ 2 → ∃ v w : Fin M → G,
      (∀ i, ‖ρ (v i) - 1‖ ≤ K * δ) ∧ (∀ i, ‖ρ (w i) - 1‖ ≤ K * δ) ∧
      ‖ρ g - ρ (List.ofFn fun i => ⁅v i, w i⁆).prod‖ ≤ K * δ ^ 3) :
    ∃ c d : ℕ, ∀ (g : G) (n : ℕ), ∃ w ∈ L (c * (n + 1) ^ d), ‖ρ g - ρ w‖ ≤ (1 / 2) ^ n := by
  -- products and inverses of group elements do not increase distances
  have dmul : ∀ a a' b b' : G, ‖ρ (a * b) - ρ (a' * b')‖ ≤ ‖ρ a - ρ a'‖ + ‖ρ b - ρ b'‖ := by
    intro a a' b b'
    have e : ρ (a * b) - ρ (a' * b') = (ρ a - ρ a') * ρ b + ρ a' * (ρ b - ρ b') := by
      rw [map_mul, map_mul]; noncomm_ring
    rw [e]
    refine (norm_add_le _ _).trans (add_le_add ((norm_mul_le _ _).trans ?_)
      ((norm_mul_le _ _).trans ?_))
    · exact mul_le_of_le_one_right (norm_nonneg _) (hρ b)
    · exact mul_le_of_le_one_left (norm_nonneg _) (hρ a')
  have dright : ∀ a b c : G, ‖ρ (a * c) - ρ (b * c)‖ ≤ ‖ρ a - ρ b‖ := by
    intro a b c; simpa using dmul a b c c
  have dleft : ∀ a b c : G, ‖ρ (c * a) - ρ (c * b)‖ ≤ ‖ρ a - ρ b‖ := by
    intro a b c; simpa using dmul c c a b
  have dcomm : ∀ u W : G, ‖ρ ⁅u, W⁆ - ρ 1‖ ≤ 2 * ‖ρ u - 1‖ * ‖ρ W - 1‖ := by
    intro u W
    have e : ρ (u * W) - ρ (W * u) = (ρ u - 1) * (ρ W - 1) - (ρ W - 1) * (ρ u - 1) := by
      rw [map_mul, map_mul]; noncomm_ring
    calc ‖ρ ⁅u, W⁆ - ρ 1‖ = ‖ρ (u * W * (u⁻¹ * W⁻¹)) - ρ (W * u * (u⁻¹ * W⁻¹))‖ := by
          congr 3 <;> simp [commutatorElement_def, mul_assoc]
      _ ≤ ‖ρ (u * W) - ρ (W * u)‖ := dright _ _ _
      _ ≤ ‖ρ u - 1‖ * ‖ρ W - 1‖ + ‖ρ W - 1‖ * ‖ρ u - 1‖ := by
          rw [e]; exact (norm_sub_le _ _).trans (add_le_add (norm_mul_le _ _) (norm_mul_le _ _))
      _ = _ := by ring
  -- moving the first entry of a commutator
  have dfst : ∀ V v W : G, ‖ρ ⁅V, W⁆ - ρ ⁅v, W⁆‖ ≤ 2 * ‖ρ V - ρ v‖ * ‖ρ W - 1‖ := by
    intro V v W
    have e1 : ⁅V, W⁆ = v * (⁅v⁻¹ * V, W⁆ * (W * v⁻¹ * W⁻¹)) := by
      simp [commutatorElement_def, mul_assoc]
    have e2 : ⁅v, W⁆ = v * (1 * (W * v⁻¹ * W⁻¹)) := by simp [commutatorElement_def, mul_assoc]
    rw [e1, e2]
    refine (dleft _ _ _).trans ((dright _ _ _).trans ((dcomm _ _).trans ?_))
    have : ‖ρ (v⁻¹ * V) - 1‖ ≤ ‖ρ V - ρ v‖ := by
      have := dleft V v v⁻¹
      rwa [inv_mul_cancel, map_one] at this
    gcongr
  have dinv : ∀ a b : G, ‖ρ a⁻¹ - ρ b⁻¹‖ ≤ ‖ρ a - ρ b‖ := by
    intro a b
    have h2 := (dright (a⁻¹ * b) (a⁻¹ * a) b⁻¹).trans (dleft b a a⁻¹)
    rw [norm_sub_rev (ρ a)]
    simpa using h2
  have dsnd : ∀ v W w : G, ‖ρ ⁅v, W⁆ - ρ ⁅v, w⁆‖ ≤ 2 * ‖ρ W - ρ w‖ * ‖ρ v - 1‖ := by
    intro v W w
    have hi : ∀ a b : G, ⁅a, b⁆ = ⁅b, a⁆⁻¹ := fun a b => by simp [commutatorElement_def, mul_assoc]
    rw [hi v W, hi v w]
    exact (dinv _ _).trans (dfst _ _ _)
  -- products of `M` commutators
  have dprod : ∀ (m : ℕ) (a b : Fin m → G) (r : ℝ), (∀ i, ‖ρ (a i) - ρ (b i)‖ ≤ r) →
      ‖ρ (List.ofFn a).prod - ρ (List.ofFn b).prod‖ ≤ m * r := by
    intro m
    induction m with
    | zero => intro a b r _; simp
    | succ m ih =>
      intro a b r h
      rw [List.ofFn_succ, List.ofFn_succ, List.prod_cons, List.prod_cons]
      refine (dmul _ _ _ _).trans ?_
      have := ih (fun i => a i.succ) (fun i => b i.succ) r (fun i => h _)
      push_cast
      linarith [h 0]
  have lprod : ∀ (m ℓ : ℕ) (a : Fin m → G), (∀ i, a i ∈ L ℓ) → (List.ofFn a).prod ∈ L (m * ℓ) := by
    intro m ℓ
    induction m with
    | zero => intro a _; simpa using h1 _
    | succ m ih =>
      intro a h
      rw [List.ofFn_succ, List.prod_cons, Nat.succ_mul, Nat.add_comm]
      exact hmul (h 0) (ih _ fun i => h _)
  -- constants
  set K' : ℝ := max K 0 with hK'
  have hK0 : 0 ≤ K' := le_max_right _ _
  have hKK : K ≤ K' := le_max_left _ _
  set B : ℝ := M * (4 * (K' + 1)) + K' with hB
  have hB0 : 0 ≤ B := by positivity
  set κ : ℝ := 1 / (B + 1) with hκ
  have hκ0 : 0 < κ := by positivity
  have hκ1 : κ ≤ 1 := by rw [hκ, div_le_one (by positivity)]; linarith
  have hκB : B * κ ≤ 1 := by
    rw [hκ, mul_one_div, div_le_one (by positivity)]; linarith
  -- one step of the recursion
  let P : ℕ → ℕ → Prop := fun p ℓ => ∀ g, ∃ w ∈ L ℓ, ‖ρ g - ρ w‖ ≤ (κ * (1 / 2) ^ p) ^ 2
  have step : ∀ p ℓ, P p ℓ → P (p + p / 2) ((4 * M + 1) * ℓ) := by
    intro p ℓ hP g
    obtain ⟨w₀, hw₀, hd⟩ := hP g
    set δ : ℝ := κ * (1 / 2) ^ p with hδ
    have hδ0 : 0 < δ := by positivity
    have hδ1 : δ ≤ 1 := mul_le_one₀ hκ1 (by positivity) (pow_le_one₀ (by norm_num) (by norm_num))
    have hD : ‖ρ (g * w₀⁻¹) - 1‖ ≤ δ ^ 2 := by
      have := (dright g w₀ w₀⁻¹).trans hd
      rwa [mul_inv_cancel, map_one] at this
    obtain ⟨v, w, hv, hw, hvw⟩ := hcomm δ hδ0 hδ1 _ hD
    choose v' hv' hvd using fun i => hP (v i)
    choose w' hw' hwd using fun i => hP (w i)
    refine ⟨(List.ofFn fun i => ⁅v' i, w' i⁆).prod * w₀, ?_, ?_⟩
    · have h2 : (4 * M + 1) * ℓ = M * (4 * ℓ) + ℓ := by ring
      rw [h2]
      refine hmul (lprod _ _ _ fun i => ?_) hw₀
      have h3 : 4 * ℓ = ℓ + ℓ + ℓ + ℓ := by ring
      rw [h3, commutatorElement_def]
      exact hmul (hmul (hmul (hv' i) (hw' i)) (hinv (hv' i))) (hinv (hw' i))
    · have hone : ∀ i, ‖ρ ⁅v i, w i⁆ - ρ ⁅v' i, w' i⁆‖ ≤ 4 * (K' + 1) * δ ^ 3 := by
        intro i
        have hw1 : ‖ρ (w i) - 1‖ ≤ K' * δ := (hw i).trans (by gcongr)
        have hv1 : ‖ρ (v' i) - 1‖ ≤ (K' + 1) * δ := by
          calc ‖ρ (v' i) - 1‖ = ‖(ρ (v i) - 1) - (ρ (v i) - ρ (v' i))‖ := by congr 1; abel
            _ ≤ K * δ + δ ^ 2 := (norm_sub_le _ _).trans (add_le_add (hv i) (hvd i))
            _ ≤ (K' + 1) * δ := by nlinarith
        calc ‖ρ ⁅v i, w i⁆ - ρ ⁅v' i, w' i⁆‖
            = ‖(ρ ⁅v i, w i⁆ - ρ ⁅v' i, w i⁆) + (ρ ⁅v' i, w i⁆ - ρ ⁅v' i, w' i⁆)‖ := by
              congr 1; abel
          _ ≤ 2 * δ ^ 2 * (K' * δ) + 2 * δ ^ 2 * ((K' + 1) * δ) := by
              refine (norm_add_le _ _).trans (add_le_add ((dfst _ _ _).trans ?_)
                ((dsnd _ _ _).trans ?_))
              · have := hvd i; gcongr
              · have := hwd i; gcongr
          _ ≤ _ := by nlinarith [pow_pos hδ0 3]
      have hfin : ‖ρ (g * w₀⁻¹) - ρ (List.ofFn fun i => ⁅v' i, w' i⁆).prod‖ ≤ B * δ ^ 3 := by
        calc _ = ‖(ρ (g * w₀⁻¹) - ρ (List.ofFn fun i => ⁅v i, w i⁆).prod) +
              (ρ (List.ofFn fun i => ⁅v i, w i⁆).prod -
                ρ (List.ofFn fun i => ⁅v' i, w' i⁆).prod)‖ := by congr 1; abel
          _ ≤ K' * δ ^ 3 + M * (4 * (K' + 1) * δ ^ 3) :=
              (norm_add_le _ _).trans (add_le_add (hvw.trans (by gcongr)) (dprod _ _ _ _ hone))
          _ = _ := by rw [hB]; ring
      have hg : ‖ρ g - ρ ((List.ofFn fun i => ⁅v' i, w' i⁆).prod * w₀)‖ ≤ B * δ ^ 3 := by
        have := (dright (g * w₀⁻¹) _ w₀).trans hfin
        rwa [inv_mul_cancel_right] at this
      refine hg.trans ?_
      have h4 : ((1 : ℝ) / 2) ^ (3 * p) ≤ (1 / 2) ^ (2 * (p + p / 2)) :=
        pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      calc B * δ ^ 3 = (B * κ) * κ ^ 2 * (1 / 2) ^ (3 * p) := by rw [hδ]; ring
        _ ≤ 1 * κ ^ 2 * (1 / 2) ^ (2 * (p + p / 2)) := by gcongr
        _ = _ := by ring
  -- iteration
  obtain ⟨ℓ₀, hℓ₀⟩ := hnet ((κ * (1 / 2) ^ 2) ^ 2) (by positivity)
  set A : ℕ := 4 * M + 1 with hA
  have iter : ∀ k : ℕ, ∃ p : ℕ, 2 ≤ p ∧ ((4 : ℝ) / 3) ^ k ≤ p ∧ P p (A ^ k * ℓ₀) := by
    intro k
    induction k with
    | zero => exact ⟨2, le_rfl, by norm_num, by rw [pow_zero, one_mul]; exact hℓ₀⟩
    | succ k ih =>
      obtain ⟨p, h2, hp, hP⟩ := ih
      refine ⟨p + p / 2, by omega, ?_, ?_⟩
      · have h5 : 4 * p ≤ 3 * (p + p / 2) := by omega
        have h6 : (4 : ℝ) * p ≤ 3 * ((p + p / 2 : ℕ) : ℝ) := by exact_mod_cast h5
        rw [pow_succ]; linarith
      · have := step p _ hP
        rwa [← mul_assoc, ← pow_succ'] at this
  obtain ⟨d, hd⟩ := pow_unbounded_of_one_lt (A : ℝ) (by norm_num : (1 : ℝ) < 4 / 3)
  refine ⟨A * ℓ₀, d, fun g n => ?_⟩
  obtain ⟨k, hk1, hk2⟩ := exists_nat_pow_near (x := (n : ℝ) + 1) (y := 4 / 3) (by linarith [n.cast_nonneg (α := ℝ)])
    (by norm_num)
  obtain ⟨p, -, hp, hP⟩ := iter (k + 1)
  obtain ⟨w, hw, hwd⟩ := hP g
  have hmono : ∀ {a b : ℕ}, a ≤ b → L a ⊆ L b := by
    intro a b hab x hx
    obtain ⟨t, rfl⟩ := Nat.exists_eq_add_of_le hab
    simpa using hmul hx (h1 t)
  refine ⟨w, hmono ?_ hw, hwd.trans ?_⟩
  · have h7 : (A : ℝ) ^ k ≤ ((n : ℝ) + 1) ^ d := by
      calc (A : ℝ) ^ k ≤ ((4 / 3) ^ d) ^ k := by gcongr
        _ = ((4 / 3) ^ k) ^ d := by rw [← pow_mul, ← pow_mul, Nat.mul_comm]
        _ ≤ _ := by gcongr
    have h8 : A ^ k ≤ (n + 1) ^ d := by exact_mod_cast h7
    calc A ^ (k + 1) * ℓ₀ = A * ℓ₀ * A ^ k := by ring
      _ ≤ _ := Nat.mul_le_mul_left _ h8
  · have h9 : (n : ℝ) ≤ p := by linarith
    have h10 : n ≤ 2 * p := by have : n ≤ p := by exact_mod_cast h9
                               omega
    calc (κ * (1 / 2) ^ p) ^ 2 = κ ^ 2 * (1 / 2) ^ (2 * p) := by ring
      _ ≤ 1 * (1 / 2) ^ n := by
          gcongr ?_ * ?_
          · exact pow_le_one₀ hκ0.le hκ1
          · exact pow_le_pow_of_le_one (by norm_num) (by norm_num) h10
      _ = _ := one_mul _

end QOU.InformationTheory
