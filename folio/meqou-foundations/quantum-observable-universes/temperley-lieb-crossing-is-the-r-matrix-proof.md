The idea is that both sides are built from the case of one strand over one strand by the same two rules.

*One strand over one strand.* The matrix of $c_{1,1}$ is read from the values of $r$ on the generators. The coaction is $e_0 \mapsto e_0 \otimes a + e_1 \otimes c$ and $e_1 \mapsto e_0 \otimes b + e_1 \otimes d$. For example, $c(e_1 \otimes e_0)$ has the term $e_0 \otimes e_1$ with coefficient $r(d, a) = s^{-1}$, and the other three coefficients $r(b, a)$, $r(b, c)$, $r(d, c)$ are $0$. This gives the four formulas of the statement. On the other side
$$
  U(e_0e_1) = e_1e_0 - q\,e_0e_1, \qquad U(e_1e_0) = e_0e_1 - q^{-1}\,e_1e_0, \qquad U(e_0e_0) = U(e_1e_1) = 0 .
$$
With $q = s^{-2}$ the map $s + s^{-1}U$ sends $e_1e_0$ to $(s - s^{-1}s^2)\,e_1e_0 + s^{-1}e_0e_1 = s^{-1}e_0e_1$, and $e_0e_1$ to $(s - s^{-3})\,e_0e_1 + s^{-1}e_1e_0$. So $\rho(\beta_{1,1}) = c_{1,1}$.

*The form $r$.* It is unique, because the three rules reduce it to the generators. It exists: for a fixed generator matrix in the second place, the first rule asks for an algebra map from $\mathcal{O}$ to the $2 \times 2$ matrices, and the given values satisfy the relations of $\mathcal{O}$. The second rule then asks for an algebra map in the second place, and again the relations hold on the generators. The exchange rule
$$
  \sum y_{(1)}x_{(1)}\,r(x_{(2)}, y_{(2)}) = \sum r(x_{(1)}, y_{(1)})\,x_{(2)}y_{(2)} ,
$$
holds on the generators, and the pairs $(x, y)$ for which it holds are closed under products in each place. It says that $c_{n,m}$ is a comodule map.

*The rules for more strands.* The matrix entries of $V^{\otimes(n + 1)}$ are products of a matrix entry of $V^{\otimes n}$ and a generator. So the rule for $r(xy, z)$ says
$$
  c_{n+1,m} = (c_{n,m} \otimes 1)\,(1 \otimes c_{1,m}) ,
$$
and the rule for $r(x, yz)$ says $c_{n,m+1} = (1 \otimes c_{n,1})\,(c_{n,m} \otimes 1)$. The crossings $\beta_{n,m}$ are defined by the same two rules. The functor $\rho$ takes stacking to composition, and diagrams side by side to tensor products. By induction on $n$ we get $\rho(\beta_{n,1}) = c_{n,1}$, and then by induction on $m$ we get $\rho(\beta_{n,m}) = c_{n,m}$. If $n$ or $m$ is $0$, both are the identity; for $c$ this is the rule $r(x, 1) = r(1, x) = \varepsilon(x)$.

*The braiding.* The map $\sigma$ has the inverse $s^{-1} + s\,U$, because $U^2 = -(s^2 + s^{-2})\,U$. So every $c_{n,m}$ is invertible. The two rules above are the hexagon identities. Let $f \colon V^{\otimes n} \to V^{\otimes n'}$ be a comodule map. Moving the matrix of $f$ through the formula for $c$ gives $(1 \otimes f)\,c_{n,m} = c_{n',m}\,(f \otimes 1)$, and the same holds in the second variable. So the $c_{n,m}$ are a braiding, and $\rho$ respects the braidings.

*Idempotent completions.* For idempotents $e$ and $f$ the crossing of their images is $\beta \circ (e \otimes f)$ on one side and $c \circ (\rho(e) \otimes \rho(f))$ on the other. The functor $\rho$ takes the first to the second.
