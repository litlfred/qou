# Draft for Volume II: three remarks and the pages that repeat them

Draft of 2027-01-02, for the owner to decide. No page is changed. Here s0 and s1 are the braid generators.

## 1. rem:confinement-category-markov-functor
OLD TITLE: Functoriality of the Markov trace on Conf
OLD: The Markov trace extends to a functor tr_M: Conf -> C(q) sending every confined particle to its trace value and every morphism to the induced trace transformation. The trace is invariant under unfolding and folding. Under dress, it multiplies by the binding weight determined by the active support.
NEW TITLE: The Markov trace under folding, unfolding and dressing
NEW:
The Markov trace is a number attached to a braid word on a given number of strands, and not to the closed braid alone. The unknot is the closure of one strand, with trace 1, and of s0 in B_2, with trace q^3/(q^2+1). So for a confined particle the trace is taken on the chosen word, on its n_0 strands.
- Idle strands. Adding strands that cross nothing leaves the trace unchanged (link to rem:markov-trace-inductive-limit).
- Unfolding and folding. Replacing a strand by its constituent braid is a different step, and in general it changes the trace. One nucleon strand has trace 1. Its constituent braid (s0 s1^-1)^3 has trace 1 - (q^2-1)^4 (q^4+q^2+1)/(q^4 (q^2+1)^2), which is smaller than 1 for every q > 1.
- Dressing. If the binding word W shares at most one strand with the core word K, the trace of the product is tr(K) tr(W). If they share more strands, there is in general no factor that depends on W alone. On three strands with W = s0 s1, the trace is multiplied by q^6/(q^2+1)^2 when K = 1, and by (q^4+1)/(q^2+1) when K = s0.

## 2. rem:confinement-sdp-spectral-gap
OLD TITLE: SDP feasibility as Hecke spectral-gap condition
OLD: Feasibility of the confinement SDP is equivalent to a Hecke spectral-gap condition: the feasible cone is non-empty if and only if |q + q^-1| > 0. [...] Deconfinement. When q -> ±i, the gap goes to 0 and the feasible cone collapses. [...]
NEW TITLE: The eigenvalue gap of a crossing is not a feasibility condition
NEW:
The confinement semidefinite program is feasible at every q at which its blocks are defined: the matrix Phi = (n_target/N) I is positive, has the required trace, and satisfies the constraints on the blocks and on the adjacent pairs. So feasibility puts no further condition on q, and the program itself has no point of deconfinement.
The gap belongs to a single crossing. On V ⊗ V the generator sigma has the eigenvalues q and -q^-1, which differ by q + q^-1. As long as this is not zero, that is for q ≠ ±i, V ⊗ V is the sum of the two eigenspaces, with the projectors (sigma + q^-1)/(q + q^-1) and (q - sigma)/(q + q^-1). At q = ±i the two eigenvalues coincide and sigma cannot be diagonalised.

## 3. rem:confinement-sdp-multi-operator
OLD TITLE: Multi-operator binding from active dual support
OLD: Let P_1 and P_2 be confined particles whose composite satisfies the confinement SDP. Their binding subword is W_bind = sum over S* of y_lambda* pi_lambda Phi*, where S* = {lambda : y_lambda* > 0} is the active support at optimum. The cardinality |S*| >= 1 is the binding multiplicity: 1 is single-channel binding; 2 or more is the generic multi-operator regime, which includes all shell-closure and magic-number configurations. [...]
NEW TITLE: Which blocks carry the optimum
NEW:
Let the pi_lambda be the orthogonal projections onto the blocks of H_n(q), with sum I, and let the cost operator T commute with them. The blocks that carry an optimum Phi* are read from Phi* itself. The identity Phi* (T - y_0* I) = 0 says that Phi* lives on the eigenspace of T for its least eigenvalue. So a block can carry a part of Phi* only if this least eigenvalue occurs in it.
- If it occurs in one block, every optimum lies in that block.
- If it occurs in several blocks, some optima are spread over all of them.
Which case holds depends on T, and the program does not decide it.
The multipliers y_lambda do not show these blocks. There is a dual optimum in which all of them are zero. If one is positive, complementary slackness gives <pi_lambda, Phi*> = 0, so the optimum avoids that block.

## 4. confinement-selection-lp-intro, last sentence
OLD: Two closing remarks concern the confinement semidefinite program: its feasibility is a Hecke spectral-gap condition, and its active dual support gives multi-operator binding.
NEW: Two closing remarks concern the confinement semidefinite program: it is feasible at every q at which its blocks are defined, whatever the eigenvalues of a crossing do; and, when the cost operator respects the blocks, its optimum lies in the blocks where that operator has its least eigenvalue.

## 5. confinement-category-shell-dressing-qnormal-intro, one sentence
OLD: The functoriality remark shows that the Markov trace is unchanged by folding and unfolding and is multiplied by a binding weight under dressing, and the atomic chain runs from quarks to a bonded molecule.
NEW: The remark on the trace shows that the Markov trace is unchanged by idle strands but in general not by folding and unfolding, and says when dressing multiplies it by a factor of its own. The atomic chain runs from quarks to a bonded molecule.

## 6. ex:confinement-category-atomic-chain, last sentence
OLD: Each arrow preserves or extends the Markov trace.
NEW: (the sentence goes)

## 7. rem:dressed-particle-properties, paragraph on the trace
OLD: Functoriality of the Markov trace. Under dressing, the Markov trace transforms as tr(P_dressed) = tr(P_bare) times the product over the active support of w_lambda^<pi_lambda, Phi*>. [...] For mu(S, q) = 1, this collapses to the scalar-LP product. For mu >= 2, the full matrix shadow contributes.
NEW: (the paragraph goes; title "Composition of dressings")

## 8. Lean header comment, QOU/BraidsAndKnots/ConfinementCategory.lean and confinement-category.lean
OLD: The Markov trace extends to a functor `tr_M : Conf -> ...`.
NEW: (the sentence goes; no theorem changes)

## Not touched: two Lean classes
`NobleGasMultiOperator` (QOU/BraidsAndKnots/ElectronShell.lean) has a field that says the binding multiplicity is at least 2 at the noble gases. `HasSDPBindingMultiplicity` (QOU/Confinement/ConfinementSDP.lean) supplies the multiplicity as data. Both are assumptions, not theorems, and no page cites them as proved. They can wait.

## Separate question: conj:confinement-phase-boundaries
The notes of the conjecture say that its data are those of prop:confinement-sdp. For that program, with no zero block:
- The matrix (n_target/N) I is strictly feasible at every q > 1 at which the data are defined. So there is one phase and no boundary. Item 1 holds trivially, and item 4 speaks of nothing.
- Item 3 (the stability index is analytic on a phase) can fail. The index is the least eigenvalue of T(q) times n_target. For T = diag(q, 2) it has a corner at q = 2, inside the phase.
- Item 2 (the active support is constant on a phase) can fail. The dual optimum is not unique. With strictly complementary pairs, the support is the set of blocks without the least eigenvalue, and it can change at such a crossing.
No page fixes T(q), so nobody can say whether this happens for the operator the model needs. For the program of prop:rational-wedderburn-sdp-semialgebraic-loci, where the unknown lies in a span of given operators, feasibility can fail and the conjecture has content. No page fixes those operators either.
