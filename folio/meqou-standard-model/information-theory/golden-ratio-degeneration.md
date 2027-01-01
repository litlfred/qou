The Descartes elliptic curve $\mathcal{E}_q$ ([Descartes elliptic curve](#meqou-geometry-and-mass:prop:descartes-elliptic-curve)) has a distinguished fibre at a value of $q$ determined by the golden ratio: there its second Weierstrass coefficient vanishes and its $j$-invariant reaches $1728$.

With unit $s$ satisfying $s^2 = q$, the second Weierstrass coefficient factors as:

$$
  s^3 \cdot r(q)
  = 
  \frac{5(s^2 + s - 1)(4s^4 - s^3 - 4s^2 + s + 4)}{27}.
$$

The factor $(s^2 + s - 1)$ vanishes at:

$$
  s =  \frac{\sqrt{5} - 1}{2}
  =  \frac{1}{\varphi}
  =  \varphi - 1,
$$

where $\varphi = (1 + \sqrt{5})/2$ is the golden ratio. Since $q = s^2$, this yields the golden ratio threshold:

$$
  q_{\mathrm{gold}}
  =  \frac{1}{\varphi^2}
  =  \frac{3 - \sqrt{5}}{2}
   \approx  0.382.
$$

At $q = q_{\mathrm{gold}}$, the constant term $r(q)$ vanishes, and since $s^2 = 1 - s$ there, $p(q_{\mathrm{gold}}) = (1 - s)/s^2 = 1$. The Weierstrass equation reduces to $y^2 = x^3 + x = x(x^2 + 1)$, whose cubic has the three distinct roots $0, \pm i$. The curve stays smooth, with discriminant $-64$; indeed $\mathcal{E}_q$ is smooth for every $q > 0$, because $p(q) > 0$ makes the discriminant $-16(4p^3 + 27r^2)$ negative. What singles out the golden point is its $j$-invariant: $j(q) = 1728 \cdot 4p^3/(4p^3 + 27r^2)$ with $p > 0$, so $j \leq 1728$, with equality exactly where $r = 0$. The fibre at $q_{\mathrm{gold}}$ is the curve with the extra automorphism $(x, y) \mapsto (-x, iy)$ of order $4$, which fixes the real root $0$ and exchanges the two complex roots $\pm i$. The chiral fibration of :refterm[Bring's surface]{#meqou-foundations:brings-surface} stays elliptic through this point; what changes there is the sign of $r$, positive above $q_{\mathrm{gold}}$ and negative below.

**Origin of the golden ratio.**

The polynomial $s^2 + s - 1$ is the minimal polynomial of $1/\varphi$ over $\mathbb{Q}$. Its appearance in the Weierstrass coefficient is mathematically rigid. The Bring's surface is defined by $\sum x_i = \sum x_i^2 = \sum x_i^3 = 0$ in $\mathbb{CP}^4$. This is a curve of degree $6$. In its symmetry group $S_5$, the rotation of the five coordinates acts on the Lagrange resolvents through fifth roots of unity $\zeta = e^{2\pi i/5}$. The golden ratio satisfies $\varphi = -2\cos(4\pi/5) = 2\cos(\pi/5)$, which links it to the $\zeta$-action on the :refterm[color tube coordinates]{#meqou-geometry-and-mass:color-tube-coordinates}. **Reading.** The golden point $q = 1/\varphi^2$ is pictured as a resonance of the :refterm[aether]{#meqou-annexes:aether} deformation with the $S_5$ symmetry of Bring's surface.

**Physical significance.**

The golden ratio threshold divides the $(q, \chi)$ parameter space into three regimes:

| Regime | $q$ | $\mathcal{E}_q$ | Chiral structure | Nuclear stability |
| --- | --- | --- | --- | --- |
| Sub-golden | $q < 1/\varphi^2$ | smooth, $\Delta < 0$, $r < 0$ | degenerate | no stable hadrons |
| Classical band | $1/\varphi^2 < q < 1$ | smooth, $\Delta < 0$, $r > 0$ | intact but sub-classical | symmetric nuclei ($n = p$) |
| Physical | $q > 1$ | smooth, $\Delta < 0$, $r > 0$ | one real component | full nuclear chart |

The observed universe sits at $q = q_0$, well above the golden threshold. The distance from the golden point,

$$
  q_0 - q_{\mathrm{gold}}
  =  1.110 - 0.382
  =  0.728,
$$

measures the stability margin of the Descartes universe. It quantifies how far the chiral elliptic fiber is from the golden point, where $r$ changes sign.

**The golden ratio in other contexts.**

The appearance of $\varphi$ in the Descartes universe connects to its role in related algebraic structures:

* **Penrose tilings**: $\varphi$ governs the quasicrystalline order of Penrose tilings. These are projections of the $A_4$ root lattice, which shares the $S_5$ symmetry underlying Bring's surface.
* **Fibonacci phyllotaxis**: The golden angle $2\pi/\varphi^2 \approx 137.5^\circ$ optimises packing on surfaces, reflecting the same algebraic constraint $(s^2 + s - 1 = 0)$ that governs the golden point of the chiral fibre.
* **$E_8$ and the icosahedron**: The golden ratio arises in the McKay correspondence for the icosahedral group (order $60$), which is isomorphic to $A_5$, the subgroup of even permutations, of index $2$, in the symmetry group $S_5$ of Bring's surface.

The golden ratio is not an input to the QOU framework. It emerges from the $S_5$ symmetry of Bring's surface and the requirement $\chi_{\mathrm{eu}}(M_0) = -6$.
