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
