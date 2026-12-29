*Let $F$ be a feasible set of one of the word selection rules of [the least-action conjecture](#conj:least-action-principle), and $w_\ast \in F$ the word the rule selects. For each place $P$ of the rational function field $\mathbb{Q}(q)$, with normalised valuation $v_P$, define the action of a word $w$ at $P$ as*

$$
a_P(w) = -\,v_P\bigl(\mathrm{tr}_M(T_w)\bigr).
$$

*Call $P$ non-cancelling on $F$ if the initial coefficients at $P$ of the traces $\mathrm{tr}_M(T_w)$, $w \in F$, all lie in $u\,C$ for one positive cone $C$ of the residue field of $P$ (a set closed under addition and multiplication that does not contain $0$) and one unit $u$; that is, they lie in one positive cone up to a common unit. Then $w_\ast$ minimises $a_P$ over $F$, up to a constant that depends only on the number of strands, at every non-cancelling place $P$.*

At the place $q = \infty$ the valuation is $v_\infty = -\deg_q$, so $a_\infty$ is the [dequantised action](#def:dequantised-action) and the statement there is [the least-action conjecture](#conj:least-action-principle). The new content is that the same word wins at the other places as well: at $q = 0$, the mirror of $\infty$ under the bar involution $q \mapsto q^{-1}$, and at the cyclotomic places $\Phi_n(q)$, where $q$ is a root of unity. The Markov parameter $z = q^3/(q^2+1)$ already has a pole at the place $\Phi_4(q) = q^2 + 1$, so that place carries data of the trace itself.

Why a positive cone is the right hypothesis. At every place the valuation turns products into sums and a sum into a minimum, unless the initial terms cancel. This is Maslov dequantisation \cite{litvinov2007}, which [the degree lemma](#lem:degree-max-plus-homomorphism) proves at the place $\infty$, read at each place in turn, as non-archimedean tropical geometry does \cite{einsiedlerkapranovlind2006}. The degree lemma needs no order on the coefficient ring, only a positive cone, so the hypothesis has the same form at every place. An order on the real numbers enters only at the real place $q_0$, where values rather than valuations are compared.

What is known. Nothing beyond the place $\infty$. The product formula $\sum_P \deg P \cdot v_P(f) = 0$ for nonzero $f \in \mathbb{Q}(q)$ ties the actions at the different places together, so they are not independent. The families that [the survey of optimisations](#rem:least-action-families) reads as limits at roots of unity are the natural test cases at the cyclotomic places.
