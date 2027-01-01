**Four distinct origins of denominators, and how each clears over any commutative ring**

Across the period, saddle, and invariant formulas of the preceding sections, rational denominators enter through four mathematically distinct mechanisms: factorial weights $1/n!$ in exponential and Borel generating series, odd-integer integration weights $1/(2n + 1)^w$ in the $X = 1/16$ Catalan resolvents of [the Huygens–Abel–Catalan period bridge](#meqou-geometry-and-mass:thm:abel-catalan-ballot-period-bridge), root-of-unity evaluations in Kashaev sums, and rational functions of $q$ in normalized knot traces. Separating those four mechanisms places each construction over an arbitrary commutative ring $R$ without field division and isolates the exact minimal localization where inversion is unavoidable.

*Let $R$ be any commutative ring. Then:*

1. ***Grothendieck–Berthelot divided-power Hurwitz ring and pure-integer $4_1$ even cumulants.*** *Equip the formal divided-power module $R\langle\langle u\rangle\rangle$ (basis $\gamma_n = u^{[n]}$) with the binomial Hurwitz product*

$$
  (f \star g)_n \;=\; \sum_{i=0}^n \binom{n}{i}\,f_i\,g_{n-i}
  \qquad\text{so that}\qquad
  \gamma_i \star \gamma_j \;=\; \binom{i+j}{i}\,\gamma_{i+j}.
$$

*Then $R\langle\langle u\rangle\rangle$ is a commutative ring in every characteristic, the shift derivative $(\partial_{\mathrm{DP}} f)_n = f_{n+1}$ satisfies the Leibniz rule $\partial_{\mathrm{DP}}(f \star g) = (\partial_{\mathrm{DP}} f) \star g + f \star (\partial_{\mathrm{DP}} g)$, the unit-coefficient series $\exp_{\mathrm{DP}}(a u) = \sum_{n=0}^\infty a^n \gamma_n$ satisfies $\exp_{\mathrm{DP}}(a u) \star \exp_{\mathrm{DP}}(b u) = \exp_{\mathrm{DP}}((a + b)u)$ with inverse $\exp_{\mathrm{DP}}(-u) \in R\langle\langle u\rangle\rangle^\times$ and no $1/n!$ denominators, and the factorial ring homomorphism $\tau_{\mathrm{H}} \colon R[[u]] \to R\langle\langle u\rangle\rangle$ ($f_n \mapsto n!\,f_n$) lifts the $(27/4)^m$-rescaled even $4_1$ cumulant series of [the Reidemeister-torsion denominator theorem](#meqou-geometry-and-mass:thm:torsion-rescaling-24k-denominators) into $R = \mathbb{Z}$ as*

$$
  \Phi_{4_1}^{\mathrm{even}} \;=\; \gamma_2 + 147\,\gamma_4 + 155919\,\gamma_6 + 627382323\,\gamma_8 \;\in\; \mathbb{Z}\langle\langle u\rangle\rangle.
$$

2. ***Odd-Euler Picard–Fuchs differential formulation of the Catalan period tower.*** *In $R[[X]]$, let $B(X) = \sum_{n=0}^\infty \binom{2n}{n} X^n$ and let $\mathcal{D}_{\mathrm{odd}} = 2\vartheta_X + 1$ ($\vartheta_X = X\,\partial_X$), which multiplies the $n$-th coefficient by $2n + 1$. Then $B(X)$ satisfies the division-free Picard–Fuchs equation $(1 - 4X)\vartheta_X B(X) - 2X B(X) = 0$ over every $R$; any pair $(P_1, P_2) \in R[[X]]^2$ satisfying $\mathcal{D}_{\mathrm{odd}} P_1 = B(X)$ and $\mathcal{D}_{\mathrm{odd}} P_2 = P_1$ obeys $(2n + 1)^2 [X^n]P_2 = \binom{2n}{n}$ and the order-$3$ Picard–Fuchs equation*

$$
  \bigl[(1 - 4X)\vartheta_X - 2X\bigr]\,(2\vartheta_X + 1)^2 P_2 \;=\; 0,
$$

*is unique whenever $R$ has no $\mathbb{N}$-torsion, admits no solution in $\mathbb{Z}[[X]]$ (since $3 \nmid \binom{2}{1} = 2$), and is inhabited over $\mathbb{Q}$ (or $\mathbb{Z}[(2n + 1)^{-1}_{n \ge 1}]$) by the Catalan period series for $\pi/3$ and $\mathrm{Vol}(4_1)/2$.*

3. ***Bar-symmetric pure-integer Habiro expansion in $R[[u]]$.*** *Define Chebyshev chord polynomials $A_j(u) \in R[u]$ by $A_0 = 2$, $A_1 = 2 + u$, and $A_{j+2} = (2 + u) A_{j+1} - A_j$, so $A_j(q + q^{-1} - 2) = q^j + q^{-j}$ for every unit $q \in R^\times$. Because $u \mid \bigl(2 - A_{j+1}(u)\bigr)$ in $R[u]$, the $m$-th cyclotomic product $\prod_{j=1}^m \bigl(2 - A_j(u)\bigr)$ is divisible by $u^m$, stabilizing $u$-adically in $R[[u]]$ without denominators to*

$$
  J(4_1; u) \;=\; 1 - u + 4 u^2 - 35 u^3 + 543 u^4 - 13162 u^5 + 459507 u^6 - \cdots \;\in\; R[[u]].
$$

4. ***Universal affine localization subring.*** *Let $I = (q, q - 1, q^2 + 1) \in (R^\times)^3$ be an $R$-point of the affine scheme $\mathrm{Spec}\,\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$, and write $h = q - q^{-1}$. Then $\hbar_q = 1 - q^{-1} = q^{-1}(q - 1) \in R^\times$, $u = q + q^{-1} - 2 = q^{-1}(q - 1)^2 \in R^\times$, the Markov weight $z = q^3(q^2 + 1)^{-1} \in R^\times$, the dimensionless ratios $e_0 = q^{-1}(q - 1)^{-1}$ and $e_{\mathrm{osc}} = (q - 1)^{-2}$ satisfying $q^2 \hbar_q e_0 = 1$ and $(q - 1)^2 e_{\mathrm{osc}} = 1$, the $(q^2 + 1)$-cancelled Borromean factor*

$$
  F_{\mathrm{Bor}}(q) \;=\; (4 + h^2 - 3 h^4 - h^6)(q^4 + q^2 + 1)\,q^{-4}(q^2 + 1)^{-1} \;\in\; R,
$$

*and the untwisted spin-$1$ triple-tensor projector ranks $(4, 4)$ are all defined inside $R$ and commute functorially with every ring homomorphism $\varphi \colon R \to S$.*

**Why replacing division by operators and localizations sharpens the arithmetic**

Replacing $(2\vartheta_X + 1)^{-2} B(X)$ by the differential relation $(2\vartheta_X + 1)^2 P_2 = B(X)$ separates the universal differential identity (which holds mod $p$ for every prime $p$, including $p = 2$ where $2\vartheta_X + 1 \equiv 1$) from the arithmetic obstruction to integrating term-by-term over $\mathbb{Z}$, namely the odd denominators $(2n + 1)^{-2}$ starting with $3 \nmid 2$ at $n = 1$. In the same way, Habiro's cyclotomic expansion \cite{habiro2008} shows that Kashaev's finite sum $\sum_{m=0}^M \prod_{j=1}^m (2 - q^j - q^{-j})$ needs no root of unity at all once rewritten in the bar-symmetric chord $u = q + q^{-1} - 2$, while factoring $h^2 + 4 = (q + q^{-1})^2 = q^{-2}(q^2 + 1)^2$ against $[3]_q! = q^{-3}(q^2 + 1)(q^4 + q^2 + 1)$ cancels one factor of $q^2 + 1$ identically, showing that every rational $q$-observable above already lives over the three-unit localization $\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$.

**Scope**

Divided-power rings in positive and mixed characteristic originate with Grothendieck's crystalline programme \cite{grothendieck1968-crystals}, developed by Berthelot \cite{berthelot1974}, cyclotomic knot expansions in $\mathbb{Z}[q, q^{-1}]$ with Habiro \cite{habiro2008}, and the modular structure of $4_1$ perturbative series with Garoufalidis and Zagier \cite{garoufalidis-zagier2023}. What is unified here is the explicit four-part commutative-ring dictionary: binomial Hurwitz series lifting the first four even $4_1$ cumulants to $\mathbb{Z}\langle\langle u\rangle\rangle$, the order-$3$ Picard–Fuchs annihilator and $\mathbb{Z}$-obstruction for the Catalan period tower, the explicit $u$-adic Habiro series $J(4_1; u) \in R[[u]]$ through $u^6$, and functorial base change on $\mathrm{Spec}\,\mathbb{Z}[q, q^{-1}, (q - 1)^{-1}, (q^2 + 1)^{-1}]$.

Note the boundary of each denominator-free lift: odd-rung $4_1$ cumulants $(2m+1)!\,z_{2m+1}$ retain Bernoulli prime denominators $p \ge 5$ starting at $3!\,z_3 = 1081/120$ (prime $5$), and evaluating $J(4_1; u)$ at a real parameter $q_0 > 1$ diverges factorially as an asymptotic expansion even though every formal coefficient in $R[[u]]$ is an integer.
