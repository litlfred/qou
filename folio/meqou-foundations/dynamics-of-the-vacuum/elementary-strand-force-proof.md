The idea for items 1 and 2 is that a strand without a force would turn by a number, and the volume form makes a power of that number equal to one.

*Item 1.* Suppose the force of $Y$ on itself is zero. Then [$Y$ meets itself by a phase](#prop:phase-or-force), so $M = \mathrm{id}_Y \otimes \chi$ with $\chi \colon Y \to Y$. The strand is elementary, so $\chi$ is a scalar $r$ and $M = r \cdot \mathrm{id}$. When $Y$ goes around $k$ copies of itself, it goes around each in turn, so its double braiding with $Y^{\otimes k}$ is $r^k \cdot \mathrm{id}$. The volume form $\pi \colon Y^{\otimes k} \to \varnothing$ carries this to the double braiding of $Y$ with $\varnothing$, which is the identity. Hence $r^k \cdot (\mathrm{id}_Y \otimes \pi) = \mathrm{id}_Y \otimes \pi$. Since $Y$ has a dual, tensoring with $Y$ preserves epimorphisms, so $\mathrm{id}_Y \otimes \pi$ can be cancelled. This leaves $r^k \cdot \mathrm{id}_Y = \mathrm{id}_Y$, and so $M^k = \mathrm{id}$, which contradicts infinite order.

*Item 2.* A line always meets itself by a phase. If $Y^{\otimes n} \cong \varnothing$, the isomorphism takes the place of $\pi$, and the same argument gives $M^n = \mathrm{id}$.

*Item 3* is the case $n = 1$ of the definition.

*Item 4.* Among the powers $M, M^2, M^3, \dots$ two must agree, say $M^m = M^n$ with $m < n$. The turn $M$ is invertible, so $M^{n-m} = \mathrm{id}$.

*Item 5.* The relation says that $\beta$ behaves like a number that is either $a$ or $c$. By induction,
$$
  (a - c)\,\beta^{2n} \;=\; a^{2n}\,(\beta - c) \;-\; c^{2n}\,(\beta - a) .
$$
For $n = m$ both powers are $1$, so the right-hand side is $(a - c)\,\mathrm{id}$. Since $a - c$ is a unit, $M^m = \beta^{2m} = \mathrm{id}$. $\square$
