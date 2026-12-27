Let $R$ be nontrivial. The space $W$ of [photon directions](#prop:wave-step-photon-directions) depends on the order chosen in the [wave step](#def:wave-step). With the factors in the other order and $fg \neq 0$, the step $(\mathbf{1} + g\sigma_1)(\mathbf{1} + f\sigma_0)$ contains $\sigma_1\sigma_0$ and does not lie in $\operatorname{span}\{\mathbf{1}\} + W$. Conjugation by the half twist exchanges the two orders ([gauge-blind readout](#prop:photon-gauge-blind-readout)).

A photon is a conjugacy class, so one can ask instead for a space of directions that conjugation by $\sigma_0$ and $\sigma_1$ preserves. The smallest such space that contains $W$ is
$$
  \mathfrak g_W = \operatorname{span}\{\sigma_0,\; \sigma_1,\; V,\; [\sigma_0, \sigma_1],\; \sigma_0\sigma_1\sigma_0\},
$$
the space of the [Lie closure](#prop:photon-lie-closure-trace-kernel). It is preserved because it is the kernel of a cyclic trace. It is the smallest because a preserved space containing $W$ contains $\sigma_0\sigma_1 = V + h\sigma_0$, and then two conjugates supply the rest: $\sigma_0\sigma_1\sigma_0^{-1} = \sigma_0\sigma_1\sigma_0 - h\sigma_0\sigma_1$ and $\sigma_1^{-1}V\sigma_1 = \sigma_1\sigma_0 - h\sigma_0$.

The electron word $\sigma_0\sigma_1\sigma_0$ lies in $\mathfrak g_W$ but not in $\operatorname{span}\{\mathbf{1}\} + W$. So a space of directions that contains $W$ and does not depend on the representative cannot separate the photon from the electron word. A space of directions that contains $W$ and separates them, such as $W$ itself, is not preserved by conjugation.
