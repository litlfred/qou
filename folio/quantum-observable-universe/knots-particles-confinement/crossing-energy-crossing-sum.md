**Relation to the crossing sum.** For every word $\beta$ in the [crossing energy](#def:crossing-energy), $d(\beta) \le p + m$ by the Morton–Franks–Williams inequality (Morton 1986, \cite{morton1986}; Franks–Williams 1987, \cite{franks1987}). Equality holds when the word is homogeneous, meaning each generator $\sigma_i$ occurs with one sign only (Cromwell 1989, \cite{cromwell1989}). The inequality and the equality are both proved for any Markov trace on a Hecke-type braid tower. In the equality, a column of $c$ negative letters contributes the factor $(-1)^{c-1}(\alpha-\beta)$ to the top coefficient, where $\alpha$ and $\beta$ are the leading coefficients of the factors that the trace gives for closing a strand through one crossing and through none. On a homogeneous word the definition is therefore the sum over crossings

$$
  \mathfrak{E}_{\mathrm{cross}}(\mathfrak{H})
  =
  \sum_{\text{crossings in } \beta}
  \begin{cases}
    q   & \text{positive crossing } (L_+), \\
    -q^{-1} & \text{negative crossing } (L_-),
  \end{cases}
$$

because $p\,q - m\,q^{-1} = (p - m)\cosh\lambda + (p + m)\sinh\lambda$. Every word the paper uses for a particle is homogeneous: the two-strand ladder $\sigma_0^{\pm 2g}$, the three-strand words $\sigma_0\sigma_1\sigma_0$ and $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, and the Borromean core $(\sigma_0\sigma_1^{-1})^3$. On these words the two forms agree. For these words the equality $d = p + m$ is proved rather than cited, and so is its extension to $\sigma_0^m$ for every $m \ge 1$. On a non-homogeneous word the crossing sum is not a function of the braid: each inserted cancelling pair raises it by $h$, and the definition above discards that dependence.

The sign convention follows the Skein relation

$$
  L_+ - L_-
  = (q - q^{-1})\,L_0,
$$

with $L_+ = \sigma_i$ and $L_- = \sigma_i^{-1}$. On the symmetric channel $\sigma_i$ acts by its eigenvalue $q$ and $\sigma_i^{-1}$ by $q^{-1}$; the crossing sum gives each crossing that eigenvalue with the sign it carries in the relation, $+q$ for $L_+$ and $-q^{-1}$ for $L_-$, so a positive and a negative crossing together contribute $q - q^{-1} = h$, the coefficient of $L_0$.

The crossing energy is an un-traced Skein writhe functional in dimensionless :refterm[aether]{#aether} units, distinct from the traced [categorical Hamiltonian](#def:categorical-hamiltonian). On the trivial $n$-strand braid $\mathfrak{E}_{\mathrm{cross}} = 0$, whereas the traced rest Hamiltonian is nonzero. A positive $\mathfrak{E}_{\mathrm{cross}}$ indicates that positive-crossing repulsion dominates; a negative value indicates that negative-crossing pairing dominates.
