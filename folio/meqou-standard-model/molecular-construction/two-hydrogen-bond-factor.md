The model takes $2\,(q - q^{-1})^2 E$ for the latent heat of [water](#def:h2o-molecular-braid), where $E$ is the O–H bond energy ([the choice of the model](#def:triton-axial-mec-and-zerofit-h2o-lvap-hypothesis)). Call an integer Laurent polynomial $f(q)$ *symmetric* if $f(q^{-1}) = f(q)$.

(a) *The count.* In a finite network of $n$ molecules in which every bond has one donor and every molecule donates $d$ bonds of energy $e$, there are $dn$ bonds, and together they carry the energy $n \cdot d e$. So the bond energy per molecule is $d e$.

(b) *At least second order.* A Laurent polynomial $f$ is symmetric with $f(1) = 0$ exactly when $f = (q + q^{-1} - 2)\, g$ with $g$ symmetric.

(c) *The square of the crossing difference.* A Laurent polynomial $f$ is symmetric with $f(1) = f(-1) = 0$ exactly when $f = (q - q^{-1})^2 g$ with $g$ symmetric. If in addition $f = a(q^2 + q^{-2}) + b(q + q^{-1}) + c$ with integers $a, b, c$, then $f = a\,(q - q^{-1})^2$.

(d) *The step $1 - q^{-1}$.* Its square is not symmetric. Its product with its mirror image $1 - q$ is $-(q + q^{-1} - 2)$.

(e) *What stays free.* For all integers $c \ge 0$ and $m \ge 1$, the factor $f_{c,m} = c\,(q - q^{-1})^{2m}$ meets the conditions in (c). Let $q$ be a unit of an ordered commutative ring with $q > 0$ and $q \ne 1$, and let $E > 0$. Then $2 f_{c,m}(q) E$ is positive for $c \ge 1$, and for fixed $m$ it strictly increases with $c$.

(f) *Cooperativity.* A Laurent polynomial $f$ is symmetric with $f(1) = 1$ exactly when $f = 1 + (q + q^{-1} - 2)\, g$ with $g$ symmetric.

*Reading.* The following is interpretation and is not part of what is proved. A water molecule has two hydrogen atoms, so $d = 2$ if every hydrogen atom makes exactly one hydrogen bond. The $2$ in the latent heat is this count, on the assumption that the liquid is fully bonded and that evaporation breaks every bond.

In the second factor, symmetry means that a crossing and its mirror image give the same energy, and $f(1) = 0$ means that there is no hydrogen-bond energy at $q = 1$. These two conditions rule out a factor of first order in $q - 1$. They do not give $(q - q^{-1})^2$: the factor $q + q^{-1} - 2$, of lower degree, meets them too. The condition at $q = -1$ excludes that one. Even then every symmetric $g$ in (c) is allowed. If no power beyond $q^{\pm 2}$ may occur, only the multiple $a$ is left. That bound on the powers, the condition at $q = -1$ and the value $a = 1$ are choices of the model.

Some estimates multiply the latent heat by a further factor that is $1$ at $q = 1$. In (f), $g = 0$ gives the factor $1$, and $g = 1$ gives [the cooperativity factor](#thm:core-valence-koszul-hybridization-and-bond-angles) $q + q^{-1} - 1$. Symmetry and the value $1$ at $q = 1$ allow both, so the cooperativity factor is a choice as well.
