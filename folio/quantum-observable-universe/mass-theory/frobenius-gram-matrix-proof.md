*Proof.* Every entry of $G$ is the Markov trace of a product of two basis elements, so the proof has two parts: reduce each product to the normal-form basis using the quadratic Hecke relation, then apply the trace, which is known on the six basis elements. The degeneracy and the spectra are then properties of an explicit matrix of rational functions, and the one structural input is that the Markov value $z = q^3/(q^2+1)$ is a root of one factor of the determinant.

Write $T_w$ for the normal-form basis element of $w \in S_3$, so the basis is $T_1 = 1$, $T_{s_0} = \sigma_0$, $T_{s_1} = \sigma_1$, $T_{s_0s_1} = L_+$, $T_{s_1s_0} = L_-$, $T_{w_0} = e^-$. Left multiplication by a generator is $\sigma_i T_w = T_{s_iw}$ if $\ell(s_iw) > \ell(w)$ and $\sigma_i T_w = h\,T_w + T_{s_iw}$ otherwise, the second case being $\sigma_i^2 = h\sigma_i + 1$. Iterating this rule gives the four reductions listed in the statement; for instance $\sigma_0 e^- = \sigma_0^2\sigma_1\sigma_0 = h e^- + \sigma_1\sigma_0 = he^- + L_-$, and $L_+L_- = \sigma_0\sigma_1^2\sigma_0 = h\,\sigma_0\sigma_1\sigma_0 + \sigma_0^2 = he^- + h\sigma_0 + 1$. The remaining products of basis elements are either basis elements or reduce in the same way.

The Markov trace is determined on the basis by $\mathrm{tr}_M(1) = 1$, $\mathrm{tr}_M(\sigma_0) = \mathrm{tr}_M(\sigma_1) = z$, $\mathrm{tr}_M(L_\pm) = z^2$ (Markov property $\mathrm{tr}_M(x\sigma_1) = z\,\mathrm{tr}_M(x)$ for $x \in H_2(q)$) and $\mathrm{tr}_M(e^-) = hz^2 + z$ ([the three-strand Markov trace identity](#prop:corrected-markov-trace)). Applying it to each reduced product gives the displayed entries; for example $g_{15} = \mathrm{tr}_M(\sigma_0e^-) = h(hz^2+z) + z^2$ and $g_{34} = h(hz^2+z) + hz + 1 = (hz+1)^2$. Symmetry follows from $\mathrm{tr}_M(b_ib_j) = \mathrm{tr}_M(b_jb_i)$.

Expanding the determinant of the resulting matrix of rational functions in $q$ and $z$ gives
$$
  \det G = -\frac{(z-q)^5(qz+1)^5\bigl((q^2+1)z - q^3\bigr)(q^3z + qz + 1)}{q^8}.
$$
At $z = q^3/(q^2+1)$ the factor $(q^2+1)z - q^3$ vanishes, so $\det G = 0$ identically in $q$, while the leading $5 \times 5$ principal minor (on $1, \sigma_0, \sigma_1, L_+, L_-$) equals
$$
  -\frac{(q^4+1)(q^2-q+1)^4(q^2+q+1)^4}{(q^2+1)^{10}} \neq 0
$$
for real $q$. Hence the radical of the pairing is exactly one-dimensional; it is the $(1^3)$ block, on which $y_{(1^3)} = 0$, and the pairing is non-degenerate on the five-dimensional quotient $\mathrm{TL}_3(q)$.

For the spectra, put
$$
  a(q) = \frac{q^4+q^2+1}{(q^2+1)^2}, \qquad b(q) = \frac{q^8+q^6+2q^4+q^2+1}{q^2+1}.
$$
At $z = q^3/(q^2+1)$ the characteristic polynomial of the bilinear Gram matrix factors as $\lambda(\lambda - a)^3(\lambda + a)(\lambda - b)$ up to a nonzero constant, so its eigenvalues are $0$, $a$ (three times), $-a$ and $b$. The star pairing replaces $b_j$ by $b_j^*$, which interchanges the columns of $L_+$ and $L_-$; its characteristic polynomial factors as $\lambda(\lambda - a)^4(\lambda - b)$. Since $a, b > 0$ for real $q$, the star pairing is positive semidefinite of signature $(5,0,1)$, and the bilinear pairing is indefinite, with the single null direction common to both. The decimal spectrum quoted in the statement is the numerical value of $0, \pm a, b$ at the paper's working value $q_0$; the argument above is symbolic in $q$. $\square$
