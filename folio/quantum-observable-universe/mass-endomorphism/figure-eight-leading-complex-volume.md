*Let $\kappa = \sqrt3/4$ and define, for $u \in \mathbb{C}$,*

$$
\mathfrak{V}_{4_1}(u) \;=\; \mathrm{Vol}(4_1) + i\kappa\,u^2,
\qquad \mathrm{Vol}(4_1) = 2\,\mathrm{Cl}_2(\pi/3).
$$

*Then:*

1. *$\mathfrak{V}_{4_1}(0) = 2\,\mathrm{Cl}_2(\pi/3)$, a real number;*
2. *$\mathfrak{V}_{4_1}(-u) = \mathfrak{V}_{4_1}(u)$, and the associated real :refterm[polynomial]{#polynomial} has no
   $u^3$ term;*
3. *$\operatorname{Im}\mathfrak{V}_{4_1}(u) = \kappa\bigl((\operatorname{Re}u)^2 - (\operatorname{Im}u)^2\bigr)$,
   so $\operatorname{Im}\mathfrak{V}_{4_1}(u) > 0$ if and only if
   $\lvert\operatorname{Im}u\rvert < \lvert\operatorname{Re}u\rvert$,
   $\operatorname{Im}\mathfrak{V}_{4_1}(u) < 0$ if and only if
   $\lvert\operatorname{Re}u\rvert < \lvert\operatorname{Im}u\rvert$, and
   $\operatorname{Im}\mathfrak{V}_{4_1}$ vanishes on the diagonals
   $\lvert\operatorname{Re}u\rvert = \lvert\operatorname{Im}u\rvert$, not on the axes;*
4. *if $\operatorname{Im}\mathfrak{V}_{4_1}(u_1) > 0 > \operatorname{Im}\mathfrak{V}_{4_1}(u_2)$,
   then $u_1$ and $u_2$ lie on opposite sides of the diagonals;*
5. *$\operatorname{Im}\mathfrak{V}_{4_1}(u) \le \kappa(\operatorname{Re}u)^2$ for every $u$, so no
   $u$ with $\operatorname{Re}u = r$ attains a value $S > \kappa r^2$.*

*Proof.* Items 1, 2 and 3 are direct computations, using that $i\kappa u^2$ is purely imaginary
at $u = 0$ and even in $u$; the absence of a cubic term is the Neumann–Zagier parity of the
classical potential applied to this polynomial. Item 4 combines the two sign criteria of item 3.
Item 5 holds because $\kappa(\operatorname{Im}u)^2 \ge 0$. $\square$

Near the complete structure, the deformed complex volume
$\mathrm{Vol}(u) + i\,\mathrm{CS}(u)$ of the figure-eight :refterm[knot]{#knot}, with $u$ the logarithm of the
meridian holonomy, has the Neumann–Zagier expansion \cite{neumann-zagier1985}; the parametrised
volume conjecture for $4_1$ near $u = 0$ is a theorem of Murakami and Yokota, recorded in
\cite{murakami2006} (see also \cite{murakami2004}). The leading longitude coefficient is the cusp
modulus $\tau = \pm i\sqrt3$, and the Neumann–Zagier relation then makes the leading coefficient of
the complex volume $\kappa i$ with $\kappa = \sqrt3/4 = \sin(\pi/3)$. So $\mathfrak{V}_{4_1}$ is
built from the figure-eight geometry alone. The identification of $\tau$ from the
$A$-polynomial is computational and is not formalised, and the exact complex volume differs from
$\mathfrak{V}_{4_1}$ by an even $O(u^4)$ tail (the next term is in
[the quartic coefficient](#lem:figure-eight-quartic-complex-volume)). The tail does not change the
sign structure of items 3 and 4 near $u = 0$.

Items 3 to 5 constrain any reading of a decay or binding quantity as
$\operatorname{Im}\mathfrak{V}_{4_1}(u)$ for a substrate-dependent $u$, as in the complex-volume
unification of this section: a sign change of the quantity forces $u$ across a diagonal, and its
size is capped by $\kappa(\operatorname{Re}u)^2$. These are statements about the leading form only.
