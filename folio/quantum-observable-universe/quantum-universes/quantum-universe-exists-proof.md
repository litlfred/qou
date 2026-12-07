The axioms ask for structure, not for size, so the smallest possible choice already satisfies them: take the category of modules over $R$ with its ordinary symmetric tensor product, and let the aether object be the unit $R$ itself. Every structure map is then an identity or a unitor, and each axiom reduces to a statement about identities.

*The witness.* Let $\mathbf{C} = R\text{-}\mathbf{Mod}$ with $\otimes_R$, the flip as braiding and the identity as twist, and let $A = R$. The multiplication and comultiplication are the unitors $R \otimes R \cong R$, the unit, counit and antipode are $\mathrm{id}_R$, and the Haar integral is $\int_A = \mathrm{id}_R$; both sides of the invariance condition are then the identity of $R$.

*Axiom 1.* The ordering induced by any braiding on braid words is well-founded, since it compares word length first ([braiding-induced ordering](#prop:braiding-induced-ordering)); the flip is a braiding, so the axiom holds.

*Axiom 2.* For each module $X$, take $\delta_X$ to be the inverse left unitor $X \to R \otimes X$. Unitors are natural, so $(\mathrm{id}_R \otimes f) \circ \delta_X = \delta_Y \circ f$ for every $f$.

*Axiom 3.* The only truncation is $A_{\leq J} = R$, whose endomorphisms are multiplications by scalars. Both categorical traces send multiplication by $r$ to $r$, because the braiding is the flip and the twist is the identity, so they coincide.

*The model.* Take $\tau$ to be the identity, factoring through $\mathcal{D}_R = R\text{-}\mathbf{Mod}$ with $F$ the identity, which is faithful, $R$-linear and strong monoidal. Unit simplicity holds because $\mathrm{End}_R(R) = R$. The transcribed multiplication $R \otimes_R R \to R$ is an isomorphism, so its kernel exists and is $0$; the universal first-order calculus is $\Omega^1 = 0$.

This argument works over every commutative ring $R$ and is the one formalised in `QOU.QuantumUniverse.exists_instance`, which builds the witness on `ModuleCat R` (`QOU.TrivialWitness.nonempty_quantumUniverse`). The witness has no differential geometry, which is why a second one is useful: $\mathbf{C} = \mathbf{Rep}(\mathrm{SU}(2))$ with $A$ the regular representation, treated in the next section, is the second witness, treated in the next section. $\square$
