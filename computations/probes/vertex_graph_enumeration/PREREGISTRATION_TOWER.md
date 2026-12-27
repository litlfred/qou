# Owner idea A, tower vertex: preregistration (2026-12-13, written before `tower_vertex.py` ran)

Owner, verbatim (12:17Z): *"A. Braid as a graph. Tower associated to it when it goes through. A particle interaction."*

Reading tested (a Reading, not a definition the corpus has): a boson carried by a two-strand braid
b = σ^k (W: k = 4, Z: k = 6, H: k = 8; T(2,k)) "goes through" a fermion word f ∈ H_n in one of two placements:

- **T1, new strand**: f ∈ H_n is included in H_{n+1} (tower inclusion), b is placed on strands (n−1, n),
  and the result is returned to H_n by the Markov conditional expectation E_n (E_n(x σ_n y) = z·x y, E_n(x) = x for x, y ∈ H_n).
- **T2, overlap**: b is placed on two strands already used by f, v = f·σ_i^k ∈ H_n.
- **T3 (sibling's D)**: the Jucys–Murphy step J = σ_n σ_{n−1}…σ_1²…σ_n (new strand round the old ones), at n = 2: J₂ = s1 s0² s1; also E₂(J₂).

Inputs: symbolic h = q − q⁻¹ and z (Markov parameter, left symbolic, so no convention C/D choice enters).
Fermions: electron σ₀σ₁σ₀ ∈ H₃; photon chiral letter V = σ₀σ₁⁻¹; a bare strand (identity) for ν/up.
Exact sympy arithmetic only. No measured value.

Predictions, fixed now:
- P-A1 (T1): E_n(f·σ_n^k) = τ_k·f with τ_k = a_k z + a_{k−1}, a_k the continuant (a₀ = 0, a₁ = 1, a_{k+1} = h a_k + a_{k−1}).
  So T1 is **diagonal**: no new vertex word and no class change, for every k.
- P-A2 (T2): f·σ_i^k = a_k·(f σ_i) + a_{k−1}·f: an off-diagonal part (class changed by one transposition) with weight a_k.
- P-A3: W, Z, H differ only through (a_k, a_{k−1}); the set of basis classes reached does not depend on k (for k ≥ 2).

Falsifiers: any k for which T1 is not a scalar multiple of f; any k for which T2 reaches a class set different from k = 4.
What would count as "the tower gives f f′ W but not f f Z": a placement that changes class for k = 4 and not for k = 6. Predicted: none exists, since k enters only via coefficients.
