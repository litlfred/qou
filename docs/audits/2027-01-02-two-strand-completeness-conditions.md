# Two-strand spectral completeness: conditions that a braiding can meet

2 January 2027. Before and after, for the owner to read before this lands. Links are shown as plain text.

**What was wrong.** The theorem gave the braiding the eigenvalues $q^{1/2}$ and $-q^{-1/2}$ and the object $A$ the dimension $[2]_q$. An independent reader found that no braiding satisfies both unless $q = 1$: a strand has to slide past the cap, and this ties the two eigenvalues to the loop value. The algebra in the theorem was right, but there was nothing for it to speak about. Also $[2]_q$ was not a unit of the ring that the page named.

**What changes.** Only the conditions. A unit multiple $c = u\,c_{A,A}$ of the braiding satisfies $(c - q)(c + q^{-1}) = 0$, and $[2]_q$ is a unit. The theorem needs no square root of $q$; the units $u$ that occur for a cup and cap are themselves square roots of $q$ or of $-q$. The four conclusions stay, with the eigenvalues $q$ and $-q^{-1}$ of $c$. The Lean theorem `em_spectral_completeness_hecke` states exactly this and compiles.

**The singlet remark** now says which multiples $u$ occur ($u^2 = q$ or $u^2 = -q$) and uses the loop value $\delta = \pm[2]_q$ instead of $[2]_q$. The derivation there is on paper, not in Lean.

**Pages that name the theorem.** I read all that link to it.

| Page | Does it rely on the old eigenvalues? |
|---|---|
| `prop:em-coupling-projection` and its proof | Yes. They use $s$ and $-s^{-1}$ for the numerator $q^{-1}$. Another request restates that numerator as an assumption. This page is not changed here, and the two should land together. |
| `mass-algebraic-markov-gram-intro` | Yes; changed here. |
| `prop:weak-spectral-completeness` and its proof | No. It already uses $q$, $-q^{-1}$ and $[2]_q$ invertible, so it now agrees with the theorem. |
| `em-coupling-projection-discussion`, `em-completeness-interpretation`, `vdw-pskew-isolation` and its interpretation, `physics-names-knot-operations`, `mass-theory-chapter-thread`, `alpha-em-categorical-trace`, `two-channel-symmetric-vanishing-functional-uniqueness` | No. They use only the two idempotents, their number, or their traces. |

**Literature.** The sliding argument is the standard one behind the Kauffman bracket; nothing is claimed as new.

## The theorem

### After

> **Setup.**
> Let $R$ be an integral domain in which $q$ and $[2]_q = q + q^{-1}$ are units. Let
> $\mathbf{C}$ be an $R$-linear
> braided monoidal category and $A$ an
> object of $\mathbf{C}$ with braiding $c_{A,A}$. For item 4, assume also that $\mathbf{C}$
> is pivotal with $\mathrm{End}_{\mathbf{C}}(\varnothing) = R$, so that the categorical
> trace $\mathrm{tr}_q$ has values in $R$, and that $\dim_q A = [2]_q$.
>
> **Theorem (two-strand spectral completeness).**
> *Assume that $E := \mathrm{End}_{\mathbf{C}}(A \otimes A)$ is a free $R$-module with basis
> $\{\mathrm{id}_{A \otimes A},\, c_{A,A}\}$, and that there is a unit $u$ of $R$ such that the
> rescaled braiding $c := u\,c_{A,A}$ satisfies the Hecke relation
> $(c - q)(c + q^{-1}) = 0$. Put*
> $$
>   e_+ \;:=\; \frac{c + q^{-1}\,\mathrm{id}}{[2]_q},
>   \qquad
>   e_- \;:=\; \frac{q\,\mathrm{id} - c}{[2]_q} .
> $$
> *Then:*
>
> 1. *$e_+$ and $e_-$ are non-zero central idempotents of $E$ with
>    $e_+ + e_- = \mathrm{id}_{A \otimes A}$ and $e_+ \cdot e_- = 0$, and they are the
>    only such pair: if $f, g \in E$ are non-zero with $f + g = \mathrm{id}_{A \otimes A}$
>    and $f g = 0$, then $\{f, g\} = \{e_+, e_-\}$.*
> 2. *Each corner is of rank one: $e_\pm\, E\, e_\pm = R\, e_\pm$. Where $\mathbf{C}$
>    splits idempotents, $A \otimes A \cong V_+ \oplus V_-$ with $V_\pm$ the image of
>    $e_\pm$, and $\mathrm{End}_{\mathbf{C}}(V_\pm) \cong R$.*
> 3. *The rescaled braiding decomposes as*
>    $$
>      c \;=\; q\, e_+ \;-\; q^{-1}\, e_-,
>    $$
>    *and $\{q,\, -q^{-1}\}$ are exactly the eigenvalues of $c$ on $E$:
>    for $\mu \in R$ there is a non-zero $x \in E$ with $c\, x = \mu\, x$ if and
>    only if $\mu = q$ or $\mu = -q^{-1}$. The eigenvalues of the braiding $c_{A,A}$ itself
>    are $u^{-1} q$ and $-u^{-1} q^{-1}$.*
> 4. *(Trace completeness.) The categorical trace adds over the splitting,
>    $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})
>    = [2]_q^{\,2}$, and $[3]_q + 1 = [2]_q^{\,2}$. Hence the normalised traces
>    $w_\pm := \mathrm{tr}_q(e_\pm) / [2]_q^{\,2}$ satisfy $w_+ + w_- = 1$, and
>    $\mathrm{tr}_q(e_-) = 1$ holds exactly when $\mathrm{tr}_q(e_+) = [3]_q$.*
>
> Which of the two summands is the unit object, and which units $u$ occur, is discussed in
> the singlet remark.

### Before

> **Setup (commutative ring of coefficients).**
> Throughout, the categorical structure is $R$-enriched over
>
> $$
>   R \;=\; \mathbb{Z}\bigl[q^{\pm 1/2},\, (q - q^{-1})^{-1}\bigr].
> $$
>
> Let $(\mathbf{C}, A, \tau)$ be a rigid braided monoidal category
> $R$-enriched with self-dual fundamental object $A$ of categorical
> dimension $\dim_q A = [2]_q \in R$, and $\tau \colon \mathbf{C} \to
> R\text{-mod}$ the fibre functor.
>
> **Theorem (two-strand spectral completeness).**
> *Assume that the Frobenius $R$-algebra $E := \mathrm{End}_{\mathbf{C}}(A \otimes A)$
> is a free $R$-module with basis $\{\mathrm{id}_{A \otimes A},\, c_{A,A}\}$, and that the
> braiding satisfies the unimodular square-root Hecke relation
> $(c_{A,A} - q^{1/2})(c_{A,A} + q^{-1/2}) = 0$. Put*
> $$
>   e_+ \;:=\; \frac{c_{A,A} + q^{-1/2}\,\mathrm{id}}{q^{1/2} + q^{-1/2}},
>   \qquad
>   e_- \;:=\; \frac{q^{1/2}\,\mathrm{id} - c_{A,A}}{q^{1/2} + q^{-1/2}} .
> $$
> *Then:*
>
> 1. *$e_+$ and $e_-$ are non-zero central idempotents of $E$ with
>    $e_+ + e_- = \mathrm{id}_{A \otimes A}$ and $e_+ \cdot e_- = 0$, and they are the
>    only such pair: if $f, g \in E$ are non-zero with $f + g = \mathrm{id}_{A \otimes A}$
>    and $f g = 0$, then $\{f, g\} = \{e_+, e_-\}$.*
> 2. *Each corner is of rank one: $e_\pm\, E\, e_\pm = R\, e_\pm$. Where $\mathbf{C}$
>    splits idempotents, $A \otimes A \cong V_+ \oplus V_-$ with $V_\pm$ the image of
>    $e_\pm$, and $\mathrm{End}_{\mathbf{C}}(V_\pm) \cong R$.*
> 3. *The braiding decomposes as*
>    $$
>      c_{A,A} \;=\; q^{1/2}\, e_+ \;-\; q^{-1/2}\, e_-,
>    $$
>    *and $\{q^{1/2},\, -q^{-1/2}\}$ are exactly the eigenvalues of $c_{A,A}$ on $E$:
>    for $\mu \in R$ there is a non-zero $x \in E$ with $c_{A,A}\, x = \mu\, x$ if and
>    only if $\mu = q^{1/2}$ or $\mu = -q^{-1/2}$.*
> 4. *(Trace completeness.) The categorical trace adds over the splitting,
>    $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})
>    = [2]_q^{\,2}$, and $[3]_q + 1 = [2]_q^{\,2}$. Hence the normalised traces
>    $w_\pm := \mathrm{tr}_q(e_\pm) / [2]_q^{\,2}$ (in the fraction field of $R$) satisfy $w_+ + w_- = 1$, and
>    $\mathrm{tr}_q(e_-) = 1$ holds exactly when $\mathrm{tr}_q(e_+) = [3]_q$.*
>
> The identification of $V_-$ with the unit object, and the integer-power Hecke
> normalisation, are discussed in
> the singlet remark.

## The proof

### After

> The algebra $E$ has rank two and contains an element $c$ with two eigenvalues whose
> difference is a unit. This splits $E$ into two copies of $R$, and every claim is read off
> in the two coordinates.
>
> Write $\lambda_+ = q$ and $\lambda_- = -q^{-1}$. The difference
> $\lambda_+ - \lambda_- = [2]_q$ is a unit of $R$ by assumption. So the idempotents
> of the statement are defined, $e_+ = d\,(c - \lambda_-)$ and $e_- = d\,(\lambda_+ - c)$
> with $d = [2]_q^{-1}$; both are polynomials in $c$. Since $c = u\,c_{A,A}$ with $u$ a
> unit, $\{\mathrm{id}, c\}$ is a basis of $E$ because $\{\mathrm{id}, c_{A,A}\}$ is one.
>
> *Item 1.* The sum $e_+ + e_-$ is $d\,(\lambda_+ - \lambda_-)\,\mathrm{id} = \mathrm{id}$.
> The product $e_+ e_-$ is $-d^2 (c - \lambda_+)(c - \lambda_-)$, which is zero by
> the Hecke relation (the two factors commute, being polynomials in $c$). Then
> $e_+^2 = e_+(\mathrm{id} - e_-) = e_+$, and likewise for $e_-$. Every element of $E$
> is $a\,\mathrm{id} + b\,c$ by the basis hypothesis, and $\mathrm{id} = e_+ + e_-$,
> $c = \lambda_+ e_+ + \lambda_- e_-$ (item 3), so every $x \in E$ has coordinates
> $x = \alpha e_+ + \beta e_-$. These coordinates are unique: a relation
> $\alpha e_+ + \beta e_- = 0$ rewritten in the basis $\{\mathrm{id}, c\}$ has
> coefficient $d(\alpha - \beta)$ on $c$, so $\alpha = \beta$, and then coefficient
> $\alpha\, d\,(\lambda_+ - \lambda_-) = \alpha$ on $\mathrm{id}$, so $\alpha = \beta = 0$.
> In coordinates, multiplication is componentwise,
> $(\alpha e_+ + \beta e_-)(\gamma e_+ + \delta e_-) = \alpha\gamma\, e_+ + \beta\delta\, e_-$.
> This gives centrality at once, and $e_\pm \neq 0$ because their coordinates are
> $(1, 0)$ and $(0, 1)$. For uniqueness, let $f + g = \mathrm{id}$ and $fg = 0$. Then
> $f^2 = f(\mathrm{id} - g) = f$. With $f = \alpha e_+ + \beta e_-$, the equation
> $f^2 = f$ reads $\alpha^2 = \alpha$, $\beta^2 = \beta$. Since $R$ is an integral domain, $\alpha, \beta \in \{0, 1\}$,
> so $f \in \{0, e_+, e_-, \mathrm{id}\}$. The cases $f = 0$ and $f = \mathrm{id}$
> ($g = 0$) are excluded, and $g = \mathrm{id} - f$ is the other idempotent.
>
> *Item 2.* In coordinates $e_+ x e_+ = \alpha e_+$ and $e_- x e_- = \beta e_-$, so the
> corners are $R e_\pm$. In a category that splits idempotents, complementary
> idempotents $e_\pm$ with $e_+ + e_- = \mathrm{id}$ give the direct sum of their
> images, and the endomorphisms of the image of $e_\pm$ are the corner $e_\pm E e_\pm$.
>
> *Item 3.* $\lambda_+ e_+ + \lambda_- e_- = d\,\bigl(\lambda_+ (c - \lambda_-) +
> \lambda_-(\lambda_+ - c)\bigr) = d\,(\lambda_+ - \lambda_-)\,c = c$. If
> $c\,x = \mu\,x$ with $x = \alpha e_+ + \beta e_- \neq 0$, comparing coordinates gives
> $(\lambda_+ - \mu)\alpha = 0$ and $(\lambda_- - \mu)\beta = 0$; one of $\alpha, \beta$
> is non-zero, so $\mu$ is $\lambda_+$ or $\lambda_-$ ($R$ has no zero divisors).
> Conversely $c\,e_\pm = \lambda_\pm e_\pm$. Dividing by $u$ gives the eigenvalues of
> $c_{A,A}$.
>
> *Item 4.* The trace is $R$-linear, so $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) =
> \mathrm{tr}_q(e_+ + e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})$, and the
> categorical dimension is multiplicative, $\dim_q(A \otimes A) = (\dim_q A)^2 = [2]_q^{\,2}$.
> With $[2]_v = v + v^{-1}$ and $[3]_v = v^2 + 1 + v^{-2}$, expanding the square gives
> $[2]_v^{\,2} = v^2 + 2 + v^{-2} = [3]_v + 1$. Subtracting, $\mathrm{tr}_q(e_-) = 1$ exactly
> when $\mathrm{tr}_q(e_+) = [3]_q$.
>
> The braiding enters only through the basis and the Hecke relation: items 1–3 hold for any
> algebra $E$ with such an element $c$, and item 4 for any linear form with value $[2]_q^{\,2}$
> on the identity. $\square$

### Before

> Write $\lambda_+ = q^{1/2}$, $\lambda_- = -q^{-1/2}$ and $c = c_{A,A}$. The
> difference $\lambda_+ - \lambda_- = q^{1/2} + q^{-1/2}$ is a unit of $R$, because
> $(q^{1/2} + q^{-1/2})(q^{1/2} - q^{-1/2}) = q - q^{-1}$ is one. So the idempotents
> of the statement are defined, $e_+ = d\,(c - \lambda_-)$ and $e_- = d\,(\lambda_+ - c)$
> with $d = (\lambda_+ - \lambda_-)^{-1}$; both are polynomials in $c$.
>
> *Item 1.* The sum $e_+ + e_-$ is $d\,(\lambda_+ - \lambda_-)\,\mathrm{id} = \mathrm{id}$.
> The product $e_+ e_-$ is $-d^2 (c - \lambda_+)(c - \lambda_-)$, which is zero by
> the Hecke relation (the two factors commute, being polynomials in $c$). Then
> $e_+^2 = e_+(\mathrm{id} - e_-) = e_+$, and likewise for $e_-$. Every element of $E$
> is $a\,\mathrm{id} + b\,c$ by the basis hypothesis, and $\mathrm{id} = e_+ + e_-$,
> $c = \lambda_+ e_+ + \lambda_- e_-$ (item 3), so every $x \in E$ has coordinates
> $x = \alpha e_+ + \beta e_-$. These coordinates are unique: a relation
> $\alpha e_+ + \beta e_- = 0$ rewritten in the basis $\{\mathrm{id}, c\}$ has
> coefficient $d(\alpha - \beta)$ on $c$, so $\alpha = \beta$, and then coefficient
> $\alpha\, d\,(\lambda_+ - \lambda_-) = \alpha$ on $\mathrm{id}$, so $\alpha = \beta = 0$.
> In coordinates, multiplication is componentwise,
> $(\alpha e_+ + \beta e_-)(\gamma e_+ + \delta e_-) = \alpha\gamma\, e_+ + \beta\delta\, e_-$.
> This gives centrality at once, and $e_\pm \neq 0$ because their coordinates are
> $(1, 0)$ and $(0, 1)$. For uniqueness, let $f + g = \mathrm{id}$ and $fg = 0$. Then
> $f^2 = f(\mathrm{id} - g) = f$. With $f = \alpha e_+ + \beta e_-$, the equation
> $f^2 = f$ reads $\alpha^2 = \alpha$, $\beta^2 = \beta$. Since $R$ is an integral domain
> (a localisation of the Laurent ring $\mathbb{Z}[q^{\pm 1/2}]$), $\alpha, \beta \in \{0, 1\}$,
> so $f \in \{0, e_+, e_-, \mathrm{id}\}$. The cases $f = 0$ and $f = \mathrm{id}$
> ($g = 0$) are excluded, and $g = \mathrm{id} - f$ is the other idempotent.
>
> *Item 2.* In coordinates $e_+ x e_+ = \alpha e_+$ and $e_- x e_- = \beta e_-$, so the
> corners are $R e_\pm$. In a category that splits idempotents, complementary
> idempotents $e_\pm$ with $e_+ + e_- = \mathrm{id}$ give the direct sum of their
> images, and the endomorphisms of the image of $e_\pm$ are the corner $e_\pm E e_\pm$.
>
> *Item 3.* $\lambda_+ e_+ + \lambda_- e_- = d\,\bigl(\lambda_+ (c - \lambda_-) +
> \lambda_-(\lambda_+ - c)\bigr) = d\,(\lambda_+ - \lambda_-)\,c = c$. If
> $c\,x = \mu\,x$ with $x = \alpha e_+ + \beta e_- \neq 0$, comparing coordinates gives
> $(\lambda_+ - \mu)\alpha = 0$ and $(\lambda_- - \mu)\beta = 0$; one of $\alpha, \beta$
> is non-zero, so $\mu$ is $\lambda_+$ or $\lambda_-$ ($R$ has no zero divisors).
> Conversely $c\,e_\pm = \lambda_\pm e_\pm$.
>
> *Item 4.* The trace is $R$-linear, so $\mathrm{tr}_q(e_+) + \mathrm{tr}_q(e_-) =
> \mathrm{tr}_q(e_+ + e_-) = \mathrm{tr}_q(\mathrm{id}_{A \otimes A})$, and the
> categorical dimension is multiplicative, $\dim_q(A \otimes A) = (\dim_q A)^2 = [2]_q^{\,2}$.
> With $[2]_v = v + v^{-1}$ and $[3]_v = v^2 + 1 + v^{-2}$, expanding the square gives
> $[2]_v^{\,2} = v^2 + 2 + v^{-2} = [3]_v + 1$. Subtracting, $\mathrm{tr}_q(e_-) = 1$ exactly
> when $\mathrm{tr}_q(e_+) = [3]_q$.
>
> The hypothesis is a two-strand algebra with basis $\{1, c\}$, the Hecke relation, and an inverse $d$ of $\lambda_+ - \lambda_-$; under it items 1–4 hold over any integral domain.
> $\square$

## The singlet remark

### After

> In the two-strand spectral decomposition of $E = \mathrm{End}(A \otimes A)$ into $e_+$ (symmetric channel) and $e_-$ (exclusion channel), the summand $V_-$, the image of $e_-$, has endomorphism ring $R$. It is a copy of the unit object, $V_- \cong \varnothing$, and so $\mathrm{tr}_q(e_-) = 1$, once the self-duality pairing of $A$ is the volume pairing of axiom W2 of the quantum observable universe. The reason is that the neutral singlet idempotent is then the cup--cap divided by its loop value.
>
> Write $P = \mathrm{coev}_A \circ \mathrm{ev}_A \in E$ for the cup--cap, and $\lambda_+$, $\lambda_-$ for the symmetric-channel and exclusion-channel eigenvalues of $c_{A,A}$, so that $(\lambda_+ - \lambda_-)\, e_- = \lambda_+\,\mathrm{id} - c_{A,A}$. Write $\delta = \mathrm{ev}_A \circ \mathrm{coev}_A$ for the loop value of this cup and cap; it is $[2]_q$ or $-[2]_q$ (see the end of this remark). One loop closes in $P^2$, so $P^2 = \delta P$, and $\mathrm{tr}_q(P) = \delta$ because the trace is cyclic. Axiom W2 says that the braiding acts on the exclusion quotient $\Lambda^2 V \cong \varnothing$ by the exclusion eigenvalue; with $\mathrm{ev}_A$ that quotient map, the cap and the cup lie in the exclusion channel, $c_{A,A} P = P\, c_{A,A} = \lambda_- P$. Then $(\lambda_+ - \lambda_-)\, e_- P = (\lambda_+ - \lambda_-) P$, so $e_- P = P = P e_-$: the cup--cap sits in the corner $e_- E e_-$. That corner is $R\, e_-$, so $P = \rho\, e_-$ for some $\rho \in R$, and $P^2 = \delta P$ forces $\rho^2 = \delta \rho$. As $P \neq 0$, $\rho = \delta$:
> $$
>   e_- \;=\; \frac{\mathrm{coev}_A \circ \mathrm{ev}_A}{\delta} .
> $$
> So $V_-$ is the image of $\mathrm{coev}_A \colon \varnothing \to A \otimes A$, a copy of $\varnothing$, and $\mathrm{tr}_q(e_-) = \delta / \delta = 1$, giving $\mathrm{tr}_q(e_+) = [3]_q$, $w_+ = [3]_q/[2]_q^{\,2}$, and $w_- = 1/[2]_q^{\,2}$. The channel of the cup is the one input that decides this: a cup in the symmetric channel, $c_{A,A} P = \lambda_+ P$, would give $e_- P = 0$ and $V_+ \cong \varnothing$ instead, and it is axiom W2 that names the volume quotient in the exclusion channel.
>
> **Which multiples of the braiding occur.** Two-strand spectral completeness assumes that $c = u\,c_{A,A}$ has the eigenvalues $q$ and $-q^{-1}$ for some unit $u$. If the cup and cap satisfy the snake identities and lie in the exclusion channel, then $u$ is nearly determined. Here we compute over the fraction field of $R$; the result $\delta = \pm[2]_q$ shows that $\delta$ is a unit of $R$. Write $c_{A,A} = a\,\mathrm{id} + b\,P$ with $a = u^{-1}q$, and let $P_1$, $P_2$ be the cup--cap on the first and on the last two of three strands, so that $P_1^2 = \delta P_1$ and $P_1 P_2 P_1 = P_1$. Naturality lets a strand slide past the cup, which reads
> $$
>   (a + bP_1)(a + bP_2)\,P_1 \;=\; P_2 P_1 .
> $$
> The left side is $(a^2 + ab\,\delta + b^2)\,P_1 + ab\,P_2P_1$, and $P_1$ and $P_2P_1$ are linearly independent: by the snake identities a relation $x P_1 + y P_2P_1 = 0$ gives $x P + y\,\mathrm{id} = 0$ in $E$, and $P = \delta e_-$ with $\delta \neq 0$. So $ab = 1$ and $\delta = -(a^2 + a^{-2})$. The eigenvalues of $c_{A,A}$ are then $a$ and $a + b\,\delta = -a^{-3}$, with ratio $-a^{4}$. This has to be $-q^2$, so $a^2 = \pm q$, that is $u^2 = \pm q$, with two cases:
>
> - $u^2 = q$ and $\delta = -[2]_q$. This is the usual quantum $\mathrm{SL}(2)$. Its volume pairing is antisymmetric, and $\dim_q A = +[2]_q$ comes from the pivotal structure, not from this cup and cap.
> - $u^2 = -q$ and $\delta = [2]_q$.
>
> In particular the eigenvalues $s$ and $-s^{-1}$ with $s^2 = q$ do not belong to such a braiding unless $q = 1$: for $a = s$ the second eigenvalue is $-s^{-3}$.
>
> The squared weights $(\dim_q V_\pm)^2 / [2]_q$ do not sum to $1$: with the values above their sum is $([3]_q^{\,2} + 1)/[2]_q$, which is $5$ at $q = 1$.

### Before

> In the two-strand spectral decomposition of $E = \mathrm{End}(A \otimes A)$ into $e_+$ (symmetric channel) and $e_-$ (exclusion channel), the summand $V_-$, the image of $e_-$, has endomorphism ring $R$. It is a copy of the unit object, $V_- \cong \varnothing$, and so $\mathrm{tr}_q(e_-) = 1$, once the self-duality pairing of $A$ is the volume pairing of axiom W2 of the quantum observable universe. The reason is that the neutral singlet idempotent is then the cup--cap divided by the loop.
>
> Write $P = \mathrm{coev}_A \circ \mathrm{ev}_A \in E$ for the cup--cap, and $\lambda_+$, $\lambda_-$ for the symmetric-channel and exclusion-channel eigenvalues of $c_{A,A}$, so that $(\lambda_+ - \lambda_-)\, e_- = \lambda_+\,\mathrm{id} - c_{A,A}$. One loop closes in $P^2$, so $P^2 = [2]_q P$, and the categorical trace gives $\mathrm{tr}_q(P) = \mathrm{ev}_A \circ \mathrm{coev}_A = [2]_q$. Axiom W2 says that the braiding acts on the exclusion quotient $\Lambda^2 V \cong \varnothing$ by the exclusion eigenvalue; with $\mathrm{ev}_A$ that quotient map, the cap and the cup lie in the exclusion channel, $c_{A,A} P = P\, c_{A,A} = \lambda_- P$. Then $(\lambda_+ - \lambda_-)\, e_- P = (\lambda_+ - \lambda_-) P$, so $e_- P = P = P e_-$: the cup--cap sits in the corner $e_- E e_-$. That corner is $R\, e_-$, so $P = \rho\, e_-$ for some $\rho \in R$, and $P^2 = [2]_q P$ forces $\rho^2 = [2]_q \rho$. As $P \neq 0$, $\rho = [2]_q$:
> $$
>   e_- \;=\; \frac{\mathrm{coev}_A \circ \mathrm{ev}_A}{[2]_q} .
> $$
> So $V_-$ is the image of $\mathrm{coev}_A \colon \varnothing \to A \otimes A$, a copy of $\varnothing$, and $\mathrm{tr}_q(e_-) = [2]_q / [2]_q = 1$, giving $\mathrm{tr}_q(e_+) = [3]_q$, $w_+ = [3]_q/[2]_q^{\,2}$, and $w_- = 1/[2]_q^{\,2}$. The channel of the cup is the one input that decides this: a cup in the symmetric channel, $c_{A,A} P = \lambda_+ P$, would give $e_- P = 0$ and $V_+ \cong \varnothing$ instead, and it is axiom W2 that names the volume quotient in the exclusion channel.
>
> **Scope.** The integer-power Iwahori--Hecke relation $\sigma^2 = (q - q^{-1})\sigma + 1$ has eigenvalues $q$ and $-q^{-1}$ and the same idempotents built from them. Writing $s \in R^\times$ for a unit with $s^2 = q$, it comes from the $(s, -s^{-1})$ relation by the parameter substitution $s \mapsto q$, not by a rescaling of $c_{A,A}$: a rescaling keeps the ratio of the two eigenvalues, which is $-q$ for the $(s, -s^{-1})$ relation and $-q^{2}$ for the $(q, -q^{-1})$ one. The squared weights $(\dim_q V_\pm)^2 / [2]_q$ do not sum to $1$: with the values above their sum is $([3]_q^{\,2} + 1)/[2]_q$, which is $5$ at $q = 1$.
