---
# qou-tmeq
$schema: bean/1.0.0
title: 'GAP: equality in lem:topological-mass-eigenspace-decomp (norm additivity of the multiplicative integral over the descent split)'
status: completed
type: task
priority: normal
created_at: 2026-11-20T16:45:00Z
updated_at: 2026-12-28T09:11:55Z
parent: qou-ncxf
---

Opened by tm on owner approval of D3 (2026-11-20, relayed by the coordinator on #8526). Do NOT close while the equality is open.

`lem:topological-mass-eigenspace-decomp` stated `m(ϱ) = ‖MI∫ τ̂(α)‖ + ‖MI∫ (α − τ̂(α))‖`, justified by Killing-form orthogonality. Branch `claude/topological-mass-ray-followup-2026-11-20` restates it as `≤`, granted the factorisation `MI∫α = MI∫τ̂(α) · MI∫(α − τ̂(α))`. The Lean is `QOU.LiftingDescent.tm_eigenspace_decomp_norm_le` (content sibling, sorry-free). This bean holds the equality.

Known facts:
- Orthogonality cannot give it. Two non-zero orthogonal vectors satisfy the triangle inequality strictly: `QOU.Torsion.norm_add_lt_of_inner_eq_zero` (PR #8581).
- In a strictly convex normed space, equality holds iff the two pieces lie on a common ray: `QOU.Torsion.mass_decomposition_eq_iff` / `norm_sum_eq_sum_norm_iff` (PR #8581). For values in `Multiplicative ℝ` this means their logarithms share a sign: `transient_norm_equality_mult_iff`.
- The library conditional `QOU.LiftingDescent.tm_eigenspace_decomp` (in `lean/QOU/LiftingDescent/tm_eigenspace_decomp.lean`) carries a class field `mi_additive`, which makes MI additive on Killing-orthogonal pairs. No actual inner-product norm satisfies it on non-zero orthogonal pairs, so that class has no honest instance with `MI = norm`.
- The factorisation `MI∫(x+y) = MI∫x · MI∫y` itself is also unproved for non-commuting pieces. It is a hypothesis of the ≤ form.

Next honest step: decide whether the two multiplicative integrals share a ray (a phase) for the actual integrand, or show that they generically do not (scope (a), numerical) or provably cannot (scope (b), needs an invariant).

## 2026-11-20 W11, option 2 (attack co-directionality): a fork on WHAT the descent map is
Step 0 now runs: `scripts/corpus-search.ts`, PR #8603. Queries "conditional expectation", "descent homomorphism", "transient trace", "Frobenius positivity", plus "descent" with `--search-text`. None returned a positivity result for the descended or transient pieces; this adds to the six-path grep (see qou-wuxx).

The corpus fixes two different descent maps, and the transient trace behaves oppositely under them:
1. **Trace-preserving conditional expectation**, the Hecke/Markov reading. `hecke-markov-interpretation-table-data.md:7` calls the vertex volume a "one-step conditional expectation", and the Markov property tr(xσ_n) = z·tr(x) makes tr_{n+1} = tr_n ∘ E hold on the WHOLE algebra by construction. Then `transient_trace_eq_zero_of_global_compat` (PR #8593) gives tr_trans ≡ 0. The equality of conj:topological-mass holds TRIVIALLY, but then no Φ_q(z_i) transient term can come from a trace. That contradicts `lem:topological-mass-dilogarithm` / `cor:quantum-dilogarithm` as written.
2. **Surjective algebra homomorphism**, the categorical reading: `lem:descent`, `def:descent-involution`. Trace-compatibility holds only on the image, so the transient trace can be nonzero. But no concrete realisation of τ̂ in H_n is given, so the reading-3 positivity route (`trM_nonneg_of_reading3`) has no element to act on. It cannot be attempted until τ̂ is made concrete.

Next honest step: decide or derive which map 𝔡_{n+1} is in the Hecke realisation. If it is (1), the conjecture is trivially true and the dilogarithm identification must move off the trace. If it is (2), construct τ̂ in H_n and test reading 3 on τ̂α and α − τ̂α. Stays open.

## 2026-11-22 tracker hygiene (qou-w3yy, owner-approved)

Parent set to `qou-ncxf`: old parent `qou-27ys` is not an epic/milestone/feature; re-pointed to its nearest legal ancestor. No change to this bean's scope or status.

## 2026-12-28: the statement of conj:topological-mass no longer fits the definition of mass (independent review, session_01Qmmkt9PdEQ9PEGgumienYD)
Three defects in mass-endomorphism/topological-mass.md on main 518facb83cf. All need the owner's yes, since they change a conjecture.
1. The displayed formula sets m(rho), an element of the ground ring R (def:mass-identity), equal to a sum of norms, a real number. The transcribed trace value |phi(tr alpha)| has to stand on the left, as in prop:topological-mass-upper-bound.
2. "This equals the mass of the base-level cycle rho_0" is false in general: rem:topological-mass-cat-descended-mass-reading gives the dual numbers as a counterexample.
3. The upper bound is quoted without the ring homomorphism phi and without hypothesis (T), that the mass is the trace of the integrand.
Smaller, same topic: topological-mass-eigenspace-decomp-proof.md says "by the mass identity" where the statement has it as a hypothesis.



## 2026-12-28 08:28Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD), to restate conj:topological-mass to fit the closed-trace mass (PRs 21221, 21248). Note: litlfred/qou#20881 (merged) retired conj:topological-mass-formula, so restate on top of it.

## 2026-12-28 (later): the conjecture is settled; replacement written, waiting for the owner's card (session_01Qmmkt9PdEQ9PEGgumienYD)
- For the mass of def:mass-identity the equality is FALSE. If a transient cycle w (r(w) = 0) has J(u w) != 0, then for every cycle x the mass of x + w differs from that of x, while every diagonal entry of left multiplication stays the same. Such w exists for every nondegenerate form with unit density when the new part is not zero. Tower example: A = R[t,1/t], level A + A dt, J = constant coefficient of the dt part; dt has mass 1 and traces 0.
- For the trace value the equality is TRUE on the full tower (Sym of a free module) and for A of any rank, taken relative to A. This removes the "infinite rank" gap of docs/audits/2026-12-27-topological-mass-equality.md.
- Lean: MathlibExt/AugmentedMassSplit.lean (mass_split, trace_eq, raises_of_sq_zero, mvPolynomial_raises), no sorry, axioms propext, Classical.choice, Quot.sound. Two independent reviews, PASS.
- Not on a branch on GitHub yet. Patches: project files mass-trace/cat-eigenspace-trace.patch, then mass-trace/mass-splitting.patch.
- On approval: retire topological-mass.{md,ts,lean} of main to fsh-guts with --no-remove (class TopologicalMassExact leaves the Lean file), owner-rulings row, issue, PR.



## 2026-12-28 09:10Z
Settled, pending the owner's tap. The conjecture is false for the mass: a transient cycle of nonzero mass changes the mass but none of the traces, and the brane tower contains such a cycle. For the trace value the equality is true, on the full tower and for an algebra of any rank. The replacement theorem is proved in Lean, has been reviewed independently twice, and passes the merge checks. Two owner cards are open in 'Prove Bloch group and Borel regulator results'; nothing is pushed until they are answered.

## 2026-12-28 afternoon UTC: approved by the owner; PR 21282 ready, checks green on 0b3dbf42b21, handed to the merge manager. Close this bean when it merges.

2026-12-28: PR 21282 merged (8330a638f4a). The equality is settled: false for the mass, proved for the trace value (prop:topological-mass). Done.
