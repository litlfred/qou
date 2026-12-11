**Proof.** The statement assumes that $\Phi_3$ has a finite limit $L$ as $q \to 1$. That assumption is the whole analytic content: it says every alternating character value $\chi^{\mathrm{alt}}_i$ entering $\Phi_3$ stays away from $0$ near $q = 1$, which is not proved here. Given it, the vanishing is forced by the prefactor alone.

By [Frobenius S-classification](#prop:frobenius-s-classification),
$h_{\mathrm{A}} = q - q^{-1}$ has $S$-eigenvalue $-1$, so
$h_{\mathrm{A}}^2$ has eigenvalue $+1$. As $q \to 1$, $h_{\mathrm{A}} \to 0$ continuously,
hence $h_{\mathrm{A}}^2 \to 0$. The chirality functional
$\Phi_3 = \sum_i \log\lvert\chi^{\mathrm{sym}}_i / \chi^{\mathrm{alt}}_i\rvert$
tends to $L$ by hypothesis. A product of two functions with finite
limits tends to the product of the limits, so
$h_{\mathrm{A}}^2 \Phi_3 \to 0 \cdot L = 0$. Without the hypothesis the
argument does not apply: if some $\chi^{\mathrm{alt}}_i \to 0$, then
$\Phi_3$ diverges, and the limit of the product depends on how fast
$\chi^{\mathrm{alt}}_i$ vanishes.

For the quantum 3-integer:
$\lim_{q \to 1}[3]_q = \lim_{q \to 1}(q^2 + 1 + q^{-2}) = 3$.

**Companion reading.**
The crossing-energy interpretation of the commutative limit
([commutative crossing energy](#rem:commutative-crossing-energy))
shows that the same vanishing $h_{\mathrm{A}} \to 0$ corresponds geometrically
to the unit-circle parameterisation $q = e^{i\varTheta}$, where the
crossing weight $q - q^{-1} = 2i\sin\varTheta$ becomes pure imaginary.
The two readings agree: the chirality channel collapses to zero in
the strict commutative limit, while a unit-circle deformation
recovers a non-trivial $\mathrm{U}(1)$ phase.

**Diagnostic application.**
The commutative limit gives a structural test: a feature of the formula that persists as $q \to 1$ does not depend on the quantum deformation and lies in the classical representation theory of $\mathbb{C}[S_n] = H_n(1)$. In the strict limit the chirality term $h_{\mathrm{A}}^2\Phi_3$, the one $S$-odd carrier, vanishes, so the proton–neutron splitting it carries vanishes with it. A feature that survives the limit, such as the sign of the $\Phi_1$ contribution for $Z = N$ fully paired atoms, is therefore a property of the symmetric group algebra and not of the deformation. $\square$
