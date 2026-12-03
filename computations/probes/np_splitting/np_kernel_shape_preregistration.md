# Pre-registration: is the Jucys–Murphy pair-kernel shape forced?

Date: 2026-12-03. Issue #10910. Written and committed **before** `np_kernel_shape_probe.py` exists.

## Question

The kernel 𝒦₁ = Σ_{a<b} Q_aQ_b (J_aJ_b⁻¹ + J_bJ_a⁻¹) reduces to 2 Σ Q_aQ_b at q = 1. Many other
q-deformations do too. Is there a reason in the readout to prefer 𝒦₁, or is the shape a choice?

## Candidates (fixed now; all reduce to 2 Σ Q_aQ_b when every J → 1)

| id | pair term (times Q_aQ_b) |
|---|---|
| K1 | J_aJ_b⁻¹ + J_bJ_a⁻¹ (the proposal) |
| K2 | J_aJ_b + J_a⁻¹J_b⁻¹ |
| K3 | (J_a + J_a⁻¹)(J_b + J_b⁻¹)/2 |
| K4 | J_a + J_b |
| K5 | J_a⁻¹ + J_b⁻¹ |
| K6 | A_ab + A_ab⁻¹, A_ab = σ_{b−1}⋯σ_{a+1} σ_a² σ_{a+1}⁻¹⋯σ_{b−1}⁻¹ (pure-braid monodromy of the pair, Ř² on charge-weighted strands) |

Not separate candidates:
- the content form q^{2(c_a−c_b)} + q^{−2(c_a−c_b)} is K1: J_aJ_b⁻¹ acts on the seminormal vector of a
  standard tableau by q^{2(c_a − c_b)} (multiplicative JM eigenvalues), so the two are one operator.
- a U(1)-graded quantum Casimir needs a choice of coproduct and of how Q enters; no corpus object fixes
  it, so it is not listed.

Cases: (i) type A, three strands, J₁ = 1; (ii) left pole summed, four strands; (iii) right pole
summed, four strands (the hydrogen placement). K6 uses nucleon-strand pure braids only. Readout as
before (Jimbo Ř, K_q, E_s(X) on the 7 words). Exact over Q(q); display at q = 111/100.

## Predictions

1. Every candidate gives (E_p, E_n) → (0, −2/3) at q = 1 for every word, and commutes with K_q.
2. **Spread.** V³ n − p differs between candidates by at least several per cent in each case; the
   spread is comparable to or larger than the K1 deviation from −2/3 (about 4 % in case (i)).
3. **Bar symmetry** (J ↔ J⁻¹, the q ↔ q⁻¹ involution on the kernel) prunes K4 and K5 (they swap) but
   leaves K1, K2, K3, K6. No property tested here (q → 1 limit, K_q-commutation, bar symmetry, a ↔ b
   symmetry) selects K1 uniquely. So the shape is a choice.

## What would change the verdict

A natural property that holds for K1 and fails for every other bar-symmetric candidate (for example,
K1 alone commuting with the sector projectors, or K1 alone word-independent on a symmetry class), or
all bar-symmetric candidates giving the same V³ n − p identically in q. Any match to a measured number
is post-hoc.
