---
# qou-y6b1
$schema: bean/1.0.0
title: Derive hypothesis (D) of lem:topological-mass-cat-descended and the mass reading of the descended trace
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - mass-endomorphism
    - descent
created_at: 2026-12-11T21:00:00Z
updated_at: 2026-12-27T16:49:37Z
parent: qou-mfx1
---

Result-completeness drain (other chapters, round two, worker oth4), 2026-12-11 (owner standing rule 2026-12-11, rules 2 and 3). lem:topological-mass-cat-descended is narrowed to the trace identity tr(tau_n(alpha)) = tr_n(d_{n+1}(alpha)) (Lean cat_descended_trace_eq) and, under the stated hypothesis (D) d_{n+1}(alpha) = alpha_0, tr(tau_n(alpha)) = tr_n(alpha_0) (cat_descended_trace_eq_of_descent). The old claim ||tr(tau_n(alpha))|| = m(rho_0) moved to rem:topological-mass-cat-descended-mass-reading. Open: (D) needs compression by r_n, l_n to commute with (int_A tensor id) o Delta; and def:mass-identity defines m(rho_0) = int_A o Psi o rho_0 in R with no trace or norm.

## Done when

A proof of (D) from the definition of the base-level descent, and a precise statement relating int_A o Psi o rho_0 to tr_n(alpha_0) (after a transcription into a normed ring), with Lean; or a counterexample.



2026-12-11: the content block now cites this work item as its tracking work item (owner card "Apply all", worker R1).



## 2026-12-27 08:04Z claimed
Claimed by 'Derive shell closures and magic numbers'.



## 2026-12-27 08:07Z both parts settled in Lean, one by counterexample
1. Hypothesis (D): read the integrand as Ψ after left multiplication by the cycle, with r_n a ring homomorphism and ρ₀ = r_n(ρ). Then (D) holds for every cycle exactly when r_n(u) = u₀, for the densities u and u₀. It holds when both forms are counits.
2. A catch in the paper's tower: when the differentials are free of rank one, the next level is a polynomial ring, which has no Frobenius form. So the upper integrand does not exist there, and the lemma's finite-free hypothesis fails. The lemma applies to levels cut at first order. The trace identity itself is unaffected.
3. Trace against mass: the trace is J(y c) and the mass is J(y), so they agree up to a factor k for all cycles exactly when the Casimir element c equals k. On the dual numbers with J(a + b ε) = b, neither determines the other: b ε has mass b and trace 0, and 1 has mass 0 and trace 2. So the reading 'norm of the trace is the mass' is false in general, and no norm repairs it.
'Done when' is met on the mathematics. What remains is paper text (section 5 of the note), on the text-fix owner card. Local in batch 2 at 6a3844770d; note and bundle in /mnt/project-files/descended-integrand-2026-12-27/.



## 2026-12-27 16:02Z: litlfred/qou#20706 merged (97609e3bc0)
Closed by the round-5 swarm manager. The work recorded above for this bean is now on main.



## 2026-12-27 16:50Z
litlfred/qou#20835 merged. Five statements are replaced by what is proved, seven contradicted conjectures are retired, and the missing half of BondWordB10Modules.lean is restored.
