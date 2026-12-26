*Define the curvature-rank-$k$ residue functional using the Molien (fake-degree) weight*

$$
  w_\lambda(q) \;=\; \frac{f^\lambda \, q^{-\kappa_\lambda} \, \dim_q V_\lambda}{[n]_q!},
  \qquad
  \kappa_\lambda \;=\; \sum_{\square \in \lambda} c(\square)
  \;=\; n(\lambda') - n(\lambda),
$$

*where $f^\lambda$ is the number of standard Young tableaux (the classical Wedderburn block dimension), $c(\square) = j - i$ is the content of the box in row $i$, column $j$, and $\lambda'$ is the conjugate partition:*

$$
  \Phi_k(\mathcal{K}, \mathcal{T})
  \;:=\; \sum_{\substack{\lambda \,\vdash\, n \\ \mathrm{depth}(\lambda) = k}}
  w_\lambda(q) \cdot \log\Bigl|\!\int_{A_\lambda}\! \rho(\beta_\mathcal{K}) \cdot \mathcal{T}\Bigr|.
$$

*Here $\mathrm{depth}(\lambda) = a(\lambda) = \sum_i\binom{\lambda_i}{2}$ is the GB-depth of the Wedderburn block $\lambda$, the grading of the cell-depth idempotents $E_k$ of [the cell-depth truncation](#prop:cell-depth-truncation), and $\int_{A_\lambda}\rho(\beta_\mathcal{K})\cdot\mathcal{T} := \tau(e_\lambda\,\rho(\beta_\mathcal{K})\mathcal{T})$ is the deep block value of [the high-tower mass part](#def:deep-block-trace-mass), for the symmetrising trace $\tau$. By [the Molien-weight proposition](#prop:molien-weight-probability) the weights $w_\lambda(q)$ are positive and sum to one for $q > 1$, so each $\Phi_k$ is a weighted average over its stratum, and the $\Phi_k$ add up over $k$ to the full Molien average of $\log|\int_{A_\lambda}\rho(\beta_\mathcal{K})\cdot\mathcal{T}|$.*

*Conjecture (extraction of the high tower). Let $W_{\geq 4} = \sum_{a(\lambda)\geq 4} w_\lambda(q)$ be the Molien mass of the deep strata. For every knot $\mathcal{K}$ and every $\mathcal{T} \in H_n(q)$ such that $x = \rho(\beta_\mathcal{K})\mathcal{T}$ has nonzero deep block values $\tau(e_\lambda x)$, $a(\lambda)\geq 4$, and $\tau(E_{\geq 4}x) \neq 0$, the high-tower mass part of [the deep-block trace](#def:deep-block-trace-mass) is*

$$
  \mathfrak{m}^{\geq 4}_\tau(x) \;=\; \log\bigl|\tau(E_{\geq 4}\,x)\bigr|
  \;=\; \frac{1}{W_{\geq 4}} \sum_{k \geq 4}\Phi_k(\mathcal{K}, \mathcal{T}).
$$

*The constant is not free: if the identity holds with some constant $\alpha$ independent of $\mathcal{T}$, rescaling $\mathcal{T} \mapsto c\,\mathcal{T}$ forces $\alpha = 1/W_{\geq 4}$ ([rescaling proposition](#prop:plancherel-term-7-rescaling), item 1).*

**Remark (counterexample at $n = 5$).** By [the rescaling proposition](#prop:plancherel-term-7-rescaling) the identity is equivalent to $W_{\geq 4}\log|\sum_{a(\lambda)\geq 4}\tau(e_\lambda x)| = \sum_{a(\lambda)\geq 4} w_\lambda\log|\tau(e_\lambda x)|$, and it fails whenever two blocks are deep and the deep block values have one sign. For $n \geq 5$ the partitions $(n)$ and $(n-1,1)$ are deep. At $x = 1$, that is $\mathcal{T} = \rho(\beta_\mathcal{K})^{-1}$, the deep block values are the Molien weights $\tau(e_\lambda) = w_\lambda(q) > 0$ for $q > 1$ (the equality by the identification of the symmetrising-trace weight with the Molien weight, Lean `QOU.SchurWeyl.ocneanuWeight_zero_eq_molienWeight`, and the positivity by [the Molien-weight proposition](#prop:molien-weight-probability); the formal statement covers every one-signed argument at $n = 5$ and does not itself evaluate $\tau$ at $x = 1$), and the identity would read $\log W_{\geq 4} = W_{\geq 4}^{-1}\sum_{a(\lambda)\geq 4} w_\lambda\log w_\lambda$, which is false at $n = 5$ for every knot. So the conjecture as stated is refuted for $n \geq 5$; at $n = 4$ there is one deep block, $(4)$, and the identity holds trivially. It remains recorded here, with this counterexample, pending a decision on its retirement (bean qou-j4cz).

At low strata ($k \leq 3$), the restricted Frobenius integral routes through distinct hyperbolic-knot ideals. At deep strata ($k \geq 4$), specific knot identities evaporate. The surviving residue isolates the universal Frobenius co-Casimir tail, dependent solely on the block weight topology.

**On the choice of weight family.** The Molien weight is not a renormalisation of $\dim_q^2 V_\lambda/[n]_q!$: the two weights differ by up to a factor $1831$ per partition at $n = 9$, which is $A = 3$. Three properties distinguish the Molien weight.

**Three distinct objects carry the name "Molien", and only the first two enter here.** (i) The *fake-degree identity* $\sum_\lambda f^\lambda q^{-\kappa_\lambda}\dim_q(\lambda) = [n]_q!$. (ii) The *Molien weight* $f^\lambda q^{-\kappa_\lambda}\dim_q(\lambda)/[n]_q!$, the measure that identity normalises. (iii) The two-variable *Molien series* $M_\nu(u,t)$ attached to the Jones–Markov traces at $n = 3$ and $n = 4$, a generating function and not a weight on partitions.

1. **It is the weight of the symmetrising trace.** Every Markov trace on $H_n(q)$ yields weights with $\sum_\lambda f^\lambda y_\lambda(z) = 1$ (proved directly at $n = 4$), so being normalised does not single the Molien weight out. What does is that it is the weight of the $z = 0$ trace, the symmetrising trace $\tau(T_w) = \delta_{w,1}$: the Ocneanu weight at $z = 0$ coincides with the Molien weight, and its normalisation is $\tau(1) = 1$. Classically, $q^{-\kappa_\lambda}\dim_q(\lambda) = q^{-n(n-1)/2}R_\lambda(q^2)$ with $R_\lambda$ the fake degree, so the identity (i) is Steinberg's theorem on the graded coinvariant algebra of $S_n$ \cite{steinberg1964}. The alternative $\dim_q^2/D^2$ is normalised by dividing by $D^2 = \sum_\mu \dim_q^2$, i.e. by construction.
2. **The exponent $\kappa_\lambda$ is forced, not chosen.** In the family $f^\lambda q^{c\kappa_\lambda}\dim_q/[n]_q!$ with $c$ real, normalisation already at $n = 2$ reads $(q^c + q^{-c})/(q + q^{-1}) = 1$, which for $q > 1$ forces $c = \pm 1$. The two signs are one measure read on transposed diagrams: conjugation fixes $f^\lambda$ and the hook multiset and negates $\kappa$.
3. **It is the literature's $q$-Plancherel measure.** $f^\lambda q^{-\kappa_\lambda}\dim_q(\lambda)/[n]_q! = \mathbb{M}_{n,q^2}(\lambda)$ for every $n$, every partition and every $q$: substituting $Q = q^2$ into $\mathbb{M}_{n,Q}(\lambda) = Q^{n(\lambda)}f^\lambda/\prod_x\{h(x)\}_Q$ and using $\sum_x h(x) = n(\lambda) + n(\lambda') + n$ gives the left side exactly. So the Féray–Méliot asymptotics apply to this weight and to none of the alternative partition weights. See [Asymptotic skeleton of the q-Plancherel measure $\mathbb{M}_{n,q}$](../observations/q-plancherel-asymptotic-skeleton.md).

**Molien within the Wenzl family.** The $z = q^3/(q^2+1)$ Markov trace and the colour trace are the Wenzl levels $r = 2$ and $r = 3$; the Molien weight is the $z = 0$ member of the same Ocneanu family, its $r \to \infty$ end. A finite level carries a row cap, and in the row grading $\mathrm{height}(\lambda) - 1$ used by those probes $\Phi_k$ for $k \geq 3$ is non-zero only at the Molien end. The choice of Molien therefore rests on its being the uncapped member of the family, not on the $+21.4\%$ gain reported below.

**The former weight is $n$-dependent, and $n = 3A$.** $c_n = \sum_\lambda \dim_q^2/[n]_q!$ is $0.9874 / 0.9911 / 1.1109 / 1.5171$ at $n = 3/6/9/12$ at the :refterm[aether]{#aether} $q_0$, and the defect is structural rather than a $q$-integer-convention artifact — the $q$-deformation breaks Burnside's $\sum_\lambda (f^\lambda)^2 = n!$, and no convention restores it. Because $\Phi_k$ is *linear* in $w_\lambda$, a $\lambda$-independent rescaling cancels from a ratio of two $w$-weighted sums **at the same $n$** and from nothing else. Two ways that fails, both of which occurred in production:

1. **Across $n$.** Any quantity comparing different $n$ — equivalently different mass number $A$ — is distorted by the spread of $c_n$.
2. **At fixed $n$, against a non-$w$-weighted quantity.** A $w$-weighted number compared to an experimental magnitude, a closed-form scalar, or a $y_\lambda$-weighted object does not cancel, because only one side carries $c_n$. Instances of this failure were measured in the deuteron $f_{pn}$ weighting and in the Yekutieli volume join.

**A same-$n$ ratio is necessary for cancellation but not sufficient — the numerators must match too.** This is the trap in the present migration and it is easy to get backwards. The six candidates of the $n = 6$ Wedderburn comparison are all ratios of $w$-weighted sums at fixed $n = 6$, so they are exactly invariant under $\dim_q^2/[n]_q! \to \dim_q^2/D^2$ — same numerator, $\lambda$-independent constant. They are **not** invariant under the move to Molien, whose numerator is $\lambda$-dependent relative to $\dim_q^2$.

**The second arm is retained and labelled.** The requirement set does not separate Molien from $\dim_q^2/D^2$ — it asks only that the normaliser be $n$-independent, and both satisfy that; both are legitimate probability measures. So **both arms** are computed and reported, Molien primary. They disagree: Molien ranks $5_2$ best ($+21.4\%$ against its own baseline, with $6_1$ *worse* than baseline), while $\dim_q^2/D^2$ ranks $6_1$ best ($+1.7\%$). Quoting one number would conceal that. Note that the structural $6_1$ assignment comes from the GB-filtration route, which carries no weight family at all and is untouched by either arm.

**Two further measures exist and are not arms here.** The $V^{\otimes n}$ Schur–Weyl share $f^\lambda \prod[N+c]_q/[h]_q$ lives on partitions with at most $N$ rows and is normalised by $[N]_q^n$ — a different index set *and* normaliser, so not a rescaling of anything above; at $N = 2$ the $\mathrm{SU}(N)$ row cap zeroes it on every partition with more than two rows, exactly as it zeroes $y_\lambda$. The classical $(f^\lambda)^2/n!$ reached via $\mathrm{End}(V^{\otimes n})$ is Burnside-normalised at every $n$ but is **$q$-independent**, so it could carry no aether dependence into $\Phi_k$ at all.

**Two candidates are excluded outright**, independently of the choice between the two that remain. The Markov weights $y_\lambda$ of the canonical :refterm[Frobenius pairing]{#frobenius-pairing} are structurally excluded: the $\mathrm{SU}(N)$ row cap sets $y_\lambda = 0$ on every partition with more than $N$ rows (every stratum of depth $\geq N$ in the row grading $\mathrm{height}(\lambda) - 1$ that the probe used), so $\Phi_3$ vanishes identically and all three candidate knots reproduce the no-FR baseline to the last digit. The historical $\dim_q^2/[n]_q!$ is structurally excluded *for cross-nucleus use* by the $n$-dependence above; it remains valid within a single $n$, where the normaliser cancels from any ratio of $w$-weighted sums.

**One caution on citing the identity.** The identity (i) is $\sum_\lambda f^\lambda q^{-\kappa_\lambda} \dim_q(\lambda) = [n]_q!$ — the $q^{-\kappa_\lambda}$ is part of it. A "Molien weight" written as $f^\lambda\dim_q(\lambda)$ without that factor is a different object and is **not** normalised: with $\dim_q$ in the balanced convention it sums to $\approx 0.922$ at $n = 6$ at $q_0$, and $\approx 0.061$ at $q = 2$, rather than $1$. (In the fake-degree convention the power of $q$ already sits inside $\dim_q$, and the plain sum is exactly $1$: it is the same identity.)
