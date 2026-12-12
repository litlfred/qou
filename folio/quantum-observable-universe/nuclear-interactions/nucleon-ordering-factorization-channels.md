This remark supplies the data that [the nucleon ordering factorization](#prop:nucleon-ordering-factorization) leaves abstract. None of it is formalised.

**The channel expansion.** On a semisimple algebra every trace, meaning every linear functional with $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, is a linear combination of the irreducible characters. Applied to the [Markov trace](#thm:jones-markov-trace) on $H_3(q)$ this gives weights $W_{\mathrm{sym}}, W_{\mathrm{std}}, W_{\mathrm{alt}}$ with

$$
  \mathrm{tr}_M(x) = W_{\mathrm{sym}}\,\chi_{\mathrm{sym}}(x) + W_{\mathrm{std}}\,\chi_{\mathrm{std}}(x) + W_{\mathrm{alt}}\,\chi_{\mathrm{alt}}(x)
  \qquad\text{for all } x \in H_3(q).
$$

At the paper's value $z = q^3/(q^2+1)$ the alternating weight is $0$, because the Markov trace vanishes on partitions with three rows.

**Nucleon blocks.** A nucleon factor is a fixed element of $H_3(q)$, its Gröbner–Shirshov normal form, which no rule of the basis rewrites further. Its image $T^{\mathrm{std}}_{\mathfrak{p}}$ or $T^{\mathrm{std}}_{\mathfrak{n}}$ under $\rho_{\mathrm{std}}$ is therefore one fixed $2\times 2$ matrix, the same wherever the nucleon sits in the nucleus, and it can be computed once.

**Crossing matrices.** The inter-nucleon crossings are $\sigma_g$ for $\mathfrak{p}\mathfrak{p}$ ($c = 1$, $d = 0$), $\sigma_g^{-1} = \sigma_g - (q - q^{-1})$ for $\mathfrak{n}\mathfrak{n}$ ($c = 1$, $d = -(q - q^{-1})$), and $\tfrac12(\sigma_g + \sigma_g^{-1})$ for $\mathfrak{p}\mathfrak{n}$ ($c = 1$, $d = -\tfrac12(q - q^{-1})$), the expressions for the inverse following from the Hecke relation. Each crossing acts in the standard channel by $\rho_{\mathrm{std}}(c\,\sigma_g + d)$, a matrix fixed by the pair type and the generator $\sigma_g$. In a basis in which $\rho_{\mathrm{std}}(\sigma_g)$ acts as multiplication by $\sigma_g$ on $\mathrm{span}\{\sigma_g, 1\}$, this is

$$
  T^{\mathrm{std}}(c, d) = \begin{pmatrix} c(q - q^{-1}) + d & c \\ c & d \end{pmatrix},
$$

with eigenvalues $cq + d$ and $-cq^{-1} + d$, using $\sigma_g^2 = (q - q^{-1})\sigma_g + 1$.

**The form of the standard term.** The proposition gives the decomposition of $\mathrm{tr}_M(\mathcal{N})$ into a symmetric term, an alternating term, and $W_{\mathrm{std}}$ times the trace of the ordered $2\times 2$ product, which is the displayed formula. A closed form $z\,a_\pi + b_\pi$ for that trace is not claimed. The matrix $T^{\mathrm{std}}(c, d)$ is written in a basis adapted to one generator; $\rho_{\mathrm{std}}(\sigma_0)$ and $\rho_{\mathrm{std}}(\sigma_1)$ are not simultaneously diagonal, so a product involving both generators has to be computed with the two in one common basis before its trace can be put in the form $z\,a_\pi + b_\pi$. The ordering independence of the full trace then follows from (i) for any two orderings whose standard-channel values agree.

**Computational consequence.** Factorization reduces the ordering search cost from $\binom{A}{Z} \times O(A^2) \times O(36)$ to $\binom{A}{Z} \times O(A^2) \times O(4)$, providing a $\sim 9 \times$ reduction per ordering.
