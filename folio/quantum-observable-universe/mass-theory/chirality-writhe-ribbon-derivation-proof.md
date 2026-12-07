Changing the framing by $w$ full twists multiplies each Wedderburn channel of the Markov trace by a power of $q$. That power is $q^{2w\kappa_\lambda}$, where $\kappa_\lambda$ is the total content of $\lambda$. Each such factor is $1 + w\kappa_\lambda h$ to first order in $h = q - q^{-1}$. Averaging over the channels with the weights the trace gives them turns the first-order term into $w\,h$ times an *average content* $\langle c\rangle_\beta$. So what the argument proves is

$$
  a_K(\beta) \;=\; 1 + w(\beta)\,\langle c\rangle_\beta\,h + O(h^2),
  \qquad
  \langle c\rangle_\beta = \frac{\sum_\lambda y_\lambda\,\chi^\lambda(\beta)\,\kappa_\lambda}{\sum_\lambda y_\lambda\,\chi^\lambda(\beta)}.
$$

The displayed formula of the statement, $1 + w h$, is the case $\langle c\rangle_\beta = 1$. The proof below establishes the general formula, and with it the statement exactly for the braids whose average content is $1$.

**The framed factor.** Work at real $q > 0$, and write the [Markov trace](#thm:jones-markov-trace) on $H_n(q)$ in Wedderburn form, $\mathrm{tr}_M = \sum_{\lambda \vdash n} y_\lambda \chi^\lambda$. Here $\chi^\lambda$ is the irreducible character and $y_\lambda$ is the Young-diagram weight. Changing the framing of the closure by the writhe $w$ inserts $w$ copies of the central full twist $\Delta_n^2$. The chirality factor in this framing is the ratio of the twisted trace to the untwisted one:

$$
  a_K(\beta) = \frac{\mathrm{tr}_M(\beta\,\Delta_n^{2w})}{\mathrm{tr}_M(\beta)},
$$

which is defined whenever $U := \mathrm{tr}_M(\beta) = \sum_\lambda y_\lambda\chi^\lambda(\beta) \neq 0$.

**Step 1: the twist acts by $q^{2\kappa_\lambda}$ on $V_\lambda$.** The full twist factors as the product of the multiplicative Jucys–Murphy elements, $\Delta_n^2 = L_1 L_2 \cdots L_n$, with $L_1 = 1$ and $L_{k+1} = \sigma_k L_k \sigma_k$. In Young's seminormal basis of $V_\lambda$, $L_k$ acts on the vector of a standard tableau $T$ by $q^{2c_T(k)}$, where $c_T(k)$ is the content (column minus row) of the box containing $k$ \cite[Ch. 3]{mathas1999}. The product over $k$ is the same scalar $q^{2\kappa_\lambda}$ for every $T$, with $\kappa_\lambda = \sum_{x \in \lambda} c(x)$. So $\Delta_n^2$ is central, as it must be, and acts on $V_\lambda$ by that scalar. In small cases this follows directly from the quadratic relation $\sigma^2 = h\sigma + 1$. On $H_2$ the full twist is $\sigma_1^2$, which acts by $q\cdot q = q^2$ on the symmetric channel ($\kappa = 1$) and by $(-q^{-1})^2 = q^{-2}$ on the alternating one ($\kappa = -1$). On $H_3$ the contents $3, 0, -3$ of $(3), (2,1), (1^3)$ give $q^6, 1, q^{-6}$. The general eigenvalue is cited \cite{mathas1999,kassel1995}.

Since a central element acts on each $V_\lambda$ by a scalar, $\chi^\lambda(\beta\,\Delta_n^{2w}) = q^{2w\kappa_\lambda}\chi^\lambda(\beta)$, and therefore

$$
  a_K(\beta) - 1 \;=\; \frac{1}{U}\sum_\lambda y_\lambda\,\chi^\lambda(\beta)\,\bigl(q^{2w\kappa_\lambda} - 1\bigr).
$$

**Step 2: expansion in $h$.** Write $q = e^t$. Then $h = 2\sinh t$, so $t = \operatorname{arsinh}(h/2) = h/2 + O(h^3)$ is a real-analytic odd function of $h$. Hence for each integer $m$

$$
  q^{2m} = e^{2mt} = 1 + m\,h + h^2\,\rho_m(h),
$$

with $\rho_m$ real-analytic, and in particular bounded, near $h = 0$. At $q = 1$ both sides equal $1$.

**Step 3: assembling.** Apply Step 2 with $m = w\kappa_\lambda$ in each of the finitely many channels and substitute into the formula of Step 1:

$$
  a_K(\beta) = 1 + w\,h\,\frac{\sum_\lambda y_\lambda\chi^\lambda(\beta)\kappa_\lambda}{U} + h^2\,\frac{\sum_\lambda y_\lambda\chi^\lambda(\beta)\,\rho_{w\kappa_\lambda}(h)}{U}.
$$

The middle term is $w\,h\,\langle c\rangle_\beta$. The last term is $h^2$ times a quantity that stays bounded as long as $U$ stays away from $0$. This is the claimed expansion. The first-order coefficient is linear in the writhe, as the statement asserts, and it is weighted by the average content rather than equal to $1$.

Two consequences can be read off directly. For $w = 0$, for instance an amphichiral closure, the linear term vanishes and $a_K = 1 + O(h^2)$. For a braid whose trace lies entirely in the symmetric channel of $H_2$ ($\kappa = 1$), $\langle c\rangle_\beta = 1$, and the statement's $1 + w h$ holds exactly to first order. ∎
