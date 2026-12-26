Let $R$ be a commutative ring and $A$ an $R$-algebra, with $R$-linear maps $\Delta \colon A \to A \otimes_R A$ and $S \colon A \to A$, and let $\sigma \colon A \otimes_R A \to A \otimes_R A$, $a \otimes b \mapsto b \otimes a$, be the flip. Suppose that

- $\Delta(ab) = \Delta(a)\,(1 \otimes b)$ for all $a, b$;
- $S(ab) = S(b)\,S(a)$ for all $a, b$;
- $\Delta \circ S = \sigma \circ (S \otimes S) \circ \Delta$;
- $S \circ S = \mathrm{id}_A$.

Then $\Delta(ab) = (a \otimes 1)\,\Delta(b)$ for all $a, b$, which is the element form of the [Frobenius relation](#prop:frobenius-relation) $\Delta \circ \mu = (\mu \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \Delta)$.

So, for the symmetric braiding of modules over a commutative ring, an involution that reverses both the multiplication and the comultiplication turns either one-sided form of the Frobenius relation into the other. No antipode axiom is used. The braided case, and maps $S$ that are not involutions (the antipode of a [Frobenius–Hopf aether](#def:frobenius-hopf-aether) need not be one), are not covered.
