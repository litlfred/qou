When the Markov trace of $H_3(q)$ decomposes by channel, as the Wedderburn--Artin theorem gives at generic $q$, the nuclear Markov trace factorizes. This factorization renders the ground-state ordering search trivial in two of the three channels.

## Statement

*Let $\rho_{\mathrm{sym}}, \rho_{\mathrm{alt}}$ be the one-dimensional representations of $H_3(q)$ and $\rho_{\mathrm{std}}$ its two-dimensional standard representation. Assume that the Markov trace decomposes by channel: there are weights $W_{\mathrm{sym}}, W_{\mathrm{std}}, W_{\mathrm{alt}}$ with*

$$
  \mathrm{tr}_M(x) = W_{\mathrm{sym}}\,\rho_{\mathrm{sym}}(x) + W_{\mathrm{std}}\,\mathrm{tr}\bigl(\rho_{\mathrm{std}}(x)\bigr) + W_{\mathrm{alt}}\,\rho_{\mathrm{alt}}(x)
  \qquad\text{for all } x \in H_3(q).
$$

*This hypothesis holds whenever $H_3(q)$ is semisimple (generic $q$), by the Wedderburn--Artin theorem. Under it, the Markov trace of a nucleus decomposes as:*

$$
  \mathrm{tr}_M(\mathcal{N})
  =
  W_{\mathrm{sym}} \cdot S(\pi)
  + W_{\mathrm{std}} \cdot \mathrm{tr}\bigl(\rho_{\mathrm{std}}(\mathcal{N}(\pi))\bigr)
  + W_{\mathrm{alt}} \cdot A(\pi)
$$

*where $\rho_{\mathrm{std}}(\mathcal{N}(\pi))$ is the ordered product of the $2 \times 2$ standard-channel matrices of the nucleon and crossing factors of $\mathcal{N}(\pi)$.*

*(i) Ordering independence of scalar channels.*
*The symmetric product $S(\pi)$ and alternating product $A(\pi)$ remain independent of the ordering $\pi$ for a fixed composition.*

*(ii) Standard-channel factorization.*
*The standard-channel state emerges from a $2 \times 2$ matrix product.*

*(iii) Jet-descended nucleon blocks.*
*Intra-nucleon crossings yield fixed $2 \times 2$ transfer matrices $T_\mathfrak{p}^{\mathrm{std}}$ and $T_\mathfrak{n}^{\mathrm{std}}$. Precompute these once.*

*(iv) Inter-nucleon crossings (transient).*
*Each inter-nucleon crossing carries a $2 \times 2$ matrix dictated by the pair type.*

## Computational consequence

Factorization reduces the ordering search cost from $\binom{A}{Z} \times O(A^2) \times O(36)$ to $\binom{A}{Z} \times O(A^2) \times O(4)$, providing a $\sim 9 \times$ reduction per ordering.

## Compact nucleon notation

The factorization suggests a natural nucleon-level alphabet. A nucleus is written:

$$
  \mathcal{N}(\pi)
  =
  \mathfrak{t}_1 \cdot \mathfrak{t}_2 \cdots \mathfrak{t}_A
$$

where $\mathfrak{t}_k \in \{\mathfrak{p}, \mathfrak{n}\}$. The six normal-form coefficients per nucleon collapse to a $2 \times 2$ matrix plus two precomputed scalars.
