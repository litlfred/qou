*Let $Z$ and $N$ be the proton and neutron numbers, $A = Z + N$ and $D = N - Z$. Let $C(q) = q^6 - q^{-6}$ and $S(q) = 3[2]_q[7]_q$, and let $\vartheta = q\,\frac{d}{dq}$.*

1. *$(N - Z)^2 - (N - Z - 2)^2 = 4(N - Z - 1)$.*
2. *$A(D - 2)^2 - (A - 2)D^2 = -\bigl(2D^2 + 4(2Z - 1)D - 8Z\bigr)$. For $Z \geq 1$ and $D \geq 2$ this is negative, and it decreases as $D$ grows.*
3. *$\vartheta C = 6(q^6 + q^{-6})$ and*
$$
  \vartheta S = 3\bigl(7(q^7 - q^{-7}) + 10(q^5 - q^{-5}) + 6(q^3 - q^{-3}) + 2(q - q^{-1})\bigr) .
$$
*At $q = 1$ these are $12$ and $0$. For $q > 1$ both are positive.*

Item 1 is the change of the asymmetry numerator $(N - Z)^2$ in a $\beta^-$ decay, where $Z$ rises by one at fixed $A$. Item 2 is $A(A - 2)$ times the change of $D^2/A$ when two neutrons are removed. So the asymmetry part of a decay energy grows linearly with the neutron excess, and that of a two-neutron separation energy grows faster than linearly at fixed $Z$ before division by $A(A - 2)$. For $q > 1$ and two isotopes of one element with $1 \leq D_1 < D_2$, a small change of $q$ moves the asymmetry part of the decay energy of the second by the larger amount. At $q = 1$ this effect vanishes to first order, since $S$ is symmetric under $q \mapsto q^{-1}$, while the Coulomb factor already responds.

> **Scope.** The statement concerns the assigned factors $C$ and $S$ and the asymmetry shape of [the stability-line proposition](#prop:beta-stability), both of which are imported and not derived. It covers the asymmetry part only. The Coulomb part of a $\beta^-$ energy responds to $q$ with the opposite sign, so the statement does not carry over to the total decay energy. It predicts no abundance. The Lean class `RProcessAstrophysicalYieldTransportPremise` contains only a function from an element and a value of $q$ to a list of yields, with no condition on it, and has no instance. A total elemental abundance is a sum over isotopes, so it does not change when abundance moves between isotopes of one element; a line position weighted by isotope does, if the two weights differ. Elemental totals therefore cannot show the part of an effect that only redistributes abundance among the isotopes of one element, and isotopic data can.
