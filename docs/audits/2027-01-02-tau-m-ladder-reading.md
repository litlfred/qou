# `conj:tau-M-asymptotic-rep-theory`: what the left side can mean

Thread "Drain the open-conjectures milestones", 2027-01-02. This note is on a branch and changes no page.

## The gap

The conjecture asserts a factorisation
tr_M^{V_λ}(β) = Tr ρ_λ(β) · cos(α_λ − b_λħ_q²/2) · ∏_{k≥2}(1 + c_k^{(λ)} u_λ^k), with u_λ = b_λħ_q².

Its left side, "the Markov-traced character at single wrap" on V_λ, is not defined on the page, in the interpretation block, or in the Lean file. The Lean file records four input classes and no statement of the factorisation. The angle α_λ, "the single-wrap eigenphase on V_λ", is not defined either.

## The natural reading

Let tr be the Ocneanu trace on H_n(q): tr(x g_n) = z tr(x), tr(1) = 1. For generic q the algebra is split semisimple. Every trace on a split semisimple algebra is a linear combination of the irreducible characters, so

  tr = Σ_λ w_λ χ_λ,

with Markov weights w_λ(q, z) that do not depend on β (Jones, *Hecke algebra representations of braid groups and link polynomials*, Ann. Math. 126 (1987)). Read tr_M^{V_λ}(β) as the λ-component w_λ χ_λ(β). Then

  F_λ(β) = tr_M^{V_λ}(β) / Tr ρ_λ(β) = w_λ  for every β with χ_λ(β) ≠ 0.

For H_3, with g² = (q − 1)g + q, solving tr(1) = 1, tr(g₁) = z and tr(g₁g₂) = z² on the three characters gives:

- w_(3) = (z + 1)(qz + z + 1) / ((q + 1)(q² + q + 1))
- w_(2,1) = (q − z)(z + 1) / (q² + q + 1)
- w_(1,1,1) = (z − q)(qz + z − q²) / ((q + 1)(q² + q + 1))

## Consequences

1. **The ratio does not depend on the braid.** So the envelope cos(α_λ − b_λħ_q²/2) can depend on β only if α_λ does not. As a statement about β, the "ladder" has no content.
2. **The two rows marked proved are false in this reading.**
   - At q = 1 the page says F_λ = 1. But w_(3)(1, z) = (z + 1)(2z + 1)/6, which is 1 only at z = 1 or z = −5/2.
   - For the 1-dimensional representations the page says F_λ ≡ 1. But w_(3) is not 1 for generic (q, z).
   - Both rows hold only under some other normalisation, and the page does not state one.
3. **What a precise conjecture would say.** With this reading, the statement becomes an identity between the rational function w_λ(q, z) and the ladder ∏(1 + c_k u_λ^k) in u_λ = b_λħ_q², where b_λ involves √(q⁴ + q² + 1). It would first have to say which z is meant.

## Options

- Restate with the Ocneanu reading. F_λ = w_λ is then proved, the two rows are corrected, and the ladder becomes an identity in (q, z) to test.
- Make it a remark, because as written its left side is undefined.

## Testing the restated ladder (after the owner's card of 22:04Z, "Restate with the Ocneanu trace")

In the Ocneanu reading the identity to test is

  w_λ(q, z) = cos(α_λ − u_λ/2) · ∏_{k≥2}(1 + c_k u_λ^k),  u_λ = b_λ ħ_q²,

with z held fixed and α_λ fixed by q = 1. Near q = 1, u_λ = O((q − 1)²). So the right side is a power series in u_λ.

- **The one-dimensional λ.** Here b_λ = 0, so the right side is constant in q. But w_(3) = 1 for all q only at z = q: then w_(3) ≡ 1, and w_(2,1) ≡ w_(1,1,1) ≡ 0 (the trivial character). Asking both 1-dimensional weights to be constant has no other solution among the roots checked at w_(3) ∈ {1/2, 1/3, 1}.
- **λ = (2,1), first order.** At first order dw_(2,1)/dq at q = 1 equals z(z + 1)/3. The right side has no linear term in q − 1. So the identity fails unless z ∈ {0, −1}.
- **λ = (2,1), z = −1.** Here w_(2,1) ≡ 0, the degenerate case.
- **λ = (2,1), z = 0.** With t = q − 1, w = 1/3 − t²/9 + t³/9 − …, while u = (√3/2)t² − √3 t³ + …. A series in u needs w₃/w₂ = u₃/u₂. The left ratio is −1 and the right is −2, so w is not a function of u even to third order.

**Verdict.** For n = 3 the precise ladder fails for every z except z = −1, where the (2,1) weight vanishes identically. This is exact symbolic arithmetic (sympy), not yet in Lean.
