import BraidKnotOctonion.BorromeanJonesValue
import BraidKnotOctonion.VirtualSubwordEntanglement
import Mathlib.Topology.Order.IntermediateValue
import QOU.BraidsAndKnots.BorromeanConnectedPart
import QOU.Transcendental.BraidKnotOctonion.BorromeanConnectedPartBounds

/-!
# Virtual subwords, cut entanglement and the Borromean connected part

The algebra is in `BraidKnotOctonion.VirtualSubwordEntanglement`. This file adds the logarithm of the Jones polynomial of the
Borromean rings.

Archimedean step: T1 virtual_subword_remark_every_item (the logarithm, and the zero of the Jones value by the intermediate value theorem).
-/

namespace QOU.Transcendental.Observations.VirtualSubwordRemark

open Finset QOU QOU.BraidKnot QOU.BraidKnot.VirtualSubwords QOU.StandardModel.ThreeStrandPureBraidMilnor

/-- **Every item of the page.**

1. A function `f` on a group has `f (xy) = f (yx)` exactly when it is a class function. The composition of a representation in a ring
   with a function `τ` such that `τ (ab) = τ (ba)`, for instance a character or a Markov trace, is one.
2. Pair creation `y y⁻¹` is virtual for every function, and a loop `y w y⁻¹` does not change an observable.
3. In every group with `σ₀σ₁σ₀ = σ₁σ₀σ₁` the elements `σ₀` and `σ₁` are conjugate, and they are different already in `S₃`.
4. The writhe is the sum of the crossings between `A` and its complement and of the other crossings, and in the trivial block a word
   evaluates to the product of the two powers of `q`. The word `σ₀σ₀` has the shift `q²` from an entangled pair for `A = {0}`, and from a
   self-twist for `A = {0, 1}`.
5. A pure word has an even number of signed crossings at each cut, the double of the linking number of the two groups.
6. The word `(σ₀σ₁⁻¹)³` is pure, has no signed crossings at any cut, all its pairwise linking numbers vanish, its Milnor number
   `μ(123)` is `1`, and its image under the reduced Burau action at `t = 2` is not the identity.
7. The connected part of `F` on a pair is `F(ab) - F(a) - F(b) + F(∅)`, and it vanishes on `T₁ ∪ T₂` when `F` is additive there.
8. Over every commutative ring, at a unit `s = √t`, there is exactly one Jones polynomial of closed braids. At the closure of
   `(σ₀σ₁⁻¹)³` it is `V = -t³ + 3t² - 2t + 4 - 2t⁻¹ + 3t⁻² - t⁻³`. If `w` is the inverse of `u + 4 = δ²`, `u = t + t⁻¹ - 2`, then
   `V w = 1 - y` with `y = u² (u + 3) w`, `y t² (t + 1)² = (t - 1)⁴ (t² + t + 1)` and `4 y = 3 u² + u³ w`.
   A function `F(T) = log (G(T) / δ^|T|)` is additive on disjoint sets where `G` is multiplicative and not zero. Let `G` be a
   function that is `dᵏ` on every proper subset of `k` strands, and `d V` on all three, where `d² = t + 2 + t⁻¹`. Then the connected
   part of `F(T)` is `log (1 - y)`, with `y` in its three forms.
9. With `u = t + t⁻¹ - 2`, the condition `y < 1` is `u³ + 3u² < u + 4`. It holds for `0 ≤ u ≤ 1`. There is `u₀` between `1` and `2` with
   `V > 0` for `u < u₀`, `V = 0` for `u = u₀`, and `V < 0` for `u > u₀`.
10. For `u ≤ 1` the bounds of the page hold, the connected part is `0` at `t = 1`, and it is negative for every other `t > 0`. -/
theorem virtual_subword_remark_every_item :
    (∀ {G R : Type*} [Group G] (f : G → R), ((∀ x y, f (x * y) = f (y * x)) ↔ ∀ y w, f (y * w * y⁻¹) = f w) ∧
      ∀ {A : Type*} [Ring A] (ρ : G →* A) (τ : A → R), (∀ a b, τ (a * b) = τ (b * a)) → ∀ x y, τ (ρ (x * y)) = τ (ρ (y * x))) ∧
    (∀ {G R : Type*} [Group G] (f : G → R) (u y v : G), f (u * (y * y⁻¹) * v) = f (u * v)) ∧
    ((∀ {G : Type*} [Group G] (a b : G), a * b * a = b * a * b → b = (a * b) * a * (a * b)⁻¹) ∧
      Equiv.swap (0 : Fin 3) 1 * Equiv.swap 1 2 * Equiv.swap 0 1 = Equiv.swap 1 2 * Equiv.swap 0 1 * Equiv.swap 1 2 ∧
      Equiv.swap (0 : Fin 3) 1 ≠ Equiv.swap 1 2) ∧
    ((∀ {n : ℕ} (A : Finset (Fin (n + 1))) (w : List (Letter n)), writhe w = cut A 1 w + self A 1 w ∧
        ∀ {R : Type*} [CommRing R] (q : Rˣ), (w.map fun l => if l.2 then q else q⁻¹).prod = q ^ writhe w ∧
          q ^ writhe w = q ^ cut A 1 w * q ^ self A 1 w) ∧
      (cut (n := 2) {0} 1 [(0, true), (0, true)] = 2 ∧ self (n := 2) {0} 1 [(0, true), (0, true)] = 0) ∧
      cut (n := 2) {0, 1} 1 [(0, true), (0, true)] = 0 ∧ self (n := 2) {0, 1} 1 [(0, true), (0, true)] = 2) ∧
    (∀ {n : ℕ} (A : Finset (Fin (n + 1))) (w : List (Letter n)), after 1 w = 1 → (2 : ℤ) ∣ cut A 1 w) ∧
    ((let w : List (Letter 2) := [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]
      w.map (fun l => ((l.1 : ℕ), l.2)) = cube [(0, true), (1, false)] ∧ after 1 w = 1 ∧ ∀ A, cut A 1 w = 0) ∧
      pureLkZero (cube [(0, true), (1, false)]) = true ∧ mu123 (cube [(0, true), (1, false)]) = 1 ∧
      (∀ {R : Type*} [CommRing R] (t : Rˣ), burau0 t * burau1 t * burau0 t = burau1 t * burau0 t * burau1 t) ∧
      (burau0 (Units.mk0 (2 : ℚ) two_ne_zero) * (burau1 (Units.mk0 (2 : ℚ) two_ne_zero))⁻¹) ^ 3 ≠ 1) ∧
    (∀ {ι R : Type*} [DecidableEq ι] [CommRing R] (F : Finset ι → R),
      (∀ a b, a ≠ b → connected F {a, b} = F {a, b} - F {a} - F {b} + F ∅) ∧
      ∀ T₁ T₂ : Finset ι, Disjoint T₁ T₂ → T₁.Nonempty → T₂.Nonempty → (∀ U ⊆ T₁ ∪ T₂, F U = F (U ∩ T₁) + F (U ∩ T₂)) →
        connected F (T₁ ∪ T₂) = 0) ∧
    ((∀ {R : Type*} [CommRing R] (s : Rˣ), (∃! V : LinkCarrier.BraidClosure → R, LinkCarrier.IsJones s V) ∧
        (∀ V : LinkCarrier.BraidClosure → R, LinkCarrier.IsJones s V → V (LinkCarrier.close ⟨2, BorromeanJones.bor⟩) =
          -(s ^ 2 : R) ^ 3 + 3 * (s ^ 2 : R) ^ 2 - 2 * s ^ 2 + 4 - 2 * (↑s⁻¹ : R) ^ 2 + 3 * ((↑s⁻¹ : R) ^ 2) ^ 2 -
            ((↑s⁻¹ : R) ^ 2) ^ 3) ∧
        ∀ (t : Rˣ) (u w : R), u = t + ↑t⁻¹ - 2 → w * (u + 4) = 1 →
          w * (-(t : R) ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * ↑t⁻¹ + 3 * (↑t⁻¹ : R) ^ 2 - (↑t⁻¹ : R) ^ 3) = 1 - w * (u ^ 2 * (u + 3)) ∧
          w * (u ^ 2 * (u + 3)) * (t ^ 2 * (t + 1) ^ 2) = (t - 1) ^ 4 * (t ^ 2 + t + 1) ∧
          4 * (w * (u ^ 2 * (u + 3))) = 3 * u ^ 2 + w * u ^ 3) ∧
      ∀ {ι : Type*} [DecidableEq ι] (d : ℝ) (G : Finset ι → ℝ) (T₁ T₂ : Finset ι), d ≠ 0 → Disjoint T₁ T₂ → G (T₁ ∪ T₂) = G T₁ * G T₂ →
        G T₁ ≠ 0 → G T₂ ≠ 0 →
          Real.log (G (T₁ ∪ T₂) / d ^ (T₁ ∪ T₂).card) = Real.log (G T₁ / d ^ T₁.card) + Real.log (G T₂ / d ^ T₂.card)) ∧
    (∀ (t d u y V : ℝ) (G : Finset (Fin 3) → ℝ), 0 < t → t + 2 + t⁻¹ = d ^ 2 → u = t + t⁻¹ - 2 → y = u ^ 2 * (u + 3) / (u + 4) →
      V = -t ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * t⁻¹ + 3 * t⁻¹ ^ 2 - t⁻¹ ^ 3 → (∀ U, U ≠ univ → G U = d ^ U.card) → G univ = d * V →
      connected (fun T => Real.log (G T / d ^ T.card)) univ = Real.log (V / d ^ 2) ∧ V / d ^ 2 = 1 - y ∧
        y = (t - 1) ^ 4 * (t ^ 2 + t + 1) / (t ^ 2 * (t + 1) ^ 2) ∧ y = 3 / 4 * u ^ 2 + u ^ 3 / (4 * (u + 4))) ∧
    ((∀ u : ℝ, 0 ≤ u → (u ^ 2 * (u + 3) / (u + 4) < 1 ↔ u ^ 3 + 3 * u ^ 2 < u + 4) ∧ (u ≤ 1 → u ^ 3 + 3 * u ^ 2 < u + 4)) ∧
      ∃ u₀ : ℝ, 1 < u₀ ∧ u₀ < 2 ∧ ∀ t : ℝ, 0 < t →
        let V := -t ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * t⁻¹ + 3 * t⁻¹ ^ 2 - t⁻¹ ^ 3
        (t + t⁻¹ - 2 < u₀ → 0 < V) ∧ (t + t⁻¹ - 2 = u₀ → V = 0) ∧ (u₀ < t + t⁻¹ - 2 → V < 0)) ∧
    ∀ t u y : ℝ, 0 < t → u = t + t⁻¹ - 2 → u ≤ 1 → y = u ^ 2 * (u + 3) / (u + 4) →
      (3 / 4 * Real.log t ^ 4 ≤ y ∧ y ≤ -Real.log (1 - y) ∧ -Real.log (1 - y) ≤ y / (1 - y)) ∧
      (t = 1 → Real.log (1 - y) = 0) ∧ (t ≠ 1 → Real.log (1 - y) < 0) := by
  have upos : ∀ t : ℝ, 0 < t → 0 ≤ t + t⁻¹ - 2 := fun t ht => by
    have h : t * t⁻¹ = 1 := mul_inv_cancel₀ ht.ne'
    have : t * (t + t⁻¹ - 2) = (t - 1) ^ 2 := by linear_combination h
    exact nonneg_of_mul_nonneg_right (this ▸ sq_nonneg _) ht
  have Vu : ∀ t : ℝ, 0 < t → -t ^ 3 + 3 * t ^ 2 - 2 * t + 4 - 2 * t⁻¹ + 3 * t⁻¹ ^ 2 - t⁻¹ ^ 3 =
      ((t + t⁻¹ - 2) + 4) - (t + t⁻¹ - 2) ^ 2 * ((t + t⁻¹ - 2) + 3) := fun t ht =>
    QOU.BraidsAndKnots.BorromeanConnectedPart.jones_borromean_eq t t⁻¹ _ (mul_inv_cancel₀ ht.ne') rfl
  refine ⟨fun f => ⟨⟨fun h y w => by rw [h (y * w), inv_mul_cancel_left], fun h x y => ?_⟩, fun ρ τ h x y => by rw [map_mul, map_mul, h]⟩,
    fun f u y v => by simp, ⟨fun a b h => ?_, by decide, by decide⟩,
    ⟨fun {n} A w => ⟨writhe_split A w 1, fun q => ⟨?_, ?_⟩⟩, by decide, by decide⟩,
    fun A w h => ?_, ⟨by decide, by decide +kernel, by decide +kernel, burau_braid, fun h => ?_⟩,
    fun F => ⟨fun a b => connected_pair F, fun T₁ T₂ d h1 h2 h => connected_split F d h1 h2 h⟩, ⟨fun s =>
      ⟨LinkCarrier.existsUnique_isJones s,
      fun V hV => BorromeanJones.jones_bor hV,
      fun t u w hu hw => BorromeanJones.ratio_forms t hu hw⟩,
      fun d G T₁ T₂ hd hT h h1 h2 => ?_⟩, ?_, ⟨fun u hu => ⟨?_, fun h1 => ?_⟩, ?_⟩, ?_⟩
  · have := h x (y * x)
    rw [← this]; group
  · rw [h]; group
  · induction w with
    | nil => simp [writhe]
    | cons l w ih =>
      have e : writhe (l :: w) = sign l + writhe w := by simp [writhe]
      rw [List.map_cons, List.prod_cons, ih, e, zpow_add]
      cases hl : l.2 <;> simp [sign, hl]
  · rw [writhe_split A w 1, zpow_add]
  · have := cut_even A w 1
    rw [h] at this
    simpa using this
  · have := congrArg (fun p : Equiv.Perm (ℚ × ℚ) => p (1, 0)) h
    simp [pow_succ, burau0, burau1, Equiv.Perm.mul_apply, Equiv.Perm.inv_def] at this
    norm_num at this
  · rw [h, card_union_of_disjoint hT, pow_add, mul_div_mul_comm,
      Real.log_mul (div_ne_zero h1 (pow_ne_zero _ hd)) (div_ne_zero h2 (pow_ne_zero _ hd))]
  · intro t d u y V G ht hd hu hy hV hG hG3
    have h : t * t⁻¹ = 1 := mul_inv_cancel₀ ht.ne'
    have u0 : 0 ≤ u := hu ▸ upos t ht
    have u4 : 0 < u + 4 := by linarith
    have hd2 : d ^ 2 = u + 4 := by rw [← hd, hu]; ring
    have d0 : d ≠ 0 := by rintro rfl; simp at hd2; linarith
    have hV' : V = (u + 4) - u ^ 2 * (u + 3) := by rw [hV, hu]; exact Vu t ht
    have hy' : y * (u + 4) = u ^ 2 * (u + 3) := by rw [hy, div_mul_cancel₀ _ u4.ne']
    obtain ⟨n1, n2⟩ := QOU.BraidsAndKnots.BorromeanConnectedPart.numerator_eq t t⁻¹ u h hu
    refine ⟨?_, ?_, ?_, ?_⟩
    · rw [connected_three _ fun U hU => by rw [hG U hU, div_self (pow_ne_zero _ d0), Real.log_one], hG3]
      congr 1
      rw [card_univ, Fintype.card_fin, div_eq_div_iff (pow_ne_zero _ d0) (pow_ne_zero _ d0)]
      ring
    · rw [hd2, hV', div_eq_iff u4.ne']; linear_combination hy'
    · rw [hy, div_eq_div_iff u4.ne' (by positivity), n1, ← n2]; ring
    · have := QOU.BraidsAndKnots.BorromeanConnectedPart.connected_remainder u y hy'
      have e : u ^ 3 / (4 * (u + 4)) * (4 * (u + 4)) = u ^ 3 := div_mul_cancel₀ _ (by positivity)
      refine mul_right_cancel₀ (b := 4 * (u + 4)) (by positivity) ?_
      linear_combination this - e
  · rw [div_lt_one (by linarith)]
    constructor <;> intro h <;> linarith
  · nlinarith [mul_nonneg hu (sub_nonneg.2 h1), mul_nonneg (mul_nonneg hu hu) (sub_nonneg.2 h1)]
  · obtain ⟨u₀, ⟨a1, a2⟩, h0⟩ := intermediate_value_Icc (f := fun u : ℝ => u ^ 3 + 3 * u ^ 2 - u - 4) (a := 1) (b := 2) (by norm_num)
      (by fun_prop) (show (0 : ℝ) ∈ _ by constructor <;> norm_num)
    simp only at h0
    have b1 : 1 < u₀ := lt_of_le_of_ne a1 (by rintro rfl; norm_num at h0)
    have b2 : u₀ < 2 := lt_of_le_of_ne a2 (by rintro rfl; norm_num at h0)
    have key : ∀ u : ℝ, (u ^ 3 + 3 * u ^ 2 - u - 4) = (u - u₀) * (u ^ 2 + u * u₀ + u₀ ^ 2 + 3 * (u + u₀) - 1) := fun u => by
      linear_combination h0
    refine ⟨u₀, b1, b2, fun t ht => ?_⟩
    have u0 := upos t ht
    have k := key (t + t⁻¹ - 2)
    have p : 0 < (t + t⁻¹ - 2) ^ 2 + (t + t⁻¹ - 2) * u₀ + u₀ ^ 2 + 3 * ((t + t⁻¹ - 2) + u₀) - 1 := by
      nlinarith [mul_nonneg u0 (by linarith : (0 : ℝ) ≤ u₀), sq_nonneg (t + t⁻¹ - 2)]
    simp only
    rw [Vu t ht]
    refine ⟨fun h => ?_, fun h => ?_, fun h => ?_⟩
    · nlinarith [mul_pos (sub_pos.2 h) p]
    · rw [h] at k ⊢; linear_combination -h0
    · nlinarith [mul_pos (sub_pos.2 h) p]
  · intro t u y ht hu hu1 hy
    obtain ⟨h1, h2, h3, h4⟩ := QOU.BraidsAndKnots.BorromeanConnectedPart.log_connected_bounds ht hu hu1 hy
    refine ⟨⟨h2, h3, h4⟩, fun h => ?_, fun h => ?_⟩
    · have : u = 0 := by rw [hu, h]; norm_num
      rw [hy, this]; simp
    · have L : 0 < Real.log t ^ 4 := by
        have : Real.log t ≠ 0 := Real.log_ne_zero_of_pos_of_ne_one ht h
        positivity
      linarith

end QOU.Transcendental.Observations.VirtualSubwordRemark
