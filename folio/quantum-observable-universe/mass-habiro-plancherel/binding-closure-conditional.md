**Conditional on the inputs (C) and (B).**

Suppose the per-isotope binding of the canonical braid $\mathcal{B}_K$ admits
the two structural inputs of the many-body conjecture ([Binding many-body series equals the jet-order filtration](#conj:binding-manybody-eq-jet-filtration)):

1. **(C)** the binding is a finite body-order series, the cluster
   filtration coinciding with the jet-graded filtration
   ([Body order equals jet degree: the n-nucleon cluster sits at jet vertical degree n](#conj:bond-order-eq-jet-degree)):
   $B(K)=\sum_{n} B_n$, with $B_n$ the $n$-body term; and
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

Both inputs are hypotheses here. Input (C) is
[a conjecture](#conj:bond-order-eq-jet-degree), and input (B) is open. The choice of
the subsets $E_n$ is not settled by the residue form and has to be made separately.
