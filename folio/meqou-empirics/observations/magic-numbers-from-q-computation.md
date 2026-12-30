This remark records the computation, interpretation, $q$-dependence, witness, and homological cross-link for [Some functional of the Wedderburn-weighted Hoefsmit character data at $q_0$ carries nuclear shell structure](#conj:magic-numbers-from-q).

**Computation**

The Hoefsmit seminormal matrix for partition $\lambda$ at generator $g$ has block-diagonal structure:

- **Generator 0**: pure diagonal (eigenvalue per standard Young tableau).
- **Generator 1**: scattered $2 \times 2$ blocks plus diagonal singletons.

This structure yields $O(d)$ matrix--vector cost per crossing instead of $O(d^3)$ for dense multiplication. This enables a $15\,000\times$ speedup at $k = 9$ (from $557\,$s to $14\,$s) and makes $k = 10$ ($42$ partitions, $\dim \leq 768$) feasible in $48\,$s.

Compute the nuclear character at each $Z$ by multiplying crossing matrices through the full atomic braid $\mathcal{N}(Z, Z)$. This includes intra-nucleon $\mathcal{B}_3 \times \text{quarks}$, inter-nucleon pp/nn/pn crossings, and electron pe crossings using both generators.

**Interpretation**

The forward second difference $\delta^2 \Phi$ measures the extra binding from adding one nucleon at $Z$ compared to the trend. At magic $Z$, the per-partition characters have enhanced coherence. The Wedderburn-weighted traces align to produce a positive $\delta^2$ peak. Between magic numbers, the characters decohere.

The declining amplitude ($+33.2$ at $Z = 8$, $+20.4$ at $Z = 20$, $+4.4$ at $Z = 28$) reflects the hierarchical resolution. Magic $8$ is fully resolved at $k = 3$ (3 partitions). Magic $28$ requires $k \geq 7$ (15 partitions) for resolution. Higher magic numbers ($50, 82, 126$) would require $k \geq 12$ where partition dimensions exceed current computational limits.

**Dependence on $q$**

All quantities are functions of the aether deformation parameter $q$:

- Hoefsmit matrix entries: $h/[\rho]_q$ where $[\rho]_q = (q^\rho - q^{-\rho})/(q - q^{-1})$
- Wedderburn weights: $w_\lambda = \dim_q(\lambda)^2/[k]_q!$
- Crossing eigenvalues: $q$ (pp), $-q^{-1}$ (nn), $(q - q^{-1})/2$ (pn)

At $q = 1$ (the classical limit), all $[\rho]_q \to \rho$, $w_\lambda \to \dim(\lambda)^2/k!$, and the magic number signal vanishes. There is no quantum deformation and no shell closure. The magic numbers are a quantum effect that exists only for $q \neq 1$.

**Witness**

The second difference $\delta^2 \Phi(Z)$ is computed for $Z = 1\ldots 30$ at $K = 10$ by a block-diagonal optimised computation.

**Cross-link: the homological statement**

The Hoefsmit-seminormal pipeline above terminates at $K = 10$. The [homological shell-condensation conjecture](#meqou-standard-model:conj:homological-shell-condensation) is a separate, $K$-independent statement. It proposes that a Białynicki–Birula spectral sequence collapses at $E_2$ for $n \in \{2, 8, 20, 28, 50, 82, 126\}$. It involves no matrix evaluation, and it is open.

**Spin-orbit route: what one ribbon can and cannot do**

The magic ladder itself is a counting fact: three oscillator closures, then four closures that each move the top level $j = N + \tfrac12$ of shell $N$ onto shell $N-1$ ([the spin-orbit ladder and the single-ribbon exclusion](#prop:spin-orbit-ladder-ribbon-exclusion)). Any functional that carries shell structure must therefore produce, from $q$, a spin-orbit strength $C$ and an orbit-orbit strength $D$ that do this. Ordering alone asks little. The set of $(C, D)$ that keeps the seven groups in order is an open polygon with seven rational corners, and it reaches arbitrarily close to $C = D = 0$. The demand that matters is that the seven largest gaps fall at the magic numbers. Along the single-ribbon line $C = 2D$, an exact scan of $-\tfrac12 \le D < 0$ finds no strength that meets it; the best is five of seven. So $28, 50, 82, 126$ need a spin-orbit strength that does not come from the orbit-orbit term alone.
