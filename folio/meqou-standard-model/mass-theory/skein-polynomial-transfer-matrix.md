The :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$ acts as the variable of the nuclear Skein polynomial. The :refterm[transfer matrix]{#transfer-matrix-operator} product computes this polynomial in factored form without expansion.

*Let $\mathcal{N}(Z, N)$ be a :refterm[nucleus]{#stable-nucleus} with $A = Z + N$ nucleons, presented as in the [factorization theorem](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation): $\mathcal{N} = X_0 X_1 \cdots X_{A-2}$, where $X_i$ is a product of $k_i = A - i - 1$ crossing factors $c_j\,\sigma_i + d_j$ ($j = i+1, \dots, A-1$), one for each nucleon pair, with $c_j = 1$ and $d_j \in \{0,\, -h,\, -\tfrac12 h\}$ for the $\mathfrak{p}$-$\mathfrak{p}$, $\mathfrak{n}$-$\mathfrak{n}$ and mixed pairs, $h = q - q^{-1}$. Let*

$$
  T_j = \begin{pmatrix} c_j h + d_j & c_j \\ c_j & d_j \end{pmatrix},
  \qquad
  M_i = T_{i+1}\, T_{i+2} \cdots T_{A-1}
  \;\in\; \mathrm{M}_2\bigl(\mathbb{Z}[\tfrac12][q^{\pm 1}]\bigr).
$$

*Then $X_i = a_i\,\sigma_i + b_i$ with $(a_i, b_i) = \bigl((M_i)_{21}, (M_i)_{22}\bigr)$, the second row of $M_i$, and the Markov trace is the product of the traced volumes*

$$
  P_{\mathcal{N}}(q)
   := 
  \mathrm{tr}_{\mathrm{Markov}}\!\bigl(\mathcal{N}(Z, N)\bigr)
  = 
  \prod_{i=0}^{A-2} \hat{V}_i(q),
  \qquad
  \hat{V}_i(q) = z(q)\, a_i(q) + b_i(q),
  \qquad
  z(q) = \frac{q^3}{q^2+1}.
$$

*$P_{\mathcal{N}}$ is a rational function of $q$ whose denominator divides $(q^2+1)^{A-1}$ and whose numerator is a Laurent polynomial in $q$, with coefficients in $\mathbb{Z}[\tfrac12]$, of span (highest minus lowest exponent) at most $(A-1)(A+3)$. The product $P_{\mathcal{N}}(q)$ is the **Skein polynomial of the nuclear link** in factored form. It is computed by exactly $\binom{A}{2}$ transfer matrix multiplications, one per nucleon pair.*

The denominator $q^2 + 1$ of $z(q)$ does not cancel in general: for a single $\mathfrak{p}$-$\mathfrak{p}$ crossing, $X_0 = \sigma_0$, $(a_0, b_0) = (1, 0)$ and $\hat{V}_0 = z = q^3/(q^2+1)$.
