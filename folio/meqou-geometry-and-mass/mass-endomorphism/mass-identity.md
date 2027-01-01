Let $(\mathbf{C}, A, \tau)$ be a quantum observable universe ([quantum observable universe](#meqou-foundations:def:quantum-observable-universe)) and let $\{A_n\}_{n \geq 0}$ be its recursive brane tower ([recursive brane tower](#meqou-foundations:def:recursive-brane-tower)). Let $\mu$, $\eta$ be the multiplication and unit of the Frobenius--Hopf object $A$, let $\Delta \colon A \to A \otimes A$ be the comultiplication and let $\int_A \colon A \to \emptystrand$ be the Frobenius form. The **:defterm[mass integrand]{#mass-identity}** is the endomorphism

$$
  \Psi = (\textstyle\int_A \otimes \mathrm{id}) \circ \Delta \colon A \to A .
$$

The **inertial mass** of a morphism $\varrho \colon \emptystrand \to A$ (a "closed cycle" in the Frobenius--Hopf object) is the composite $\emptystrand \xrightarrow{\varrho} A \xrightarrow{\Psi} A \xrightarrow{\int_A} \emptystrand$, read as an element of $\mathrm{End}(\emptystrand) = R$:

$$
  \mathfrak{m}(\varrho)
  = 
  \textstyle\int_A \circ\, \Psi \circ \varrho
  \;\in\; R .
$$

The mass is valued in the ground ring: for the Hecke and Temperley--Lieb models it is an element of $\mathbb{Q}(q)$, or of a Laurent or $h$-adic completion of it. No norm, absolute value or logarithm is applied. The mass measures the resistance of the Frobenius--Hopf structure to transporting the cycle $\varrho$ through the comultiplication.

No trace is applied to the composite. Two facts fix its value when $\Delta$ is a map of right $A$-modules, as the comultiplication induced by a Frobenius form is. First, $\Psi$ is left multiplication by the fixed element $u = \Psi \circ \eta$, so $\mathfrak{m}(\varrho) = \int_A (u \cdot \varrho)$. Second, when the Frobenius form is the counit $\varepsilon$, as it is for the coalgebra a Frobenius form induces, $u = \eta$ and $\Psi = \mathrm{id}_A$, so $\mathfrak{m}(\varrho) = \int_A \varrho$. When $\Delta$ is instead the Hopf comultiplication and $\int_A$ the normalised Haar integral, invariance gives $\Psi = \eta \circ \int_A$, which is not the identity unless $A \cong \emptystrand$, and again $\mathfrak{m}(\varrho) = \int_A \varrho$.

The categorical trace of the endomorphism $\Psi \circ L_\varrho$, where $L_\varrho$ is left multiplication by $\varrho$, is in general a different quantity. Here $\mathrm{tr}(\varphi) = \int_A \circ\, \mu \circ (\varphi \otimes \mathrm{id}) \circ \mathrm{coev}$. When $\Delta$ is a map of right $A$-modules, it equals $\int_A (u \cdot \varrho \cdot c)$, with $c = \mu \circ \mathrm{coev}$ the Casimir element of the self-duality of $A$. If moreover a fibre functor sends $A$ to a free $R$-module of finite rank, and $\int_A (a \cdot b) = \int_A (b \cdot a)$ for all elements $a, b$ of that module, then this is the regular trace $\varrho \mapsto \mathrm{Tr}_A(L_{u \cdot \varrho})$, which is not a Markov trace in general. When $\Delta$ is the Hopf comultiplication and $\int_A$ the normalised Haar integral, the trace is $\int_A \varrho$ wherever the coevaluation exists, so there it agrees with $\mathfrak{m}(\varrho)$.

**Non-abelian holonomy and Temperley–Lieb state sum.** For a word $w = [g_1, \dots, g_k]$ of segment transports $g_i \colon \emptystrand \to A$, the cycle is the non-abelian multiplicative integral $\varrho = \mathrm{hol}(w) = g_1 * \cdots * g_k$ in the convolution monoid $(\mathrm{Hom}(\emptystrand, A), *, \eta)$, satisfying $\mathrm{hol}(w_1 \mathbin{+\!+} w_2) = \mathrm{hol}(w_1) * \mathrm{hol}(w_2)$. Multiplication takes place in $\mathrm{Hom}(\emptystrand, A)$ before applying the linear functional $\int_A \circ \Psi$ (giving $\int_A (u \cdot \mathrm{hol}(w))$) or, when $\Delta$ is a map of right $A$-modules, the categorical trace $\mathrm{tr}(\Psi \circ L_{\mathrm{hol}(w)}) = \int_A (u \cdot \mathrm{hol}(w) \cdot c)$. When $A$ acts on $V^{\otimes n}$ ($V = R^2$) via Jimbo's braided crossing operator $\check R$, each signed crossing transport $T(\sigma_a^{\pm 1})$ decomposes over $R$ into the identity channel and the Temperley–Lieb cup-cap generator $e_a = q \cdot 1 - \check R_a$ ($e_a^2 = (q + q^{-1}) e_a$): $T(\sigma_a) = q \cdot 1 - e_a$ and $T(\sigma_a^{-1}) = q^{-1} \cdot 1 - e_a$. Expanding the ordered holonomy product $\mathrm{Hol}(\ell_1 \cdots \ell_k) = T(\ell_1) \cdots T(\ell_k)$ over binary states $s \in \{0, 1\}^k$ expresses the Markov trace on $B_n$ as the state sum

$$
  \textstyle\int_A \rho(\beta_\ell)
  = \sum_{s \in \{0, 1\}^k} w_{\mathrm{TL}}(\ell, s) \, \textstyle\int_A \mathrm{TL}(\ell, s),
$$

where $w_{\mathrm{TL}}(\ell, s) = \bigl(\prod_{j : s_j = 0} c(\ell_j)\bigr) (-1)^{|s|}$ ($c(\sigma_a) = q$, $c(\sigma_a^{-1}) = q^{-1}$) and $\mathrm{TL}(\ell, s) = \prod_{j : s_j = 1}^{\longrightarrow} e_{a_j}$. The all-zero state $s \equiv 0$ contributes the per-crossing scalar product $\prod_{j=1}^k c(\ell_j)$, while the states $s \neq 0$ collect the Temperley–Lieb loop contractions.

**Braid classes.** When the cycle is the image $\varrho = \rho(\beta)$ of a braid $\beta$ on $n$ strands and $\int_A$ is the Jones–Markov trace, the mass is read on braid classes: braids on any number of strands modulo conjugation and positive or negative stabilisation. The trace is cyclic and is multiplied by fixed units under the two stabilisations, so its framing-corrected form

$$
  (1 + q^2)^{n} \, q^{-n - 2 w(\beta)} \textstyle\int_A \rho(\beta),
$$

with $w(\beta)$ the writhe of $\beta$, is constant on each class. Each closed component of $\hat\beta$ contributes one loop factor $[2] = (1 + q^2) q^{-1}$: the closure of the trivial braid on one strand, the unknot, has form exactly $[2]$, the value of the vacuum loop. The mass of a braid class is the framing-corrected form measured relative to that vacuum loop, one factor per component:

$$
  \mathfrak{m}([\beta]) = (1 + q^2)^{n - c} \, q^{-(n - c) - 2 w(\beta)} \textstyle\int_A \rho(\beta) ,
$$

where $c$ is the number of components of the closure $\hat\beta$. Since $c$ is a link invariant, $\mathfrak{m}$ is constant on each class. The framing-corrected form of a closure is divisible by $[2]$ exactly once in $\mathbb{Z}[q^{\pm 1}]$, so for a knot $\mathfrak{m}$ is a Laurent polynomial, while for $c \ge 2$ components it lies in $\mathbb{Z}[q^{\pm 1}][(1 + q^2)^{-1}]$ (the Hopf link has $\mathfrak{m} = (q^4 + 1)\,q^{-4} (1 + q^2)^{-1}$); over a commutative ring the definition assumes $1 + q^2$ is a unit, as the Ocneanu weights already do. The unknot has mass $1$, the unit of $R$, so its energy reading $-q\,\partial_q \log \mathfrak{m}$ vanishes identically, and every closure has mass $1$ at $q = 1$. Without the division the energy reading of every particle carries the vacuum-loop term $-c \tanh(\log q)$; the division removes it and leaves the leading term $3\,\mathrm{lk}$ of the energy reading unchanged. That braid classes correspond to isotopy classes of oriented links is the content of [Alexander's theorem](#meqou-foundations:prop:alexander-theorem) and [Markov's theorem](#meqou-foundations:prop:markov-theorem), which names the classes and enters no statement here.

**Comparison with measurement.** The mass is a ring element, so it carries no absolute value and no sign convention. A comparison with a measured value is a separate step that comes after the definition. One applies a ring homomorphism $\varphi \colon R \to K$, such as evaluation of $\mathbb{Q}(q)$ at a point or an embedding into an ordered field, and then a map that needs an order on $K$, such as $x \mapsto |\varphi(x)|$ for a mass or $b \mapsto -\alpha \log |\varphi(b)|$ for a binding factor. The braid-class mass commutes with every ring homomorphism: $\varphi(\mathfrak{m}_R([\beta])) = \mathfrak{m}_K([\beta])$, where the right side is built from $\varphi(q)$. So the mass is computed once, in $R$, and each comparison only evaluates it. The absolute value and the logarithm belong to the comparison and enter no definition or proof before it. The logarithm turns a product of binding factors in $R$ into a sum of compared binding energies, so additivity of binding energy is a property of the comparison map and not a separate postulate.
