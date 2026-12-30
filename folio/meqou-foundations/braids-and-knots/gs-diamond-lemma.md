**Proposition (Diamond lemma).** *Let $R$ be a commutative ring, $X$ a set, and $<$ a monomial order on the free monoid $X^{*}$. Let $S$ be a set of reduction rules in the free algebra $R\langle X\rangle$, each with a unit leading coefficient. Then:*

1. *$S$ is a :refterm[Gröbner--Shirshov basis]{#meqou-annexes:groebner-shirshov-basis}, that is, every overlap and inclusion composition of two rules of $S$ reduces to zero, if and only if every composition is trivial modulo its word;*
2. *if $S$ is a Gröbner--Shirshov basis, any two normal forms of the same element $f \in R\langle X\rangle$ are equal as elements of $R\langle X\rangle$.*

**Proof.** The argument follows Bergman \cite{bergman1978}. After division of each rule by its leading coefficient, $s = \mathrm{lm}(s) + t_s$ with every word of $t_s$ below $\mathrm{lm}(s)$. For a word $w$ let $J_{<w}$ be the span of the products $a\,s\,b$ with $s \in S$ and $a\,\mathrm{lm}(s)\,b < w$. A composition with word $w$ is *trivial modulo $w$* if it lies in $J_{<w}$.

*Steps are linear operators.* The reduction step at a site $(a, s, b)$ is $f \mapsto f - f_w\,a\,s\,b$, where $w = a\,\mathrm{lm}(s)\,b$ and $f_w$ is the coefficient of $w$ in $f$. It is $R$-linear and fixes normal forms. So one sequence of steps can be applied to two summands at once: if $f$ and $g$ each have a unique normal form, then every normal form of $f + g$ is the sum of the two, and the same holds for $c f$.

*Elements of $J_{<w}$.* Suppose every element with all words below $w$ has a unique normal form. One step at $(a, s, b)$ takes $a\,s\,b$ to $0$, so $0$ is its normal form when $a\,\mathrm{lm}(s)\,b < w$. By additivity every element of $J_{<w}$ has normal form $0$.

*Two steps from one word.* Suppose every composition is trivial modulo its word, and let $w = a_1\,\mathrm{lm}(s_1)\,b_1 = a_2\,\mathrm{lm}(s_2)\,b_2$. The two steps take $w$ to elements that differ by $a_1 s_1 b_1 - a_2 s_2 b_2$, and this lies in $J_{<w}$. If the two leading words are disjoint in $w$, with $y$ between them, then up to a common left and right factor the difference is
$$
  s_1\, y\, \mathrm{lm}(s_2) - \mathrm{lm}(s_1)\, y\, s_2 = t_{s_1}\, y\, s_2 - s_1\, y\, t_{s_2},
$$
whose terms lie in $J_{<w}$. If they overlap or one contains the other, the difference is the corresponding composition with a word multiplied on each side, and this stays in the span because the order is compatible with multiplication. Commutativity of $R$ is used here, and only here: for rules that are not monic the composition is $\mathrm{lc}(s_2)\,s_1 c - \mathrm{lc}(s_1)\,a\,s_2$, or its analogue for an inclusion, and it is a unit multiple of the monic one because the two leading coefficients commute.

*Uniqueness.* Keep the assumption on compositions. By well-founded induction on $v$, every element whose words are at most $v$ has a unique normal form. For elements with all words below $v$ this is the induction hypothesis, applied to the largest word. The word $v$ itself is either normal, or a first step takes it to an element with all words below $v$. Two first steps give elements that differ by an element of $J_{<v}$, whose normal form is $0$, so by additivity they have the same normal form. A general element is a multiple of $v$ plus an element with words below $v$, and additivity applies again.

*Conclusion.* If a composition with word $w$ reduces to zero, it is the sum of the terms $c\,a\,s\,b$ subtracted on the way. The two leading terms of the composition cancel, so all its words are below $w$, and so are those of the subtracted terms: the composition is trivial modulo $w$. Conversely, if all compositions are trivial, every element has a unique normal form, so elements of $J_{<w}$ reduce to zero, and the compositions among them. This is the first claim. The second follows: a Gröbner--Shirshov basis has trivial compositions, hence unique normal forms. $\square$

In the one-object case and over a field, this is the composition--diamond lemma of Bokut, Chen and Li \cite{bokutchenli2011}, Thm. 4.4. It is the uniqueness statement behind the completed Hecke rewriting system of [Hecke normal form](#def:hecke-normal-form).
