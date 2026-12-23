Let $R$ be a commutative algebra with unity. Let $A$ be the free associative
$R$-algebra on a set of generators. Let $(\mathcal{B},<)$ be an
[admissible system](#def:admissible-system) on $A$ and let $I$ be a two-sided
ideal of $A$ with a [unital](#def:unital) [Gröbner basis](#def:groebner-basis)
$\mathcal{G}$. Define $\tilde{O}(\mathcal{G})$ to be the free $R$-module spanned
by the monomials which are not the leading monomial of any element of $I$. Then:

1. There is an $R$-module isomorphism $A/I \simeq \tilde{O}(\mathcal{G})$ of
   free $R$-modules.
2. $A = I \oplus \tilde{O}(\mathcal{G})$.

The source states the theorem for an arbitrary $R$-algebra that is free as an $R$-module and without quasi-zeros; that generality is proved in Lean, and the hypothesis on quasi-zeros is not needed.

*Editorial notes.* (a) The source has "a $k$-module isomorphism" in (1); no $k$
is in scope and the isomorphism is one of free $R$-modules, so $R$ is written.
(b) "Let $R$ be a commutative algebra with unity" is kept as printed; the
standing hypothesis of §2 reads "$R$ is a commutative ring with unity". **Settled 2026-11-29 (delegated by the author):** Read as "commutative ring with unity", the standing hypothesis of §2.

(c) *Erratum (settled by the author, 2026-12-23).* The source defines $\tilde{O}(\mathcal{G})$ by "the monomials which do not occur as leading monomials of members of $\mathcal{G}$". With that definition (2) is false: in $A = R[x]$ with $\mathcal{G} = \{x\}$ (a unital Gröbner basis of $I = (x)$), the monomial $x^2$ is not the leading monomial of any member of $\mathcal{G}$, yet $x^2 \in I$, so $I \cap \tilde{O}(\mathcal{G}) \ne 0$. The [proof](#prf:ugb-main) works with the module $\tilde{O}(I)$ of the [remainder module](#def:remainder-module), spanned by $\mathcal{B} \setminus \{\LM(h) \mid h \in I\}$, and the statement now defines $\tilde{O}(\mathcal{G})$ as that module. For a Gröbner basis with unit leading coefficients its monomials are exactly the $\beta$ with $\beta \ne \LM(u\,g\,v)$ for all $g \in \mathcal{G}$ and $u, v \in \mathcal{B}$ with $u g v \ne 0$. Lean: `UGB.UnitalGroebner.Errata.theorem2_literal_reading_not_direct` records the counterexample.
