**Scope.** The displayed product is how the model mass ratio is defined. The construction is the one used for the [kaon-to-pion ratio](#prop:meson-kaon-pion-hecke-seifert), with the torus knot $T(2,5)$ replaced by $T(2,7)$. A definition has nothing to prove. What is proved here is the evaluation of its two factors in closed form,
$$
  \frac{\mathfrak m_X}{\mathfrak m_\pi} = \frac{225}{49}\,\bigl(q^7 - q^{-7}\bigr) = \frac{225}{49}\,h\,[7]_q, \qquad h = q - q^{-1},
$$
over any field in which $2$, $3$ and $7$ are invertible. As in the kaon case, $V_S(T(2,n))$ is taken to be proportional to the Seifert Euler number $e(n) = 1 - \tfrac12 - \tfrac1n$ of the torus-knot complement. Only the ratio of two volumes enters, so the constant of proportionality drops out. Which measured meson the ratio describes is not part of this proof.

The idea is that both factors are rigid. The Hecke factor is a character value, and it is fixed by the two eigenvalues that the quadratic relation allows. The Seifert factor is a ratio of two rational numbers, each read off from the two exceptional fibres of $T(2,n)$, of orders $2$ and $n$.

**The Hecke factor.** In $H_3(q)$ every generator satisfies $(\sigma_1 - q)(\sigma_1 + q^{-1}) = 0$. So on any representation the eigenvalues of $\sigma_1$ lie in $\{q, -q^{-1}\}$. On the two-dimensional irreducible representation $(2,1)$, $\sigma_1$ cannot act as a scalar. The braid relation gives $\sigma_2 = (\sigma_1\sigma_2)\,\sigma_1\,(\sigma_1\sigma_2)^{-1}$, so $\sigma_2$ would be the same scalar, and the representation would not be irreducible. When $q^2 \neq -1$ the two roots are distinct, so $\sigma_1$ is diagonalisable. Since it is not a scalar, both eigenvalues occur, each once. (When $q^2 = -1$ the two roots coincide and the conclusion is the same.) So the characteristic polynomial of $\sigma_1$ is $(x - q)(x + q^{-1})$. This is visible directly in the Hoefsmit seminormal basis, where $\sigma_1$ is diagonal with entries $q$ and $-q^{-1}$ (see the [Hoefsmit matrices](#prop:hoefsmit-binding-amplitude) and \cite{kassel1995}). Triangularising, $\sigma_1^n$ has eigenvalues $q^n$ and $(-q^{-1})^n$, so
$$
  \chi^{(2,1)}(\sigma_1^n) = q^n + (-q^{-1})^n .
$$
For odd $n$ we have $(-q^{-1})^n = -q^{-n}$. At $n = 7$ this gives $\chi^{(2,1)}(\sigma_1^7) = q^7 - q^{-7}$. Factoring out $q - q^{-1}$ leaves the balanced sum $q^6 + q^4 + \cdots + q^{-6} = [7]_q$, so the character is $h\,[7]_q$.

**The Seifert factor.** The complement of $T(2,n)$ is Seifert fibred with two exceptional fibres, of orders $2$ and $n$. Its Euler number is $e(n) = 1 - \tfrac12 - \tfrac1n = \tfrac{n-2}{2n}$. So $e(3) = \tfrac16$ and $e(7) = \tfrac{5}{14}$, and
$$
  \frac{V_S(T(2,7))}{V_S(T(2,3))} = \frac{e(7)}{e(3)} = \frac{5}{14}\cdot 6 = \frac{15}{7}.
$$
This step divides by $2$, $3$ and $7$, which is why they must be invertible. The same computation at $n = 5$ gives the kaon's $\tfrac{3}{10}\cdot 6 = \tfrac95$.

**Assembly.** Squaring the Seifert ratio gives $\tfrac{225}{49}$, and multiplying by the Hecke factor gives the closed form stated above. The character identity holds over any field and the Seifert ratio over any field of characteristic other than $2$, $3$ and $7$. So the closed form is an identity in $q$, and nothing in it depends on a particular value of the aether parameter. ∎
