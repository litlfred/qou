At $q = 1$ the splitting of the proof is the decomposition of an $n \times n$ matrix over a field $K$
into a traceless part and a scalar part, $M = (M - \tfrac1n \operatorname{tr}M \cdot 1) + \tfrac1n \operatorname{tr}M \cdot 1$. It
is proved under the hypothesis $n \neq 0$ in $K$. In characteristic dividing $n$ the identity matrix is itself
traceless, so the two summands would meet; this failure case is not formalised. For the meson octet $n = 3$.

When $n \neq 0$ in $K$, the first summand is traceless, a matrix that is both traceless and scalar is $0$, and the
scalar coefficient of any splitting $M = A + c \cdot 1$ with $\operatorname{tr}A = 0$ is forced to be
$\operatorname{tr}M / n$. So the splitting exists and is unique. The count $n^2 = (n^2 - 1) + 1$ is recorded alongside it.

This is the decomposition as vector spaces. That the traceless part is the adjoint representation, and
not merely a complement of the right dimension, is the irreducibility statement of the proposition,
which is proved separately in the proposition's proof, not in this Lean file.
