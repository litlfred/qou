Two rules in the text select a positive braid word by fewest crossings.

- *The [minimum stabiliser rule](#meqou-standard-model:rem:gluon-stabiliser-ledger).* The candidates are the $84$ expressions of one, two or three factors among the words $\sigma_0$, $\sigma_1$, $\sigma_0\sigma_1$, $\sigma_1\sigma_0$. The rule selects $\sigma_0$ and $\sigma_1$.
- *The rule for [bonds in positive letters](#meqou-standard-model:rem:ilp-covalent-bond).* The bonds that pass are among $\sigma_5^2$, $\sigma_5^3$, and the words $\sigma_s\sigma_5\sigma_s$, $\sigma_5\sigma_s\sigma_5$, $\sigma_5^2\sigma_s$, $\sigma_s\sigma_5^2$ with $s = 4$ or $s = 6$. Which of them pass is a computation at one value of $q$; $\sigma_5^2$ always does, and the rule selects it. The statement below holds for the whole list.

For a place $P$ of the rational function field $\mathbb{Q}(q)$, with normalised valuation $v_P$, let the action of a word $w$ at $P$ be
$$
a_P(w) = -\,v_P\bigl(\mathrm{tr}_M(T_w)\bigr), \qquad z = \frac{q^3}{q^2+1}.
$$

1. *At $q = \infty$ the action of every candidate is its number of crossings, so the selected words, and only they, have the least action.*
2. *For the stabiliser rule, at every cyclotomic place $\Phi_n(q)$ with $n \ne 4, 8$, all $84$ candidates have action $0$.*
3. *For the bonds, $\sigma_5^2$ has the least action at every cyclotomic place $\Phi_n(q)$, $n \ge 1$.*

So the word that wins at $\infty$ is never beaten at the places of items 2 and 3. At $\infty$ the action is the [dequantised action](#def:dequantised-action), and item 1 is a case of [the least-action principle](#prop:least-action-principle).

**What the finite places say.** Almost nothing is selected there: for the stabiliser rule every candidate ties. The places $\Phi_4(q) = q^2+1$ and $\Phi_8(q) = q^4 + 1$ are left out in item 2 because the actions there are not all equal. At $\Phi_4$ the words $\sigma_0$ and $\sigma_1$ still have the least action, $1$, shared with other words. At $\Phi_8$ they do not: the trace of $\sigma_0^2$ vanishes there and that of $\sigma_0$ does not.

Both places are cancelling. Take $\Phi_n(q)$ as uniformiser, and call a place *non-cancelling* on a set of words if the initial coefficients of the traces lie in $u\,C$ for one unit $u$ and one positive cone $C$ of the residue field, a set closed under addition and multiplication without $0$. At $\Phi_4$ the traces of $\sigma_0$ and $\sigma_0^2$ have initial coefficients $-i$ and $2$, and $(2\cdot(-i))^2 + 2^2 = 0$, so no such $u$ and $C$ exist. At $\Phi_8$ the quotient of the two coefficients is a primitive eighth root of unity, with the same conclusion. So the selected words have the least action at every non-cancelling place.

**The place $q = 0$.** The bar involution $q \mapsto q^{-1}$ exchanges $0$ and $\infty$ and sends each $\sigma$ to $\sigma^{-1}$. Since $z(q) - (q - q^{-1}) = z(q^{-1})$, the mirror word $\bar w$ satisfies $\mathrm{tr}_M(T_{\bar w})(q) = \mathrm{tr}_M(T_w)(q^{-1})$, and $a_0(\bar w) = a_\infty(w)$. So least action at $0$ for the mirror words is item 1. For the positive words themselves it fails: among the bonds $\sigma_5^2$ has $a_0 = 0$ and $\sigma_4\sigma_5\sigma_4$ has $a_0 = -3$.

**The selection matters.** For positive words that come from no selection rule the statement fails. The full twists $\Delta^2$ and $\Delta^4$ on three strands are a counterexample at $\Phi_4$. Reading the valuation in place of the trace is Maslov dequantisation \cite{litvinov2007}, done at each place as in non-archimedean tropical geometry \cite{einsiedlerkapranovlind2006}; [the degree lemma](#lem:degree-max-plus-homomorphism) is the case $\infty$. The families in [the survey of optimisations](#rem:least-action-families) are further test cases.
