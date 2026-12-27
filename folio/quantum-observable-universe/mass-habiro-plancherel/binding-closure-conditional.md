**Conditional on the inputs (C) and (B).**

Suppose the per-isotope binding of the canonical braid $\mathcal{B}_K$ admits
the two structural inputs of the many-body conjecture ([Binding many-body series equals the jet-order filtration](#conj:binding-manybody-eq-jet-filtration)):

1. **(C)** the binding is a finite body-order series:
   $B(K)=\sum_{n} B_n$, with $B_n$ the contribution of body order $n$; and
2. **(B)** each body term is $m_e$ times the corresponding
   prolonged Seiberg--Witten period, $B_n = m_e\,a_D^{(n)}$ (the :refterm[mass identity]{#mass-identity}
   applied to the degree-$n$ graded piece).

Then

$$
B(K) \;=\; m_e\sum_{n} a_D^{(n)}.
$$

If moreover $a_D^{(n)} = \oint_{\gamma_n}\lambda_{\mathrm{SW}}^{(n)}$, where the poles of $\lambda_{\mathrm{SW}}^{(n)}$ lie at the branch points $z_1,\dots,z_6$ on the $z$-line and $\gamma_n$ is a cycle there that avoids them and is the positively oriented boundary of a region containing exactly the subset $E_n$ of them, then

$$
B(K) \;=\; 2\pi i\,m_e\sum_{n}\;\sum_{p\,\in\,E_n}
        \mathrm{Res}_p\,\lambda_{\mathrm{SW}}^{(n)}
$$

by [the residue form of the period](#prop:sw-period-residue-sum).

Both inputs are hypotheses here, and both are open. The cluster expansion of the trace
does not supply input (C): it expands the trace and not the binding, and its terms are
[not traces on confinement levels](#prop:cluster-term-not-level-term). The choice of
the subsets $E_n$ is not settled by the residue form and has to be made separately.
