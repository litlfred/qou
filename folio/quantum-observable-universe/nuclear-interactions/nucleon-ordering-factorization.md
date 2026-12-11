When the Markov trace of $H_3(q)$ decomposes by channel, as the Wedderburn--Artin theorem gives at generic $q$, the nuclear Markov trace factorizes. This factorization renders the ground-state ordering search trivial in two of the three channels.

## Statement

*Let $\rho_{\mathrm{sym}}, \rho_{\mathrm{alt}} : H_3(q) \to R$ be the one-dimensional representations and $\rho_{\mathrm{std}} : H_3(q) \to M_2(R)$ the standard representation, and assume that the Markov trace has the channel expansion*

$$
  \mathrm{tr}_M(x) = W_{\mathrm{sym}}\,\rho_{\mathrm{sym}}(x) + W_{\mathrm{std}}\,\mathrm{tr}\bigl(\rho_{\mathrm{std}}(x)\bigr) + W_{\mathrm{alt}}\,\rho_{\mathrm{alt}}(x)
  \qquad\text{for all } x \in H_3(q)
$$

*for some weights $W_{\mathrm{sym}}, W_{\mathrm{std}}, W_{\mathrm{alt}} \in R$. Let $\mathcal{N}(\pi) = t_1 t_2 \cdots t_m$ be an ordered product of nucleon and crossing factors. Then*

$$
  \mathrm{tr}_M(\mathcal{N}(\pi))
  =
  W_{\mathrm{sym}} \cdot S(\pi)
  + W_{\mathrm{std}} \cdot \mathrm{tr}\bigl(\rho_{\mathrm{std}}(t_1) \cdots \rho_{\mathrm{std}}(t_m)\bigr)
  + W_{\mathrm{alt}} \cdot A(\pi),
  \qquad
  S(\pi) = \prod_k \rho_{\mathrm{sym}}(t_k),\quad A(\pi) = \prod_k \rho_{\mathrm{alt}}(t_k),
$$

*and:*

*(i) Ordering independence of scalar channels.*
*The symmetric product $S(\pi)$ and the alternating product $A(\pi)$ do not change when the factors are reordered.*

*(ii) Standard-channel factorization.*
*The standard channel is the trace of the ordered product of the $2 \times 2$ matrices $\rho_{\mathrm{std}}(t_k)$, one fixed matrix per factor: $T_\mathfrak{p}^{\mathrm{std}}$ or $T_\mathfrak{n}^{\mathrm{std}}$ for a nucleon, and a matrix fixed by the pair type for an inter-nucleon crossing.*

*(iii) Ordering independence of the trace.*
*Two orderings of the same factors whose ordered standard-channel products have the same trace have the same Markov trace.*

For generic $q$ the algebra $H_3(q)$ is semisimple and the assumed channel expansion is the Wedderburn--Artin expansion of a trace into irreducible characters; it is taken here as a hypothesis, and the weights, the explicit crossing matrices and the computational saving are in [Channel weights, crossing matrices and the search cost](#rem:nucleon-ordering-factorization-channels).

## Compact nucleon notation

The factorization suggests a natural nucleon-level alphabet. A nucleus is written:

$$
  \mathcal{N}(\pi)
  =
  \mathfrak{t}_1 \cdot \mathfrak{t}_2 \cdots \mathfrak{t}_A
$$

where $\mathfrak{t}_k \in \{\mathfrak{p}, \mathfrak{n}\}$. The six normal-form coefficients per nucleon collapse to a $2 \times 2$ matrix plus two precomputed scalars.
