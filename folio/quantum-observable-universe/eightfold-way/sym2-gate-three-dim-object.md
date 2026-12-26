*If $\mathrm{Sym}^2 W$ contains no singlet, then every object $W$ of the tensor category generated
by the two-dimensional fibre $V$ has even dimension. In particular no such $W$ has dimension $3$.*

The *symmetric-square gate* asks that $\mathrm{Sym}^2 W$ contain no copy of the unit. The rank-three
object of [the flavoured universe](#def:flavoured-quantum-observable-universe) must pass it, since
$\mathrm{Hom}(\mathbb{1}, W \otimes W) = 0$.

Write $W \cong \bigoplus_j m_j V_j$ with $V_j$ the spin-$j$ simple. Each $V_j$ is self-dual. Its
invariant form is symmetric when $2j$ is even and antisymmetric when $2j$ is odd. So a multiplicity
space of dimension $m$ contributes $\binom{m+1}{2}$ singlets to $\mathrm{Sym}^2 W$ in the first case
and $\binom{m}{2}$ in the second, and the cross terms contribute none:

$$
  \#\{\text{singlets in } \mathrm{Sym}^2 W\}
  \;=\; \sum_{2j \text{ even}} \binom{m_j + 1}{2} \;+\; \sum_{2j \text{ odd}} \binom{m_j}{2}.
$$

The count vanishes exactly when every summand is half-integer spin and occurs at most once. Each
such summand has even dimension $2j + 1$, so $\dim W$ is even. The reducible object
$V_{1/2} \oplus V_0$ of dimension $3$ fails the gate, as do two copies of $V_{1/2}$. The
fundamental $V_{1/2}$ itself passes.
