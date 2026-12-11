Let $R$ be the ground ring of $\mathcal{H}_q$, and equip $\mathcal{H}_q$ with the pentagon data $(\mathrm{mul}, \mathrm{compl}, \mathrm{div})$ of the [$q$-dilogarithm](#def:q-dilogarithm) given by its own algebra structure: $\mathrm{mul}(x, y) = xy$, $\mathrm{compl}(x) = 1 - x$ and $\mathrm{div}(x, y) = x y^{-1}$ wherever $y$ is invertible. The maps $f \colon \mathcal{H}_q \to \mathcal{H}_q$ satisfying the five-term relation

$$
f(y) + f(x) = f(xy) + f\!\left(\tfrac{x(1-y)}{1-xy}\right)
  + f\!\left(\tfrac{y(1-x)}{1-xy}\right)
$$

identically form a free $R$-module of rank one: there is a solution $f_0$ with every solution equal to $c\, f_0$ for a unique $c \in R$. Consequently, two $q$-dilogarithm structures on $\mathcal{H}_q$ with that pentagon data, whose evaluation maps agree at one point $x_0$ at which $f_0(x_0)$ is torsion-free, have the same evaluation map $\mathrm{Li}_2^q$-eval.

The restriction to the pentagon data of $\mathcal{H}_q$ is needed: for arbitrary data the claim is false. If $\mathrm{mul}$, $\mathrm{compl}$ and $\mathrm{div}$ are all constantly $0$, then setting $y = 0$ in the relation gives $f(0) + f(x) = 3 f(0)$ and setting $x = y = 0$ gives $f(0) = 0$, so the only solution is $f = 0$ and the solution module has rank zero.

Rigidity in the zero-dimensional form "the only solution is $f = 0$" cannot be the hypothesis: the evaluation map of every $q$-dilogarithm structure is a solution, so that form forces it to vanish. The conclusion concerns the *evaluation map* and not the level-2 element $\mathrm{Li}_2^q$ itself: the pentagon identity constrains the evaluation map only, so no hypothesis on it can determine the element.
