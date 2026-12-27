The amplitudes are read off the traced volumes of the two generators. Every crossing coefficient has $c = 1$, and the strand types enter only through $d \in \{0, -\hbar_\times/2, -\hbar_\times\}$, with $\hbar_\times = q - q^{-1}$. A target flip changes the type of each crossing that involves the target strand, and each such change moves $d$ by $\pm\hbar_\times/2$. Every difference in the $1$-jet formula is therefore a multiple of $\hbar_\times$, which gives the factor $(q-1)$ and the classical limit. The traced volumes that multiply these differences still depend on the control types, which is why the three control pairs give three different amplitudes.

**Traced volumes (item 1).** On $3$ strands the chain reduction ([transfer matrix product](#prop:skein-polynomial-transfer-matrix)) produces two generators. Generator $\sigma_1$ carries the single crossing of strands $2$ and $3$, with [crossing coefficients](#def:chebyshev-torus-coefficients) $(c_{23}, d_{23})$, so $\hat V_1 = zc_{23} + d_{23}$, and $c_{23} = 1$ with $d_{23}$ given by the crossing type of strands $2$ and $3$ as in the table of item 1. Generator $\sigma_0$ carries the crossings of strand $1$ with strands $2$ and $3$. Its chain element is $(\sigma_0 + d_{12})(\sigma_0 + d_{13})$, and the quadratic relation $\sigma_0^2 = \hbar_\times\sigma_0 + 1$ reduces it to $a_0\sigma_0 + b_0$ with

$$
  a_0 = \hbar_\times + d_{12} + d_{13}, \qquad b_0 = 1 + d_{12}\,d_{13},
$$

so $\hat V_0 = z a_0 + b_0$. With two generators the $1$-jet formula of the statement reads

$$
  P_{\mathrm{flip}} = \hat V_1^{\mathrm{par}}\,\Delta_0 + \hat V_0^{\mathrm{par}}\,\Delta_1,
  \qquad
  \Delta_i = \hat V_i^{\mathrm{par}} - \hat V_i^{\mathrm{dau}} .
$$

The target strand $3$ enters both $\sigma_0$ (through $d_{13}$) and $\sigma_1$ (through $d_{23}$), so both terms contribute.

**Two proton controls (item 3).** For $P_{7,6}$ the parent is input $6$: both controls are protons and the target is a neutron, so $d_{12} = 0$ and $d_{13} = d_{23} = -\hbar_\times/2$. In the daughter $7$ every $d$ is $0$. Hence

$$
  \hat V_1^{\mathrm{par}} = z - \tfrac{\hbar_\times}{2},\quad \Delta_1 = -\tfrac{\hbar_\times}{2},\qquad
  \hat V_0^{\mathrm{par}} = \tfrac{\hbar_\times z}{2} + 1,\quad \Delta_0 = -\tfrac{\hbar_\times z}{2},
$$

and

$$
  P_{7,6} = -\tfrac{\hbar_\times}{2}\Bigl[\bigl(z - \tfrac{\hbar_\times}{2}\bigr)z + \tfrac{\hbar_\times z}{2} + 1\Bigr] = -\tfrac{\hbar_\times}{2}\,(z^2 + 1).
$$

Substituting $z = q^3/(q^2+1)$ gives $z^2 + 1 = (q^6 + q^4 + 2q^2 + 1)/(q^2+1)^2$, and $\hbar_\times = (q-1)(q+1)/q$ gives the stated rational function.

**Reverse flip (item 4).** For $P_{6,7}$ the parent is input $7$, so $\hat V_1^{\mathrm{par}} = z$, $\hat V_0^{\mathrm{par}} = \hbar_\times z + 1$, and the differences change sign: $\Delta_1 = \hbar_\times/2$, $\Delta_0 = \hbar_\times z/2$. Then

$$
  P_{6,7} = \tfrac{\hbar_\times}{2}\,\bigl(z^2 + \hbar_\times z + 1\bigr),
  \qquad
  P_{6,7} + P_{7,6} = \tfrac{1}{2}\hbar_\times^2 z .
$$

At $z = q^3/(q^2+1)$ the bracket is $(2q^6 + q^4 + q^2 + 1)/(q^2+1)^2$, which gives the stated $P_{6,7}$, and the sum is $q(q-1)^2(q+1)^2/\bigl(2(q^2+1)\bigr)$. It is non-zero for $q \neq 1$, so $P_{6,7} \neq -P_{7,6}$. The defect comes from the parent factors: the two directions weight the same differences by different traced volumes.

**No universal core (item 2).** The same computation with the controls of the other types (target flipped from neutron to proton, as in $P_{7,6}$) gives

$$
  P_{\mathrm{flip}}(\mathfrak{p}\mathfrak{p}) = -\tfrac{\hbar_\times}{2}(z^2 + 1),\quad
  P_{\mathrm{flip}}(\text{mixed}) = -\tfrac{\hbar_\times}{8}\bigl(3\hbar_\times^2 - 6\hbar_\times z + 4z^2 + 4\bigr),\quad
  P_{\mathrm{flip}}(\mathfrak{n}\mathfrak{n}) = -\tfrac{\hbar_\times}{2}\bigl(2\hbar_\times^2 - 3\hbar_\times z + z^2 + 1\bigr),
$$

with the same value for both mixed orders. Their pairwise differences are

$$
  -\tfrac{3}{8}\hbar_\times^2(\hbar_\times - 2z),\qquad
  -\tfrac{1}{2}\hbar_\times^2(2\hbar_\times - 3z),\qquad
  -\tfrac{1}{8}\hbar_\times^2(5\hbar_\times - 6z).
$$

At $z = q^3/(q^2+1)$, $\hbar_\times - \gamma z = \bigl((1-\gamma)q^4 - 1\bigr)/\bigl(q(q^2+1)\bigr)$, which is negative for every $\gamma \geq 1$ and $q > 0$. With $\gamma = 2, \tfrac{3}{2}, \tfrac{6}{5}$, each difference is non-zero for $q > 0$, $q \neq 1$, so the three amplitudes are distinct. Since $c = 1$ for every crossing type, a factorisation $P_{\mathrm{flip}} = c\,\Phi$ would make them equal, so there is none.

**Classical limit (item 5).** Every $\Delta_i$ is a multiple of $\hbar_\times = (q-1)(q+1)/q$, so every target-flip amplitude carries the factor $(q-1)$ and vanishes as $q \to 1$, where all crossing types coincide.

**Toffoli diagonals (item 6).** A diagonal entry is the product $\hat V_0\hat V_1$ at one input. For input $7$, $\hat V_0 = \hbar_\times z + 1$ and $\hat V_1 = z$, so $P_{7,7} = z + \hbar_\times z^2$, which at $z = q^3/(q^2+1)$ is $q^3(q^4+1)/(q^2+1)^2$. For input $6$, $\hat V_0 = \hbar_\times z/2 + 1 = (q^4+q^2+2)/\bigl(2(q^2+1)\bigr)$ and $\hat V_1 = z - \hbar_\times/2 = (q^4+1)/\bigl(2q(q^2+1)\bigr)$, whose product is the stated $P_{6,6}$. All coefficients in both numerators and denominators are positive, so both entries are strictly positive for every $q > 0$. $\square$
