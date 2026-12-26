**Gram matrix (symbolic in $q$)**

**Proposition.**
*Let $h = q - q^{-1}$ and let $z = \mathrm{tr}_M(\sigma_0)$ be the Markov parameter, so that by [the three-strand Markov trace identity](#prop:corrected-markov-trace) the longest-word trace is $e := \mathrm{tr}_M(e^-) = \mathrm{tr}_M(\sigma_0\sigma_1\sigma_0) = hz^2 + z$. The $6 \times 6$ Gram matrix $G_{ij} = \mathrm{tr}_M(b_i \cdot b_j)$ over the normal-form basis $\{1, \sigma_0, \sigma_1, L_+, L_-, e^-\}$ of $H_3(q)$ is*

$$
  G
  =
  \begin{pmatrix}
    1     & z     & z     & z^2     & z^2     & hz^2+z \\
    z     & hz+1  & z^2   & hz^2+z  & hz^2+z  & g_{15} \\
    z     & z^2   & hz+1  & hz^2+z  & hz^2+z  & g_{15} \\
    z^2   & hz^2+z & hz^2+z & g_{15} & g_{34} & g_{35} \\
    z^2   & hz^2+z & hz^2+z & g_{34} & g_{15} & g_{35} \\
    hz^2+z & g_{15} & g_{15} & g_{35} & g_{35} & g_{55}
  \end{pmatrix}
$$

*where, substituting $e = hz^2 + z$ into each reduced basis product:*
- $g_{15} = h\,e + z^2 = (h^2 + 1)z^2 + hz$ (from $\sigma_0 \cdot e^- = he^- + L_-$ and $\sigma_1 \cdot e^- = L_- L_- = he^- + L_+$)
- $g_{34} = h\,e + hz + 1 = (hz + 1)^2$ (from $L_+ \cdot L_- = he^- + h\sigma_0 + 1$)
- $g_{35} = h^2 e + 2hz^2 + z = (h^3 + 2h)z^2 + (h^2 + 1)z$ (from $L_+ \cdot e^- = h^2e^- + hL_+ + hL_- + \sigma_1$)
- $g_{55} = (h^3+h)e + 2h^2z^2 + 2hz + 1 = (h^4 + 3h^2)z^2 + (h^3 + 3h)z + 1$ (from $e^- \cdot e^- = (h^3+h)e^- + h^2L_+ + h^2L_- + h\sigma_1 + h\sigma_0 + 1$)

*The matrix is **symmetric** ($G_{ij} = G_{ji}$, as the displayed entries show; this reflects the cyclicity of the
Markov trace), and for all $z$ and $h$ its determinant is
$$
  \det G = -\bigl(z^2 - hz - 1\bigr)^5\,\bigl((h^2+4)z^2 - (h^3+4h)z - 1\bigr),
$$
*which at $h = q - q^{-1}$ reads $q^8 \det G = -(z - q)^5(qz + 1)^5\bigl((q^2 + 1)z - q^3\bigr)(q^3 z + qz + 1)$. At the Markov parameter $z = q^3/(q^2 + 1)$ the $q$-antisymmetriser $(-q^3, q^2, q^2, -q, -q, 1)$ lies in the kernel of $G$, so $\det G = 0$ for every $q$, while the leading $5 \times 5$ principal minor $G_5$, on $1, \sigma_0, \sigma_1, L_+, L_-$, satisfies*
$$
  (q^2+1)^{10} \det G_5 = -(q^4+1)(q^2-q+1)^4(q^2+q+1)^4 ,
$$
*so $\det G_5 < 0$ whenever the coefficients are ordered, in particular for real $q$.*

What this gives for the rank, the spectra and the signatures of the bilinear and the star pairings is in [the Gram spectra remark](#rem:frobenius-gram-matrix-spectra).

The Markov-trace computation of the NF basis elements, the
operator-identification via the Frobenius dual, and the annihilation
identity $e^- \cdot e^+ = 1$ are collected in
[the Frobenius Gram-matrix context](#rem:frobenius-gram-matrix-context).
