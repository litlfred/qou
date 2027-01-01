Let $\beta = \sigma_{i_1}^{\epsilon_1} \cdots \sigma_{i_k}^{\epsilon_k}$ be a braid word in $B_n$, and fix a standard two-row tableau $t$ of shape $\lambda \vdash n$ ($\ell(\lambda) \le 2$) in the [Hoefsmit seminormal form](#prop:hoefsmit-seminormal-form) of the Hecke algebra $H_n(q)$.

Acting successively with the generators $\sigma_{i_j}^{\epsilon_j}$ on the seminormal basis decomposes each crossing step into its **symmetric channel** (sign $s_j = +$) and **exclusion channel** (sign $s_j = -$). Evaluating the canonical Gonshor map $\mathrm{Gonshor} \colon \{+, -\}^* \to K$ into a surreal base field $K$ (in particular $K = \mathbf{No}$) assigns to $(\beta, t)$ the finite-birthday **:defterm[sign-sequence surreal]{#sign-sequence-of-braid}**

$$
  \mathrm{surr}(\beta, t) := \mathrm{Gonshor}(s_1, \ldots, s_k) \in K,
$$

whose birthday is bounded by the word length $k$ \cite{conway1976,gonshor1986}.
