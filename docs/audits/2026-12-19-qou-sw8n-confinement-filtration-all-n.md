# The confinement filtration does not induce the gbDepth grading, for every n ≥ 3 (qou-sw8n)

Bean `qou-sw8n`. Thread: N28 literature claims (picked up while PR 15911 waits).

## 1. Where this starts

`computations/audits/confinement_filtration_vs_gbdepth_probe.py` (on main, 16/16 checks) already settles the decisive test the bean named, without an LP solve:

- `def:knot-operator-energy` gives E(λ, q) = |w_λ/d_λ − 1/[k]_q!| with w_λ = d_q(λ)²/[k]_q!. This collapses to E(λ, q) = (d_q(λ) − 1)/[k]_q!, a strictly increasing function of the quantum dimension.
- It compares the E-grouping with the gbDepth grouping (gbDepth λ = λ₁ + λ'₁ − 1, `QOU.BraidKnot.gbDepth_eq_corner`) under both corpus conventions for d_q, and finds them different at every n = 3..7 (exact over ℚ(q) and at q₀).
- Its own scope line: scope (a), n = 2..7 only, "no invariant is proved forbidding agreement at some larger n".

The bean was never told this result; its last entry (2026-12-15) still names the LP test as not run.

## 2. Preregistration (committed before the check below runs)

**Claim C (all n).** For every n ≥ 3, and every q > 1, the partitions (n) and (n−1, 1) have the same gbDepth and different E, under both conventions. So the E-grouping is not a coarsening or re-indexing of the gbDepth grouping, and the confinement reading of J^• does not induce the gbDepth grading on the centre.

**Argument (to be checked, not assumed).**
- gbDepth (n) = n + 1 − 1 = n, and gbDepth (n−1, 1) = (n−1) + 2 − 1 = n.
- FAKE convention: d_q(λ) is the fake degree Σ_{T ∈ SYT(λ)} q^{maj(T)} (Stanley, EC2, Prop. 7.19.11), a polynomial with non-negative integer coefficients summing to f^λ. So for q ≥ 1, d_q(λ) ≥ f^λ.
- SYM convention: d_q(λ) is the fake degree times q^{−c(λ)}, a palindromic Laurent polynomial Σ c_a q^a with c_a = c_{−a} ≥ 0 and Σ c_a = f^λ. For q > 0, c_0 + Σ_{a>0} c_a (q^a + q^{−a}) ≥ f^λ.
- d_q((n)) = 1 in both conventions, so E((n)) = 0. f^{(n−1,1)} = n − 1 ≥ 2, so d_q((n−1,1)) ≥ 2 and E((n−1,1)) > 0.

**Check (exact, no float).** A short script verifies, for n = 3..12 at the symbolic level over ℚ(q) and at the proton q₀ with mpmath at 60 dps:
- K1. The probe's d_q, in both conventions, has non-negative coefficients summing to f^λ (SYM palindromic) for every λ ⊢ n.
- K2. gbDepth (n) = gbDepth (n−1,1) = n, and E((n−1,1)) > E((n)) = 0 at q₀.
- K3. d_q(λ) ≥ f^λ at q₀ for every λ ⊢ n.

**Decision.** Claim C is recorded as scope (b) for all n ≥ 3 if K1–K3 pass and the argument above has no gap found in review. A failure of K1 refutes the argument as written. No outcome is preferred.

**What it does not do.** No measured value. No mass, binding or content change. It does not decide which reading of J^• the paper should use; that is report F row 2's owner question, and this note narrows it, nothing more.

## 3. Result

`computations/audits/confinement_filtration_all_n_check.py`, run after the preregistration commit 5a1045350: **1092 checks, 0 failures** for n = 3..12, both conventions.

- **K1** holds for all 2 × 248 partitions: non-negative integer coefficients summing to f^λ, palindromic under SYM.
- **K2** holds at every n: gbDepth (n) = gbDepth (n−1, 1) = n, E((n)) = 0, and d_q((n−1,1)) − 1 runs from 1.01 (n = 3, SYM) to 20.7 (n = 12, FAKE) at q₀.
- **K3** holds for every λ: d_q(λ) ≥ f^λ at q₀.

Counts at q₀ (gbDepth strata against E groups):

| n | p(n) | gbDepth strata | E groups, SYM | E groups, FAKE |
|---|---|---|---|---|
| 3 | 3 | 1 | 2 | 3 |
| 6 | 11 | 3 | 6 | 11 |
| 9 | 30 | 5 | 16 | 30 |
| 12 | 77 | 7 | 40 | 77 |

Under SYM the E groups are the transpose pairs (d_q(λ) = d_q(λ') for the symmetric q-integer), and under FAKE every partition is its own group at q₀.

**Verdict on Claim C: holds, scope (b), for every n ≥ 3 and every q > 1.** The invariant is the coefficient structure in §2: the principal specialisation of a Schur function is a sum over tableaux with non-negative coefficients (Stanley, EC2, Prop. 7.19.11), so d_q(λ) ≥ f^λ, and E vanishes exactly on the one-dimensional representations, while gbDepth puts every hook at depth n. The computation confirms the coefficient structure for n ≤ 12; the argument does not depend on it beyond that.

## 4. What this changes

- The fourth reading of J^• (the confinement filtration) is now excluded **for all n**, by a proved invariant, not only at n = 2..7. All four readings of J^• fail to induce the gbDepth grading on the centre, each by a structural reason.
- It does not settle which reading the paper uses. Report F row 2 still asks the owner to choose J^•; the bean's 2026-12-05 options (A)–(D) on the prose of `jet-prefix-gb-filtration.md` are unchanged.
- The underlying word-depth → partition-depth bridge (`wpdb`, `qou-wjbd`, `qou-09e0`) remains an open conjecture, so per rule 13a the bean stays open.
- No mass, binding, witness or content block is touched.

**Note (2026-12-26, before merge).** The check was made fully exact: q₀ now enters as the exact rational of its 50-digit string, and K2/K3 are exact rational comparisons instead of mpmath evaluations at 60 dps. The re-run gives the same table and 1092/1092. This only removes rounding from the verification step; the argument is unchanged.
