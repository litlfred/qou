The nucleon word $G = (\sigma_0\sigma_1^{-1})^3$ closes to the Borromean rings, so its colour-$k$ trace in the [colour–fidelity chart](#def:mass-tower-colour-fidelity) is the coloured Jones polynomial of that link with all three components coloured $V_k$. Habiro gives it as a terminating sum \cite{habiro2000}:
$$
  J_k(G) = \sum_{i=0}^{k} (-1)^i\, h^{4i} \left(\frac{[k+i+1]_q!}{[k-i]_q!}\right)^{3} \frac{([i]_q!)^2}{([2i+1]_q!)^2},
  \qquad h = q - q^{-1}.
$$
The sum has $k+1$ terms, so the nucleon trace needs no recoupling at any colour. At the proton pin it agrees with the colour engine used for the binding cost for every $k \le 20$.

The formula depends on the colour only through one variable. Write $\{n\} = q^n - q^{-n}$. Each factor pair satisfies $\{k+1+j\}\{k+1-j\} = x_k - y_j$, with $x_k = q^{2(k+1)} + q^{-2(k+1)}$ and $y_j = q^{2j} + q^{-2j}$. Hence $J_k(G)/[k+1]_q^3$ is a polynomial in $x_k$, written in the basis $\prod_{j \le i}(x - y_j)$. Up to the factor $-q^{2j}$ in each term, this is the Askey–Wilson basis $(az, a/z; q^2)_i$ with $z = q^{2(k+1)}$ and $a = q^2$. So the recurrence that the nucleon trace satisfies in the colour is of Askey–Wilson (q-Racah) type, at the top of the q-Askey scheme. It is not of little q-Jacobi or q-Bessel type.

The terms alternate in sign. At real $q > 1$ they cancel heavily, and $J_k(G)$ itself changes sign, for example at $k = 5$. A sign change of the nucleon trace at a single colour is therefore a property of the Borromean rings, not a numerical artefact.
