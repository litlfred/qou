The electron is the word $e^- = \sigma_0\sigma_1\sigma_0$ ([electron](#def:electron-knot)) and its mirror is $e^-_T = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, the same word with every crossing reversed. The mirror word is the inverse braid, $e^-_T = (e^-)^{-1}$. Reversing every crossing is time reversal; the [positron](#def:positron-knot) is the electron word $\sigma_0\sigma_1\sigma_0$ with dual strand weights ([antiparticle](#def:antiparticle)), which has the electron's closure and chirality. The chirality assignment is conventional. The physical content resides in the mirror relationship between a word and its time reversal.

**Where the chirality lives.** The closures are the positive and negative Hopf links. Unlike the trefoil (the backup electron, which is chiral as an unoriented knot), the Hopf link is amphichiral as an unoriented link: its mirror image is itself with one component reversed. So the electron and its time reversal cannot be told apart by the unoriented :refterm[link type]{#link-type} of their closures. They are told apart by the braid itself and by the orientation of the closure. The writhe, a well-defined invariant of the braid, is $+3$ for $e^-$ and $-3$ for $e^-_T$, so $e^- \neq e^-_T$ in $B_3$. The linking number of the oriented closure is $+1$ for $e^-$ and $-1$ for $e^-_T$. The positron shares the electron's word, writhe and linking number; it differs only by its weights.

**Antiparticles from dual weights; mirrors from crossing reversal.**

The antiproton keeps the Borromean word and dualises the strand weights ([antiparticle](#def:antiparticle)):

$$
  \bar{\mathfrak{p}}
  = 
  [\bar u, \bar u, \bar d]_p \oplus \mathcal{L}_H ,
$$

each quark an unknot strand whose weight is replaced by its dual, so :refterm[Coulomb charge]{#coulomb-charge} $Q(\bar{\mathfrak{p}}) = -1$. Reversing every crossing, $\sigma_i \mapsto \sigma_i^{-1}$, gives instead the time-reversed proton $\mathfrak{p}^{\sigma}$; the Borromean word $(\sigma_0\sigma_1^{-1})^3$ is conjugate to its crossing reversal, so $\mathfrak{p}^{\sigma}$ has the proton's word and trace ([antiparticles from crossing reversal](#prop:antiparticle-crossing-reversal)).

**Time reversal and the :refterm[exceptional divisor]{#exceptional-divisor}.**

Traversing the exceptional divisor of the :refterm[brane]{#brane} tower reverses every crossing of the electron word. This maps $e^-$ to its time reversal $e^-_T = (e^-)^{-1}$, a particle traveling backward in time. The Feynman--Stueckelberg reading of a positron as an electron traveling backward in time combines this with the weight dualisation: together they send $e^-$ to a time-reversed positron. The fiber adjoint involution acts on the :refterm[weight decomposition]{#weight-decomposition} and reverses the Reeb flow. Extending this involution to the exceptional divisor provides a mechanism for chirality reversal. The vortex tube reverses winding orientation passing through the blow-up.

**Open questions.**

1. **Vortex inversion**: Reversing circulation of a vortex tube in the brane fluid requires translating classical fluid dynamics results on vortex reconnection to the categorical setting.

2. **Information transfer**: Double chirality reversal (electron $\to$ time-reversed electron $\to$ electron) constitutes a round-trip through the time-reversed sector. The fiber adjoint involution satisfies $\sigma^2 = \mathrm{id}$. This returns the system to its original state. Information preservation across this round-trip depends on the exceptional divisor's monodromy.

3. **The imaginary part**: The Archimedean realization over $\mathbb{C}$ permits a complex :refterm[aether parameter]{#aether-parameter} $q$. The observability axiom restricts $q$ to positive reals. A nonzero imaginary part contributes a phase to the crossing energy. This phase distinguishes a word from its time reversal without mirror reflection. The full theory models chirality reversal as a continuous rotation rather than a discrete flip.

4. **CPT from the categorical algebra**: The fiber adjoint involution and the Frobenius structure derive the combined CPT operation (charge conjugation $\sigma$, parity reflection, Reeb flow reversal). The QOU involutive axiom implies the CPT theorem.
