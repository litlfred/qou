*Proof.* A $q$-dilogarithm structure on $H$ consists of free data (the level-2 element $\mathrm{Li}_2^q \in H \times H$, the primitive $\log_q \in H$, an evaluation map $H \to H$, and the operations $\mathrm{mul}$, $\mathrm{compl}$ and $\mathrm{div}$ that build the arguments of the pentagon) together with one condition, the five-term relation

$$
  \mathrm{Li}_2^q(y) + \mathrm{Li}_2^q(x)
  = \mathrm{Li}_2^q(xy) + \mathrm{Li}_2^q\!\Bigl(\frac{x(1-y)}{1-xy}\Bigr) + \mathrm{Li}_2^q\!\Bigl(\frac{y(1-x)}{1-xy}\Bigr)
$$

for all $x, y \in H$, where each $\mathrm{Li}_2^q(\cdot)$ is the evaluation map and the arguments are formed with the three operations. To inhabit the structure it is enough to supply the data and check this one equation.

The zero $0 \in H$ supplies everything. Take $\mathrm{Li}_2^q = (0, 0)$, $\log_q = 0$, the evaluation map constantly $0$, and the three operations constantly $0$ as well. Because the evaluation map ignores its argument, every term of the five-term relation is $0$, whatever the arguments built from $x$ and $y$ are. The left side is $0 + 0$ and the right side is $(0 + 0) + 0$, and both equal $0$ because $0$ is an additive identity. So the zero record is a $q$-dilogarithm structure on $H$.

The zero is used in two ways: as a value for the evaluation map that makes the relation hold term by term, and as an element to put in the slot $\log_q$. The second is why a carrier with an addition but no zero is not enough; if $H$ is empty there is nothing to put in that slot. The argument shows only that the defining conditions are consistent. It says nothing about the shuffle-recursion solution, which this zero witness does not reproduce. $\square$
