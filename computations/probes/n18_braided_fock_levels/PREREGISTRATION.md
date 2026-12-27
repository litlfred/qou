# Preregistration: does the slot's joint factor match the braided Fock space of its levels? (N18)

**Date:** 2026-12-26, written and committed before the probe first runs.
**Row:** named choice N18, the slot-level clause ("on a slot the parts are its levels, and the cost of
a set of levels is one function of their joint factor").
**Exploration only.** No production script, witness, block or named-choice count changes. No measured
value enters. Exact arithmetic only (rationals at fixed rational q).

## Question

`MathlibExt/SlotFockTrace.lean` proves that the exclusion Fock trace of a slot equals the joint factor
∏_m (1 + x K_m) and is multiplicative over every splitting of the levels. That Fock trace sums over all
subsets of levels, which is the Hilbert series of the classical exterior algebra on the level lines:
every set of distinct levels is a basis state. In the braided setting the exclusion algebra of an
object V is Λ_σ(V) = T(V)/⟨S²_σ V⟩, with S²_σ V the sum of the σ-eigenspaces of positive sign.

Does Λ_σ of a simple U_q(sl2)-module with ℓ + 1 weight levels have the classical size 2^{ℓ+1}, so that
its graded character, weighted by the grouplike K, is ∏_m (1 + x K_m)?

## Literature

Berenstein and Zwicknagl, "Braided symmetric and exterior algebras", arXiv:math/0504155: a simple
n-dimensional U_q(sl2)-module has a flat braided symmetric algebra only for n ≤ 3, and Λ^n_σ V_ℓ = 0
for ℓ ≥ 3 and n ≥ 4 (their Main Theorem 2.34, as read from the abstract and introduction).
Zwicknagl, "Braided symmetric algebras of simple U_q(sl2)-modules and their geometry", arXiv:1009.2931.

## Method

For ℓ = 0, …, 4, build V_ℓ (basis v_0..v_ℓ, K v_i = q^{ℓ−2i} v_i, F v_i = [i+1] v_{i+1},
E v_i = [ℓ−i+1] v_{i−1}) at q = 2 and, as a cross-check, q = 3, exactly over ℚ. Decompose V_ℓ ⊗ V_ℓ
with the coproduct Δ(E) = E⊗K + 1⊗E, Δ(F) = F⊗1 + K⁻¹⊗F into V_{2ℓ−2j}. The braiding acts on
V_{2ℓ−2j} with sign (−1)^j, so S²_σ = ⊕_{j even} V_{2ℓ−2j} (this sign rule is the standard one; it is
checked by requiring q → 1 to give the symmetric tensors, i.e. j even components span, at ℓ = 1, the
triplet). Compute dim Λ^k_σ V_ℓ = dim T^k − dim Σ_a V^{⊗a} ⊗ S²_σ ⊗ V^{⊗(k−2−a)} for k ≤ min(ℓ+1, 5),
and the K-graded character of each Λ^k_σ.

## Predictions (fixed now)

- **P1.** For ℓ = 0, 1, 2 the Hilbert series is (1 + t)^{ℓ+1}, and the K-weighted character equals
  ∏_m (1 + x K_m) exactly.
- **P2.** For ℓ = 3 and ℓ = 4, Λ^4_σ V_ℓ = 0 (Berenstein–Zwicknagl), so the Hilbert series is not
  (1 + t)^{ℓ+1} and the braided Fock character differs from ∏_m (1 + x K_m) from degree 4 on.
- **P3.** dim Λ²_σ V_ℓ = C(ℓ+1, 2) for every ℓ (the odd components have the classical total dimension).
- Recorded without prediction: dim Λ³_σ V_ℓ for ℓ = 3, 4.
- **P4.** The answers are the same at q = 2 and q = 3.

## What each outcome would mean

If P2 holds, the joint factor ∏ (1 + x K_m) is the character of the exclusion algebra only when the
levels exchange by a scalar flip (a diagonal braiding between distinct levels), not with the braiding
of the module the levels belong to. Then the slot clause of N18 contains a concrete algebraic premise:
the levels are mutually independent in this sense. If P2 fails, the braided Fock space factorises
and the clause reduces further.

## Addendum, 2026-12-26 (before the Verma run): the Verma case

Written and committed before the Verma part first runs. The paper's slot levels are the weights
K_m = q^{−(2m+1)}, m ≥ 0, of the Verma module M(−1) of highest weight −1, which is simple and infinite.
The braiding acts on M(−1) ⊗ M(−1) (E is locally nilpotent), which splits as ⊕_{j ≥ 0} M(−2 − 2j), with
the same sign rule (−1)^j. The exclusion algebra Λ_σ(M(−1)) is graded by degree k and by depth
d = Σ (level indices), and every graded piece is finite.

Method: the same code with ℓ = −1 (F v_i = [i+1] v_{i+1}, E v_i = [−i] v_{i−1}), working in depth ≤ N
(N = 12), which is exact for every piece of depth ≤ N because the relations preserve depth. Compare
dim Λ^k_σ at depth d with the classical count, the number of k-sets of distinct levels with index sum d.

- **P5.** dim Λ²_σ at depth d equals the classical count for every d ≤ N.
- **P6.** For k = 3 and k = 4 some depth d ≤ N has dim Λ^k_σ strictly below the classical count, so the
  joint factor ∏ (1 + x K_m) is not the braided Fock character of the Verma slot either.
- Recorded without prediction: the first depth where k = 3 falls short, and whether Λ^k_σ vanishes.
