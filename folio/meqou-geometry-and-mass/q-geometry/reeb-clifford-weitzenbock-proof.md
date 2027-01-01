The square of a first-order operator remembers how the operator differentiates functions. That is what rules out one Reeb term and allows the other.

**The Reeb term only changes the weights.** The operator $\mathfrak{D}^{c}$ is a sum over the frame. For $a \neq \xi$ the coefficient of $c_a \nabla_a$ is $q^{-1}$. For $a = \xi$ it is $q^{-1} + (1 - q^{-1}) = 1$. So $\mathfrak{D}^{c} = \sum_a c_a \nabla'_a$: it is the ordinary Dirac operator of a rescaled frame.

**The square.** Move $\nabla'_a$ past $c_b$ in $\sum_{a,b} c_a \nabla'_a c_b \nabla'_b$. This leaves $\sum c_a c_b \nabla'_a \nabla'_b$ and the terms $\sum c_a c_d\, \Gamma_{ab}^{d} \nabla'_b$. Exchange the names of $b$ and $d$ in the second sum and use $\Gamma_{ad}^{b} = -\Gamma_{ab}^{d}$. The two sums combine into the second covariant derivative,
$$
  (\mathfrak{D}^{c})^2 = \sum_{a,b} c_a c_b\, H_{ab}, \qquad H_{ab} = \nabla'_a \nabla'_b - \sum_d \Gamma_{ab}^{d} \nabla'_d .
$$
The diagonal terms are $\Delta^q$. Off the diagonal $c_a c_b = -c_b c_a$, so the terms $(a, b)$ and $(b, a)$ pair up to $c_a c_b (H_{ab} - H_{ba})$. This difference is $[\nabla'_a, \nabla'_b] - \sum_d (\Gamma_{ab}^{d} - \Gamma_{ba}^{d}) \nabla'_d$, and it is $R^q_{ab}$ because there is no torsion. This is item 1. With torsion, a term of first order would remain.

**Why the curvature term is a scalar.** Insert $\tfrac14 \sum R_{abij} c_i c_j$ for the untwisted part of the curvature. Fix $a$ and look at $Y_a = \sum_{b,i,j} R_{abij}\, c_b c_i c_j$. The Bianchi identity says that the sum of $R_{abij}$ over the cyclic permutations of $b, i, j$ is zero. So the sum of the three cyclic rearrangements of $c_b c_i c_j$, contracted with $R_{abij}$, vanishes. Bring each rearrangement back to the order $c_b c_i c_j$ with the Clifford relations. Each exchange costs a term with one $\eta$, and the antisymmetry of $R_{abij}$ in $i, j$ makes these terms equal or zero. What remains is $3 Y_a = -6 \sum_{b,i} R_{abib}\, \eta_b c_i$. Now multiply by $c_a$ and sum. The coefficient $\sum_b R_{abib}\eta_b$ is symmetric in $a$ and $i$, so $c_a c_i$ may be replaced by half its anticommutator, which is $\eta_a$ for $i = a$ and $0$ otherwise. This leaves $-2\sum_{a,b} R_{abab}\, \eta_b\eta_a = 2\sum_{a,b} R_{abba}\, \eta_b \eta_a$ for the sum over all $a, b$, which counts each pair $a < b$ twice. The steps used the factors $3$, $2$ and $2$, so the result holds when $E$ has no $2$- or $3$-torsion. The twist contributes $c(F)$ by linearity. This is item 2.

**Why the Clifford factor is needed.** Let $D$ be of first order, so that $[D, f]$ commutes with the functions $f, g$, and let $D^2 = \Delta + Z$ with $Z$ commuting with $f$. Take the commutator with $f$ and then with $g$. The term $Z$ drops out, and
$$
  [[\Delta, f], g] = [D, f][D, g] + [D, g][D, f].
$$
So the formula forces the elements $[D, f]$ to satisfy the Clifford relations of the symbol of $\Delta$ \cite{lawson-michelsohn1989}. For $\mathfrak{D}$ in item 3, $[\mathfrak{D}, x_0] = q^{-1} c_0 + (1 - q^{-1})$. Twice its square is
$$
  2q^{-2} + 4 q^{-1}(1 - q^{-1})\, c_0 + 2(1 - q^{-1})^2 .
$$
The left side commutes with $c_1$ by hypothesis, but $c_0$ anticommutes with $c_1$. Hence $8 q^{-1}(1 - q^{-1})\, c_0 c_1 = 0$. Both $c_0 c_1$ and $q$ are invertible, so $8(1 - q^{-1}) = 0$.

With the Clifford factor, $[\mathfrak{D}^{c}, x_0] = c_0$, and the middle term does not occur.

**The three-sphere.** The commutators $[c_0, c_1] = 2c_2$ and their cyclic images give $\Gamma_{01}^{2} = 2q^{-2}$, $\Gamma_{12}^{0} = 2q^{-2}$ and $\Gamma_{20}^{1} = 4 - 2q^{-2}$. The differences are $s_{01}^{2} = 4q^{-2}$, $s_{12}^{0} = 4$ and $s_{20}^{1} = 4$, which are the brackets of the fields $q^{-1}e_0, q^{-1}e_1, e_2$. So all hypotheses hold. In the curvature the fields $e_a$ cancel, and
$$
  R^q_{01} = (6 q^{-4} - 8 q^{-2})\, c_2, \qquad R^q_{12} = -2q^{-4}\, c_0, \qquad R^q_{20} = -2q^{-4}\, c_1 .
$$
Each $c_a c_b$ is the third unit, with square $-1$. The three contributions are $8q^{-2} - 6q^{-4}$, $2q^{-4}$ and $2q^{-4}$, with sum $8q^{-2} - 2q^{-4}$. The constant spinors, where every $e_a$ is zero and the $c_a$ are the units of the quaternions over $R$, are an example. $\square$
