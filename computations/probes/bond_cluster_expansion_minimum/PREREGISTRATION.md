# Preregistration: does the strand-cluster expansion give the bond a minimum, and is it at d = 3/2?

Date 2026-12-05, pushed before code. Bean `qou-mbfv`; thread "Identify structure fixing bond length d" (owner "Do all", relayed 23:36Z). Follows `2026-12-05-repulsive-partner-for-the-bond.md` (PR 12069): with V = -eps e^{-2r/lam} + eta e^{-k' r/lam}, k'=3 and c = eta/eps = 3 gives r_e = ln(9/2) lam = 1.504 lam (0.3 % from 3/2); c = 3 had no derivation (post hoc lead).
mpmath, 40 digits. No nuclear datum is read. Scope (a), nothing wired.

## Literature first
Mayer cluster expansion and Ursell alternation (already in the corpus: b3 = -phi^T_3, `UrsellPartitionFunctionB3`); inclusion-exclusion over strand subsets. Brueckner/G-matrix and Reid-core literature give a fitted core, not a derivation (see the 12069 audit).

## Hypothesis (a derivation of c = 3, k' = 3 with no free number)
A k-strand connected bond has amplitude proportional to the number of strand pairs inside it, C(k,2) (k = 2: 1, normalising eps; k = 3: 3), range e^{-k r/lam} (`bondAmp_lt_amp`), and sign (-1)^k (Ursell alternation: the attractive pair, repulsive triple). Then
V_N(r) = -eps * sum_{k=2}^{N} (-1)^k C(k,2) y^k, y = e^{-r/lam}. N = 3 is exactly the 12069 lead (c = 3, k' = 3).

## Trials
* P1: V_3 has a minimum at r_e = ln(9/2) lam = 1.5041 lam (check of the algebra).
* P2: the minimum of V_N for N = 5, 7, 9 (odd N, last term repulsive) exists and differs from r_e(3) by more than 10 % (the 3/2 value is a property of the truncation at N = 3, not stable under adding the next orders).
* P3: the full series (N -> infinity, |y| < 1) sums to -eps y^2/(1+y)^3 and has NO minimum for r > 0 (monotone), so under the owner's full-tower ruling the minimum disappears.
* P4: even N has no minimum (last term attractive).

## Pre-stated expectation
P1, P3, P4 hold by algebra; P2 is the real test. If P2 fails (r_e stable under N), the 3/2 lead would be more than a truncation artifact. Weights C(k,2) and signs (-1)^k are premises named here, not derived; the sum is one choice among weights (also reported: weights 1 and k-1, for comparison only).

## Scope
Scope (a). A truncation-dependent minimum would show that no d follows from this family; it would not show d cannot be derived.
