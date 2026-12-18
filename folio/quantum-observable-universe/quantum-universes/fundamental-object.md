Let $\mathbf{C}$ be an $R$-linear rigid :refterm[monoidal category]{#monoidal-category}. A **:defterm[fundamental object]{#fundamental-object}** is an object $V \in \mathbf{C}$ equipped with a volume form
$$
  \epsilon \colon V \otimes V \longrightarrow \mathbf{1}
$$
— the categorical determinant $\Lambda^2 V \to \mathbf{1}$ — together with an adjoint coform $\eta \colon \mathbf{1} \to V \otimes V$ satisfying the two snake identities.

The **:defterm[vacuum ring]{#vacuum-ring}** of a fundamental object is the graded algebra cut out by its coform: in degree $k$,
$$
  \mathrm{Vac}_k(V) = \operatorname{coker}\Big(\bigoplus_{i=0}^{k-2} V^{\otimes i} \otimes \eta \otimes V^{\otimes (k-2-i)} \colon \bigoplus_{i=0}^{k-2} V^{\otimes (k-2)} \longrightarrow V^{\otimes k}\Big),
$$
with multiplication induced by $V^{\otimes j} \otimes V^{\otimes k} = V^{\otimes (j+k)}$, so that $\mathrm{Vac}(V) = T(V)/(\eta)$ in any additive completion of $\mathbf C$ in which these cokernels exist. It is defined before transcription, from the duality data alone. A strong monoidal functor that preserves these cokernels sends it to the quadratic algebra $R\langle \tau(V)\rangle/(\tau(\eta))$, whose single relation is the transcribed coform.
