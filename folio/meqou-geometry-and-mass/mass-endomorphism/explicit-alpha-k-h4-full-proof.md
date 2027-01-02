The statement is a finite piece of linear algebra over $\mathbb{Z}[q^{\pm1}]$. A character is linear, so $\chi_\mu(r_\lambda)$ is the dot product of the row $\lambda$ of the coefficient table with the row $\mu$ of the character table. The claim is that the $5\times 5$ product of these two matrices is diagonal, with diagonal entries that vanish only at roots of a few cyclotomic polynomials. Once the characters are pinned down exactly, the proof is a verification of $25$ polynomial identities, and the trace formula follows from linearity.

**Conventions.** Throughout, $T_{w_C}$ is the basis element of the reduced word $w_C$ in the normalisation $(\sigma_i - q)(\sigma_i + q^{-1}) = 0$ of the chapter, on the class representatives $e,\ \sigma_1,\ \sigma_1\sigma_3,\ \sigma_1\sigma_2,\ \sigma_1\sigma_2\sigma_3$ of the cycle types $e, (12), (12)(34), (123), (1234)$. Put $Q = q^2$ and $T_i = q\sigma_i$; then $T_i^2 = (Q-1)T_i + Q$, and every quantity below is a Laurent polynomial in $q$.

**Step 1: the characters are computed exactly.** The five characters $\chi_\mu$ are traces of five explicit representations with entries in $\mathbb{Z}[Q]$: $T_i \mapsto Q$ for $(4)$; $T_i \mapsto -1$ for $(1^4)$; a $3\times 3$ reflection representation for $(3,1)$; its twist $T_i \mapsto (Q-1) - T_i$ for $(2,1,1)$; and for $(2,2)$ the $2\times 2$ reflection representation of $H_3$ pulled back along $T_1, T_2, T_3 \mapsto T_1, T_2, T_1$. That each is a representation of $H_4$ is checked by multiplying matrices: the quadratic relation for each generator, the two braid relations $T_1T_2T_1 = T_2T_1T_2$ and $T_2T_3T_2 = T_3T_2T_3$, and the far commutation $T_1T_3 = T_3T_1$. The twist is a representation because $T \mapsto (Q-1) - T = -QT^{-1}$ preserves all three kinds of relation (the quadratic one by direct expansion, the others because inversion reverses words and each braid or commutation relation reads the same backwards), and the pull-back respects them because the images of $T_1$ and $T_3$ coincide, so they commute, and the braid relation $T_2T_3T_2 = T_3T_2T_3$ becomes the $H_3$ braid relation $T_2T_1T_2 = T_1T_2T_1$. Since $T_w = q^{\ell(w)}\sigma_w$, the value $\chi_\mu(\sigma_w)$ is $q^{-\ell(w)}\operatorname{tr}\rho_\mu(T_w)$, with $\ell = 0,1,2,2,3$ on the five representatives. Multiplying by $q^3$ to clear denominators gives the integer-coefficient table
$$
  q^3\chi_\mu(\sigma_{w_C}) =
  \begin{pmatrix}
    q^3 & q^4 & q^5 & q^5 & q^6 \\
    3q^3 & 2q^4 - q^2 & q^5 - 2q^3 & q^5 - q^3 & -q^4 \\
    2q^3 & q^4 - q^2 & q^5 + q & -q^3 & 0 \\
    3q^3 & q^4 - 2q^2 & q - 2q^3 & q - q^3 & q^2 \\
    q^3 & -q^2 & q & q & -1
  \end{pmatrix},
$$
rows $\mu = (4), (3,1), (2,2), (2,1,1), (1^4)$. The first column is $q^3$ times the dimensions $1,3,2,3,1$, as it must be. These agree with the characters obtained from the [seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form) \cite{geckpfeiffer2000}, but nothing below depends on that agreement.

**Step 2: the table is a dual basis.** Clear the denominators of the coefficient table row by row: using $\Phi_{(4)} = (q^2+1)(q^4+q^2+1)$, the rows $\lambda = (4), (3,1), (2,2), (2,1,1), (1^4)$ have common denominators $D_\lambda = q^3(q^2+1)(q^4+q^2+1)$, $q^2(q^2+1)$, $(q^2+1)^2$, $q(q^2+1)$, $(q^2+1)(q^4+q^2+1)$. Write $N_\lambda(C) = D_\lambda\, c_C(\lambda)$, a polynomial. By linearity of $\chi_\mu$,
$$
  q^3 D_\lambda\, \chi_\mu(r_\lambda) \;=\; \sum_C N_\lambda(C)\, q^3\chi_\mu(\sigma_{w_C}),
$$
a sum of five products of polynomials. All $25$ sums are expanded: the $20$ off-diagonal ones are identically $0$. For example, for $\lambda = (2,2)$ and $\mu = (4)$,
$$
  -q^2\cdot q^3 + (q - q^3)\, q^4 - (q^4+q^2+1)\, q^5 + (q^2+1)^2 q^5 + 0
  = -q^5 + (q^5 - q^7) - (q^9 + q^7 + q^5) + (q^9 + 2q^7 + q^5) = 0 .
$$
The five diagonal sums are $K_\lambda = q^3 D_\lambda \kappa_\lambda$ with
$$
  K_{(4)} = q^3(q^2+1)^2(q^4+1)(q^4+q^2+1), \quad
  K_{(3,1)} = -q^2(q^2+1)^2(q^4+1), \quad
  K_{(2,2)} = -q(q^2+1)^2(q^4+q^2+1),
$$
$$
  K_{(2,1,1)} = q(q^2+1)^2(q^4+1), \quad
  K_{(1^4)} = -(q^2+1)^2(q^4+1)(q^4+q^2+1).
$$
For instance, for $\lambda = \mu = (1^4)$ the sum is $-q^{12} - 3q^{10} - 5q^8 - 6q^6 - 5q^4 - 3q^2 - 1$, which is that product. Every identity is an identity of polynomials with integer coefficients, so it holds in every commutative ring. Dividing by $q^3D_\lambda$ gives $\chi_\mu(r_\lambda) = \delta_{\lambda\mu}\kappa_\lambda$, and $\kappa_\lambda$ is a product of powers of $q$, $q^2+1$, $q^4+1$ and $q^4+q^2+1$. For example $\kappa_{(4)} = (q^2+1)(q^4+1)/q^3$ and $\kappa_{(2,2)} = -(q^4+q^2+1)/q^2$. So $\kappa_\lambda \neq 0$ whenever $q$ is not a root of these polynomials, which is what generic $q$ means here.

The table is fixed only up to scaling each row; the normalisation $c_{(1234)} = 1$ (and $c_{(123)} = 1$ for $(2,2)$, whose $c_{(1234)}$ is $0$) picks the scale. Duality is what makes the rows unique: $r_\lambda$ is, up to that scale, the only combination of the five class elements killed by the four other characters, because Step 2 exhibits the character table as invertible at generic $q$: its product with the cleared coefficient table is the diagonal matrix of the $K_\lambda$.

**Step 3: the trace formula.** If $\mathrm{tr} = \sum_\mu y_\mu \chi_\mu$, then by Step 2
$$
  \mathrm{tr}(r_\lambda) = \sum_\mu y_\mu\, \chi_\mu(r_\lambda) = \sum_\mu y_\mu\, \delta_{\lambda\mu}\kappa_\lambda = y_\lambda \kappa_\lambda .
$$
In words: pairing a trace with $r_\lambda$ reads off its $\lambda$-th Frobenius coefficient, up to the known nonzero factor $\kappa_\lambda$. In particular $\alpha_3(H_4) = \mathrm{tr}(r_{(1^4)}) = y_{(1^4)}\kappa_{(1^4)}$, which vanishes for every trace with $y_{(1^4)} = 0$. ∎
