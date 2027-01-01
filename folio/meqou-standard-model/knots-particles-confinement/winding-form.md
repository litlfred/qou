> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:oriented-closed-braid-winding-form](#meqou-geometry-and-mass:prop:oriented-closed-braid-winding-form); here we record its Standard Model reading.

Let $R$ be a non-trivial commutative ring and $q \in R$ a unit. Let a circle act on $\mathcal{O}_q(\mathrm{SL}_2)$ with weight $r\,\ell' + s\,r'$, where $\ell'$ and $r'$ are the left and the right torus weight and $r, s \in \mathbb{Z}$. Let $\beta$ be a braid on $m$ strands with strand permutation $\pi$, and orient each component of its closure. Let $c(k)$ be the first weight vector of $V$ if the component of the strand $k$ has sign $+1$, and the second if it has sign $-1$. The **:defterm[winding form]{#winding-form}** of the oriented closed braid is the product of matrix coefficients

$$
  \alpha = \prod_{k=1}^{m} t_{c(k)\,c(\pi k)} \in \mathcal{O}_q(\mathrm{SL}_2).
$$

1. $\alpha \neq 0$, and the weight of $\alpha$ is $(r+s)\,w$, where $w$ is the [total winding](#prop:closure-winding-weight) of the oriented closure.
2. Let $r + s \neq 0$. For odd $n$ the winding form of $T(2,n)$ has $\alpha_{\neq 0} \neq 0$, for either orientation. For even $n$ it has $\alpha_{\neq 0} = 0$ exactly for the two antiparallel orientations.
3. Let $r + s \neq 0$ and $m \ge 1$, and let $B$ be an operator on $V^{\otimes m}$ that preserves the weight and does not kill the highest weight vector. Then the trace over all labels $\sum_{c,d} B_{c,d} \prod_k t_{c(k)\,d(k)}$ has a part of non-zero weight.

The [time loop](#meqou-foundations:def:reeb-time-loop) has $(r,s) = (0,1)$, so there the weight of $\alpha$ is the winding. The [thermal weight](#meqou-foundations:def:reeb-thermal-circle) is half the weight with $(r,s) = (1,1)$, and gives the winding too. By the third clause the orientation cannot be left out: a sum over all labels is never of weight zero.
