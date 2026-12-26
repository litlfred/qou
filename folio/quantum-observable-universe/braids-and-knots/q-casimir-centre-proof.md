The idea is to write every element of $\mathcal{U}_q(\mathfrak{su}(2))$ uniquely as a combination of powers of $E$ and $F$ with coefficients in a commutative subalgebra. On that subalgebra, commuting with $E$ becomes invariance under one explicit automorphism, and the substitution of $C_q$ for $FE$ makes the automorphism act by a rescaling of $K$.

*The normal form.* Let $A = R[K^{\pm1}][\omega]$ be the commutative polynomial ring in a variable $\omega$ over the Laurent polynomials in $K$. The element $FE$ commutes with $K$, so $\omega \mapsto FE$ defines a homomorphism from $A$ to $\mathcal{U}_q(\mathfrak{su}(2))$. Let $\sigma$ be the automorphism of $A$ with
$$
  \sigma(K) = q^{-2}K, \qquad \sigma(\omega) = \omega + \frac{K - K^{-1}}{q - q^{-1}}.
$$
The defining relations say exactly that $Ex = \sigma(x)E$ and $Fx = \sigma^{-1}(x)F$ for $x \in A$, that $FE = \omega$, and that $EF = \sigma(\omega)$. Write $W_j = E^j$ and $W_{-j} = F^j$ for $j \ge 0$. These relations move every coefficient to the left and every product $EF$ or $FE$ into $A$. So the span of the elements $xW_j$ with $x \in A$ and $j \in \mathbb{Z}$ is stable under multiplication by the generators, and it is the whole algebra.

They are also independent. Let $E$ and $F$ act on the finitely supported families $(x_j)_{j \in \mathbb{Z}}$ in $A$ by the formulas that the relations prescribe on $\sum_j x_jW_j$, and let $A$ act by multiplication. A check on each $x_jW_j$ shows that the defining relations hold, so this is a module. The element $\sum_j x_jW_j$ sends the family with $1$ in position $0$ to $(x_j)$, so the $x_j$ are determined. Hence every element of $\mathcal{U}_q(\mathfrak{su}(2))$ is $\sum_j x_jW_j$ for exactly one such family. This holds for every commutative ring $R$.

*The change of variable.* Put $\theta = (qK + q^{-1}K^{-1})/(q - q^{-1})^2$ and $C' = \omega + \theta$. Then
$$
  \sigma(\theta) - \theta = \frac{(q^{-1} - q)K + (q - q^{-1})K^{-1}}{(q - q^{-1})^2} = -\frac{K - K^{-1}}{q - q^{-1}},
$$
so $\sigma(C') = C'$. Therefore $A = R[K^{\pm1}][C']$, and $\sigma$ fixes $C'$ and multiplies $K^m$ by $q^{-2m}$. The element $C_q$ is $C'$ minus a scalar, so $A = R[K^{\pm1}][C_q]$ as well.

*Part 1.* The powers of $C_q$ are independent over $R[K^{\pm1}]$ in $A$, and $A$ embeds in $\mathcal{U}_q(\mathfrak{su}(2))$ by the normal form.

*Part 2, the condition suffices.* The algebra $R[C_q]$ is contained in the centre, because $C_q$ is central. Let $z = \sum_j x_jW_j$ be central. From $W_jK = q^{-2j}KW_j$ and $Kz = zK$, the uniqueness of the normal form gives $Kx_j = q^{-2j}Kx_j$, so $(q^{-2j} - 1)x_j = 0$, because $K$ is a unit. For $j \neq 0$ the factor is a unit times $q^{2|j|} - 1$, which is no zero divisor, so $x_j = 0$. Hence $z = x_0 \in A$. Now $zE = Ez = \sigma(z)E$ gives $\sigma(z) = z$. Write $z = \sum_{n,m} a_{n,m}K^mC_q^n$ with $a_{n,m} \in R$. Invariance says $(q^{-2m} - 1)a_{n,m} = 0$, so $a_{n,m} = 0$ for $m \neq 0$, and $z = \sum_n a_{n,0}C_q^n$. By part 1 the centre is a polynomial ring.

*Part 2, the condition is necessary.* Let $a(q^{2n} - 1) = 0$ with $n \ge 1$. Then $\sigma(aK^n) = q^{-2n}aK^n = aK^n$, and also $\sigma^{-1}(aK^n) = aK^n$. So $aK^n$ commutes with $E$, with $F$ and with $K$, and it is central. If the centre is $R[C_q]$, then $aK^n = p(C_q)$ for some $p \in R[X]$. Both sides lie in $R[K^{\pm1}][C_q]$. The left side has coefficient $a$ at $K^nC_q^0$ and the right side has coefficient $0$ there. So $a = 0$.

*Part 3.* The shifts $C_q + r$ have the required form and are central. Conversely, let $FE + \phi$ be central, and write $C_q = FE + \phi_0$. Then $\phi - \phi_0$ is a central Laurent polynomial in $K$, so $\sigma$ fixes it, and as in part 2 it is a constant $r$. On the trivial module $FE + \phi$ acts by $\phi(1, 1)$, because $E$ acts by $0$ and $K$ by $1$. For $C_q$ this is $\phi_0(1, 1) = 0$, so $C_q + r$ acts by $r$, and this is $0$ only for $C_q$. $\square$
