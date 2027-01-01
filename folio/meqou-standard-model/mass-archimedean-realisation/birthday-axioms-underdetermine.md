> *General Volume 1 foundation:* The model-independent statement holds over arbitrary quantum observable universes as [#meqou-geometry-and-mass:thm:birthday-field-axioms-underdetermination](#meqou-geometry-and-mass:thm:birthday-field-axioms-underdetermination); here we record its Standard Model reading.

**An axiom set that admits a model it was not meant to admit**

The surreal-field axioms of this corpus come in three layers. The base layer is an ordered field containing the reals and an infinite element $\omega$, with no birthday. The middle layer, the *birthday field*, adds a map $\mathrm{birthday} : K \to \mathrm{Ordinal}$ constrained by six axioms: its values at $0$ and $1$, its invariance under negation, a bound for sums, a bound for averages of numbers with finite birthdays, and a bound of $\omega$ on the birthdays of real numbers. The full surreal-field layer adds two more axioms: the natural number $n$ is born on day $n$, and Conway's simplicity axiom.

The six birthday-field axioms do not pin down the intended object.

*Let $\beta(x) = 0$ if $x = 0$ and $\beta(x) = 1$ otherwise, on the hyperreals $\mathbb{R}^*$. Then $\beta$ satisfies*

$$
  \beta\!\left(\frac{x + y}{2}\right) \;\le\; \beta(x) \oplus \beta(y) + 1
  \qquad\text{for all } x, y,
$$

*and likewise each of the other five birthday-field axioms. It is not Conway's birthday: $\beta(2) = 1$, and $\beta(\omega) = 1 < \omega$ although $\omega$ exceeds every natural number.*

A function taking only the values $0$ and $1$ is visibly not Conway's birthday, under which $\omega$ is born at stage $\omega$ and the dyadic rationals are spread across every finite stage. Yet it satisfies the six axioms in full. It fails the natural-number axiom of the surreal-field layer, since $\beta(2) = 1 \ne 2$, so $\beta$ is a model of the birthday field and not of the surreal field. That axiom is exactly what the six bounds cannot supply.

**The average bound is satisfied with the least effort**

The axiom asks for the average bound only when $x$ and $y$ have finite birthdays, because Conway's birthday violates it at $x = 0$, $y = \omega$: the number $\omega/2$ is born on day $\omega \cdot 2$ ([sign expansions](#meqou-foundations:thm:surreal-conway-gonshor-expansion)). The function $\beta$ satisfies it for all $x$ and $y$, and for a reason that has nothing to do with averages: the right-hand side is at least $0 + 1 = 1$ whatever $x$ and $y$ are, and the left-hand side is at most $1$ because $\beta$ is bounded by $1$. The inequality is satisfied by slack alone. Under a bounded birthday the axiom constrains nothing.

**Consequences and non-consequences**

**Consequences.** Any theorem proved *from the six birthday-field axioms alone* is also true of the model in which every nonzero element is born on day $1$. Such a theorem therefore gives no lower bound on any birthday, whatever its statement appears to be about. A theorem about Conway's birthday itself needs the surreal-field layer, whose natural-number axiom $\beta$ fails.

**Non-consequences.** The axioms are not *inconsistent*, and nothing here says the surreal material is wrong. Conway's theory is untouched: the finding is about what six upper bounds can and cannot express.

The structure on $\mathbb{R}^*$ given by $\beta$ is a birthday field and must **never** be treated as a surreal field. Doing so would apply every theorem about Conway's birthday to the hyperreals under a birthday that is not Conway's.

**The limit-transfer conjecture is unaffected**

The surreal limit-transfer conjecture is stated over the base layer, which carries no birthday and of which $\mathbb{R}^*$ is an instance. Its analytic content — that limits are computed by the standard part of an $\omega$-evaluation, that eventual domination transfers to $\mathbb{R}^*$, and the resulting limit-comparison inequality — mentions no birthday at all, so the gap in the birthday axioms does not reach it.

One limitation is worth stating because it bounds the whole approach. Convergence along the hyperfilter is strictly weaker than convergence along $\mathrm{atTop}$: only the direction $\mathrm{Tendsto\ atTop} \Rightarrow \mathrm{IsSt}$ is available, and the converse fails. Everything here therefore *pushes* real limits into $\mathbb{R}^*$. Nothing discharges an ordinary limit goal by a standard-part computation, because $\mathrm{IsSt}$ at one chosen infinite element is not the "for every infinite hypernatural" statement a genuine non-standard limit argument needs.

**Standard-part machinery does not replace the $\varepsilon$–$\delta$ arguments in this corpus.** Any claim that it shortens them should be checked against this asymmetry first.

**Scope**

Nothing here is a result about surreal numbers. Conway's birthday and Robinson's non-standard analysis are classical and unaffected; the finding is about one layer of the axiomatisation in this corpus, and it is a negative one.
