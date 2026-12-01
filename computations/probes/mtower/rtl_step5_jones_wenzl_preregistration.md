# R-TL step (5) pre-registration — Jones–Wenzl idempotents (abstract TL algebra), Lean

2026-12-01, before the Lean. F20 (coordinator), relaying the owner front *"prove R-TL as a
theorem"*: *"the next open item is step (5): Jones–Wenzl idempotents in the library ρ picture
(pₖ via the Wenzl recursion, pₖ² = pₖ, U_i pₖ = 0) at generic q, as the base for the Karoubi step."*

## Scope (fixed now)

F20's step 2b (ρ satisfies the TL relations for all n) is not on main. So JW is proved ABSTRACTLY,
in any 𝕜-algebra A with elements e : ℕ → A satisfying the TL relations:
- eᵢ² = δ·eᵢ;
- eᵢeᵢ₊₁eᵢ = eᵢ and eᵢ₊₁eᵢeᵢ₊₁ = eᵢ₊₁;
- eᵢeⱼ = eⱼeᵢ for |i − j| ≥ 2.

Once 2b lands, the theorem instantiates to the library ρ (A = matrices, eᵢ = ρ(Uᵢ)) in one step.

Chebyshev numbers: Δ₀ = 1, Δ₁ = δ, Δₖ₊₂ = δΔₖ₊₁ − Δₖ. Then Δₖ = (−1)^k [k+1]_q for δ = −[2]_q.
Genericity hypothesis: Δₖ ≠ 0 for k ≤ N.

Recursion (p_k on strands 1..k, built from e₁..e_{k−1}):
p₀ = p₁ = 1, p_{k+1} = p_k − (Δ_{k−1}/Δ_k)·p_k e_k p_k.

## Claims (k ≤ N + 1), joint induction

- (A) p_k² = p_k.
- (B) eᵢp_k = 0 = p_k eᵢ for 1 ≤ i < k.
- (C) p_k commutes with e_j for j ≥ k + 1.
- (D) e_k p_k e_k = (Δ_k/Δ_{k−1})·p_{k−1} e_k.
- (E) p_{k−1} p_k = p_k = p_k p_{k−1}.

Decision rule: PROVEN if sorry-free with standard axioms (lean -o in the library tree). If (D)'s
index bookkeeping fails, report a named gap.
