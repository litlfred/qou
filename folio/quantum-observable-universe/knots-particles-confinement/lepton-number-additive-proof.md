Lepton number is a sum of one number per particle, so each item comes down to what happens to that sum when particles are put together, replaced by their antiparticles, or added and removed.

*Item 1.* A sum over the particles of $S \sqcup T$ splits into the sum over $S$ and the sum over $T$. The [antiparticle](#def:antiparticle) of a lepton is an antilepton and the antiparticle of an antilepton is the lepton, while the antiparticle of any other particle is again a particle that is neither. So $\ell(\bar p) = -\ell(p)$ for every particle $p$, and summing over $S$ gives $L(\bar S) = -L(S)$.

*Item 2.* Write the state before the step as $S \sqcup A$, where $A$ is the hadrons that the step replaces, and the state after as $S \sqcup B \sqcup \{\lambda, \bar\lambda'\}$, where $B$ is the new hadrons, $\lambda$ is the lepton and $\bar\lambda'$ the antilepton. Every hadron has $\ell = 0$, so $L(A) = L(B) = 0$, and $\ell(\lambda) + \ell(\bar\lambda') = 1 - 1 = 0$. By item 1 both states have lepton number $L(S)$. In [beta decay](#def:beta-decay-skein) the emitted pair is an electron and an electron antineutrino, or a positron and an electron neutrino; the two kinds need not be the same, and the item does not ask them to be.

*Item 3.* Each step keeps the value, so the value at the end equals the value at the start, by induction on the number of steps. The value is read from the last state alone, so two sequences with the same ends give the same answer. A sequence that changes a crossing and then changes it back returns to the same state and so to the same lepton number.

The Lean proofs hold for any type of lepton kinds and any type of other particles, and the lepton charges are integers. $\square$
