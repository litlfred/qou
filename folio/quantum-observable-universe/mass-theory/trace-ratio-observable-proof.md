Two things are needed: an exact statement about which generator volumes change in beta decay, and a reason to read the trace ratio as the matrix element. The first is a short argument from the factorisation of the Markov trace. The second is the modelling identification on which the proportionality rests, stated explicitly as a hypothesis.

**Why a ratio.** By the [factorisation theorem](#thm:markov-trace-factorization), the Markov trace of a nuclear braid is a product of $A - 1$ generator volumes $\hat{V}_i = z\,a_i + b_i$, so it grows exponentially with $A$. Parent and daughter have the same $A$ and share most of their crossings, so most of that growth is common to both. A quantity describing the transition should not depend on the part of the nucleus that the transition leaves alone, and the ratio of the two traces removes exactly that part. For parent $\mathcal{N}(Z, N)$ and daughter $\mathcal{N}(Z+1, N-1)$ the factorisation gives

$$
  \frac{\mathrm{tr}(\mathcal{N}(Z, N))}{\mathrm{tr}(\mathcal{N}(Z+1, N-1))}
  = \prod_{i=0}^{A-2}\frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}.
$$

**Which factors cancel.** The volume $\hat{V}_i$ at generator $\sigma_i$ is built from the crossings of nucleon $i$ with the later nucleons $j > i$, and each crossing coefficient depends only on the types of the two nucleons involved. The decay changes the type of nucleon $p$ alone. For $i > p$, neither nucleon $i$ nor any later nucleon $j > i$ changes type, so every crossing entering $\hat{V}_i$ is the same in parent and daughter, and $\hat{V}_i^{\mathrm{par}} = \hat{V}_i^{\mathrm{dau}}$. For $i \leq p$ the list of later nucleons includes nucleon $p$ (or is headed by it when $i = p$), so these volumes can change. The product therefore reduces to

$$
  \frac{\mathrm{tr}(\mathcal{N}(Z, N))}{\mathrm{tr}(\mathcal{N}(Z+1, N-1))}
  = \prod_{i=0}^{p}\frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}.
$$

This step is exact. It is the telescoping identity: once the factors beyond $p$ agree, the full product equals the truncated one.

**The matrix element.** The proportionality in the proposition identifies the transition matrix element with the Skein amplitude at the beta-decay vertex times the square of this ratio,

$$
  |\mathcal{M}_q|^2 = |s_q|^2 \cdot \prod_{i=0}^{p}\left|\frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}\right|^2,
  \qquad s_q = q^{1/2} - q^{-1/2}.
$$

The vertex factor $|s_q|^2$ does not depend on the nucleus, which is why only proportionality is claimed. The identification itself is the modelling postulate of the proposition: it is motivated by the cancellation above, though $|\mathcal{M}_q|^2$ is not derived from the beta-decay vertex. Given it, the proportionality follows from the reduced product. $\square$
