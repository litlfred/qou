> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:prop:laurent-mirror-conjugation-unit-circle](#meqou-geometry-and-mass:prop:laurent-mirror-conjugation-unit-circle); here we record its empirical comparison reading.

*Let $f \in \mathbb{Z}[q, q^{-1}]$ be the Markov-trace value of a braid word, and let the mirror of the word, the word in the mirror picture of its [antiparticle](#meqou-standard-model:def:antiparticle), have value $f(q^{-1})$. Let $z$ be a unit of a commutative ring with an involutive ring automorphism $x \mapsto \bar x$ (one that respects sums and products) such that $\bar z = z^{-1}$, for example a complex number on the unit circle, $z = e^{i\theta}$. Then*

$$
  f(z^{-1}) \;=\; \overline{f(z)}, \qquad\text{and so}\qquad f(z^{-1})\,\overline{f(z^{-1})} \;=\; f(z)\,\overline{f(z)} .
$$

*On the unit circle, a word and its mirror take complex-conjugate values. Passing to the mirror reverses the phase, $\theta \mapsto -\theta$, and leaves the modulus unchanged.*

This is the part of the earlier chirality-rotation picture that holds. Mirroring reverses every crossing, so it sends a trace $f(q)$ to $f(q^{-1})$ whenever the trace normalisation is invariant under $q \mapsto q^{-1}$. That hypothesis is stated, not proved here. On the unit circle, $q^{-1} = \bar q$, and because the coefficients of $f$ are integers, the bar of $f(q)$ is $f(\bar q)$. The two together give the statement.

Two consequences for a crossing-energy discriminant of the form $\delta = (|f(z)| - |f(z^{-1})|)/(|f(z)| + |f(z^{-1})|)$:

- On the unit circle, $\delta = 0$ exactly, not just to first order in $\theta$.
- Off the unit circle, $\delta$ is in general not zero. For the trefoil's crossing energy, $3q$, at $q = 2$ it equals $(6 - 3/2)/(6 + 3/2) = 3/5$.

So an asymmetry between a word and its mirror cannot come from the phase of $q$ on the unit circle. It needs $|q| \ne 1$, or a source that is not symmetric under $q \mapsto q^{-1}$. An asymmetry between a word and its mirror is not one between a particle and its antiparticle: the antiparticle has the particle's value $f(q)$ at the same $q$.
