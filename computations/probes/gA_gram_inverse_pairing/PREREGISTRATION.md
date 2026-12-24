# g_A as a Gram-inverse dual pairing on H_3(q) (issue #12598; nine-gap lead 1C; bean qou-jbnv)

Written and committed before any number is computed. Scope (a) diagnostic; nothing is wired, no content block or scored cell changes.

## Question
Does the Gram-inverse dual pairing of the axial (sign, -q^-1) channel against the vector (trivial, +q) channel on the Hecke algebra H_3(q), with the convention-D Markov trace form, give an axial coupling that differs from the 5/3 quark-model form, at O(hbar) rather than O(h^2)?

## Objects (all from the corpus, none chosen against a target)
- H_3(q), NF basis {γ, σ0, σ1, σ0σ1, σ1σ0, σ0σ1σ0}, quadratic relation σ^2 = hσ + 1, h = q - 1/q (`tools/pyhecke/python/pyhecke/gram.py`).
- Convention-D Markov trace, z = q^3/(q^2+1); trace form G_ij = tr_M(b_i b_j). G is singular, rank 5, radical spanned by the sign character (`computations/probes/gram_radical_exact_probe.py`).
- Pairing rows: χ_V(b) = q^len(b), χ_A(b) = (-1/q)^len(b).
- Master formula of `ident:confinement-frobenius-reciprocity`: <O>_T = u_A^T (G^-1)|_A χ_O|_A; g_A = |<O_A>| / |<O_V>|.

## Readings, fixed now
- R1 (corpus as implemented): A = LP-active set of the proton operator-selection LP, as recorded in `computations/borromean-axial-coupling.witness.json` (A = {γ}), u = shadow prices.
- R2 (full basis, Moore-Penrose, u = e_γ).
- R3 (full basis, Moore-Penrose, u = tr_M row).
- R4 (decoy census, look-elsewhere): every non-empty subset A of the 6 basis words with det G_A ≠ 0, with u = e_γ|_A when γ ∈ A and u = tr_M|_A otherwise, both conventions reported. Reported as a distribution only. Because it is a scan of up to 63 subsets x 2 weights, a hit in any window is not evidence.

## Predictions written before computing
- R1 = 1 for every q (both characters are 1 on γ).
- R2 = R3 = 0 for every q (χ_A spans the radical; the pseudo-inverse annihilates it).

## Pass criterion (comparison side only)
A reading counts as a positive lead only if it is R1, R2 or R3 and lands within 1 % of PDG 2024 λ = 1.2754 or within the FLAG 2024 band 1.246 ± 0.028. R4 cannot pass. If R1-R3 all fail, record a scope-(a) negative for lead 1C.

## Precision
sympy exact in q for R1-R3 identities; mpmath at 80 dps at the proton pin q0 for all numbers. No float64.

## Literature
- Jones, "Hecke algebra representations of braid groups and link polynomials", Ann. Math. 126 (1987): the Ocneanu trace and its weights.
- Wenzl, "Hecke algebras of type A_n and subfactors", Invent. Math. 92 (1988): positivity and radicals of Markov trace forms.
- Bég, Lee, Pais, PRL 13 (1964) 514: SU(6) value g_A = 5/3.
- FLAG Review 2024 (g_A lattice average) and PDG 2024 (λ): comparison values only.
