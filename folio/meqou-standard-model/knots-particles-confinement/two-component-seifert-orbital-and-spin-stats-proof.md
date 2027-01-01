Each item reduces to one elementary fact: squares of transpositions are trivial (item 1), the two Euler relations are linear in $g$ and $b_1$ (item 2), the transfer matrix satisfies its quadratic characteristic equation (item 3), and parity is additive under admissible coupling (item 4).

**Part (1): Braid-group permutation homomorphism and two-cycle induction.**
Adjacent transpositions $\tau_i = (i, i+1) \in \mathfrak{S}_{m+1}$ satisfy $\tau_i^2 = 1$, commute whenever $\lvert i - j\rvert \ge 2$ because $\{i, i+1\} \cap \{j, j+1\} = \varnothing$, and map both sides of the Artin relation $\sigma_i\sigma_{i+1}\sigma_i = \sigma_{i+1}\sigma_i\sigma_{i+1}$ to $(i, i+2)$ \cite{kassel2008}, descending to $\pi \colon B_{m+1} \to \mathfrak{S}_{m+1}$. At $n = 1$, $\pi(e_1) = (0, 1)(1, 2)(0, 1) = (0, 2)$, fixing $1$ and swapping $0 \leftrightarrow 2$ with sign $-1$. Inducting from $n$ to $n + 1$, right-multiplying the embedded word $e_n$ by $\sigma_{n+1} = (n+1, n+2)$ leaves $1$ fixed, maps $0 \mapsto 2$ and $k \mapsto k + 1$ for $2 \le k \le n$, sends $n + 1 \mapsto n + 2 \mapsto n + 2$, and sends $n + 2 \mapsto n + 1 \mapsto 0$. Hence $\{1\}$ is the unique fixed point, $\{0, 2, \dots, n+1\}$ forms a single $(n+1)$-cycle, $\mathrm{sgn}\,\pi(e_n) = (-1)^{n+2} = (-1)^n$, and right-multiplying by $\sigma_{i_r}^2$ multiplies $\pi(e_n)$ by $\tau_{i_r}^2 = 1$. The word $e_n$ has $n + 2$ letters and each $\sigma_{i_r}^2$ adds two, so $w_{n,\ell}$ has $c = n + 2 + 2\ell$ crossings on $s = n + 2$ strands.

**Part (2): Arithmetic of the two Euler relations.**
With $s = n + 2$, $c = n + 2 + 2\ell$ and $r = 2$ we have $s - c = -2\ell$. The first relation reads $-2\ell = 2 - 2g - 2 = -2g$, so $g = \ell$. The second reads $1 - b_1 = -2\ell$, so $b_1 = 2\ell + 1$. The sum follows by induction on $n$, since $k^2 + (2k + 1) = (k + 1)^2$. For the last claim, $c - s = 2g$ and $c' - s = 2g'$ because both differences are even, so $c' - c = 2(g' - g)$. Hence $\lvert c' - c\rvert = 2$ exactly when $\lvert g' - g\rvert = 1$, and changing $g$ by one changes the sign of $(-1)^g$.

**Part (3): Algebraic transfer-matrix eigenvalues and recurrence.**
Expanding $2 \times 2$ matrix products over $R$ with $q q^{-1} = 1$ gives $\det T_{\gamma e}(q) = 0 - 1 = -1$, $(q - q^{-1})^2 + 4 = q^2 + 2 + q^{-2} = (q + q^{-1})^2$, $T_{\gamma e}(q)^2 = (q - q^{-1}) T_{\gamma e}(q) + I_2$, and

$$
  \begin{pmatrix} -q^{-1} & 1 \\ 1 & -q \end{pmatrix}
  \begin{pmatrix} q & 1 \\ 1 & q^{-1} \end{pmatrix}
  \;=\;
  \begin{pmatrix} -1 + 1 & -q^{-2}\cdot q + q^{-1} \\ q - q & 1 - 1 \end{pmatrix}
  \;=\; 0.
$$

Multiplying $T_{\gamma e}(q)^2 = (q - q^{-1}) T_{\gamma e}(q) + I_2$ on the right by $T_{\gamma e}(q)^k v_0$ and reading entry $0$ yields $\widehat{V}(k + 2) = (q - q^{-1})\widehat{V}(k + 1) + \widehat{V}(k)$.

**Part (4): Parity is additive under admissible coupling.**
If $c$ is admissible for $a, b$ then $c \equiv a + b \pmod 2$, and $(-1)^x$ depends only on the parity of $x$, so $(-1)^c = (-1)^a(-1)^b$ in $R$. By induction on the list, a number reached from a list has the sign $(-1)^{\text{sum of the entries}}$. The even entries contribute $1$ and each of the $m$ entries equal to $1$ contributes $-1$, which gives $(-1)^m$. From $(1, 1, 1)$: $0$ and $1$ give $1$, then $1$ and $1$ give $2$, and $2$ and $1$ give both $1$ and $3$.

Comparing the three candidate parity invariants clarifies their exact domains:
- *Two-strand torus family $T(2, k) = \widehat{\sigma_0^k}$ ($B_2$):* $\pi(\sigma_0^k) = 1 \iff 2 \mid k$, so closure component parity ($r = 1$ for odd $k$, $r = 2$ for even $k$) accidentally coincides with $\mathrm{sgn}\,\pi(\sigma_0^k) = (-1)^k$.
- *Ground Hopf :refterm[electron]{#electron-knot} $e_1 = \sigma_0\sigma_1\sigma_0 \in B_3$ versus $\sigma_0^2 \in B_2$:* both close to $T(2,2)$ ($r = 2$), so component parity fails on $e_1$; permutation sign $\mathrm{sgn}(\pi) = (-1)^{s - r}$ already distinguishes $\sigma_0^2$ ($+1$) from $e_1$ ($-1$), yet flips to $(-1)^n = +1$ at even stabilized shells $e_2 \in B_4$ and gives $+1$ on pure three-component Borromean braids ($\pi = \mathrm{id}$, $s = r = 3$).
- *Sign $(-1)^m$ of the spin-$1/2$ strand count:* even entries do not change it, so it is the same for every $e_n$. Deriving the spatial screening and the $1/n^2$ Coulomb energy coefficient from the two-component Seifert area functional lies beyond the combinatorial identities proved here.
