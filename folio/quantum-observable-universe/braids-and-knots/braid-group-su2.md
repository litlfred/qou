The :refterm[braid group]{#braid-group} $B_3$ acts on tensor products of the spin-$\tfrac{1}{2}$ representation $V = \mathbb{C}^2$ of $\mathcal{U}_q(\mathfrak{su}(2))$. The action on $V \otimes V$ is computed explicitly.

Choose the :refterm[standard basis]{#su2-basis} $\{e_1, e_2\}$ for $V$. The ordered basis for $V \otimes V$ is $\{e_1 \otimes e_1, e_1 \otimes e_2, e_2 \otimes e_1, e_2 \otimes e_2\}$. The braiding $\sigma \colon V \otimes V \to V \otimes V$ is the $R$-matrix of $\mathcal{U}_q(\mathfrak{su}(2))$. It acts on basis vectors by:
$$
  \sigma(e_i \otimes e_j)
  = q^{\delta_{ij}} e_j \otimes e_i + (q - q^{-1})\delta_{i < j} e_i \otimes e_j.
$$
In the ordered basis, the $4 \times 4$ matrix is:
$$
  R = \begin{pmatrix}
    q & 0 & 0 & 0 \\
    0 & q - q^{-1} & 1 & 0 \\
    0 & 1 & 0 & 0 \\
    0 & 0 & 0 & q
  \end{pmatrix}.
$$

Suppose that $[2]_q = q + q^{-1}$ is invertible, which holds for every $q > 0$. Then $V \otimes V = \mathrm{Sym}^2_q(V) \oplus \Lambda^2_q(V)$, and the braiding acts on each summand as a scalar:

- On $\mathrm{Sym}^2_q(V)$ (spin $1$, attractive/binding) it acts as $q$. This part has dimension $3$, with the basis $e_1 \otimes e_1$, $\;q\, e_1 \otimes e_2 + e_2 \otimes e_1$, $\;e_2 \otimes e_2$.
- On $\Lambda^2_q(V)$ (spin $0$, repulsive) it acts as $-q^{-1}$. This part has dimension $1$, with the basis $e_1 \otimes e_2 - q\, e_2 \otimes e_1$.

To see this, write $w = \sum_{i,j} w_{ij}\, e_i \otimes e_j$. Comparing coefficients, $\sigma(w) = q w$ says that $w_{21} = q^{-1} w_{12}$, and $\sigma(w) = -q^{-1} w$ says that $w_{21} = -q\, w_{12}$ and $w_{11} = w_{22} = 0$. The two scalars are the roots of the Hecke relation $(\sigma - q)(\sigma + q^{-1}) = 0$. This relation makes $\sigma(w) + q^{-1} w$ and $q w - \sigma(w)$ eigenvectors, and their sum is $[2]_q\, w$. So every $w$ is a sum of the two kinds once $[2]_q$ can be divided by. If $[2]_q$ is not invertible, $e_1 \otimes e_2$ is not such a sum.

Both summands are modules of $\mathcal{U}_q(\mathfrak{su}(2))$, because the braiding commutes with the coproducts of $E$, $F$ and $K$. The generators $E$ and $F$ send $e_1 \otimes e_2 - q\, e_2 \otimes e_1$ to $0$. On the symmetric part $E$ sends $e_1 \otimes e_1$ to a nonzero multiple of $q\, e_1 \otimes e_2 + e_2 \otimes e_1$, and that vector to $(q^2 + 1)\, e_2 \otimes e_2$, and $F$ goes back. So over a field with $q^2 \neq -1$ the symmetric part has no proper nonzero submodule.

The braid group $B_n$ acts on $V^{\otimes n}$ by letting $\sigma_i$ braid the $i$-th and $(i+1)$-th factors using $R$; for $n = 3$ this is the action of $B_3$ on $V^{\otimes 3}$. By the Hecke relation the action factors through the Hecke algebra $H_n(R, q)$. For $n = 2$ this means that every braid word acts as $a + b\,\sigma$ with $a, b$ polynomials in $q$ and $q^{-1}$.
