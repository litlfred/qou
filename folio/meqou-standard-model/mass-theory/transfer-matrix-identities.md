The three typed transfer matrices satisfy two exact identities. Write
$h = q - q^{-1}$ and $[2]_q = q + q^{-1}$, so that
$T_{pp} = \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}$,
$T_{nn} = \begin{pmatrix} 0 & 1 \\ 1 & -h \end{pmatrix}$ and
$T_{pn} = \begin{pmatrix} h/2 & 1 \\ 1 & -h/2 \end{pmatrix}$.

**Statement**

**(i)** In $\mathrm{M}_2(\mathbb{Z}[q^{\pm 1}])$,
$T_{pp} \cdot T_{nn} = T_{nn} \cdot T_{pp} = I$.

**(ii)** The mixed crossing has half-integer entries, so its identity is
stated in cleared form. In $\mathrm{M}_2(\mathbb{Z}[q^{\pm 1}])$,
$(2T_{pn})^2 = [2]_q^2 \cdot I$; equivalently, in
$\mathrm{M}_2(\mathbb{Z}[\tfrac12][q^{\pm 1}])$,
$T_{pn}^2 = \dfrac{[2]_q^2}{4} \cdot I$.

Both identities specialize the particle-free [ring-first Hecke transfer-matrix identities](#meqou-foundations:prop:hecke-transfer-matrix-identities) (with $(T_+, T_-, T_0) \mapsto (T_{pp}, T_{nn}, T_{pn})$), which are the images, in the regular representation on the basis $(\sigma, 1)$, of the [transfer-element identities](#meqou-foundations:prop:transfer-element-identities) $\sigma(\sigma - h) = 1$ and $(2\sigma - h)^2 = [2]_q^2$ in the Hecke algebra.

The corollaries — nuclear binding from mixed crossings and the scalar
pairing per mixed-crossing pair — are collected in
[the transfer-matrix-identity corollaries](#rem:transfer-matrix-identities-context).
