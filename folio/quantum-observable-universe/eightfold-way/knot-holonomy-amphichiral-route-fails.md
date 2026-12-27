One might hope to prune a second route: if the complex conjugate of the holonomy of $K$ were the
holonomy of the mirror image, then an amphichiral knot would have a holonomy isomorphic to its
complex conjugate. The premise is not correct as stated. An orientation-reversing homeomorphism
$h$ of $S^3$ with $h(K) = K$ induces an automorphism $h_*$ of $\pi_1(S^3 \setminus K)$, and pulling
the hyperbolic structure back along $h$ reverses orientation, which conjugates the holonomy; by
Mostow rigidity the two structures agree, so what amphichirality gives is
$$\bar\rho_K \cong \rho_K \circ h_*,$$
an isomorphism only after twisting by $h_*$, not $\bar\rho_K \cong \rho_K$.

The figure-eight knot $4_1$ shows that the twist cannot be dropped. It is amphichiral, and its
group $\langle a, b \mid wa = bw \rangle$, $w = a^{-1} b a b^{-1}$, has the holonomy found by Riley
[@riley1972]:
$$\rho(a) = \begin{pmatrix} 1 & 1 \\ 0 & 1 \end{pmatrix}, \qquad
\rho(b) = \begin{pmatrix} 1 & 0 \\ -\omega & 1 \end{pmatrix}, \qquad \omega^2 + \omega + 1 = 0;$$
the relation $\rho(w)\rho(a) = \rho(b)\rho(w)$ holds exactly when $\omega^2 + \omega + 1 = 0$.
Multiplying, $\rho(ab) = \begin{pmatrix} 1 - \omega & 1 \\ -\omega & 1 \end{pmatrix}$, so
$\operatorname{tr} \rho(ab) = 2 - \omega$, which is not real. Isomorphic representations have equal
traces, and $\operatorname{tr} \bar\rho(ab) = 2 - \bar\omega \neq 2 - \omega$, so
$\bar\rho \not\cong \rho$. The traces generate $\mathbb{Q}(\sqrt{-3})$.

Complex conjugation is also a different operation from taking duals: for $\mathrm{SL}(2,
\mathbb{C})$ every representation is already self-dual, whatever the knot, so amphichirality adds
nothing to the self-duality used in [the holonomy proposition](#prop:knot-holonomy-self-dual-routes).
