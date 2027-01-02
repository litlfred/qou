*This definition records a choice of the model, not a derived statement.*

Let $R$ be a commutative ring with an element $q$ and its inverse $q^{-1}$, and let $\overline{(\cdot)} \colon R \to R$ be a ring involution with $\overline{q} = q^{-1}$, the [bar involution](#meqou-foundations:def:bar-involution). An element $x$ is *bar-even* when $\overline{x} = x$; the bar-even elements form the subring that depends on $q$ only through $q + q^{-1}$ ([q-integers over the vacuum ring](#meqou-foundations:prop:q-integers-over-vacuum-ring)).

A Yukawa vertex such as $\mathbf{10} \otimes \overline{\mathbf 5}$ has a *conjugate block*: the same vertex with every strand weight replaced by its dual, the charge-conjugation half of the [antiparticle](#meqou-standard-model:def:antiparticle). For the second-generation Georgi--Jarlskog vertex \cite{georgi-jarlskog1979} the lepton-to-quark double ratio is $g = -q^4[3]_q$ with $[3]_q = q^2 + 1 + q^{-2}$. Two readings of the conjugate block are possible, and they give different couplings:

- dualising the weights with the leg order kept, or reversing the leg order alone (time reversal is the reversal of the word, [trace cyclicity](#meqou-geometry-and-mass:prop:t-from-trace-cyclicity)), gives the bar image $\overline{g} = -q^{-4}[3]_q$;
- doing both, the rigid dual $(V \otimes W)^* = W^* \otimes V^*$, gives $g$ again.

**Premise B (the choice).** *The mass squared of a Dirac pair is the coupling $g$ of its Yukawa vertex times the coupling $g^{C}$ of its conjugate block, $m^2 = g\, g^{C}$ (as a ratio of mass squares), and it is bar-even: $\overline{g\, g^{C}} = g\, g^{C}$.*

The two readings above are not derived for general $q$ (they come from an exact computation at four values of $q$), so the formal statement of B also assumes them: $g^{C} \in \{\overline{g}, g\}$.

The paper has no conjugate-block mass operator, and it proves that a chiral vertex is not bar-fixed, so bar-evenness does not follow from the product form alone; for this vertex it amounts to the reading $g^{C} = \overline{g}$. For real $q$ the choice also departs from the usual adjoint: complex conjugation fixes $q$, so the usual adjoint of a real coupling gives the reading $g^{C} = g$ and not the bar image.

Premise B decides between the two readings. With $g^{C} = \overline{g}$ the mass ratio is the norm $g\,\overline{g} = [3]_q^2$, which is bar-even. With $g^{C} = g$ it is $g^2 = q^8[3]_q^2$, and $g^2 - \overline{g}^{\,2} = (q^8 - q^{-8})[3]_q^2$, which is not zero for generic $q$. So B selects the bar image, and the coefficient of the charm lock is then $c_{10} = [3]_q^2$, as the proposition that follows proves. Under B this coefficient is not a further free factor.
