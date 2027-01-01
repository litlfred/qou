The **:defterm[antiparticle mass readout]{#antiparticle-mass-readout}** reads the mass of an [antiparticle](#def:antiparticle) from its mirror picture. Let $\beta$ be a three-strand particle word, $\bar\beta$ its antiparticle, the dual process, and $\beta^{\sigma}$ the mirror word with the dual weights. The mirror picture is read at $q^{-1}$:

$$
  \mathfrak m(\bar\beta)(q) = \mathfrak m(\beta^{\sigma})(q^{-1}) = \mathfrak m(\beta)(q),
$$

where $\mathfrak m$ is the [mass](#meqou-geometry-and-mass:def:mass-identity). Both equalities are proved over every commutative ring in which $q$ is a unit. So every antiparticle has its particle's mass, and that the mirror picture is read at $q^{-1}$ is a consequence and not a choice. Which of $q$ and $q^{-1}$ is called $q$ is a convention, :refterm[N32]{#meqou-foundations:named-choice-n32} ([named choices](#meqou-foundations:sec:introduction-named-choices)).

**Why.** Turning a word by half a turn reverses the order of its letters and exchanges $\sigma_0$ and $\sigma_1$. The reversed word is the transpose, which has the same weighted trace. The exchange is conjugation by the half twist, which commutes with the weights. The dual weights leave every weighted trace unchanged, and the signs of the crossings do not change, so neither does the framing factor. This gives the mass of $\bar\beta$. The mirror acts on the mass as $q \mapsto q^{-1}$, that is $\mathfrak m(\beta^{\sigma})(q) = \mathfrak m(\beta)(q^{-1})$, because reversing every weight line carries the inverse crossing at $q$ to the crossing at $q^{-1}$. Reading at $q^{-1}$ undoes this.

**At the same $q$ the mirror picture gives a different number.** For the electron it gives $q^6\,\mathfrak m(e^-)$, and for the muon and the tau the factor is not a power of $q$. That number is not the mass of an antiparticle. The proton and $4_1$ words are their own mirrors up to conjugation, so for them the two readings agree.
