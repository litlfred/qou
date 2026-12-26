# Results: the braided Fock space of slot levels (N18)

Preregistration: `PREREGISTRATION.md`, commit 8083f4be85, pushed before the first run.
Raw output: `n18-braided-fock-levels.raw.json`. Exact rationals; runs in about 3 s.

| ℓ (levels = ℓ + 1) | dim Λ^k_σ V_ℓ, k = 0, 1, … | classical C(ℓ+1, k) | K-character = ∏(1 + x K_m)? |
|---|---|---|---|
| 0 | 1, 1 | 1, 1 | yes |
| 1 | 1, 2, 1 | 1, 2, 1 | yes |
| 2 | 1, 3, 3, 1 | 1, 3, 3, 1 | yes |
| 3 | 1, 4, 6, 0, 0 | 1, 4, 6, 4, 1 | no |
| 4 | 1, 5, 10, 3, 0, 0 | 1, 5, 10, 10, 5, 1 | no |

Identical at q = 2 and q = 3.

| Prediction | Outcome |
|---|---|
| P1. ℓ ≤ 2: Hilbert series (1 + t)^{ℓ+1}, character = joint factor | **holds** |
| P2. ℓ = 3, 4: Λ⁴_σ = 0, character differs from the joint factor from degree 4 | **holds, and earlier than predicted:** Λ³_σ V₃ = 0, and Λ³_σ V₄ has dimension 3 (K-weights −2, 0, 2) instead of 10 |
| P3. dim Λ²_σ = C(ℓ+1, 2) for every ℓ | **holds** (with the classical K-weights) |
| P4. same at q = 2 and q = 3 | **holds** |

## What this says about N18

`MathlibExt/SlotFockTrace.lean` proves that the exclusion Fock trace Σ_{S ⊆ levels} ∏_{m∈S} x K_m equals
the joint factor ∏_m (1 + x K_m) and is multiplicative over every splitting of the levels. So once the
slot cost is a logarithmic function of that trace, additivity over levels is a theorem. That sum over all
subsets of levels is the character of the exclusion algebra in which every set of distinct levels is a
basis state. This probe shows that this is not automatic. When the levels are the weight lines of one
simple U_q(sl2)-module and they exchange by that module's own braiding, the exclusion algebra
Λ_σ = T(V)/⟨S²_σ⟩ has the subset basis only for at most three levels. From four levels on, states with
three or more occupied levels are missing, and the braided Fock character is no longer ∏ (1 + x K_m).

So the slot clause of N18 contains a definite algebraic premise. The levels must be independent in
the sense that distinct levels exchange by a scalar flip: a diagonal braiding between them, which gives
the subset basis. This is what "the cost of a set of levels is one function of their joint factor" uses.
The premise is not supplied by the braiding of the module the levels belong to.

## The Verma case (addendum, preregistered in commit 1d8602980f before it ran)

The paper's slot levels are the weights K_m = q^{−(2m+1)} of the Verma module M(−1), which is simple and
infinite. `n18_verma_fock_probe.py` computes Λ_σ(M(−1)) by degree k and depth d (the sum of the level
indices), exactly for every depth up to N = 12; output in `n18-verma-fock.raw.json`, 13 s.

| k | braided dim by depth d = 0..12 | classical (k-sets of distinct levels) |
|---|---|---|
| 2 | 0 1 1 2 2 3 3 4 4 5 5 6 6 | the same |
| 3 | all 0 | 0 0 0 1 1 2 3 4 5 7 8 10 12 |
| 4 | all 0 | 0 0 0 0 0 0 1 1 2 3 5 6 9 |

The same at q = 2 and q = 3. **P5 holds; P6 holds and is stronger than predicted:** up to depth 12,
Λ³_σ and Λ⁴_σ of the Verma slot vanish. With the module's own braiding, the braided exclusion algebra
of the slot allows at most two occupied levels, while the joint factor ∏ (1 + x K_m) counts every set.
So on the paper's own slot the factorisation needs a diagonal braiding between levels. The module
braiding does not give it.

## Scope

- Finite simple modules V_ℓ for ℓ ≤ 4, and the Verma module M(−1) to depth 12. That Λ³_σ(M(−1))
  vanishes at every depth is observed to depth 12, not proved.
- Λ_σ is the quadratic exclusion algebra of Berenstein and Zwicknagl. Its vanishing in degree ≥ 4 for
  ℓ ≥ 3 is their Main Theorem 2.34 (arXiv:math/0504155). The degree-3 dimensions (0 and 3) are new
  here as computed numbers, not claimed as new mathematics.
- No measured value enters. Nothing is wired.

## Toward every depth: a reduction, and what blocks a proof

Not a proof. Let V = M(λ) with λ generic (λ = −1 here), and V* its graded dual. Degree by degree and
weight by weight, Λ³_σ V = T³ / (S²_σ ⊗ V + V ⊗ S²_σ) is dual to the annihilator
(S²_σ ⊗ V + V ⊗ S²_σ)^⊥ = Λ²_σ V* ⊗ V* ∩ V* ⊗ Λ²_σ V*, because the pairing of the components of
V ⊗ V with those of V* ⊗ V* is diagonal in j. So Λ³_σ = 0 exactly when this intersection is zero.

The intersection is a submodule of a module whose weights are bounded on one side and whose weight
spaces are finite, so if it is nonzero it contains an extremal (singular) vector. At the weight
3λ − 2n, the extremal vectors of V^{⊗3} form a space of dimension n + 1 (generic λ: the triple tensor
product is ⊕_{j,i ≥ 0} of Verma modules of weight 3λ − 2j − 2i). Coupling the first two factors first,
the extremal vectors of Λ²_σ ⊗ V are the basis vectors whose first coupling j is odd: ⌊(n+1)/2⌋ of
them. Coupling the last two first, the extremal vectors of V ⊗ Λ²_σ are those with odd j′, again
⌊(n+1)/2⌋. The two bases are related by the q-6j (q-Racah) recoupling matrix R_n of Verma modules.
So the intersection at weight 3λ − 2n is zero exactly when the block of R_n with rows j′ even and
columns j odd has full column rank ⌊(n+1)/2⌋. For odd n the two subspaces have complementary
dimensions, so they must be exactly transverse.

This probe checks that rank condition, in effect, for every n ≤ 12 at q = 2 and q = 3. A proof at
every depth needs that full-rank statement for every n, for these blocks of the Verma q-Racah
matrix. I did not find it in closed form in the literature checked so far, and I
have not proved it. That is what blocks a proof at every depth.

## Extension after the preregistered run (2026-12-26 13:3xZ)

`n18_verma_deep_extension.py` (not preregistered; it extends the recorded-without-prediction item of
P6). Degree 3 only, exact:

| module | depth checked | dim Λ³_σ at every depth |
|---|---|---|
| M(−1), q = 2 | 0..18 | 0 |
| M(λ), q^λ = 5, q = 2 | 0..14 | 0 |
| M(λ), q^λ = 7/2, q = 3 | 0..14 | 0 |

So the vanishing is not special to λ = −1. Since Λ_σ is quadratic, Λ³_σ = 0 at a depth range forces
Λ^k_σ = 0 for all k ≥ 3 in that range (Λ^k is spanned by products that contain a degree-3 factor).

**Why a proof at every depth is still blocked.** For these weights the triple product M^{⊗3} is a
direct sum of simple Verma modules, so the reduction above is exact: Λ³_σ = 0 at weight 3λ − 2n
exactly when the two subspaces A = (S²_σ ⊗ M) and B = (M ⊗ S²_σ) of the (n+1)-dimensional
multiplicity space span it. For odd n their dimensions add up to n + 1, so they must be complementary.
That is a full-rank statement about a block of the q-Racah recoupling matrix, for every n. The easy
degenerations do not decide it. At q = 1 the braiding is the signed flip and the totally antisymmetric
tensors lie outside A + B, so the rank drops. In the limits q^λ → ∞ or the crystal limit, the highest
weight vectors become v₀ ⊗ v_j and A + B again misses a large part. Rank can only drop at a
specialisation, so these limits give no lower bound. What is needed is the closed form of the Verma
q-6j block, or a different argument. I have not found one.
