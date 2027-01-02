Let $(\mathbf{C}, A, \tau)$ be a [model of a quantum universe](#def:quantum-universe-model) with state bundle $\mathcal{S} \to M$ and Frobenius [invariant integral](#def:quantum-universe) on $A$, and let $p \colon \emptystrand \to A$ be a :refterm[categorical point]{#categorical-point}. Let $R$ be a commutative ring containing $\mathbb{Q}$, let $h = q - q^{-1}$, and let $H_n = H_n(R[[h]], q)$ be the Hecke algebra over the formal power series ring in $h$. Fix a *probe space* $W \subset H_n$, the $R[[h]]$-span of finitely many non-identity elements of the braid-word basis of $H_n$. The probe space is part of the data of the observer; the probe space of electromagnetic observation, spanned by the non-identity terms of the two-strand colour element $\gamma$, is described in the [remark on the probe space](#rem:observation-photon-probe).

A **:defterm[probe increment]{#probe-increment}** at $p$ is a pair $(w_p, \delta q_p)$ consisting of:

1. **A probe direction** $w_p \in h\,W[[h]]$. It acts on a closed state $\psi$ by conjugation, $\psi \mapsto e^{w_p}\,\psi\,e^{-w_p}$. The exponential converges in the $h$-adic topology because $w_p$ is divisible by $h$. The first-order change is the commutator $[w_p, \psi]$. Conjugation preserves every trace, so the Frobenius form is preserved.
2. **An :refterm[aether]{#meqou-annexes:aether} deformation** $\delta q_p \in R$, which shifts the :refterm[aether deformation parameter]{#aether-parameter} $q \mapsto q' = q + \delta q_p$.

Two probe increments at the same point with directions $w_1, w_2$ fail to commute by

$$
  e^{w_1} e^{w_2} e^{-w_1} e^{-w_2} = 1 + [w_1, w_2] + O(h^3),
$$

and the first-order term $[w_1, w_2]$ is the $q$-curvature of the two-observer parallelogram (see the remark that follows).

The direction $w_p$ is a vector in the probe space, not a choice between a forward crossing $\sigma_i$ and a backward crossing $\sigma_i^{-1}$. The first-order data are taken in $h\,W$ rather than in the $1$-jet space $\mathfrak{m}_p/\mathfrak{m}_p^2$ because that space is zero at any character of a semisimple Hecke fibre: $(\sigma - q)^2 = -(q + q^{-1})(\sigma - q)$, so $\sigma - q \in \mathfrak{m}_p^2$ whenever $q + q^{-1}$ is invertible.

A probe increment is not derived from the categorical [observation](#def:observation), which is stated in one fixed category. The shift $q \mapsto q + \delta q_p$ changes the category itself, so it is not a process inside it. Where a later statement speaks of an observation at a point $p$, it means the action of a probe increment at $p$.
