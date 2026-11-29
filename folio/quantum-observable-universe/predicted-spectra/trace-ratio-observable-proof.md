**Proof sketch.** The cancellation of the generators $i > p$ below is a complete argument from the factorisation theorem. The identification of the transition matrix element with the Skein amplitude times the trace ratio is taken as given: it requires a derivation of $|\mathcal{M}_q|^2$ from the beta-decay vertex, which is not supplied, so the proportionality in the statement rests on it.

From the factorization theorem:

$$
  \frac{\mathrm{tr}(\mathcal{N}(Z, N))}
       {\mathrm{tr}(\mathcal{N}(p+1, n-1))}
  = 
  \frac{\prod_{i=0}^{A-2} \hat{V}_i^{\mathrm{par}}}
       {\prod_{i=0}^{A-2} \hat{V}_i^{\mathrm{dau}}}
  = 
  \prod_{i=0}^{A-2}
  \frac{\hat{V}_i^{\mathrm{par}}}{\hat{V}_i^{\mathrm{dau}}}.
$$

The volume $\hat{V}_i$ is determined by the crossings of nucleon $i$ with the nucleons $j > i$. For generators $i > p$, the crossings from nucleon $i$ to nucleons $j > i$ are identical in parent and daughter because neither nucleon $i$ nor any $j > i$ changed type. Therefore $\hat{V}_i^{\mathrm{par}} = \hat{V}_i^{\mathrm{dau}}$ and the ratio is $1$. Only generators $i \leq p$ contribute.

Taking the transition matrix element to be the Skein amplitude at the beta-decay vertex multiplied by the trace ratio,

$$
  |\mathcal{M}_q|^2
  = 
  |s_q|^2
  \cdot
  \left|
    \frac{\mathrm{tr}(\mathcal{N}(Z, N))}
         {\mathrm{tr}(\mathcal{N}(p+1, n-1))}
  \right|^2
$$

where $s_q = q^{1/2} - q^{-1/2}$ is the Skein amplitude, and the product reduces to $0 \le i \le p$ by the cancellation above.
