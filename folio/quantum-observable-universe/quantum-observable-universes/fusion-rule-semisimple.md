Let $(\mathbf{C}, A, \tau)$ be a model of a [quantum observable universe](#def:quantum-observable-universe) over an integral domain $R$, with distinguished [fundamental object](#def:fundamental-object) $V_0 \in \mathbf{C}$ and transcribed image $V = \tau(V_0)$, volume form $\epsilon$ and coform $\eta$. Write $\delta = \epsilon \circ \eta \in \operatorname{End}(\mathbf 1) = R$ for the loop value and
$$
  e = \eta \circ \epsilon \in \operatorname{End}_{\mathbf C}(V_0 \otimes V_0)
$$
for the cup–cap. Assume that $\delta$ and the next two Chebyshev values $\delta^2 - 1$ and $\delta^3 - 2\delta$ are units, that the transcription $\tau$ is faithful on $\operatorname{End}(V_0 \otimes V_0)$, and that every transcribed endomorphism, acting on $\tau(V_0 \otimes V_0) = V \otimes V$, commutes with the coaction of the coend Hopf algebra $H$ of the [quantum gauge group](#def:quantum-gauge-group). Then
$$
  \operatorname{End}_{\mathbf C}(V_0 \otimes V_0) \;\cong\; R \times R
$$
as $R$-algebras, with $e \mapsto (\delta, 0)$. The two factors are cut out by the orthogonal idempotents $\delta^{-1} e$ and $1 - \delta^{-1} e$, so $V_0 \otimes V_0$ splits as the unit $\mathbf 1$ plus a complement, each occurring once.

In particular every endomorphism of $V_0 \otimes V_0$, the braiding included, is a combination $a \cdot \mathrm{id} + b \cdot e$ and satisfies a quadratic equation whose two roots are its values on the two summands.

Whether simplicity of $V_0$ ([named choice N68](#conj:fundamental-object-simple)) supplies the hypothesis on the coaction is the [fusion conjecture](#conj:fusion-from-simple-fundamental-object).
