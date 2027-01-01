Across this monograph, **standard mathematical notation is the default**, and Volume I uses it throughout: module elements are written $v_T \in S_\lambda$, algebra elements $x \in A$, bilinear :refterm[Frobenius forms]{#meqou-foundations:frobenius-pairing} in comma notation $\langle x, \Phi y \rangle_F$, morphisms explicitly as $f \colon X \to Y$ in $\mathbf{C}$, scalar multiples of the identity as $c \cdot \mathrm{id}_X$, jet truncation orders as ideal membership $\in (h_{\mathrm{A}})^k \triangleleft R$, and involutions or duals with distinct symbols ($\bar{x}$, $f^\dagger$, $f^\vee$).

In explicitly physical state-and-register contexts (multi-particle spin--isospin configurations, two-state site fibres in lattice or quantum-circuit registers, and direct comparisons with standard quantum-mechanical amplitudes), :refterm[categorical bra–ket notation]{#meqou-annexes:categorical-bra-ket} \cite{dirac1939,abramsky-coecke2004,selinger2007,coecke2017} and standard physics operator shorthands are admitted as **formally grounded exceptions**. Every such expression denotes a morphism in the ambient monoidal category $(\mathbf{C}, \otimes, \emptystrand)$ with scalar ring $R := \operatorname{End}_{\mathbf{C}}(\emptystrand)$ (or its $R$-module image under the fibre functor $\tau$), requiring neither complex numbers nor a Hilbert space, provided the carrier object $X \in \mathrm{Ob}(\mathbf{C})$ and the costate convention ($R$-bilinear Frobenius currying versus $\bar{q}$-semilinear dagger) are specified by context.

**Bra--ket slot operators**

Fix the ambient monoidal category $(\mathbf{C}, \otimes, \emptystrand)$ and its scalars $R := \operatorname{End}_{\mathbf{C}}(\emptystrand)$. Every symbol in a bracket is a morphism of $\mathbf{C}$, and its domain and codomain say where it lives:

| Symbol | Name | Lives in |
|---|---|---|
| $\lvert\psi\rangle$ | ket on $X$ (a *state* of $X$ in the sense of [categorical bra--ket notation](#meqou-annexes:def:categorical-bra-ket): a generalized element) | $\operatorname{Hom}_{\mathbf{C}}(\emptystrand, X)$ |
| $\lvert\chi\rangle$ | ket on $Y$ | $\operatorname{Hom}_{\mathbf{C}}(\emptystrand, Y)$ |
| $\langle\phi\rvert$ | bra (effect, costate) on $X$ | $\operatorname{Hom}_{\mathbf{C}}(X, \emptystrand)$ |
| $\langle\eta\rvert$ | bra on $Y$ | $\operatorname{Hom}_{\mathbf{C}}(Y, \emptystrand)$ |
| $f$ | operator | $\operatorname{Hom}_{\mathbf{C}}(X, Y)$ |
| $\langle\phi \mid \psi\rangle$, $s$ | scalar | $R = \operatorname{End}_{\mathbf{C}}(\emptystrand)$ |

The bracket is composition through the shared object: the bra is the left factor, the ket is the right factor, and the bar marks the object $X$ at which they meet,
$$
\langle\phi \mid \psi\rangle := \langle\phi\rvert \circ \lvert\psi\rangle \colon \emptystrand \to X \to \emptystrand, \qquad \langle\eta \mid f \mid \psi\rangle := \langle\eta\rvert \circ f \circ \lvert\psi\rangle \in R .
$$
A bracket therefore reads right to left, like $\circ$. An empty slot `−` replaces one factor; the result is the map on that Hom-set given by composing with the factors that remain. These maps act on Hom-sets of $\mathbf{C}$ and are not themselves morphisms of $\mathbf{C}$, except in the last row. When $\mathbf{C}$ is $R$-linear, composition is $R$-bilinear, so each map below except the dagger row is $R$-linear.

| Slot expression | Domain $\to$ codomain | Definition |
|---|---|---|
| $\langle\phi \mid - \rangle$ | $\operatorname{Hom}_{\mathbf{C}}(\emptystrand, X) \to R$ | $\lvert\xi\rangle \mapsto \langle\phi\rvert \circ \lvert\xi\rangle$, post-composition $\operatorname{Hom}_{\mathbf{C}}(\emptystrand, \langle\phi\rvert)$ |
| $\langle - \mid \psi \rangle$ | $\operatorname{Hom}_{\mathbf{C}}(X, \emptystrand) \to R$ | $\langle\zeta\rvert \mapsto \langle\zeta\rvert \circ \lvert\psi\rangle$, pre-composition $\operatorname{Hom}_{\mathbf{C}}(\lvert\psi\rangle, \emptystrand)$ |
| $\lvert\chi\rangle\langle\phi \mid - \rangle$ | $\operatorname{Hom}_{\mathbf{C}}(\emptystrand, X) \to \operatorname{Hom}_{\mathbf{C}}(\emptystrand, Y)$ | $\lvert\xi\rangle \mapsto (\lvert\chi\rangle \circ \langle\phi\rvert) \circ \lvert\xi\rangle = \lvert\chi\rangle \circ \langle\phi \mid \xi\rangle$ |
| $\langle\eta \mid - \mid \psi \rangle$ | $\operatorname{Hom}_{\mathbf{C}}(X, Y) \to R$ | $g \mapsto \langle\eta\rvert \circ g \circ \lvert\psi\rangle$ |
| $\langle\phi\rvert \otimes \mathrm{id}_Y$ | $X \otimes Y \to Y$, a morphism of $\mathbf{C}$ | $\lambda_Y \circ (\langle\phi\rvert \otimes \mathrm{id}_Y)$, sending $\lvert\psi\chi\rangle$ to $\lvert\chi\rangle \circ \langle\phi \mid \psi\rangle$ |

**Kets in the left slot need a dagger.** The left slot of $\langle - \mid \psi\rangle$ accepts a bra. A ket $\lvert\xi\rangle$ can be placed there only through a costate convention: either an identity-on-objects contravariant involution $(-)^{\dagger}$ on $\mathbf{C}$, giving $\langle - \mid \psi\rangle_{\mathrm{ket}} := \langle - \mid \psi\rangle \circ (-)^{\dagger} \colon \lvert\xi\rangle \mapsto (\lvert\xi\rangle)^{\dagger} \circ \lvert\psi\rangle$, or currying along a pairing $p \colon X \otimes Y \to \emptystrand$ as in [categorical bra--ket notation](#meqou-annexes:def:categorical-bra-ket). The pairing route is $R$-linear in both slots. The dagger route is conjugate-linear in the left slot exactly when the dagger is: if $(s \cdot g)^{\dagger} = \bar{s} \cdot g^{\dagger}$ for an involution $s \mapsto \bar{s}$ of $R$, then $\langle s \cdot \xi \mid \psi\rangle = \bar{s}\,\langle\xi \mid \psi\rangle$. For the bar involution $\bar{q} = q^{-1}$ this is the $\bar{q}$-semilinearity of physics inner products; it is an assumption on the dagger, not a consequence of the notation.

**States.** "State" here means a ket, a morphism $\emptystrand \to X$. No normalization $\langle\psi \mid \psi\rangle = 1_R$ and no positivity is part of the definition: $R$ carries no order, and the Frobenius forms of this monograph have nontrivial radicals, so $\langle x \mid x\rangle_p$ can vanish for $\lvert x\rangle \neq 0$. With $X = Y$ and a dagger, $\omega_\psi(g) := (\lvert\psi\rangle)^{\dagger} \circ g \circ \lvert\psi\rangle$ is an $R$-linear functional on $\operatorname{End}_{\mathbf{C}}(X)$ with $\omega_\psi(\mathrm{id}_X) = \langle\psi \mid \psi\rangle$; it is unital when $\psi$ is normalized, and no positivity is asserted.

**Translation of standard physics shorthands into pre-Archimedean mathematics**

| Physics shorthand | Default mathematical meaning in this monograph | Collision guard and pre-Archimedean discipline |
|---|---|---|
| Unary `(-)` vs binary `(-, -)` | Curried map $x \mapsto F(x)$ vs two-variable domain $(x, y) \mapsto F(x, y)$ | Repeated dashes `(-, -)` denote two independent arguments $A \times A \to R$, never the diagonal $x \mapsto F(x, x)$ |
| Expectation $\langle \mathcal{O} \rangle$ | State functional $\omega(\mathcal{O}) \in R$ or normalized :refterm[Markov trace]{#meqou-annexes:markov-trace} $\mathrm{tr}_M(\mathcal{O}) \in R$ | Disambiguated from comma pairing $\langle x, y \rangle_F$, Kauffman bracket $\langle K \rangle(A)$, generated ideal $\langle S \rangle$, and presentation $\langle G \mid \mathcal{R} \rangle$ |
| Local site operator $A_i$ | Tensoring with the identity $\mathrm{id}_{V^{\otimes(i-1)}} \otimes A \otimes \mathrm{id}_{V^{\otimes(n-i)}} \in \operatorname{End}_{\mathbf{C}}(V^{\otimes n})$ | Preferred explicitly whenever tensor factor position or non-adjacent commutation is proved |
| Operator plus scalar $f + c$ | $f + c \cdot \mathrm{id}_X \in \operatorname{End}_{\mathbf{C}}(X)$ via unit ring map $R = \operatorname{End}_{\mathbf{C}}(\emptystrand) \to \operatorname{End}_{\mathbf{C}}(X)$ | Used in :refterm[Hecke]{#meqou-annexes:hecke-algebra} relations such as $\sigma_i^2 = h_{\mathrm{A}}\sigma_i + \mathbf{1}$ where $1$ denotes $\mathrm{id}_X$ |
| Four distinct "adjoints" $\bar{x}$, $f^{\dagger}$, $f^{\vee}$, $z^{*}$ | Ring bar-involution $\bar{q} = q^{-1}$; categorical dagger $f^{\dagger} \colon Y \to X$; rigid dual transpose $f^{\vee} \colon Y^{\vee} \to X^{\vee}$; complex conjugate $z^{*} \in \mathbb{C}$ | Never conflated: $f^{\vee}$ is $R$-linear, $f^{\dagger}$ is $\bar{q}$-semilinear when $R$-enriched, and $z^{*}$ enters only past the Archimedean boundary |
| Brackets $[A,B]$, $\{A,B\}$, $[A,B]_q$, $[n]_q$, $[l_N, u_N]$ | Commutator $AB - BA$; anticommutator $AB + BA$; $q$-commutator $AB - qBA$; balanced quantum integer $(q^n - q^{-n})/(q - q^{-1})$; rational cut interval | Subscript $q$ on a single integer $[n]_q \in \mathbb{Z}[q, q^{-1}]$ never denotes an equivalence class or commutator |
| Perturbative order $\mathcal{O}(h_{\mathrm{A}}^k)$ | Exact ideal membership $\in (h_{\mathrm{A}})^k \triangleleft R$ (vanishing in the jet quotient $R / (h_{\mathrm{A}}^k)$) | Pre-Archimedean algebraic divisibility by $h_{\mathrm{A}}^k$, requiring no metric topology or analytic limit $h_{\mathrm{A}} \to 0$ |
