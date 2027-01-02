[Every domain-stable orbit of $\mathcal{C}_q$ converges](#meqou-foundations:thm:q-affine-convergence). Four questions about the map remain open:

1. **Which periodic series are Laurent polynomials?** Writing $t = 1 + q$, a domain-stable element with odd steps at positions $i_1 < i_2 < \cdots$ expands in $\mathbb{Z}[[t]]$ (where $[3]_q = 1 - t + t^2$ is a unit) as

$$
P = -\sum_{j \geq 1} t^{\,i_j}\,[3]_q^{-j}.
$$

By the convergence theorem the sequence $(i_j)$ of a domain-stable element is eventually periodic: from some point on there are no odd steps, only odd steps, or odd and even steps in alternation. Deciding which sequences of this kind sum to a Laurent polynomial in $q$ is open.

2. **Characterising liftable integers.** For integers $n = P(1)$ admitting a domain-stable lift, the convergence theorem gives classical convergence, yet liftable integers are sparse: an odd step into $[2]_q^k q^{-1}$ (lifting $2^k$) exists if and only if $[3]_q \mid ([2]_q^{k+1} - q)$, which evaluation at a primitive cube root of unity shows holds precisely for $k \equiv 1 \pmod{6}$ (so $85 = (2^8 - 1)/3$ lifts, whereas $5 = (2^4 - 1)/3$ and $3$ do not, and nonzero constants are not domain-stable).

3. **Dynamics of the mod-$2$ shadow.** Reducing $\mathcal{C}_q$ modulo $2$ produces a total map $\bar{\mathcal{C}}$ on $\mathbb{F}_2[q^{\pm 1}]$ sending $f \mapsto f/(1 + q)$ when $f(1) = 0$ and $f \mapsto ((1 + q + q^2)f + 1)/(1 + q)$ when $f(1) = 1$. The mod-$2$ shadow of a domain-stable $\mathbb{Z}[q^{\pm 1}]$ orbit is eventually periodic, because the orbit converges. Unlike the $\mathbb{F}_2[x]$ analogue with multiplier $1 + x$, whose orbits all converge \cite{hicksmullenyucaszavislak2008}, numerical experiments indicate unbounded-degree orbits for $\bar{\mathcal{C}}$ on $\mathbb{F}_2[q^{\pm 1}]$, so the convergence theorem has no direct analogue there, and the long-term behaviour of $\bar{\mathcal{C}}$ on all of $\mathbb{F}_2[q^{\pm 1}]$ is open.

4. **Constructing a Hecke-algebra lift.** Formulating the third face of [proposed braid faces](#rem:collatz-three-forms) as a mathematical statement requires defining a partial or total lift of $\mathcal{C}_q$ to $H_n(q)$ compatible with the Markov trace.
