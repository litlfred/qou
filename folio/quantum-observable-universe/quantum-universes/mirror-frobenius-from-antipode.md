Let $R$ be a commutative ring and $A$ an $R$-algebra, with $R$-linear maps $\Delta \colon A \to A \otimes_R A$ and $S \colon A \to A$, and let $\sigma \colon A \otimes_R A \to A \otimes_R A$, $a \otimes b \mapsto b \otimes a$, be the flip. Suppose that

- $\Delta(ab) = \Delta(a)\,(1 \otimes b)$ for all $a, b$ (the [Frobenius relation](#prop:frobenius-relation), in element form);
- $S(ab) = S(b)\,S(a)$ for all $a, b$;
- $\Delta \circ S = \sigma \circ (S \otimes S) \circ \Delta$;
- $S \circ S = \mathrm{id}_A$.

Then the mirror relation holds: $\Delta(ab) = (a \otimes 1)\,\Delta(b)$ for all $a, b$.

So, for the symmetric braiding of modules over a commutative ring, an antipode that reverses both the multiplication and the comultiplication and squares to the identity turns the one-sided Frobenius relation into its mirror. The braided case, and antipodes that are not involutions, are not covered.
