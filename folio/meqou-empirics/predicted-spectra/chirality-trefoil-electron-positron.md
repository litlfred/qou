The electron is the word $e^- = \sigma_0\sigma_1\sigma_0$ ([electron](#meqou-standard-model:def:electron-knot)) and its mirror is $\sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, the same word with every crossing reversed; the electron word is a palindrome, so its mirror is also the inverse braid $(e^-)^{-1}$. Reversing every crossing is parity, and the [positron](#meqou-standard-model:def:positron-knot) is the mirror word with dual strand weights ([antiparticle](#meqou-standard-model:def:antiparticle)), so in this picture it has the opposite chirality. The chirality assignment is conventional. The physical content resides in the mirror relationship between the electron and the positron.

**Where the chirality lives.** The closures are the positive and negative Hopf links. Unlike the trefoil (the backup electron, which is chiral as an unoriented knot), the Hopf link is amphichiral as an unoriented link: its mirror image is itself with one component reversed. So the electron and the positron cannot be told apart by the unoriented :refterm[link type]{#meqou-foundations:link-type} of their closures. They are told apart by the braid itself and by the orientation of the closure. The writhe, a well-defined invariant of the braid, is $+3$ for $e^-$ and $-3$ for $e^+$, so their words differ in $B_3$. The linking number of the oriented closure, also [counted on $V$](#meqou-standard-model:def:electron-knot), is $+1$ for $e^-$ and $-1$ for $e^+$. The positron differs from the electron in its weights as well.

**Antiparticles in the mirror picture.**

The antiproton is the mirror of the Borromean word with the dual strand weights ([antiparticle](#meqou-standard-model:def:antiparticle)):

$$
  \bar{\mathfrak{p}}
  = 
  [\bar u, \bar u, \bar d]_p ,
$$

each quark an unknot strand whose weight is replaced by its dual, so :refterm[Coulomb charge]{#meqou-foundations:writhe-character} $Q(\bar{\mathfrak{p}}) = -1$. Reversing every crossing, $\sigma_i \mapsto \sigma_i^{-1}$, gives the mirror proton $\mathfrak{p}^{\sigma}$, the parity part of the antiproton; the Borromean word $(\sigma_0\sigma_1^{-1})^3$ is conjugate to its crossing reversal, so $\mathfrak{p}^{\sigma}$ has the proton's class and trace, and the antiproton differs from the proton only by its weights ([antiparticles from crossing reversal](#meqou-standard-model:prop:antiparticle-crossing-reversal)).

**The mirror and the :refterm[exceptional divisor]{#meqou-foundations:exceptional-divisor}.**

Traversing the exceptional divisor of the :refterm[brane]{#meqou-annexes:brane} tower reverses every crossing of the electron word. This maps $e^-$ to its mirror $(e^-)^{-1}$, the word of the positron; together with the weight dualisation it sends $e^-$ to $e^+$. The Feynman--Stueckelberg reading of a positron as an electron traveling backward in time is this map read on the palindromic electron word: time reversal, the reversal of the word, fixes a palindrome, so there the mirror $P$ and braid inversion $PT$ agree. The fiber adjoint involution acts on the :refterm[weight decomposition]{#meqou-foundations:weight-decomposition} and reverses the Reeb flow. Extending this involution to the exceptional divisor provides a mechanism for chirality reversal. The vortex tube reverses winding orientation passing through the blow-up.

**Open questions.**

1. **Vortex inversion**: Reversing circulation of a vortex tube in the brane fluid requires translating classical fluid dynamics results on vortex reconnection to the categorical setting.

2. **Information transfer**: Double chirality reversal (electron $\to$ mirror word $\to$ electron) constitutes a round-trip through the mirror sector. The fiber adjoint involution satisfies $\sigma^2 = \mathrm{id}$. This returns the system to its original state. Information preservation across this round-trip depends on the exceptional divisor's monodromy.

3. **The imaginary part**: The Archimedean realization over $\mathbb{C}$ permits a complex :refterm[aether deformation parameter]{#meqou-foundations:aether-parameter} $q$. A [strictly positive Markov trace](#meqou-foundations:prop:positive-trace-real-parameter) exists only for real $q$; its positivity is a condition beyond those of a [quantum observable universe](#meqou-foundations:def:quantum-observable-universe). A nonzero imaginary part contributes a phase to the crossing energy, distinguishing a word from its mirror without a discrete reflection. Whether a complex extension of $q$ models chirality reversal as a continuous phase rotation rather than a discrete flip remains open.

4. **CPT from the categorical algebra**: Whether the fiber adjoint involution and the Frobenius structure combine to yield a categorical analogue of the CPT theorem (linking charge conjugation $\sigma$, parity reflection, and Reeb flow reversal) remains open.
