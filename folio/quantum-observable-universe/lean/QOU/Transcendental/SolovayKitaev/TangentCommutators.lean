import QOU.Transcendental.SolovayKitaev.TangentSpace
import QOU.Transcendental.SolovayKitaev.CommutatorEstimate
import QOU.Transcendental.SolovayKitaev.ProductEstimate

/-!
# Unitaries near the identity as products of commutators

A unitary `u` at distance `δ ^ 2` from the identity has a first-order part, half of `u - u*`, which
is skew and differs from `u - 1` by order `δ ^ 4`. Write it as a combination of brackets
`[P i, Q i]` with coefficients of order `δ ^ 2`, and split each coefficient as `δ` times order `δ`.
The subgroup contains elements with first-order parts `δ P i` and order `δ` times `Q i`, and the
product of their commutators has the right second-order part.

Archimedean step: T3 `exists_commutators_of_tangent`
-/

namespace QOU.InformationTheory
variable {𝓡 : Type*} [NormedRing 𝓡] [NormedAlgebra ℝ 𝓡] [StarRing 𝓡] [CStarRing 𝓡]
  [StarModule ℝ 𝓡] [Nontrivial 𝓡]

set_option maxHeartbeats 1000000 in
/-- Suppose that every skew element is a combination, with bounded coordinates `x`, of the brackets of
tangent directions `P i`, `Q i` of `K`. Then a unitary at distance `δ ^ 2` from the identity is, up
to an error of order `δ ^ 3`, a product of commutators of elements of `K` at distance of order
`δ`. -/
theorem exists_commutators_of_tangent {K : Subgroup (unitary 𝓡)} {M : ℕ} (P Q : Fin M → 𝓡)
    (hP : ∀ i, P i ∈ tangentSpace K) (hQ : ∀ i, Q i ∈ tangentSpace K)
    (x : Fin M → 𝓡 → ℝ) {b : ℝ} (hb0 : 0 ≤ b) (hb : ∀ i X, |x i X| ≤ b * ‖X‖)
    (hx : ∀ X : 𝓡, star X = -X → X = ∑ i, x i X • (P i * Q i - Q i * P i)) :
    ∃ c : ℝ, ∀ δ : ℝ, 0 < δ → δ ≤ 1 → ∀ u : unitary 𝓡, ‖(u : 𝓡) - 1‖ ≤ δ ^ 2 →
      ∃ v w : Fin M → K, (∀ i, ‖((v i : unitary 𝓡) : 𝓡) - 1‖ ≤ c * δ) ∧
        (∀ i, ‖((w i : unitary 𝓡) : 𝓡) - 1‖ ≤ c * δ) ∧
        ‖(u : 𝓡) - (((List.ofFn fun i => ⁅v i, w i⁆).prod : K) : unitary 𝓡)‖ ≤ c * δ ^ 3 := by
  choose cP hcP0 hcP using hP
  choose cQ hcQ0 hcQ using hQ
  -- a common constant
  obtain ⟨c₀, hc₀, h1, h2, h3, h4⟩ : ∃ c₀ : ℝ, 0 ≤ c₀ ∧ (∀ i, cP i ≤ c₀) ∧ (∀ i, cQ i ≤ c₀) ∧
      (∀ i, ‖P i‖ ≤ c₀) ∧ ∀ i, ‖Q i‖ ≤ c₀ := by
    refine ⟨∑ i, (cP i + cQ i + ‖P i‖ + ‖Q i‖), Finset.sum_nonneg fun i _ => ?_, ?_⟩
    · have := hcP0 i; have := hcQ0 i; positivity
    · have key : ∀ i, cP i + cQ i + ‖P i‖ + ‖Q i‖ ≤ ∑ i, (cP i + cQ i + ‖P i‖ + ‖Q i‖) := fun i =>
        Finset.single_le_sum (f := fun i => cP i + cQ i + ‖P i‖ + ‖Q i‖)
          (fun j _ => by have := hcP0 j; have := hcQ0 j; positivity) (Finset.mem_univ i)
      refine ⟨fun i => ?_, fun i => ?_, fun i => ?_, fun i => ?_⟩ <;>
        have := key i <;> have := hcP0 i <;> have := hcQ0 i <;> have := norm_nonneg (P i) <;>
        have := norm_nonneg (Q i) <;> linarith
  set a : ℝ := 2 * c₀ with ha
  set d : ℝ := c₀ * b + c₀ * b ^ 2 with hd
  have ha0 : 0 ≤ a := by positivity
  have hd0 : 0 ≤ d := by positivity
  set e : ℝ := 2 * (a * (c₀ * b ^ 2) + c₀ * (b * c₀)) + 2 * a * d * (a + d) with he
  set g : ℝ := 2 * a * d with hg
  have he0 : 0 ≤ e := by positivity
  have hg0 : 0 ≤ g := by positivity
  refine ⟨a + d + 1 + (M * e + M ^ 2 * g ^ 2), fun δ hδ hδ1 u hu => ?_⟩
  -- the skew part of `u - 1`
  set A : 𝓡 := (u : 𝓡) - 1 with hA
  set X : 𝓡 := (1 / 2 : ℝ) • (A - star A) with hX
  have hstarA : ‖star A‖ ≤ δ ^ 2 := by rw [norm_star]; exact hu
  have hskew : star X = -X := by rw [hX, star_smul, star_sub, star_star, star_trivial]; module
  have hXn : ‖X‖ ≤ δ ^ 2 := by
    rw [hX, norm_smul, Real.norm_of_nonneg (by norm_num)]
    have := norm_sub_le A (star A); linarith
  have hAX : ‖A - X‖ ≤ δ ^ 3 := by
    have h5 : A - X = (-(1 / 2) : ℝ) • (A * star A) := by
      have h6 : (u : 𝓡) * star (u : 𝓡) = 1 := unitary.mul_star_self_of_mem u.2
      have h7 : A * star A = -(A + star A) := by
        rw [hA, star_sub, star_one, sub_mul, mul_sub, h6]; noncomm_ring
      rw [h7, hX]; module
    rw [h5, norm_smul]
    calc _ ≤ 1 / 2 * (δ ^ 2 * δ ^ 2) := by
          rw [norm_neg, Real.norm_of_nonneg (by norm_num)]
          have := norm_mul_le A (star A)
          have : ‖A‖ * ‖star A‖ ≤ δ ^ 2 * δ ^ 2 := by gcongr
          linarith
      _ ≤ δ ^ 3 := by
          have : δ ^ 4 ≤ δ ^ 3 := pow_le_pow_of_le_one hδ.le hδ1 (by norm_num)
          nlinarith [pow_pos hδ 4]
  have hxi : ∀ i, |x i X| ≤ b * δ ^ 2 := fun i => (hb i X).trans (by gcongr)
  choose v hvK hv using fun i => hcP i δ
  choose w hwK hw using fun i => hcQ i (x i X / δ)
  have hs : ∀ i, |x i X / δ| ≤ b * δ := fun i => by
    rw [abs_div, abs_of_pos hδ, div_le_iff₀ hδ]; exact (hxi i).trans_eq (by ring)
  have hδ2 : δ ^ 2 ≤ δ := by nlinarith
  have hα : ∀ i, ‖(v i : 𝓡) - 1 - δ • P i‖ ≤ c₀ * δ ^ 2 := fun i => (hv i).trans (by
    have := h1 i; gcongr)
  have hβ : ∀ i, ‖(w i : 𝓡) - 1 - (x i X / δ) • Q i‖ ≤ c₀ * b ^ 2 * δ ^ 2 := fun i =>
    (hw i).trans (by
      have h5 := h2 i
      have h6 : (x i X / δ) ^ 2 ≤ (b * δ) ^ 2 := by
        rw [← sq_abs]; have := hs i; gcongr
      calc _ ≤ c₀ * (b * δ) ^ 2 := by gcongr
        _ = _ := by ring)
  have hv1 : ∀ i, ‖(v i : 𝓡) - 1‖ ≤ a * δ := fun i => by
    calc _ = ‖((v i : 𝓡) - 1 - δ • P i) + δ • P i‖ := by congr 1; abel
      _ ≤ c₀ * δ ^ 2 + δ * c₀ := by
          refine (norm_add_le _ _).trans (add_le_add (hα i) ?_)
          rw [norm_smul, Real.norm_of_nonneg hδ.le]; have := h3 i; gcongr
      _ ≤ _ := by rw [ha]; nlinarith
  have hsQ : ∀ i, ‖(x i X / δ) • Q i‖ ≤ b * δ * c₀ := fun i => by
    rw [norm_smul, Real.norm_eq_abs]; have := hs i; have := h4 i; gcongr
  have hw1 : ∀ i, ‖(w i : 𝓡) - 1‖ ≤ d * δ := fun i => by
    calc _ = ‖((w i : 𝓡) - 1 - (x i X / δ) • Q i) + (x i X / δ) • Q i‖ := by congr 1; abel
      _ ≤ c₀ * b ^ 2 * δ ^ 2 + b * δ * c₀ := (norm_add_le _ _).trans (add_le_add (hβ i) (hsQ i))
      _ ≤ _ := by
          have : c₀ * b ^ 2 * δ ^ 2 ≤ c₀ * b ^ 2 * δ := by gcongr
          rw [hd]; linarith
  have hsx : ∀ i, δ * (x i X / δ) = x i X := fun i => by field_simp
  have hcomm : ∀ i, ‖((⁅v i, w i⁆ : unitary 𝓡) : 𝓡) - 1 -
      x i X • (P i * Q i - Q i * P i)‖ ≤ e * δ ^ 3 ∧
      ‖((⁅v i, w i⁆ : unitary 𝓡) : 𝓡) - 1‖ ≤ g * δ ^ 2 := by
    intro i
    obtain ⟨k1, k2⟩ := norm_commutator_sub_le (hv1 i) (hw1 i) (hα i) (hβ i) (hsQ i)
    refine ⟨?_, k1.trans_eq (by rw [hg]; ring)⟩
    have h5 : δ • P i * (x i X / δ) • Q i - (x i X / δ) • Q i * δ • P i =
        x i X • (P i * Q i - Q i * P i) := by
      rw [smul_mul_smul_comm, smul_mul_smul_comm, hsx, mul_comm (x i X / δ) δ, hsx, smul_sub]
    rw [h5] at k2
    exact k2.trans_eq (by rw [he]; ring)
  obtain ⟨hfin, -⟩ := norm_prod_unitary_sub_le (by positivity : 0 ≤ g * δ ^ 2) M (fun i => ⁅v i, w i⁆) _ (fun i => (hcomm i).1)
    (fun i => (hcomm i).2)
  rw [← hx X hskew] at hfin
  replace hfin : _ ≤ (M * e + M ^ 2 * g ^ 2) * δ ^ 3 := hfin.trans (by
    have h5 : δ ^ 4 ≤ δ ^ 3 := pow_le_pow_of_le_one hδ.le hδ1 (by norm_num)
    have h6 : (0 : ℝ) ≤ M ^ 2 * g ^ 2 := by positivity
    nlinarith [mul_le_mul_of_nonneg_left h5 h6])
  have hE : 0 ≤ M * e + M ^ 2 * g ^ 2 := by positivity
  refine ⟨fun i => ⟨v i, hvK i⟩, fun i => ⟨w i, hwK i⟩, fun i => (hv1 i).trans ?_,
    fun i => (hw1 i).trans ?_, ?_⟩
  · gcongr; linarith
  · gcongr; linarith
  · have hcast : (((List.ofFn fun i => ⁅(⟨v i, hvK i⟩ : K), (⟨w i, hwK i⟩ : K)⁆).prod : K) :
        unitary 𝓡) = (List.ofFn fun i => ⁅v i, w i⁆).prod := by
      rw [← K.coe_subtype, map_list_prod, List.map_ofFn]; rfl
    rw [hcast]
    calc _ = ‖(A - X) - (((List.ofFn fun i => ⁅v i, w i⁆).prod : unitary 𝓡) - 1 - X)‖ := by
          congr 1; rw [hA]; abel
      _ ≤ δ ^ 3 + (M * e + M ^ 2 * g ^ 2) * δ ^ 3 := (norm_sub_le _ _).trans (add_le_add hAX hfin)
      _ ≤ _ := by nlinarith [pow_pos hδ 3]

end QOU.InformationTheory
