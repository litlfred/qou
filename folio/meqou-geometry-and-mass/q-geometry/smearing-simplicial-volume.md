The *seminorm* $\lVert \alpha \rVert$ of a real homology class $\alpha$ is the infimum of $\sum_\sigma \lvert a_\sigma \rvert$ over the singular cycles $\sum_\sigma a_\sigma \sigma$ in $\alpha$ \cite{gromov1982}. This proposition bounds it from above for the top class of a compact quotient, by averaging one simplex over a group.

**The spaces.** Let $Y$ be a nonempty metric space whose closed balls are compact, and let a group $G$ act on $Y$ by isometries. Let $\mu \ne 0$ be a measure on $G$, on a $\sigma$-algebra for which translations are measurable, that is invariant under left and right translations. Suppose that for all $y, z \in Y$ and $r \ge 0$ the map $g \mapsto g y$ is measurable and the set $\{g : d(g y, z) \le r\}$ has finite measure. Haar measure on a unimodular group that acts properly is an example. Let $\Gamma$ be a group that acts freely on $Y$, each of its elements acting as some element of $G$. Let $p \colon Y \to M$ be a continuous open map onto a compact space whose fibres are the orbits of $\Gamma$, and suppose that $p$ is injective on a ball around each point.

**The simplices.** Suppose that each finite tuple $v = (v_0, \dots, v_r)$ of points of $Y$ has a *straight simplex*, a continuous map $\operatorname{str}(v) \colon \Delta^r \to Y$ with vertices $v_0, \dots, v_r$. The faces of $\operatorname{str}(v)$ are to be the straight simplices on the faces of $v$, and $\gamma \operatorname{str}(v) = \operatorname{str}(\gamma v)$ for $\gamma \in \Gamma$. Geodesic simplices in hyperbolic space are an example.

**The volume.** Let $d \ge 1$. Let $s$ be a real function of $(d+1)$-tuples of points of $Y$ with $s(g w) = s(w)$ for $g \in G$, and let $\Phi$ be a linear functional on the real singular $d$-chains of $M$ that vanishes on boundaries and satisfies $\Phi(p \circ \operatorname{str}(w)) = s(w)$ for all $w$. The signed volume of geodesic simplices is an example.

Say that $s$ has *robust values up to $V$* if for all $b < V$ and all $C$ there are $(d+1)$-tuples $v$ and $v'$ such that

- each face of $v'$ is the image of the corresponding face of $v$ under some element of $G$, which may depend on the face,
- $s(w) \ge b$ for every tuple $w$ with $d(w_i, v_i) \le C$ for all $i$,
- $s(w) \le -b$ for every tuple $w$ with $d(w_i, v'_i) \le C$ for all $i$.

If $s$ has robust values up to $V$, then
$$
V \, \lVert \alpha \rVert \;\le\; \lvert \Phi(\alpha) \rvert
$$
for every class $\alpha \in H_d(M; \mathbb{R})$ that spans $H_d(M; \mathbb{R})$.
