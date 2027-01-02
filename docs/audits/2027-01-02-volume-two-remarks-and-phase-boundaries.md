# Three remarks of Volume II corrected, and one conjecture withdrawn

Owner cards of 2027-01-02. Beans: qou-tl64, qou-cpb4. The old pages are in the Recycle Bin, branch `cat/cat-harness/fsh-guts`, folder `retired-blocks/2027-01-02-volume-two-remarks-and-phase-boundaries`.

## A. The three remarks

| Page | What it said | Why that is wrong | What it says now |
|---|---|---|---|
| `rem:confinement-category-markov-functor` | The Markov trace is a functor, unchanged by folding and unfolding. Dressing multiplies it by a weight. | One nucleon strand has trace $1$; its braid $(\sigma_0\sigma_1^{-1})^3$ has trace $1 - \frac{(q^2-1)^4(q^4+q^2+1)}{q^4(q^2+1)^2}$. No proof was given for the weight. | What happens under idle strands, folding, and dressing, each with its condition. |
| `rem:confinement-sdp-spectral-gap` | The program is feasible only if $\lvert q + q^{-1}\rvert > 0$. | $(n_{\mathrm{target}}/N)\,I$ is always feasible. | The gap is a fact about one crossing. |
| `rem:confinement-sdp-multi-operator` | The positive multipliers mark the blocks that are bound. | There is an optimum with all multipliers zero. By complementary slackness the optimum avoids a block with a positive multiplier. | The optimum lies where the cost operator has its least eigenvalue. |

Places that repeated these claims, corrected with them:

- `confinement-selection-lp-intro` and `confinement-category-shell-dressing-qnormal-intro`, one sentence each;
- `ex:confinement-category-atomic-chain`, last sentence removed;
- `rem:dressed-particle-properties`, paragraph on the trace removed, title "Composition of dressings";
- the header comments of `confinement-category.lean` and `QOU/BraidsAndKnots/ConfinementCategory.lean`, which announced a functor that the files do not define. No Lean statement or proof changed.

### The factor under dressing

Let $K$ use the strands $1, \dots, n$ and $W$ the strands $n, \dots, n+m$. Then $\mathrm{tr}(KW) = \mathrm{tr}(K)\,\mathrm{tr}(W)$, by induction on $m$. For $m = 0$, $W$ is a number. For $m > 0$, $W$ is a combination of elements $b$ and $b\,\sigma\,c$, where $\sigma$ is the last generator and $b$, $c$ use one strand fewer. With $z = \mathrm{tr}(\sigma)$,

$$\mathrm{tr}(K b \sigma c) = z\,\mathrm{tr}(cKb) = z\,\mathrm{tr}(Kbc) = z\,\mathrm{tr}(K)\,\mathrm{tr}(bc) = \mathrm{tr}(K)\,\mathrm{tr}(b\sigma c).$$

With two shared strands this fails. For $W = \sigma_0\sigma_1$ the factor is $\mathrm{tr}(\sigma_0\sigma_1) = z^2$ when $K = 1$ and $\mathrm{tr}(\sigma_0^2\sigma_1)/\mathrm{tr}(\sigma_0) = hz + 1$ when $K = \sigma_0$, where $h = q - q^{-1}$.

## B. The withdrawn conjecture

`conj:confinement-phase-boundaries` was about the edges of the set of $q$ at which a particle is bound. Its notes took the program from `prop:confinement-sdp`. For that program, with no zero block:

- $(n_{\mathrm{target}}/N)\,I$ is strictly feasible at every $q > 1$ at which the blocks are defined. There is one phase and no edge. Item 1, on the form of the edges, holds trivially, and item 4, on what happens there, speaks of nothing.
- Item 3 said that the stability index is analytic on a phase. The index is $n_{\mathrm{target}}$ times the least eigenvalue of $T(q)$. For $T = \mathrm{diag}(q, 2)$ it has a corner at $q = 2$, inside the phase.
- Item 2 said that the active support is constant on a phase, away from isolated values. With strictly complementary pairs it is the set of blocks without the least eigenvalue, and it changes at the same corner.

No page fixes the operator $T(q)$, so it is not known whether such corners occur for the operator the model needs.

`rem:phase-scoped-applicability` rested on the conjecture and goes with it. `prop:confinement-phase-stratification` is proved for a general system of inequalities and stays; its pointer to the conjecture is removed. The introduction of the chapter now says why the program has no edge.

**Still open, bean qou-cpb4:** which program was meant? `prop:rational-wedderburn-sdp-semialgebraic-loci` treats programs whose unknown lies in a given span of operators. There feasibility can fail, and the conjecture would have content. The operators must be fixed first. The bean also keeps the question whether the stability index can rise when an added electron changes the old blocks.

## Not touched, for later

1. `NobleGasMultiOperator` (`QOU/BraidsAndKnots/ElectronShell.lean`) assumes a multiplicity of at least $2$ at the noble gases. It is a hypothesis of `shell_closure_terminality_barrier` and `shell_closure_terminality` in `QOU/BraidsAndKnots/ShellClosureStability.lean`. `HasSDPBindingMultiplicity` (`QOU/Confinement/ConfinementSDP.lean`) supplies the multiplicity as data.
2. "An SDP-feasible binding subword" in `def:confinement-category` and "when the combined $Z$ remains SDP-feasible" in `rem:dressed-particle-properties` exclude nothing, as the program is always feasible.
3. `prop:confinement-phase-stratification` calls the size of the active support the binding multiplicity. For the program of `prop:confinement-sdp` it counts the blocks that the optimum avoids, so the name misleads.
4. `rem:confinement-phase-stratification-interpretation` is corrected (owner card of 2027-01-02, "Replace, two sentences (Recommended)"). The old page is in the Recycle Bin, `retired-blocks/2027-01-02-confinement-locus-remark`.

   BEFORE: "For simple particles, $\Omega(P)$ is expected to be a single connected interval of $\mathbb{R}_{>1}$ containing $q_0$; neither connectedness nor $q_0 \in \Omega(P)$ is proved. For composite particles with multi-block binding, $\Omega(P)$ can be disconnected. Each component corresponds to a distinct configuration of the active support. Physically, transitions between components are chemical or nuclear rearrangements. In computations they appear as regime switches."

   AFTER: "For a general system of inequalities $\Omega(P)$ can be disconnected, and two components can have the same active support. For the confinement semidefinite program as it stands, $\Omega(P)$ is every $q > 1$ at which the blocks are defined."

   Reasons: the single inequality $0 < (q-2)(q-3)$ gives the two pieces $(1,2)$ and $(3,\infty)$. The proposition compares points inside one piece only, so a distinct support for each piece does not follow. For the program of `prop:confinement-sdp`, with no zero block, there is one piece, so the sentences on rearrangements and regime switches have no basis.
