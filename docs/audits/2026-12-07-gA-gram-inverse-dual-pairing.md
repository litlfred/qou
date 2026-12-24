# g_A as a Gram-inverse dual pairing on H_3(q): lead 1C is a scope-(a) negative

**Date:** 2026-12-07 · **Issue:** #12598 · **Bean:** qou-jbnv (item "Worth doing (1)") · **Base:** main `08686a23e`
**Probe:** [`computations/probes/gA_gram_inverse_pairing/`](../../computations/probes/gA_gram_inverse_pairing/) (preregistration committed first, then `probe.py` and `result.json`).

## Literature first
The 2026-12-03 nine-gap review ([`2026-12-03-nine-gap-external-review.md`](2026-12-03-nine-gap-external-review.md), row 1C) marked "g_A from the Gram-inverse dual pairing on TL_3" as plausible: a functional different from tr_M that might move g_A at O(hbar) rather than O(h^2). The Markov trace on H_3(q) and its weights are Jones (1987) and Wenzl (1988). Under convention D (z = q^3/(q^2+1)) the trace form is singular with the sign representation as its radical ([`gram_radical_exact_probe.py`](../../computations/probes/gram_radical_exact_probe.py), [`axial_observable_is_the_gram_radical_probe.py`](../../computations/probes/axial_observable_is_the_gram_radical_probe.py)). The corpus already implements the master formula of `conj:confinement-frobenius-reciprocity` for g_A in [`computations/borromean-axial-coupling.py`](../../computations/borromean-axial-coupling.py). The quark-model value 5/3 is Bég–Lee–Pais (1964). The comparison values are PDG 2024 λ = 1.2754 and the FLAG 2024 lattice average 1.246 ± 0.028, and they are used only for comparison.

## Result
| Reading (fixed in the preregistration) | g_A | Status |
|---|---:|---|
| R1: the master formula on the LP-active set as implemented (A = {γ}) | `1` exactly, for every q | fails |
| R2: full basis, Moore–Penrose, u = e_γ | `0` exactly | fails |
| R3: full basis, Moore–Penrose, u = tr_M row | `0` exactly | fails |
| R4 (a decoy census over the 62 invertible restrictions G_A) | from `0.535` to `70.0`; 0 within 1 % of PDG, 0 in the FLAG band | cannot pass by design |
| Reference: the corpus 5/3 form (5/3)[3]/[2]^2 | `1.25450` | unchanged |

Everything is exact. The identities hold in Q(q) (sympy): det G = 0 and G·χ_A = 0 identically. The numbers are computed in Q at the proton pin, taken as the exact rational of its 50-digit string, with an exact Moore–Penrose inverse whose Penrose identities are checked. This is stricter than the 80-dps mpmath evaluation the preregistration named. Rank 5. The axial character spans the radical, so every reading that uses the full basis gives an axial pairing of 0. On the active set {γ}, both characters equal 1, so R1 is 1 by construction. Neither depends on q, so the pairing cannot supply an O(hbar) correction.

**Verdict: lead 1C is a scope-(a) negative.** The Gram-inverse dual pairing gives no axial coupling other than the trivial values 0 and 1. Under convention D the trace form cannot see the sign channel at all. Any non-trivial value has to come from a restricted subset A, and choosing A is a selection: the census shows such values range over two orders of magnitude.

## A defect this exposes (not changed here)
The witness [`computations/borromean-axial-coupling.witness.json`](../../computations/borromean-axial-coupling.witness.json) records `g_A = 1.0` against PDG `1.2754` with `tolerance 0.5` and `passed: true`. The pass is an artefact of the tolerance. The value is 1 for every q (see R1), so it says nothing about g_A. Changing the witness assertion is a content change, so it is left for the owner (see issue #12598).

## tau_n, same session (status only, no new run)
The free-neutron lifetime residual is already decomposed on main (PR 11875 ledger, PR 12105 matrix, PR 11766 inner box). On the model's own outer correction, τ_n is +4.29 %. The three remaining inputs are all open: the inner γW box Δ_R^V needs M_Z, which needs θ_W (`weinberg-angle-categorical`, open); the g_A gap is +2.7 % in rate, and this audit closes one more route to it; and V_ud is +0.55 %. No new corpus object has appeared since 12105 that would move any of them, so no τ_n probe is run here. The 12105 trial that lands within 0.01 % uses the imported Seng/CMS radiative correction, so it is not evidence.

## Nothing wired
No content block, Lean file, scored cell or ACCURACY row changes.
