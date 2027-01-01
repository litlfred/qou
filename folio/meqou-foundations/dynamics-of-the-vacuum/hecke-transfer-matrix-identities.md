*Let $R$ be a commutative ring, let $q \in R^{\times}$ be a unit, and write $h = q - q^{-1}$ and $[2]_q = q + q^{-1}$. Let $T_+ = T(h; 1, 0) = \begin{pmatrix} h & 1 \\ 1 & 0 \end{pmatrix}$, $T_- = T(h; 1, -h) = \begin{pmatrix} 0 & 1 \\ 1 & -h \end{pmatrix}$, and $2T_0 = T(h; 2, -h) = \begin{pmatrix} h & 2 \\ 2 & -h \end{pmatrix}$ be the three canonical [Hecke transfer matrix operators](#def:hecke-transfer-matrix-operator) in $\mathrm{M}_2(R)$. Then:*

1. *(Inverse pair.)* $T_+ T_- = T_- T_+ = I$ in $\mathrm{M}_2(R)$.
2. *(Cleared symmetric square.)* $(2T_0)^2 = [2]_q^2\,I$ in $\mathrm{M}_2(R)$.
3. *(Unscaled symmetric square when $2$ is a unit.)* For every $\iota \in R$ with $2\iota = 1$, writing $T_0 = T(h; 1, -h\iota) = \begin{pmatrix} h\iota & 1 \\ 1 & -h\iota \end{pmatrix}$ (in particular $T_0 \in \mathrm{M}_2(\mathbb{Z}[\tfrac{1}{2}][q^{\pm 1}])$ with $T_0^2 = \tfrac{[2]_q^2}{4}\,I$), one has $T_0^2 = (\iota^2 [2]_q^2)\,I$ in $\mathrm{M}_2(R)$.

All three identities are the regular-representation images, on the ordered basis $(\sigma, 1)$ of $R[\sigma]/(\sigma^2 - h\sigma - 1)$, of the [transfer-element identities](#prop:transfer-element-identities) $\sigma(\sigma - h) = (\sigma - h)\sigma = 1$ and $(2\sigma - h)^2 = [2]_q^2$.

> **Scope.** Items 1 and 2 require no division by $2$ and hold over every commutative ring with a unit $q$, in particular over $\mathbb{Z}[q, q^{-1}]$. Because $T_+$, $T_-$, and $2T_0$ are polynomials in a single generator matrix, they commute pairwise: adjacent opposite-writhe factors $T_+$ and $T_-$ cancel in any product chain, while every pair of symmetric factors $2T_0$ (or $T_0$ when $2$ is invertible) collapses to a scalar multiple of $I$.
