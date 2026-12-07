The argument below is conditional. It assumes that, at fixed mass number, the part of the binding energy that depends on the proton number has the two-term Coulomb-plus-asymmetry shape stated in hypothesis (H). The [canonical binding Lagrangian](#def:skein-binding-lagrangian) supplies a Coulomb term but no asymmetry term, so (H) is an input taken from the semi-empirical mass formula, and the coefficient assignments for $a_C$ and $a_A$ are the $q$-integer assignments of the statement, adopted as given. With (H) in place, the stability line is an exact consequence.

**The idea.** A $\beta^\pm$ decay trades a neutron for a proton or back and leaves $A = Z + N$ unchanged. So the decays move a nucleus along a line of fixed $A$, and the stable member of that line is the one whose energy cannot be lowered by such a trade. Two effects compete along the line. Coulomb repulsion grows with $Z$ and pushes the stable point towards fewer protons. The asymmetry term penalises any imbalance $N - Z$ and pulls the stable point back towards $Z = A/2$. The stability line is where the two forces balance.

**(H) The energy along an isobar.** At fixed $A$ we write the $Z$-dependent part of the energy cost $-\mathcal{L}_{\mathrm{bind}}$ as

$$
  E_A(Z) \;=\; a_C\,\frac{Z^2}{A^{1/3}} \;+\; a_A\,\frac{(A - 2Z)^2}{A},
  \qquad a_C \ge 0,\; a_A > 0,
$$

using $N - Z = A - 2Z$. The first term is the Coulomb self-energy of $Z$ unit charges in a ball of radius proportional to $A^{1/3}$, with the pair count $Z(Z-1)$ of the binding Lagrangian replaced by its large-$Z$ form $Z^2$; keeping $Z(Z-1)$ adds a term linear in $Z$ and moves the line by a correction of relative order $1/Z$. The second term is the asymmetry penalty.

**Step 1: the critical point.** Differentiating in $Z$ at fixed $A$,

$$
  E_A'(Z) \;=\; \frac{2a_C Z}{A^{1/3}} \;-\; \frac{4a_A (A - 2Z)}{A}.
$$

Setting this to zero and multiplying by $A/(4a_A)$ gives $\frac{a_C}{2a_A} A^{2/3} Z - A + 2Z = 0$, that is

$$
  p^*(A) \;=\; \frac{A}{2 + a_C A^{2/3}/(2a_A)} .
$$

This is the stated line. The condition $\partial\mathcal{L}_{\mathrm{bind}}/\partial n = 0$ of the statement is the same condition read along the isobar, since at fixed $A$ a change of $n$ is a change of $-Z$.

**Step 2: it is a minimum.** The second derivative is $E_A''(Z) = 2a_C/A^{1/3} + 8a_A/A > 0$, so $E_A$ is strictly convex in $Z$ and the critical point is its unique minimiser. Stability against decay in either direction is exactly this minimality.

**Step 3: the two limits.** If $a_C = 0$ the denominator is $2$ and $p^*(A) = A/2$: without Coulomb repulsion the asymmetry term alone selects equal numbers of protons and neutrons. If $a_C > 0$ and $A > 0$ the denominator exceeds $2$, so $p^*(A) < A/2$ and the stable nucleus carries a neutron excess that grows with $A$ through the factor $A^{2/3}$.

**Step 4: the fixed-point form.** Rearranging the line as $A = p\,\bigl(2 + \tfrac{a_C}{2a_A} A^{2/3}\bigr)$ expresses the stable mass number for a given proton number $p$. For $p > 0$ this equation has exactly one positive solution: the function $g(A) = p\,(2 + c A^{2/3}) - A$ with $c = a_C/(2a_A) \ge 0$ is concave on $[0, \infty)$, equals $2p > 0$ at $A = 0$, and tends to $-\infty$, so it crosses zero once. Calling that root $A^*(p)$, the stable neutron number is $n^*(p) = A^*(p) - p$.

The two coefficient values $a_C = (q - q^{-1})[6]_q\,\mathfrak{m}_{\mathfrak{e}}$ and $a_A = 3[2]_q[7]_q\,\mathfrak{m}_{\mathfrak{e}}$ enter only through the ratio $a_C/(2a_A)$, in which the scale $\mathfrak{m}_{\mathfrak{e}}$ cancels. Steps 1 to 4 hold for any positive values of the two coefficients, so the shape of the line does not depend on that assignment; only the position of the line does.
