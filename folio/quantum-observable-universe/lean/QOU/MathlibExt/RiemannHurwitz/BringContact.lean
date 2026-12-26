import QOU.MathlibExt.BringGenus.WeierstrassPoints

/-!
# The contact of planes with Bring's curve at a Weierstrass point

Let the coordinates `z₀, …, z₄` of Bring's curve have the values `[1 : 1 : α : β : γ]` at a point, where `α, β, γ` are
the roots of `X³ + 2X² + 3X + 4`. After division by a common factor, `z₂ - α`, `z₃ - β`, `z₄ - γ` have order at
least 2 at the point, and the osculating plane `Σ (pᵢ - 1)² zᵢ`, `p = (1, 1, α, β, γ)`, has order at least 4
(`contact_orders`).

Let `zᵢ = pᵢ + wᵢ` with `w₄ = 0`. The equations of the curve say that `Σ wᵢ`, `Σ pᵢ wᵢ`, `Σ pᵢ² wᵢ` are sums of products
of two of the `wᵢ`, and `p₀ = p₁`. So `w₀ + w₁`, `w₂`, `w₃` have order at least 2, and the same equations give the
osculating plane as `-Σ (pᵢ - 1) wᵢ² - ⅓ Σ wᵢ³`, where the terms with `w₀², w₁²` are absent and
`w₀³ + w₁³` is a multiple of `w₀ + w₁`.
-/

set_option autoImplicit false

open BringWeierstrassPoints BringCyclicFixedPoints

namespace RiemannRoch

variable {F : Type*} [Field F] {ν : F → ℤ} (h : IsNormVal ν) {k : Type*} [Field k] [Algebra k F]
  (hk : ∀ c : k, c ≠ 0 → ν (algebraMap k F c) = 0)

section vec

variable {R : Type*} (a b c d e : R)

theorem vec5_0 : (![a, b, c, d, e] : Fin 5 → R) 0 = a := rfl
theorem vec5_1 : (![a, b, c, d, e] : Fin 5 → R) 1 = b := rfl
theorem vec5_2 : (![a, b, c, d, e] : Fin 5 → R) 2 = c := rfl
theorem vec5_3 : (![a, b, c, d, e] : Fin 5 → R) 3 = d := rfl
theorem vec5_4 : (![a, b, c, d, e] : Fin 5 → R) 4 = e := rfl

end vec

theorem roots_ne {k : Type*} [Field k] [CharZero k] {α β γ : k} (hR : IsRoots 1 α β γ) :
    α ≠ β ∧ α ≠ γ ∧ β ≠ γ ∧ α ≠ 1 ∧ β ≠ 1 ∧ γ ≠ 1 ∧ α ≠ 0 ∧ β ≠ 0 ∧ γ ≠ 0 := by
  have h1 := hR.disc
  have h2 := hR.eval 1
  have h3 := hR.e3
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩ <;> rintro rfl <;>
    first | (norm_num at h1; done) | (norm_num at h2; done) | norm_num at h3

include h hk

/-- A constant factor can be cancelled. -/
theorem Near.of_const_mul {c : k} (hc : c ≠ 0) {n : ℤ} {f : F} (hf : Near ν n (algebraMap k F c * f)) :
    Near ν n f :=
  Near.of_mul h ((_root_.map_ne_zero _).2 hc) (hk c hc) hf

theorem Near.const_mul (c : k) {n : ℤ} {f : F} (hf : Near ν n f) : Near ν n (algebraMap k F c * f) :=
  Near.mul_left h (Near.const h hk c) hf

variable [CharZero k]

/-- The orders of the coordinates and of the osculating plane, in the affine chart `z₄ = γ`. -/
theorem contact_affine {α β γ : k} (hR : IsRoots 1 α β γ) {a b c d : F}
    (ha : Near ν 1 (a - 1)) (hb : Near ν 1 (b - 1)) (hc : Near ν 1 (c - algebraMap k F α))
    (hd : Near ν 1 (d - algebraMap k F β)) (e1 : a + b + c + d + algebraMap k F γ = 0)
    (e2 : a ^ 2 + b ^ 2 + c ^ 2 + d ^ 2 + algebraMap k F γ ^ 2 = 0)
    (e3 : a ^ 3 + b ^ 3 + c ^ 3 + d ^ 3 + algebraMap k F γ ^ 3 = 0) :
    Near ν 2 (c - algebraMap k F α) ∧ Near ν 2 (d - algebraMap k F β) ∧
      Near ν 4 (algebraMap k F ((α - 1) ^ 2) * c + algebraMap k F ((β - 1) ^ 2) * d +
        algebraMap k F ((γ - 1) ^ 2) * algebraMap k F γ) := by
  obtain ⟨hαβ, -, -, hα, hβ, -, -, -, -⟩ := roots_ne hR
  obtain ⟨r1, r2, r3⟩ := onBring_doublePoint hR
  simp only [Fin.sum_univ_five, doublePoint, vec5_0, vec5_1, vec5_2, vec5_3, vec5_4] at r1 r2 r3
  replace r1 := congrArg (algebraMap k F) r1
  replace r2 := congrArg (algebraMap k F) r2
  replace r3 := congrArg (algebraMap k F) r3
  simp only [map_add, map_pow, map_one, map_zero] at r1 r2 r3
  simp only [map_sub, map_pow, map_one]
  obtain ⟨A, rfl⟩ : ∃ A, a = 1 + A := ⟨a - 1, by ring⟩
  obtain ⟨B, rfl⟩ : ∃ B, b = 1 + B := ⟨b - 1, by ring⟩
  obtain ⟨C, rfl⟩ : ∃ C, c = algebraMap k F α + C := ⟨c - algebraMap k F α, by ring⟩
  obtain ⟨D, rfl⟩ : ∃ D, d = algebraMap k F β + D := ⟨d - algebraMap k F β, by ring⟩
  simp only [add_sub_cancel_left] at ha hb hc hd ⊢
  -- squares and cubes
  have sq : ∀ {f : F} {n : ℤ}, Near ν n f → Near ν (n + n) (f ^ 2) := fun hf => by
    rw [pow_two]; exact Near.mul h hf hf
  have cu : ∀ {f : F} {n : ℤ}, Near ν n f → Near ν (n + n + n) (f ^ 3) := fun hf => by
    rw [pow_succ]; exact Near.mul h (sq hf) hf
  have h2 : (2 : k) ≠ 0 := two_ne_zero
  have h3 : (3 : k) ≠ 0 := three_ne_zero
  have t1 : A + B + C + D = 0 := by linear_combination e1 - r1
  have t2 : 2 * (A + B + algebraMap k F α * C + algebraMap k F β * D) = -(A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2) := by
    linear_combination e2 - r2
  have t3 : 3 * (A + B + algebraMap k F α ^ 2 * C + algebraMap k F β ^ 2 * D) =
      -(3 * (A ^ 2 + B ^ 2 + algebraMap k F α * C ^ 2 + algebraMap k F β * D ^ 2) +
        (A ^ 3 + B ^ 3 + C ^ 3 + D ^ 3)) := by
    linear_combination e3 - r3
  have q1 : Near ν 2 (A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2) :=
    Near.add h (Near.add h (Near.add h (sq ha) (sq hb)) (sq hc)) (sq hd)
  have q2 : Near ν 2 (3 * (A ^ 2 + B ^ 2 + algebraMap k F α * C ^ 2 + algebraMap k F β * D ^ 2) +
      (A ^ 3 + B ^ 3 + C ^ 3 + D ^ 3)) := by
    refine Near.add h ?_ (Near.mono (n := 3) (Near.add h (Near.add h (Near.add h (cu ha) (cu hb)) (cu hc)) (cu hd))
      (by norm_num))
    rw [← map_ofNat (algebraMap k F) 3]
    exact Near.const_mul h hk _ (Near.add h (Near.add h (Near.add h (sq ha) (sq hb))
      (Near.const_mul h hk _ (sq hc))) (Near.const_mul h hk _ (sq hd)))
  have hC : Near ν 2 C := by
    refine Near.of_const_mul h hk (c := 6 * ((α - 1) * (α - β)))
      (mul_ne_zero (by norm_num) (mul_ne_zero (sub_ne_zero.2 hα) (sub_ne_zero.2 hαβ))) ?_
    have : algebraMap k F (6 * ((α - 1) * (α - β))) * C =
        algebraMap k F (-2) * (3 * (A ^ 2 + B ^ 2 + algebraMap k F α * C ^ 2 + algebraMap k F β * D ^ 2) +
          (A ^ 3 + B ^ 3 + C ^ 3 + D ^ 3)) +
        algebraMap k F (3 * (β + 1)) * (A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2) := by
      simp only [map_mul, map_sub, map_add, map_one, map_ofNat, map_neg]
      linear_combination 2 * t3 - 3 * (algebraMap k F β + 1) * t2 + 6 * algebraMap k F β * t1
    rw [this]
    exact Near.add h (Near.const_mul h hk _ q2) (Near.const_mul h hk _ q1)
  have hD : Near ν 2 D := by
    refine Near.of_const_mul h hk (c := 6 * ((β - 1) * (β - α)))
      (mul_ne_zero (by norm_num) (mul_ne_zero (sub_ne_zero.2 hβ) (sub_ne_zero.2 hαβ.symm))) ?_
    have : algebraMap k F (6 * ((β - 1) * (β - α))) * D =
        algebraMap k F (-2) * (3 * (A ^ 2 + B ^ 2 + algebraMap k F α * C ^ 2 + algebraMap k F β * D ^ 2) +
          (A ^ 3 + B ^ 3 + C ^ 3 + D ^ 3)) +
        algebraMap k F (3 * (α + 1)) * (A ^ 2 + B ^ 2 + C ^ 2 + D ^ 2) := by
      simp only [map_mul, map_sub, map_add, map_one, map_ofNat, map_neg]
      linear_combination 2 * t3 - 3 * (algebraMap k F α + 1) * t2 + 6 * algebraMap k F α * t1
    rw [this]
    exact Near.add h (Near.const_mul h hk _ q2) (Near.const_mul h hk _ q1)
  refine ⟨hC, hD, ?_⟩
  have hAB : Near ν 2 (A + B) := by
    rw [show A + B = -(C + D) by linear_combination t1]
    exact Near.neg h (Near.add h hC hD)
  have hcub : Near ν 4 (A ^ 3 + B ^ 3) := by
    rw [show A ^ 3 + B ^ 3 = (A + B) * (A ^ 2 - A * B + B ^ 2) by ring]
    exact Near.mul (n := 2) (m := 2) h hAB (Near.add h (Near.sub h (sq ha) (Near.mul h ha hb)) (sq hb))
  refine Near.of_const_mul h hk h3 ?_
  have : algebraMap k F 3 * ((algebraMap k F α - 1) ^ 2 * (algebraMap k F α + C) +
      (algebraMap k F β - 1) ^ 2 * (algebraMap k F β + D) + (algebraMap k F γ - 1) ^ 2 * algebraMap k F γ) =
      algebraMap k F (-3 * (α - 1)) * C ^ 2 + algebraMap k F (-3 * (β - 1)) * D ^ 2 -
        (A ^ 3 + B ^ 3) - C ^ 3 - D ^ 3 := by
    simp only [map_mul, map_sub, map_one, map_ofNat, map_neg]
    linear_combination t3 - 3 * t2 + 3 * t1 + 3 * r3 - 6 * r2 + 3 * r1
  rw [this]
  exact Near.sub h (Near.sub h (Near.sub h (Near.add h (Near.const_mul h hk _ (sq hC)) (Near.const_mul h hk _ (sq hD)))
    hcub) (Near.mono (cu hC) (by norm_num))) (Near.mono (cu hD) (by norm_num))

/-- **The contact at a Weierstrass point.** -/
theorem contact_orders {α β γ : k} (hR : IsRoots 1 α β γ) {z : Fin 5 → F} (hB : OnBring z)
    (hP : HasPoint ν z (doublePoint 1 α β γ)) : ∃ y : F, y ≠ 0 ∧
      (∀ i, Near ν 1 (z i / y - algebraMap k F (doublePoint 1 α β γ i))) ∧
      Near ν 2 (z 2 / y - algebraMap k F α) ∧ Near ν 2 (z 3 / y - algebraMap k F β) ∧
      z 4 / y = algebraMap k F γ ∧
      Near ν 4 ((algebraMap k F ((α - 1) ^ 2) * z 2 + algebraMap k F ((β - 1) ^ 2) * z 3 +
        algebraMap k F ((γ - 1) ^ 2) * z 4) / y) := by
  obtain ⟨-, -, -, -, -, -, -, -, hγ⟩ := roots_ne hR
  obtain ⟨y₀, hy₀, hv⟩ := hP
  have hγ' : algebraMap k F γ ≠ 0 := (_root_.map_ne_zero _).2 hγ
  have h4 : Near ν 1 (z 4 / y₀ - algebraMap k F γ) := hv 4
  have hz4 : z 4 ≠ 0 := by
    intro h0
    rw [h0, zero_div, zero_sub, ← map_neg] at h4
    exact hγ (neg_eq_zero.1 (Near.const_eq_zero h hk h4))
  have hu : Near ν 1 (algebraMap k F γ * (z 4 / y₀)⁻¹ - 1) := by
    have h1 := Near.mul_value h hk (.inl (sub_self (algebraMap k F γ))) (Near.inv_value h hk hγ h4)
    rwa [mul_inv_cancel₀ hγ, map_one] at h1
  have hv' : ∀ i, Near ν 1 (z i / (z 4 / algebraMap k F γ) - algebraMap k F (doublePoint 1 α β γ i)) := by
    intro i
    have h1 := Near.mul_value h hk (hv i) (d := 1) (by rwa [map_one])
    rw [mul_one] at h1
    have e : z i / (z 4 / algebraMap k F γ) = z i / y₀ * (algebraMap k F γ * (z 4 / y₀)⁻¹) := by
      rw [inv_div, div_div_eq_mul_div, div_mul_eq_mul_div, div_eq_div_iff hz4 hy₀, mul_assoc, mul_assoc, mul_assoc,
        div_mul_cancel₀ _ hz4]
    rwa [e]
  have hy : z 4 / algebraMap k F γ ≠ 0 := div_ne_zero hz4 hγ'
  have h44 : z 4 / (z 4 / algebraMap k F γ) = algebraMap k F γ := div_div_cancel₀ hz4
  obtain ⟨e1, e2, e3⟩ := hB
  rw [Fin.sum_univ_five] at e1 e2 e3
  set y := z 4 / algebraMap k F γ with hydef
  have f1 : z 0 / y + z 1 / y + z 2 / y + z 3 / y + algebraMap k F γ = 0 := by
    rw [← h44, ← add_div, ← add_div, ← add_div, ← add_div, e1, zero_div]
  have f2 : (z 0 / y) ^ 2 + (z 1 / y) ^ 2 + (z 2 / y) ^ 2 + (z 3 / y) ^ 2 + algebraMap k F γ ^ 2 = 0 := by
    simp only [← h44, div_pow, ← add_div]; rw [e2, zero_div]
  have f3 : (z 0 / y) ^ 3 + (z 1 / y) ^ 3 + (z 2 / y) ^ 3 + (z 3 / y) ^ 3 + algebraMap k F γ ^ 3 = 0 := by
    simp only [← h44, div_pow, ← add_div]; rw [e3, zero_div]
  obtain ⟨g1, g2, g3⟩ := contact_affine h hk hR (by simpa [doublePoint] using hv' 0)
    (by simpa [doublePoint] using hv' 1) (hv' 2) (hv' 3) f1 f2 f3
  refine ⟨y, hy, hv', g1, g2, h44, ?_⟩
  rw [← h44] at g3
  rwa [add_div, add_div, mul_div_assoc, mul_div_assoc, mul_div_assoc]

end RiemannRoch
