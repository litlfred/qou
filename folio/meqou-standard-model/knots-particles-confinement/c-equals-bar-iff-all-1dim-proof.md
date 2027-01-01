In a good basis, inverting a generator and replacing $q$ by $q^{-1}$ change its matrix in the same way. For the seminormal form the two matrices are equal entry by entry. For $H_3(q)$ over a general ring they are conjugate by a fixed diagonal matrix. Either way the traces agree.

**1. Every $n$ and every $\lambda$.** In the [seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form), on the basis $v_s$ of standard tableaux,

$$
  \sigma_i\, v_s = a_\rho\, v_s + c_\rho\, v_{s_i s}, \qquad
  a_\rho = \frac{q - q^{-1}}{1 - q^{-2\rho}}, \qquad c_\rho = q^{-1} + a_\rho ,
$$

where $\rho \neq 0$ is the axial distance between $i$ and $i+1$ in $s$. The formulas make sense, and define a representation, as soon as $q$ and all $1 - q^{2k}$, $k \neq 0$, are units, and then the same is true for $q^{-1}$. Write a bar for the substitution $q \mapsto q^{-1}$. Then

$$
  \overline{a_\rho} \;=\; \frac{q^{-1} - q}{1 - q^{2\rho}} \;=\; -a_{-\rho} \;=\; a_\rho - h ,
  \qquad
  \overline{c_\rho} \;=\; q + a_\rho - h \;=\; q^{-1} + a_\rho \;=\; c_\rho ,
$$

because $a_\rho + a_{-\rho} = h$. The quadratic relation gives $\sigma_i^{-1} = \sigma_i - h$. So $\sigma_i^{-1}$ has diagonal entries $a_\rho - h = \overline{a_\rho}$ and off-diagonal entries $c_\rho = \overline{c_\rho}$, that is,

$$
  \rho_\lambda(\sigma_i^{-1})(q) = \rho_\lambda(\sigma_i)(q^{-1}) .
$$

Taking inverses, $\rho_\lambda(\sigma_i)(q) = \rho_\lambda(\sigma_i^{-1})(q^{-1})$. So the identity holds for each letter, and since both sides are multiplicative in the word, it holds for every braid word. Taking traces gives the statement on characters.

**2. $H_3(q)$ over any ring.** *One-dimensional characters.* A one-dimensional character sends every $\sigma_i$ to the same eigenvalue $\epsilon$, either $q$ or $-q^{-1}$. Then $\sigma_i^{-1} \mapsto \epsilon^{-1}$, and $\epsilon^{-1}(q) = \epsilon(q^{-1})$ in both cases, since $(-q^{-1})^{-1} = -q$. So $\chi(C\beta)(q) = \chi(\beta)(q^{-1})$ for every word, by induction on its length.

*The representation $(2,1)$.* Take
$$
  \sigma_0 \mapsto \begin{pmatrix} -q^{-1} & q \\ 0 & q \end{pmatrix},\qquad
  \sigma_1 \mapsto \begin{pmatrix} q & 0 \\ q^{-1} & -q^{-1} \end{pmatrix},
$$
which is $q$ times the reduced Burau matrices at $t = q^{-2}$. Both matrices satisfy $\sigma^2 = h\sigma + 1$ and $\sigma_0\sigma_1\sigma_0 = \sigma_1\sigma_0\sigma_1$, and $\sigma_i^{-1} = \sigma_i - h$. Write $\rho_q$ for this representation. The matrix $P = \mathrm{diag}(1, q^2)$ satisfies
$$
  P\,\rho_q(\sigma_i^{-1}) = \rho_{q^{-1}}(\sigma_i)\,P
  \quad\text{and}\quad
  P\,\rho_q(\sigma_i) = \rho_{q^{-1}}(\sigma_i^{-1})\,P
$$
for $i = 0, 1$, and $P$ is invertible with inverse $\mathrm{diag}(1, q^{-2})$. By induction on the length of a word, $P\,\rho_q(C\beta)\,P^{-1} = \rho_{q^{-1}}(\beta)$ for every braid word $\beta$, and taking traces gives the identity. $\square$

**Remark (all irreducible characters).** Over a field in which $q$ is not a root of unity, the $\rho_\lambda$, $\lambda \vdash n$, are all the irreducible representations of $H_n(q)$, by the proof of (i) of the [seminormal form](#meqou-foundations:prop:hoefsmit-seminormal-form), which uses only that. So $C = \mathrm{bar}$ holds on every irreducible character, and the identity does not single out $H_2(q)$.

**Remark (the :refterm[meson]{#categorical-meson} mass word).** On the mass word of a charged meson in $H_3(q)$, the character $\chi^{(2,1)}$ takes the value $-(q^4 - q^2 + 1)/q^2$ for the word, its charge conjugate, and its bar image alike. The identity does not separate a lepton level from a meson level.
