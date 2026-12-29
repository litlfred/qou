*Let $S(\varphi) = \sum_j \mathrm{Re}\, V(x(\varphi), y_j(\varphi))$
be the envelope of the $5_2$ deformed saddle along the unit-circle arc
$x(\varphi) = e^{i\varphi}$. Suppose $S$ is continuous on $[0,\pi]$ and satisfies*

$$
\frac{dS}{d\varphi} = 2\varphi
\qquad\text{for every } \varphi \in [0,\pi) \text{ except possibly one point.}
$$

*Then*

$$
S(\pi) - S(0) = \pi^{2} .
$$

**The one exceptional point is not a fudge**

The excluded point is $\varphi_0$, where the discriminant of the saddle curve
vanishes. There two root branches collide, and no differentiable labelling of
the three roots exists through it. That is a genuine monodromy obstruction, not
a gap in the argument, and the honest response is the one taken here: the three
root-paths $y_1, y_2, y_3$ enter as **parameters**, and their differentiability
is a hypothesis rather than a construction.

What makes this harmless is that $S$ is a **symmetric** function of the roots.
As a function of $\varphi$ it therefore needs no labelling at all — it is well
defined and continuous across $\varphi_0$, precisely where the individual
branches collide and swap. The labelling is required only to differentiate term
by term, which is a local operation, so it is needed only away from $\varphi_0$.

In general, a
symmetric function of a family of roots is insensitive to the monodromy that
permutes them, and an obstruction to labelling the branches is not an
obstruction to the symmetric total.

**Non-vacuity is proved, not assumed**

A conditional statement is worthless if its hypotheses are unsatisfiable, and
that is checked here: a companion result
exhibits $S(\varphi) = \varphi^{2}$ satisfying both hypotheses, with the
conclusion reading $\pi^{2} = 0 + \pi^{2}$.

That example is deliberately trivial: its purpose is to rule out the vacuous
reading, not to supply evidence. The content check is the actual envelope, below.

**Scope**

As stated, the proposition is the integration step: it takes the derivative
and continuity as hypotheses and passes from them to the total $\pi^{2}$,
tolerating one exceptional point.

For the concrete labelling of the three roots along the arc, both hypotheses
are now proved in Lean
(`FiveTwoEnvelopeInstance.lean`). There $S' = 2\varphi$ holds at every
$\varphi \in (0,\pi)$ where the pair discriminant is nonzero
(`hasDerivAt_envelopeS_concrete_of_ne`), and $S$ is continuous on $[0,\pi]$,
including the endpoint $\varphi = \pi$ where two dilogarithm arguments lie on
the cut (`continuousOn_envelopeS_concrete`). The collision exists by the
intermediate value theorem and is unique, because the discriminant reduces to a
quartic with a single minimum in the relevant range. Together these give
$S(\pi) - S(0) = \pi^{2}$ for the actual envelope with no remaining hypothesis
(`envelopeS_total_concrete_final`).
