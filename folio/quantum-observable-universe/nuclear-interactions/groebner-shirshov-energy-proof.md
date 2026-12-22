The functional $E$ adds up, over the terms of a normal-form expansion, the size of each coefficient times the length of its word. So a rewriting step changes $E$ only through the coefficients it creates and the lengths of the words it produces, and each part below reads that off the step. Parts 1 to 3 follow one term through a reduction; Part 4 is linearity of a trace; Part 5 evaluates $E$ on two explicit normal forms.

*Part 1.*
The Yang--Baxter relation $\sigma_i \sigma_{i+1} \sigma_i = \sigma_{i+1} \sigma_i \sigma_{i+1}$ has the same word length on both sides ($\ell = 3$) and coefficient $1$. The same holds for far commutativity, and for every rule of the Bokut--Shiao family $\sigma_i\sigma_{i-1}\cdots\sigma_j\sigma_i \mapsto \sigma_{i-1}\sigma_i\sigma_{i-1}\cdots\sigma_j$, whose two sides have equal length and coefficient $1$. Write $\xi = r + c\,w$, where the rule rewrites the term $c\,w$ to $c\,w'$ and neither $w$ nor $w'$ occurs in $r$. Then $r$ and $c\,w$ have disjoint supports, and so do $r$ and $c\,w'$, and $E$ is additive over disjoint supports: $E(r + c\,w) = E(r) + |c|\,\ell(w)$ and $E(r + c\,w') = E(r) + |c|\,\ell(w')$. Since $\ell(w') = \ell(w)$ the two agree. Isolation is needed: if $w'$ already occurs in $r$, the coefficients add and can cancel. For $\xi = \sigma_1\sigma_2\sigma_1 - \sigma_2\sigma_1\sigma_2$, $E(\xi) = 3 + 3 = 6$, and rewriting $\sigma_2\sigma_1\sigma_2$ to $\sigma_1\sigma_2\sigma_1$ gives $\sigma_1\sigma_2\sigma_1 - \sigma_1\sigma_2\sigma_1 = 0$, with $E = 0$. Only the Hecke relation $\sigma_i^2 \mapsto (q - q^{-1})\sigma_i + 1$ changes the word length of an isolated term (from $\ell$ to $\ell - 1$ and $\ell - 2$) and splits one coefficient into two (Part 3).

*Part 2.*
The set of rules $G$ (the Hecke relation, far commutativity, and the Bokut--Shiao family; [Hecke normal form](#def:hecke-normal-form)) is a Gröbner--Shirshov basis for the length-lexicographic order ([nuclear reduction](#prop:nuclear-groebner-reduction)): whenever two rules apply to overlapping parts of a word, the two results reduce to a common element. Bergman's diamond lemma \cite{bergman1978} turns this local agreement into a global one ([main theorem](#unital-groebner-bases:thm:ugb-main)): each element has exactly one normal form. A normal form is always reached, because every step replaces a word by smaller words in the length-lexicographic order, which admits no infinite descent. Along a reduction path $\xi_0 \to \cdots \to \xi_m$ the step changes telescope: $\sum_{k} \bigl(E(\xi_{k+1}) - E(\xi_k)\bigr) = E(\xi_m) - E(\xi_0)$. The sum depends only on the two ends, so two paths from $\xi_0$ with the same end have the same total change. A complete path ends at a normal form of $\xi_0$, and there is only one, so the end is the same for all complete paths and the total change depends only on $\xi_0$. The individual steps, and their number, may differ from path to path.

*Part 3.*
Let $c\,w$ with $w = u\,\sigma_i^2\,v$ of length $\ell$ be a reducible term, and suppose no other term of $\xi$ has word $u\,\sigma_i\,v$ or $u\,v$. Write $h = q - q^{-1}$. After applying the Hecke relation:
- one term has coefficient $c\,h$ and word length $\ell - 1$ (the $u\,\sigma_i\,v$ term);
- one term has coefficient $c$ and word length $\ell - 2$ (the $u\,v$ term).

The term $c\,w$ contributed $|c|\,\ell$, so by disjoint-support additivity of the finite-support sum and direct algebraic simplification the norm changes by

$$
  \bigl(|c|\,|h|\,(\ell - 1) + |c|\,(\ell - 2)\bigr) - |c|\,\ell \;=\; |c|\,\bigl(|h|\,(\ell - 1) - 2\bigr).
$$

For $c = 1$, $h = 1/5$, $\ell = 2$ this evaluates to $-9/5 < 0$, so a Hecke step can lower $E$. When a new term merges with an existing one, the change also depends on that term's coefficient.

*Part 4.*
Over any commutative ring $R$, let $\tau \colon M \to R$ be an $R$-linear map on an $R$-module $M$. Whenever $w_{\mathrm{sq}} = h \cdot w_{\mathrm{lin}} + w_{\mathrm{id}}$, $R$-linearity gives $\tau(w_{\mathrm{sq}}) = h\,\tau(w_{\mathrm{lin}}) + \tau(w_{\mathrm{id}})$. Substituting $\tau(1) = 1$, $\tau(\sigma_i) = z$, and $\tau(\sigma_1\sigma_2) = z^2$ yields $\tau(\sigma_i^2) = h\,z + 1$ and $\tau(\sigma_1^2\sigma_2) = h\,z^2 + z = z\,(1 + h\,z)$; by trace cyclicity $\tau(\sigma_1\sigma_2\sigma_1) = \tau(\sigma_1^2\sigma_2) = z\,(1 + h\,z)$.

*Part 5.*
In the basis $1, \sigma_1, \sigma_2, \sigma_1\sigma_2, \sigma_2\sigma_1, \sigma_1\sigma_2\sigma_1$ of $H_3(q)$ the word lengths are $0, 1, 1, 2, 2, 3$. The proton $p$ has coefficients $-h/2$ on $\sigma_1$ and $1$ on $\sigma_1\sigma_2$, so $E(p) = |h|/2 + 2$. The neutron $n$ has coefficients $h^2/2$ on $1$, $-h$ on $\sigma_1$, $-h/2$ on $\sigma_2$ and $1$ on $\sigma_1\sigma_2$; the constant term has length $0$ and does not count, so $E(n) = |h| + |h|/2 + 2$. The difference is $-|h|$. For $q > 1$, $h = q - q^{-1} > 0$, so the proton has the lower norm.

**Aether-internal: GS reduction over the Habiro embedding.**
*The reduction rules in $G$ (Hecke, far commutativity, and the Bokut--Shiao family, which contains Yang--Baxter) act strictly within the polynomial embedding $\mathbb{Z}[q^{\pm 1}] \hookrightarrow \widehat{\mathbb{Z}[q]}$ ([Habiro ring](#def:habiro-ring)). Confluence (the Bergman diamond lemma) and the skein trace invariance of Part 4 hold over any commutative ring where the Hecke relation $\sigma_i^2 = (q-q^{-1})\sigma_i + 1$ applies, and in particular over the [motivic base ring](#def:motivic-base-ring) before any place-realization. The word-length functional $E(\xi)$ is distinct: its absolute values $|c_w(q)|$ are taken over $\mathbb{R}$, so $E$ is defined only after the archimedean realization $\rho_\infty$ ([archimedean realization](#def:archimedean-realization-functor)) of the :refterm[aether]{#aether}.*
