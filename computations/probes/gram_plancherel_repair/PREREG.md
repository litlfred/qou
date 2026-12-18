# Preregistration: repaired Gram–Plancherel formula, exact test

Written 2026-12-15, before the probe first ran. Owner card 18:29:24Z, option "Restate on 3 strands, integer exponents" (thread "Fix false or vacuous braid conjectures"; `docs/coordination/owner-rulings.md`).

## Object under test

`kappa(q) = det G_cl / det G_q`, exactly as `computations/meson_em_sinh_closed_form.py::_alpha_em_inv_derived` builds it. Every entry is π² times an element of Q(q), so `kappa ∈ Q(q)` once π⁴ cancels. For q > 1 the sign inside the absolute value is fixed, and the entry is squared in any case.

## Repaired formula

The conventions below are fixed in advance.

1. **Common algebra.** Both braids go to H₃(q), with σ² = (q − q⁻¹)σ + 1. T(2,9) becomes σ₁⁹σ₂, its positive Markov stabilisation, so the closure is unchanged. T(3,5) is (σ₁σ₂)⁵.
2. **Integer exponents.** e_λ = χ_λ(β_s)|_{q=1} · χ_λ(β_w)|_{q=1}, using S₃ characters. Both braids map to 3-cycles in S₃, so e = (1, 1, 1) for λ = (3), (2,1), (1,1,1).
3. **dim / dim_q.** dim V_λ = f^λ, the dimension of the Specht module, which is (1, 2, 1). dim_q V_λ = D_λ(q), the generic degree, which is the Plancherel weight of the canonical trace τ(T_w) = δ_{w,e}. It is normalised so that τ = Σ_λ D_λ χ_λ / P(q) with P(q) = Σ_w q^{2ℓ(w)} = q³[3]_q!. Equivalently D_λ = P(q)/c_λ for the Schur element c_λ = Σ_w χ_λ(T_w)χ_λ(T_{w⁻¹})/f^λ, which gives D_(3) = 1 and D_λ(1) = f^λ. This is the reading the block's name ("Plancherel ratio") points to, and it is defined for every λ ⊢ 3. The sl₂ quantum dimension is not used, because it vanishes for (1,1,1).
4. **Factor.** [n]_q!/n! with n = 3.

kappa'(q) = Π_λ [ (f^λ / D_λ(q)) · ([3]_q!/3!) ]^{e_λ}.

## Test and outcomes

The test is exact equality kappa(q) = kappa'(q) in Q(q), checked with sympy by cancelling the difference. Three outcomes are possible:

- **PASS:** the difference is identically 0.
- **FAIL:** the difference is not 0. The probe also reports the order of agreement at q = 1 (the first non-zero Taylor coefficient in q − 1). This is diagnostic only and does not decide the verdict.

No measured value is used, and nothing is fitted. q₀ is not used.
