import QOU.MathlibExt.RiemannHurwitz.CyclicCoverOrders
import QOU.MathlibExt.BringGenus.KummerModel

/-!
# Cyclic covers of degree 5 with four branch points

`IsFourPoint σ ν₀ x y μ c n`: the automorphism `σ` of order 5 has exactly the four fixed points
`ν₀, μ₀, μ₁, μ₂`, the function `x` has its pole at `ν₀` and the values `c₀, c₁, c₂` at the others,
and `y⁵ = Π (x - cᵢ)^(nᵢ)`.

* `exists_fourPoint`: this is so for an automorphism of order 5 of a curve of genus 4.
* `IsFourPoint.isBringModel_or_quadratic`: if automorphisms that normalise the group of `σ` move
  each of the four points to each other one, then the curve is Bring's curve, or it has a function
  of degree 2.

Proof of the second. Such an automorphism multiplies the exponents `-Σ nᵢ, n₀, n₁, n₂` by a unit
modulo 5. So each exponent occurs equally often. Up to a power of `y`, they are `1, 1, -1, -1`, and
then `x` satisfies a quadratic equation over `k(y)`, or they are `2, 1, -1, -2`. In the second case
an automorphism acts on the four points by a 4-cycle, and comparison of divisors shows that
`c₀ + c₁ = 2 c₂`.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
set_option synthInstance.maxHeartbeats 400000

open Polynomial IsDedekindDomain MulAction IntermediateField

namespace RiemannRoch

variable {k : Type*} [Field k] {E : Type*} [Field E] [Algebra k E]

/-- A cyclic cover of degree 5 of the line with four branch points. -/
structure IsFourPoint (σ : E ≃ₐ[k] E) (ν₀ : curvePoints k E) (x y : E)
    (μ : Fin 3 → curvePoints k E) (c : Fin 3 → k) (n : Fin 3 → ℕ) : Prop where
  trans : Transcendental k x
  ne_zero : y ≠ 0
  rel : y ^ 5 = ∏ i, (x - algebraMap k E (c i)) ^ n i
  gen : adjoin k {x, y} = ⊤
  inj : Function.Injective c
  pos : ∀ i, 0 < n i
  lt : ∀ i, n i < 5
  sum : ¬ 5 ∣ ∑ i, n i
  fix₀ : σ • ν₀ = ν₀
  fix : ∀ i, σ • μ i = μ i
  all : ∀ ν, σ • ν = ν → ν = ν₀ ∨ ∃ i, ν = μ i
  ne : ∀ i, μ i ≠ ν₀
  inj' : Function.Injective μ
  ord_y : ∀ i, (μ i).1 y = n i
  ord_y₀ : ν₀.1 y = -(∑ i, n i : ℕ)
  ord₀ : ∀ i, ν₀.1 (x - algebraMap k E (c i)) = -5
  ord : ∀ i, (μ i).1 (x - algebraMap k E (c i)) = 5
  ord' : ∀ i ν, ν ≠ μ i → ν ≠ ν₀ → ν.1 (x - algebraMap k E (c i)) = 0
  symm : ∀ (τ : E ≃ₐ[k] E) (a : ℕ), σ * τ = τ * σ ^ a → ∀ ν : curvePoints k E, σ • ν = ν →
    σ • τ • ν = τ • ν ∧ (5 : ℤ) ∣ ν.1 y - a * (τ • ν).1 y

section algebra

/-- Four exponents modulo 5 of which each occurs equally often. -/
theorem exponents_mod_five : ∀ n : Fin 3 → ZMod 5, (∀ i, n i ≠ 0) → n 0 + n 1 + n 2 ≠ 0 →
    (∀ i j, (Finset.univ.filter fun l => (![-(n 0 + n 1 + n 2), n 0, n 1, n 2] : Fin 4 → ZMod 5) l =
        (![-(n 0 + n 1 + n 2), n 0, n 1, n 2] : Fin 4 → ZMod 5) i).card =
      (Finset.univ.filter fun l => (![-(n 0 + n 1 + n 2), n 0, n 1, n 2] : Fin 4 → ZMod 5) l =
        (![-(n 0 + n 1 + n 2), n 0, n 1, n 2] : Fin 4 → ZMod 5) j).card) →
    ∃ e : Equiv.Perm (Fin 3), ∃ u v : ZMod 5, u * v = 1 ∧ u * n (e 0) = 1 ∧ u * n (e 1) = 4 ∧
      (u * n (e 2) = 4 ∨ u * n (e 2) = 3) := by decide +kernel

/-- Another generator with the same `x`. -/
theorem gen_of_power {x y D : E} {u v l : ℕ} (hgen : adjoin k {x, y} = ⊤) (hy : y ≠ 0)
    (hA : y ^ 5 ∈ adjoin k {x}) (hD : D ∈ adjoin k {x}) (hD0 : D ≠ 0) (huv : u * v = 1 + 5 * l) :
    adjoin k {x, y ^ u / D} = ⊤ := by
  have hle : adjoin k {x} ≤ adjoin k {x, y ^ u / D} :=
    adjoin_simple_le_iff.2 (mem_left _ _)
  refine adjoin_pair_eq_top hgen (mem_left _ _) ?_
  have e : y = (y ^ u / D * D) ^ v / (y ^ 5) ^ l := by
    rw [div_mul_cancel₀ _ hD0, eq_div_iff (pow_ne_zero _ (pow_ne_zero _ hy)), ← pow_mul,
      ← pow_mul, huv, pow_add, pow_one]
  have h1 : (y ^ u / D * D) ^ v / (y ^ 5) ^ l ∈ adjoin k {x, y ^ u / D} :=
    div_mem (pow_mem (mul_mem (mem_right _ _) (hle hD)) _) (pow_mem (hle hA) _)
  rwa [← e] at h1

theorem linear_eq_zero {x : E} (hx : Transcendental k x) {a b : k}
    (h : algebraMap k E a * x + algebraMap k E b = 0) : a = 0 ∧ b = 0 := by
  have h1 : aeval x (C a * X + C b) = 0 := by simpa using h
  have h2 : C a * X + C b = 0 := by
    by_contra h0
    exact hx ⟨_, h0, h1⟩
  have h3 := congrArg (fun p : k[X] => p.coeff 1) h2
  have h4 := congrArg (fun p : k[X] => p.coeff 0) h2
  exact ⟨by simpa using h3, by simpa using h4⟩

theorem sub_const_ne_zero {x : E} (hx : Transcendental k x) (a : k) : x - algebraMap k E a ≠ 0 :=
  fun h => hx (by rw [sub_eq_zero.1 h]; exact isAlgebraic_algebraMap a)

/-- The exponents `1, 1, -1, -1` give a function of degree 2. -/
theorem quadratic_of_exponents [IsAlgClosed k] {x z : E} (hx : Transcendental k x) {a b c : k}
    (hab : a ≠ b) (hac : a ≠ c) (hz : z ≠ 0) (hgen : adjoin k {x, z} = ⊤)
    (h : z ^ 5 * ((x - algebraMap k E b) * (x - algebraMap k E c)) = x - algebraMap k E a) :
    Transcendental k z ∧ ∃ B ∈ adjoin k {z}, ∃ D ∈ adjoin k {z}, x ^ 2 = B * x + D ∧
      adjoin k {z, x} = ⊤ := by
  refine ⟨fun ha => ?_, (algebraMap k E (b + c) + (z ^ 5)⁻¹), ?_,
    -(algebraMap k E (b * c) + algebraMap k E a * (z ^ 5)⁻¹), ?_, ?_, ?_⟩
  · obtain ⟨d, rfl⟩ := minpoly.mem_range_of_degree_eq_one k z
      (IsAlgClosed.degree_eq_one_of_irreducible k (minpoly.irreducible ha.isIntegral))
    have hd : d ≠ 0 := fun h0 => hz (by rw [h0, map_zero])
    have h1 : aeval x (C (d ^ 5) * ((X - C b) * (X - C c)) - (X - C a)) = 0 := by
      simp only [map_sub, map_mul, aeval_C, aeval_X, map_pow]
      rw [h, sub_self]
    have h2 : C (d ^ 5) * ((X - C b) * (X - C c)) - (X - C a) = 0 := by
      by_contra h0
      exact hx ⟨_, h0, h1⟩
    have h3 := congrArg (eval a) h2
    simp only [eval_sub, eval_mul, eval_C, eval_X, sub_self, sub_zero, eval_zero] at h3
    exact mul_ne_zero (pow_ne_zero 5 hd) (mul_ne_zero (sub_ne_zero.2 hab) (sub_ne_zero.2 hac)) h3
  · exact add_mem (IntermediateField.algebraMap_mem _ _)
      (inv_mem (pow_mem (mem_adjoin_simple_self k z) 5))
  · exact neg_mem (add_mem (IntermediateField.algebraMap_mem _ _)
      (mul_mem (IntermediateField.algebraMap_mem _ _)
        (inv_mem (pow_mem (mem_adjoin_simple_self k z) 5))))
  · have hz5 := pow_ne_zero 5 hz
    rw [map_add, map_mul]
    simp only [← inv_pow]
    have e := mul_inv_cancel₀ hz
    generalize algebraMap k E a = A at *
    generalize algebraMap k E b = B at *
    generalize algebraMap k E c = C at *
    · linear_combination (-(x - B)*(x - C)*(z^4*z⁻¹^4 + z^3*z⁻¹^3 + z^2*z⁻¹^2 + z*z⁻¹ + 1)) * e
        + (z⁻¹^5) * h
  · rw [Set.pair_comm]; exact hgen

/-- The exponents `2, 1, -1, -2` with `c₀ + c₁ = 2 c₂` give Bring's curve. -/
theorem isBringModel_of_exponents [IsAlgClosed k] {x z : E} (hx : Transcendental k x) {a b c : k}
    (hbc : b ≠ c) (hm : a + b = 2 * c) (hgen : adjoin k {x, z} = ⊤)
    (h : z ^ 5 * ((x - algebraMap k E b) * (x - algebraMap k E c) ^ 2) = x - algebraMap k E a) :
    ∃ x' t : E, IsBringModel k x' t := by
  have hd : b - c ≠ 0 := sub_ne_zero.2 hbc
  obtain ⟨r, hr⟩ := IsAlgClosed.exists_pow_nat_eq ((b - c) ^ 2) (show 0 < 5 by norm_num)
  have hr0 : r ≠ 0 := fun h0 => by
    rw [h0, zero_pow (by norm_num)] at hr
    exact pow_ne_zero _ hd hr.symm
  have hd' : algebraMap k E (b - c) ≠ 0 := (_root_.map_ne_zero _).2 hd
  have hr' : algebraMap k E r ≠ 0 := (_root_.map_ne_zero _).2 hr0
  have ea : a = c - (b - c) := by linear_combination hm
  have hr5 : algebraMap k E r ^ 5 = algebraMap k E (b - c) ^ 2 := by rw [← map_pow, hr, map_pow]
  refine ⟨(x - algebraMap k E c) / algebraMap k E (b - c), -(algebraMap k E r * z), ?_, ?_, ?_⟩
  · intro h0
    have h3 := (h0.mul (isAlgebraic_algebraMap (R := k) (A := E) (b - c))).add
      (isAlgebraic_algebraMap (R := k) (A := E) c)
    rw [div_mul_cancel₀ _ hd', sub_add_cancel] at h3
    exact hx h3
  · rw [ea, map_sub (algebraMap k E) c] at h
    have eb : algebraMap k E b = algebraMap k E c + algebraMap k E (b - c) := by
      rw [← map_add]; congr 1; ring
    rw [eb] at h
    generalize algebraMap k E (b - c) = D at *
    generalize algebraMap k E r = R at *
    generalize algebraMap k E c = K at *
    simp only [div_eq_mul_inv, mul_pow, ← inv_pow]
    have eD := mul_inv_cancel₀ hd'
    · linear_combination (-D⁻¹^3*(D - K + x)) * hr5 + (-R^5*D⁻¹^3) * h + (-D^2*D⁻¹^2
        + D*K*D⁻¹^2 - D*x*D⁻¹^2 - D*D⁻¹ - R^5*K^2*z^5*D⁻¹^2
        + 2*R^5*K*x*z^5*D⁻¹^2 - R^5*x^2*z^5*D⁻¹^2 + K*D⁻¹ - x*D⁻¹ - 1) * eD
  · set w := (x - algebraMap k E c) / algebraMap k E (b - c) with hw
    set t := -(algebraMap k E r * z) with ht
    refine adjoin_pair_eq_top hgen ?_ ?_
    · have := add_mem (mul_mem (mem_left (k := k) w t)
        ((adjoin k {w, t}).algebraMap_mem (b - c))) ((adjoin k {w, t}).algebraMap_mem c)
      rwa [hw, div_mul_cancel₀ _ hd', sub_add_cancel] at this
    · have := div_mem (neg_mem (mem_right (k := k) w t)) ((adjoin k {w, t}).algebraMap_mem r)
      rwa [ht, neg_neg, mul_div_cancel_left₀ _ hr'] at this

end algebra

end RiemannRoch
