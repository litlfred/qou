The idea is to evaluate the nucleus in each irreducible representation of $H_3(q)$ separately. For generic $q$ the algebra is semisimple, and by the Wedderburn–Artin theorem it is a product of three matrix blocks: the symmetric and alternating representations, of dimension $1$, and the standard representation, of dimension $2$. A homomorphism sends the product $\mathcal{N}(\pi) = \mathfrak{t}_1 \cdots \mathfrak{t}_A$ of nucleon and crossing factors to the product of their images. In a one-dimensional block the images are scalars, which commute, so the ordering $\pi$ cannot matter; in the two-dimensional block the images are $2\times 2$ matrices, and the ordering enters only through their product. The proof makes this precise.

**The Markov trace splits into channels.** This is the hypothesis of the statement, and the whole proof rests on it. It is where semisimplicity enters: on a semisimple algebra every trace, meaning every linear functional with $\mathrm{tr}(xy) = \mathrm{tr}(yx)$, is a linear combination of the irreducible characters, so at generic $q$ the [Markov trace](#thm:jones-markov-trace) on $H_3(q)$ has weights $W_{\mathrm{sym}}, W_{\mathrm{std}}, W_{\mathrm{alt}}$ with

$$
  \mathrm{tr}_M(x) = W_{\mathrm{sym}}\,\chi_{\mathrm{sym}}(x) + W_{\mathrm{std}}\,\chi_{\mathrm{std}}(x) + W_{\mathrm{alt}}\,\chi_{\mathrm{alt}}(x)
  \qquad\text{for all } x \in H_3(q).
$$

At the paper's value $z = q^3/(q^2+1)$ the alternating weight is $0$, because the Markov trace vanishes on partitions with three rows.

**(i) The scalar channels do not depend on the ordering.** The symmetric representation sends every $\sigma_i$ to $q$ and the alternating representation sends every $\sigma_i$ to $-q^{-1}$, the two roots of $x^2 = (q - q^{-1})x + 1$. A crossing $c\,\sigma_i + d$ therefore acts by the scalar $cq + d$ in the first and $-cq^{-1} + d$ in the second, and each nucleon factor acts by a scalar determined by its type. The value of $\mathcal{N}(\pi)$ in either channel is the product of these scalars, $S(\pi)$ or $A(\pi)$. Multiplication of scalars is commutative, so a reordering of the factors leaves the product unchanged: for a fixed composition, $S(\pi)$ and $A(\pi)$ are independent of $\pi$.

**(ii) The standard channel is a $2\times 2$ matrix product.** Let $\rho_{\mathrm{std}}$ be the standard representation. Since it is a homomorphism, $\rho_{\mathrm{std}}(\mathcal{N}(\pi))$ is the ordered product of the $2\times 2$ matrices $\rho_{\mathrm{std}}(\mathfrak{t}_k)$ and of the crossing matrices, and $\chi_{\mathrm{std}}(\mathcal{N}(\pi))$ is its trace. Matrices do not commute in general, so this is where the ordering enters.

**(iii) The nucleon blocks are fixed matrices.** A nucleon factor is a fixed element of $H_3(q)$, its Gröbner–Shirshov normal form, which no rule of the basis rewrites further. Its image $T^{\mathrm{std}}_{\mathfrak{p}}$ or $T^{\mathrm{std}}_{\mathfrak{n}}$ under $\rho_{\mathrm{std}}$ is therefore one fixed $2\times 2$ matrix, the same wherever the nucleon sits in the nucleus, and it can be computed once.

**(iv) The crossing matrices depend only on the pair type.** The inter-nucleon crossings are $\sigma_g$ for $\mathfrak{p}\mathfrak{p}$ ($c = 1$, $d = 0$), $\sigma_g^{-1} = \sigma_g - (q - q^{-1})$ for $\mathfrak{n}\mathfrak{n}$ ($c = 1$, $d = -(q - q^{-1})$), and $\tfrac12(\sigma_g + \sigma_g^{-1})$ for $\mathfrak{p}\mathfrak{n}$ ($c = 1$, $d = -\tfrac12(q - q^{-1})$), the expressions for the inverse following from the Hecke relation. Each crossing acts in the standard channel by $\rho_{\mathrm{std}}(c\,\sigma_g + d)$, a matrix fixed by the pair type and the generator $\sigma_g$. In a basis in which $\rho_{\mathrm{std}}(\sigma_g)$ acts as multiplication by $\sigma_g$ on $\mathrm{span}\{\sigma_g, 1\}$, this is

$$
  T^{\mathrm{std}}(c, d) = \begin{pmatrix} c(q - q^{-1}) + d & c \\ c & d \end{pmatrix},
$$

with eigenvalues $cq + d$ and $-cq^{-1} + d$, using $\sigma_g^2 = (q - q^{-1})\sigma_g + 1$. $\square$

**The form of the standard term.** Evaluating the channel decomposition at $x = \mathcal{N}(\pi)$ and using that each $\rho$ is multiplicative, steps (i)–(iv) give the decomposition of $\mathrm{tr}_M(\mathcal{N})$ into a symmetric term, an alternating term, and $W_{\mathrm{std}}$ times the trace of the ordered $2\times 2$ product, which is the displayed formula. A closed form $z\,a_\pi + b_\pi$ for that trace is not claimed. The matrix $T^{\mathrm{std}}(c, d)$ is written in a basis adapted to one generator; $\rho_{\mathrm{std}}(\sigma_0)$ and $\rho_{\mathrm{std}}(\sigma_1)$ are not simultaneously diagonal, so a product involving both generators has to be computed with the two in one common basis before its trace can be put in the form $z\,a_\pi + b_\pi$. The ordering independence of the full trace then follows from (i) for any two orderings whose standard-channel values agree.
