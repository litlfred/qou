*Let $R$ be a commutative ring in which $2$ is a unit. For $B \colon \mathbb Z \to R$ put*
$$
  \Delta^{(3)}(x) = \frac{(-1)^x}{2}\,\bigl(2B(x) - B(x-1) - B(x+1)\bigr) .
$$
*Suppose that $B(x) = L(x) + c_0 + c_1x - ax^2 + p(x)$, where $p(x) = \delta$ for even $x$ and $p(x) = 0$ for odd $x$, and that for one integer $m$*
$$
  2L(2m) - L(2m-1) - L(2m+1) = s, \qquad 2L(2m+1) - L(2m) - L(2m+2) = 0 .
$$
*Then*
$$
  \Delta^{(3)}(2m) - \Delta^{(3)}(2m+1) = \frac s2 + 2a .
$$

$B$ is the binding energy as a function of the number $x$ of neutrons, or of protons, with the other number fixed. The function $L$ is the energy of filled levels with two nucleons in each: by [the result on level filling](#prop:level-filling-symmetry-energy) (with the opposite sign, because $B$ is a binding energy) it satisfies the two conditions, and $s$ is the step from the last full level to the next one. The function $p$ only alternates with the parity, like the pairing term of the semi-empirical formula, and the rest is a smooth energy with the curvature $a$.

The size $\delta$ of the parity term does not occur in the result. It occurs in the sum,
$$
  \Delta^{(3)}(2m) + \Delta^{(3)}(2m+1) = \frac s2 + 2\delta ,
$$
which does not contain $a$. The two filters separately are $\Delta^{(3)}(2m) = \tfrac s2 + a + \delta$ and $\Delta^{(3)}(2m+1) = \delta - a$.

*Reading.* The gap at an odd number is often used as the measure of pairing, and the difference between even and odd as the measure of the level spacing \cite{satula-dobaczewski-nazarewicz1998}. The formulas show the error of both readings when $a > 0$: the gap at an odd number is smaller than $\delta$ by $a$, and the difference is larger than $\tfrac s2$ by $2a$. The symmetry energy contributes to $a$, and so does the Coulomb energy along the proton number. The measured difference gives one equation for $s$ and $a$ together, and $\delta$ cannot be found from it.

A pairing force is not the same as the term $p$, because it can also change the curvature. In [the model with one shell and the pair strength $G$](#prop:quasi-spin-pairing-gap) there is no level spacing, $s = 0$, and the energies have the form above with $a = \tfrac14G$ and $\delta = \tfrac14G(2\Omega + 1)$. The gap is $\tfrac12G\Omega$ at an odd number and $\tfrac12G(\Omega+1)$ at an even number. The difference is $\tfrac12G$: it contains the pair strength, but not the factor $\Omega$ that makes the gap large.

The smooth energy is quadratic here; for another smooth function there are corrections from its higher differences.
