**Proof sketch.** Two things are claimed: that the $(2,2)$ $q$-hook product is $[3]_q[2]_q^2$, and that the Wigner energy scale equals $m_e$ times it. The first is a computation on the Young diagram and is proved below. The second identifies an energy with a combinatorial quantity, and no argument here derives it: the step that each $np$ pair contributes a fixed multiple of this product to the binding is asserted, not proved. Any agreement of the resulting number with the empirical Wigner energy is a comparison with measurement and is not part of the proof.

*The hook product.* The diagram of $(2,2)$ is a $2 \times 2$ square. Its four boxes have hook lengths $3, 2, 2, 1$: the top-left box sees one box to its right and one below, plus itself; the top-right and bottom-left boxes each see one other box; the bottom-right box sees only itself. Replacing each hook length $h$ by the quantum integer $[h]_q$ gives

$$
  \prod_{\square \in (2,2)} [h(\square)]_q = [3]_q\,[2]_q\,[2]_q\,[1]_q = [3]_q\,[2]_q^2 .
$$

The same hooks give the quantum dimension of the block, $\dim_q(2,2) = [4]_q!/([3]_q[2]_q^2) = [4]_q/[2]_q = q^2 + q^{-2}$, which specialises at $q = 1$ to the classical dimension $f^{(2,2)} = 2$.

*Why the standard channel.* The partition $(2,2)$ is self-conjugate and has a single removable corner, so by the branching rule for $H_4(R,q) \supset H_3(R,q)$ the restriction of $V_{(2,2)}$ is $V_{(2,1)}$ with multiplicity one. Whatever the $(2,2)$ block contributes when one strand is removed is therefore seen only through the standard representation of $H_3$, the channel in which [extremal cancellation for $pn$ crossings](#prop:confined-knot-binding) does not act.

*What remains.* The displayed formula $\mathbf{\Delta}_{(2,2)} = m_e\,[3]_q[2]_q^2$ follows from the hook computation once the energy scale of the $(2,2)$ channel is taken to be $m_e$ times its $q$-hook product. That identification is the content of the statement and is not derived here. $\square$
