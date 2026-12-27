import QOU.FluidDynamics.q_ns_block_haar_ibp
import CompactQuantumMetrics.OqSU2CartanPairingNondegenerate

/-!
# QOU.FluidDynamics.q_ns_block_pairing_nondegenerate — the block pairings are nondegenerate

Thread "Audit the q-Bessel special-function dictionary" (2026-11-27); bean `qou-q3dc`
(q-NS Part A). `q_ns_block_haar_ibp` pairs the weight block `B_s = (αγ)^s K[ζ]` with
`K[ζ] (βδ)^s` through the Haar state, `(a, b) ↦ h(a b)`, and integrates by parts there. Its
"Not established" list asked whether that pairing is nondegenerate. It is.

## Results (over a commutative ring `K`, `q : Kˣ`)

* `betaDelta_pow_mul_alphaGamma_pow_low`: `(βδ)^s (αγ)^s = W_s(ζ)`, where `ζ^s` is the lowest
  power in `W_s` and its coefficient is a unit. No hypothesis on `q`.
* `block_pairing_eq`: `h(P(ζ)(βδ)^s · (αγ)^s Q(ζ)) = h((P W_s Q)(ζ))`.
* `block_pairing_coeff_mem_left` and `_right`: if every pairing with `P` lies in an ideal `I`, so
  does every coefficient of `P`. Here every `1 − q^{2(m+1)}` is a unit (over a field: `q²` is
  not a root of unity).
* `block_pairing_nondegenerate_left` and `_right`: the case `I = 0`. The pairing
  `K[ζ](βδ)^s × (αγ)^s K[ζ] → K` is nondegenerate on both sides, for every `s`.

So each weight block pairing reduces to the Cartan form (`cartan_pairing_nondegenerate`)
with weight `W_s`. As the lowest coefficient of `W_s` is a unit, multiplying by `W_s` loses
nothing.

## Not established

* That `L` is self-adjoint for the block pairing in the sense needed for a per-block
  little q-Jacobi basis (the parameter `α = s` family). The integration by parts of #9714
  moves `X₊` and `X₋` across the pairing, not `L` itself.
* That this budget is the q-NS transport budget (bean `qou-pa7n`).

Everything is algebraic. No empirical value enters any proof. Sorry-free.
-/

namespace QOU.FluidDynamics.BlockLadder

open Polynomial QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2

variable {K : Type*} [CommRing K] (q : Kˣ)

local notation "qi" => (((q⁻¹ : Kˣ) : K))

/-- `P(ζ) αγ = αγ P'(ζ)` with `P'_k = q^{-2k} P_k`. -/
theorem ev_mul_alphaGamma_coeff (P : K[X]) :
    ∃ P' : K[X], ev q P * (α q * γ q) = (α q * γ q) * ev q P' ∧
      ∀ k, P'.coeff k = P.coeff k * (qi * qi) ^ k := by
  induction P using Polynomial.induction_on' with
  | add P₁ P₂ h₁ h₂ =>
    obtain ⟨Q₁, e₁, c₁⟩ := h₁; obtain ⟨Q₂, e₂, c₂⟩ := h₂
    exact ⟨Q₁ + Q₂, by rw [map_add, add_mul, e₁, e₂, map_add, mul_add],
      fun k => by rw [coeff_add, coeff_add, c₁, c₂, add_mul]⟩
  | monomial n c =>
    refine ⟨monomial n (c * (qi * qi) ^ n), ?_, fun k => ?_⟩
    · rw [ev_monomial, ev_monomial, smul_mul_assoc, zetaB_pow_alphaGamma, smul_smul,
        mul_smul_comm]
    · rw [coeff_monomial, coeff_monomial]
      split_ifs with h
      · rw [h]
      · rw [zero_mul]

/-- `(βδ)^n (αγ)^n = W_n(ζ)`, where the lowest power in `W_n` is `ζ^n`, with a unit coefficient. -/
theorem betaDelta_pow_mul_alphaGamma_pow_low (n : ℕ) :
    ∃ W : K[X], (∀ k < n, W.coeff k = 0) ∧ IsUnit (W.coeff n) ∧
      (β q * δ q) ^ n * (α q * γ q) ^ n = ev q W := by
  induction n with
  | zero => exact ⟨1, by simp, by simp, by rw [pow_zero, pow_zero, mul_one, map_one]⟩
  | succ n ih =>
    obtain ⟨P, h0, hn, hP⟩ := ih
    obtain ⟨P', hP', hc⟩ := ev_mul_alphaGamma_coeff q P
    have h0' : ∀ k < n, P'.coeff k = 0 := fun k hk => by rw [hc, h0 k hk, zero_mul]
    have hs : ∀ k, ((X + C qi * X ^ 2) * P').coeff (k + 1) =
        P'.coeff k + qi * (X * P').coeff k := fun k => by
      rw [show (X + C qi * X ^ 2) * P' = X * P' + C qi * (X * (X * P')) by ring, coeff_add,
        coeff_X_mul, coeff_C_mul, coeff_X_mul]
    have hX : ∀ k ≤ n, (X * P').coeff k = 0 := by
      intro k hk
      cases k with
      | zero => simp
      | succ k => rw [coeff_X_mul, h0' k (by omega)]
    refine ⟨(X + C qi * X ^ 2) * P', fun k hk => ?_, ?_, ?_⟩
    · cases k with
      | zero => simp [mul_coeff_zero]
      | succ k => rw [hs, h0' k (by omega), hX k (by omega), mul_zero, add_zero]
    · rw [hs, hX n le_rfl, mul_zero, add_zero, hc]
      exact hn.mul (((q⁻¹).isUnit.mul (q⁻¹).isUnit).pow n)
    · calc (β q * δ q) ^ (n + 1) * (α q * γ q) ^ (n + 1)
          = (β q * δ q) * ((β q * δ q) ^ n * (α q * γ q) ^ n) * (α q * γ q) := by
            rw [pow_succ', pow_succ]; simp only [mul_assoc]
        _ = (β q * δ q) * (α q * γ q) * ev q P' := by
            rw [hP, mul_assoc, hP', ← mul_assoc]
        _ = _ := by rw [betaDelta_alphaGamma_ev, map_mul]

/-- The block pairing is the Cartan form with weight `W_s`. -/
theorem block_pairing_eq (s : ℕ) (W : K[X]) (hW : (β q * δ q) ^ s * (α q * γ q) ^ s = ev q W)
    (P Q : K[X]) :
    ev q P * (β q * δ q) ^ s * ((α q * γ q) ^ s * ev q Q) = ev q (P * W) * ev q Q := by
  rw [map_mul, ← hW]; simp only [mul_assoc]

section Ideal

variable (hu : ∀ m : ℕ, IsUnit (1 - ((q : K) * q) ^ (m + 1)))
include hu

/-- If the pairings of `P` with every `Q` lie in an ideal, so do the coefficients of `P`. -/
theorem block_pairing_coeff_mem_left (I : Ideal K) (s : ℕ) (P : K[X])
    (h : ∀ Q : K[X], haarState q (ev q P * (β q * δ q) ^ s * ((α q * γ q) ^ s * ev q Q)) ∈ I)
    (j : ℕ) : P.coeff j ∈ I := by
  obtain ⟨W, h0, hs, hW⟩ := betaDelta_pow_mul_alphaGamma_pow_low q s
  refine coeff_mem_of_mul_mem I h0 hs (coeff_mem_of_haarState_mem q hu I (P * W) fun i => ?_) j
  have := h (X ^ i)
  rw [block_pairing_eq q s W hW] at this
  simpa [ev, map_pow] using this

/-- If the pairings of every `P` with `Q` lie in an ideal, so do the coefficients of `Q`. -/
theorem block_pairing_coeff_mem_right (I : Ideal K) (s : ℕ) (Q : K[X])
    (h : ∀ P : K[X], haarState q (ev q P * (β q * δ q) ^ s * ((α q * γ q) ^ s * ev q Q)) ∈ I)
    (j : ℕ) : Q.coeff j ∈ I := by
  obtain ⟨W, -, -, hW⟩ := betaDelta_pow_mul_alphaGamma_pow_low q s
  refine block_pairing_coeff_mem_left q hu I s Q (fun P => ?_) j
  have := h P
  rw [block_pairing_eq q s W hW, ← map_mul] at this ⊢
  rwa [show Q * W * P = P * W * Q by ring]

/-- **Nondegenerate on the left.** -/
theorem block_pairing_nondegenerate_left (s : ℕ) (P : K[X])
    (h : ∀ Q : K[X], haarState q (ev q P * (β q * δ q) ^ s * ((α q * γ q) ^ s * ev q Q)) = 0) :
    P = 0 :=
  Polynomial.ext fun j => block_pairing_coeff_mem_left q hu ⊥ s P h j

/-- **Nondegenerate on the right.** -/
theorem block_pairing_nondegenerate_right (s : ℕ) (Q : K[X])
    (h : ∀ P : K[X], haarState q (ev q P * (β q * δ q) ^ s * ((α q * γ q) ^ s * ev q Q)) = 0) :
    Q = 0 :=
  Polynomial.ext fun j => block_pairing_coeff_mem_right q hu ⊥ s Q h j

end Ideal

end QOU.FluidDynamics.BlockLadder
