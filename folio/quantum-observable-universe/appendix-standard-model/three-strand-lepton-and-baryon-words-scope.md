[The linking proposition](#prop:linking-does-not-fix-charge) shows that linking numbers miss the charge sign. This remark collects what the writhe and the strand permutation add for words on three strands.

*Mirror images.* Replacing each generator by its inverse negates the writhe of every word. The word $\sigma_0\sigma_1$, whose closure is the unknot, has writhe $2$ and its mirror has writhe $-2$. As framed words they differ although their closures are the same knot.

*Framings along strands.* The permutation of $\sigma_0\sigma_1$ is a $3$-cycle, so a framing that is constant on each component of the closure is the same on all three strands. The Borromean word $(\sigma_0\sigma_1^{-1})^3$ has writhe $0$ and trivial permutation. Its strands may then carry different framings, for example $(0, 1, 1)$ or $(-1, 0, 0)$.

*Hypercharge is not a function of the writhe.* Read lepton number as the sign of the writhe $w$ and put $3Y = 3B - 3\operatorname{sign}(w)$. This gives $-3$ for $w > 0$ and $3$ for $w < 0$ when $B = 0$, and $1$ for $3B = 1$, $w = 0$: the values of $3Y$ for the lepton doublet, its antiparticle and the quark doublet. At $w = 0$ it takes both the value $0$ and the value $1$, so no function of $w$ alone returns it. This agrees with [the hypercharge conjecture](#conj:sm-hypercharge-invariant), where the writhe is excluded as a source of $Y$. The baryon number enters as an input here.

*One generation matrix for up and down.* If the up and down mass matrices are $K_uM$ and $K_dM$ for one $3\times 3$ matrix $M$ and scalars with $K_uK_d = 1$, the product of their determinants is $(\det M)^2$, which is $\geq 0$ over an ordered ring (`shared_quark_word_det_product_is_nonneg_square`). [The word-mass determinant](#prop:quark-word-mass-determinant) is the diagonal case for any number of generations.

*What stays open.* The Lean class `ChiralQuarkFockSlotBraidPremise` asks for four distinct three-strand words for $u_L, d_L, u_R, d_R$ and total twists $2, -1, 2, -1$. The class takes the twists as given and does not relate them to the words. No instance is constructed, and no rule that would assign such words is known.
