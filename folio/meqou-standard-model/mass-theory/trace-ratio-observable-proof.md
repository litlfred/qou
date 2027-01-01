The trace factorises into one volume per generator, so the question is which volumes the decay changes. The answer follows from locality: a volume sees only its own nucleon and the later ones.

**Why a ratio.** By the [factorisation theorem](#meqou-foundations:thm:markov-trace-generator-ordered-factorisation), the Markov trace of a nuclear braid is a product of $A - 1$ generator volumes $\hat{V}_i = z\,a_i + b_i$, so it grows exponentially with $A$. Parent and daughter have the same $A$ and share most of their crossings, so most of that growth is common to both. The ratio of the two traces removes the part of the nucleus that the transition leaves alone. For parent $\mathcal{N}(Z, N)$ and daughter $\mathcal{N}(Z+1, N-1)$ the factorisation gives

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

Squaring both sides gives the proposition. $\square$
