Let $\mathbf{C}$ be a ribbon category with braiding $\beta$, twist $\theta$ and closing cap $\mathrm{cap}_X$, let $P, Q \colon X \to X$, and for an integer $m$ write

$$
  \langle P \mid Q \rangle^{(m)} \;=\; (\mathrm{id}_X \otimes \mathrm{cap}_X) \circ \bigl((P \otimes Q) \circ \beta_{X,X}^{\,m} \otimes \mathrm{id}_{X^{*}}\bigr) \circ (\mathrm{id}_X \otimes \mathrm{cup}_X) \colon X \longrightarrow X
$$

for the pairing with $m$ exchanges, so that $m = 2$ is the [pairing of two particles](#meqou-foundations:def:categorical-pairing) on the same object. Then:

1. one exchange gives $\langle P \mid Q \rangle^{(1)} = P \circ \theta_X \circ Q$, and its [pilot wave](#meqou-foundations:def:pilot-wave) is the [pair produced](#def:categorical-pair-production) with one turn on its strand, $\omega(\langle P \mid Q \rangle^{(1)}) = (\theta_X \otimes \mathrm{id}_{X^{*}}) \circ \Pi(P, Q)$;
2. for every integer $n$ there is a process $z_n \colon X \to X$ that commutes with every process on $X$, does not depend on $P$ or $Q$, and satisfies $\langle P \mid Q \rangle^{(2n+1)} = z_n \circ P \circ Q$;
3. for every integer $n$ the process $w_n(Q) = \langle \mathrm{id}_X \mid Q \rangle^{(2n)}$ commutes with every process on $X$, satisfies $w_n(e^{-1} \circ Q \circ e) = w_n(Q)$ for every isomorphism $e \colon X \to X$, and $\langle P \mid Q \rangle^{(2n)} = w_n(Q) \circ P$.
