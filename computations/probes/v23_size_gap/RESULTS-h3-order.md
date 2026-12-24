# Why the V(2)³ isospin gap starts at order h³

Owner card 2026-12-15 ("Derive why the gap starts at h³"). Issue #14487. Exact check: `s1b_h3_order.py`, with output in `s1b-h3-order.result.json`. Lean: `QOU/Nuclear/V23GapOrder.lean`.

Write ε = q − q⁻¹ and h = q − 1, so ε = 2h + O(h²). Let a = σ₂ and b = σ₃ be the two generators of the bond letter V = V(2) = σ₂σ₃⁻¹. They span a copy of the Hecke algebra H₃(q), with T_s² = εT_s + 1 and hence T_s⁻¹ = T_s − ε.

## Step 1: V³ in the T_w basis (Derived; Lean `V_cubed`)

  V³ = 1 + ε²(T_ab − T_ba) + ε³(T_b − T_a) + ε⁴(T_ab − 1) − ε⁵T_a.

At q = 1 the letter V becomes the 3-cycle c = s₂s₃, and c³ = 1. The identity says more than that:

- the ε¹ term is absent;
- the ε² term is T_ab − T_ba, which at q = 1 is c − c⁻¹, a 3-cycle minus its inverse.

The Lean file proves this over any commutative ring. It models H₃ by its right regular action on the basis (1, a, b, ab, ba, aba), and it checks the quadratic and braid relations of that action, so the identity is a statement about the Hecke algebra. The script checks the same identity on the probe's 64 × 64 matrices (check A).

## Step 2: the channel ratios (Derived; exact check B)

Write G_T = Π_T P_A P_B F and Φ_T(Y) = tr(G_T Y)/tr(G_T). Then

  r_T − 1 = ε²Φ_T(T_ab − T_ba) + ε³Φ_T(T_b − T_a) + ε⁴Φ_T(T_ab − 1) − ε⁵Φ_T(T_a)

holds exactly over ℚ(q), for T = 0 and T = 1.

## Step 3: the ε² term cancels at q = 1 (Derived; exact check C)

At q = 1 the following all hold:

- the frame F = V(0)³V(3)³ is 1;
- the projectors Π_T, P_A and P_B are symmetric matrices that commute with each other;
- the trace is the ordinary trace on (ℂ²)^⊗6.

Transposing inverts a permutation, so Φ_T(c⁻¹) = Φ_T(c) at q = 1. Hence Φ_T(T_ab − T_ba) vanishes at q = 1. The exact check gives more: Φ_T(T_ab − T_ba) = O(h²), at 4h² for T = 0 and −(4/3)h² for T = 1. So the ε² term contributes only at order h⁴.

## Step 4: the leading coefficient is a classical exchange expectation (Derived)

From steps 2 and 3,

  r_T − 1 = ε³ Φ_T(s₃₄ − s₂₃)|_{q=1} + O(h⁴),  with Φ_T(s₃₄) = 0 and Φ_T(s₂₃) = 1/3 (T = 0), 5/9 (T = 1).

Here s₂₃ swaps strand 2 of one nucleon with strand 3 of the other. At q = 1 it is the Dirac exchange operator (1 + σ₂·σ₃)/2.

So w_T = −ln r_T = ε³Φ_T(s₂₃) + O(h⁴), and

  Δw = w₁ − w₀ = ε³ (5/9 − 1/3) = (2/9) ε³ = (16/9) h³ + O(h⁴).

This agrees with S1 and with the 2026-12-04 audit's 2h³/9, where that audit's h is q − q⁻¹.

## Reading

The gap is suppressed to order h³ for three reasons:

- V(2)³ is the identity at q = 1, because the 3-cycle cubed is trivial.
- Its order-ε² part is antisymmetric under inversion, so the q = 1 trace cannot see it.
- The first surviving term is ε³ times a classical exchange expectation.

So any bond letter of the form V(s)³ under an inversion-symmetric q = 1 functional starts at order h³. Steps 1 and 3 apply to every such letter. The coefficient 2/9 is specific to this frame and these projectors.

Lean: `QOU/Nuclear/V23GapOrder.lean` proves step 1 over any commutative ring (`V_cubed`, `V_cubed_sub_one`, together with the quadratic and braid relations of the model). It also proves the factorisation and leading coefficient (`gapNum_eq`, `nine_gapLead_one`) and the Bernstein positivity certificates (`*_bernstein`, `*_pos`, with integer coefficients and no fractions). `QOU/Transcendental/Nuclear/V23GapOrder.lean` proves the bound 16(q−1)³ ≤ 9 log ρ and log ρ ≤ 4(q−1)³ on (1, 111/100] (`gap_log_bounds`). Axioms are propext, Classical.choice and Quot.sound. Steps 2 to 4 are exact computer checks over ℚ(q). The 64-dimensional trace itself is not formalised.
