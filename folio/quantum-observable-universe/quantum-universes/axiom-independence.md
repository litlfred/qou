What does each of the three axioms of a :refterm[quantum universe]{#quantum-universe} add? Time and frame are choices of structure. The Haar integral and its two time conditions are restrictions.

**Time is a choice.** A braiding need not determine its time operator. On modules graded by $\mathbb{Z}/2$, with the flip as braiding, the identity and the sign $(-1)^{\deg}$ are both time operators. [Two time operators](#prop:categorical-time-calculus) for one braiding differ by an automorphism of the identity functor that respects tensor products.

**The frame is a choice.** Every Hopf object allows the trivial frame $\delta_X = \eta \otimes \mathrm{id}_X$, which sees nothing. The axiom asks for a frame to be named; it does not ask for a good one. The frame of the [comodule universe](#thm:comodule-universe) records the coaction of every comodule.

**The Haar integral is a restriction.** Let $A = \mathbb{Q}[x]$ with $\Delta x = x \otimes 1 + 1 \otimes x$, in vector spaces with $T = \mathrm{id}$. An invariant $\int$ satisfies $x \int 1 + \int x = \int x$, so $\int 1 = 0$, and there is no integral as the axiom asks. When an integral does exist is the subject of [a separate remark](#rem:haar-integral-hypotheses).

**The time conditions are a further restriction.** Let $A = \mathcal{O}_q(\mathrm{SU}(2))$ with its ordinary product, in vector spaces over $\mathbb{Q}(q)$ with the flip and $T = \mathrm{id}$. It has an invariant integral with $\int 1 = 1$. The first time condition would say $\int ab = \int ba$, and this fails: the Haar functional is only a twisted trace, $\int ab = \int b\, \nu(a)$ with the Nakayama automorphism $\nu \neq \mathrm{id}$ \cite{woronowicz1988}. The same coalgebra with the braided product, in its own category of comodules with its own time, [satisfies both conditions](#prop:haar-pairing-time). So the failure is not in the integral. It comes from using the flip and a time that stands still.

**What is not implied.** The axioms do not make $A$ semisimple. Block decompositions are a separate hypothesis wherever they are used.
