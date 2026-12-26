Let $R = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}$ and $L = \begin{pmatrix} 1 & 0 \\ 1 & 1 \end{pmatrix}$, so that $L^{-1} = \begin{pmatrix} 1 & 0 \\ -1 & 1 \end{pmatrix}$, and let $\rho \colon B_3 \to \mathrm{SL}_2(\mathbb{Z})$ be the map $\sigma_0 \mapsto R$, $\sigma_1 \mapsto L^{-1}$ of Proposition \ref{prop:lepton-connector-monodromy}. Write $\Delta = \sigma_0\sigma_1\sigma_0$ for the half twist, so that $\Delta^2$ is the full twist, and let $\pi \colon B_3 \to S_3$ be the homomorphism $\sigma_0 \mapsto (0\,1)$, $\sigma_1 \mapsto (1\,2)$ that sends a braid to the permutation of its strands.

1. *The map.* $R L^{-1} R = L^{-1} R L^{-1}$, so $\rho$ is well defined. Moreover
$$
  \rho(\Delta) = J := \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}, \qquad \rho(\Delta^2) = J^2 = -I ,
$$
so $\rho(\Delta)$ has order $4$ and the full twist goes to the central element $-I$.
2. *Full twists.* For every integer matrix $M \in M_2(\mathbb{Z})$ and every $k \ge 0$,
$$
  \operatorname{tr}\bigl(M\,\rho(\Delta^2)^k\bigr) = (-1)^k \operatorname{tr} M .
$$
In particular $\bigl|\operatorname{tr}\rho(\beta\,\Delta^{2k})\bigr| = \bigl|\operatorname{tr}\rho(\beta)\bigr|$ for every $\beta \in B_3$.
3. *Odd powers of the half twist.* $\operatorname{tr}\rho(\Delta^{2k+1}) = 0$ for every $k \ge 0$.
4. *The figure-eight word.* $\rho(\sigma_0\sigma_1^{-1}) = RL = \begin{pmatrix} 2 & 1 \\ 1 & 1 \end{pmatrix}$, of trace $3$. An integer $t$ with $|t| > 2$ has $|t| \ge 3$, so no integer trace lies strictly between $2$ and $3$.
5. *Its root.* Let $K$ be a commutative ring in which $2$ is invertible, and let $s \in K$ satisfy $s^2 = 5$. Then $\lambda = (3 + s)/2$ is a unit of $K$, with $\lambda^{-1} = (3 - s)/2$, and
$$
  \lambda + \lambda^{-1} = 3 .
$$
6. *Parity.* For every $\beta \in B_3$, the permutation $\pi(\beta)$ is odd if and only if it has exactly two cycles, fixed points counted as cycles, that is, if and only if $\pi(\beta)$ is a transposition.

Part 2 says that full twists, which are central in $B_3$, can change the trace of the image only by a sign. By the Nielsen–Thurston classification, read through $\rho$, a three-braid $\beta$ is periodic if $|\operatorname{tr}\rho(\beta)| < 2$ or $\rho(\beta) = \pm I$, reducible if $|\operatorname{tr}\rho(\beta)| = 2$ and $\rho(\beta) \ne \pm I$, and pseudo-Anosov if $|\operatorname{tr}\rho(\beta)| > 2$, and in the pseudo-Anosov case its dilatation $\lambda$ solves $\lambda + \lambda^{-1} = |\operatorname{tr}\rho(\beta)|$. That classification is background and is not part of the proposition. Read through it, part 2 says that the type and the dilatation do not change under full twists, part 3 says that every $\Delta^{2k+1}$ is periodic, and parts 4 and 5 say that $\sigma_0\sigma_1^{-1}$, which is conjugate to the connector $g$ of Remark \ref{rem:vol41-from-connector}, has the least absolute trace, $3$, that a pseudo-Anosov three-braid can have, with dilatation $\lambda = (3 + \sqrt{5})/2$, the square of the golden ratio.

The closure of $\beta$ has one component for each cycle of $\pi(\beta)$, since following a strand around the closure visits exactly the strands of its cycle. Read this way, part 6 says that the closure of a three-braid has exactly two components if and only if its permutation is odd. The identification of components with cycles is background; the proposition is the statement about $\pi(\beta)$.
