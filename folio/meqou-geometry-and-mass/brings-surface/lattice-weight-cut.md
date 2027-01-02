Let $R$ be a non-zero commutative ring and let $\varepsilon$ be a formal variable that stands for $a/L$, with $a$ the lattice spacing and $L$ the wavelength. In four dimensions a local operator of dimension $D$ enters the action at wavelength $L$ with the factor $\varepsilon^{D-4}$ in $R[\varepsilon, \varepsilon^{-1}]$. Say that an element has *order at least $n$* when its coefficients below $\varepsilon^n$ vanish. Take a list of local operators $O_i$ of dimensions $D_i$, with couplings $c_i$ in units of $a$.

1. *Dimensions of the fields.* A quadratic action is free of $\varepsilon$ exactly when its field has dimension $1$ for two derivatives and $\tfrac32$ for one.

2. *The cut.* Let all $c_i$ lie in $R$, and let $c'_i \in R$ be the couplings of an action cut at dimension four, so $c'_i = 0$ for $D_i > 4$. The two actions agree up to order $\varepsilon^2$, coupling by coupling, if and only if
$$
  c_i = c'_i \ \text{ for } D_i \le 4 \qquad\text{and}\qquad c_i = 0 \ \text{ for } D_i = 5 .
$$
There is no condition on operators of dimension six or more.

3. *Exact condition.* If a coupling $f \in R[\varepsilon, \varepsilon^{-1}]$ may depend on the wavelength, the term $f\,\varepsilon^{D-4}$ has order at least $n$ if and only if $f$ has order at least $n + 4 - D$.

4. *A second length defeats the cut.* The coupling $\varepsilon^{4-D}$ gives an operator of any dimension $D$ the weight $1$.

5. *Products.* A product of terms of order at least zero with $s$ terms of order at least two has order at least $2s$. This covers tree diagrams with $s$ insertions of operators above the cut.

Named choice :refterm[N64]{#meqou-foundations:named-choice-n64} says that the couplings of the lattice action, in units of $a$, lie in the :refterm[vacuum ring]{#meqou-annexes:vacuum-ring}, and that the long-wavelength action holds up to relative order $(a/L)^2$. By part 2 that action is then cut at dimension four and has no operator of dimension five. Without right-handed neutrinos, the only operator of dimension five that is invariant under the gauge groups is the lepton-number-violating one with two lepton and two Higgs doublets ([operator exhaustion](#meqou-annexes:prop:qou-flat-d4-operator-exhaustion)), so a neutrino mass from it lies outside these actions.

Loop corrections are not part of this statement. They shift the couplings below the cut, by amounts that are thought to depend on $a$ only through logarithms \cite{weisz2010}. Reisz's power-counting theorem \cite{reisz1988} (see the account in \cite{giedt2007}) gives the limit of lattice integrals when vertices and propagators depend on $a$ only through $ka$ and $ma$; that is the same absence of a second length.
