*Stated over $\mathbb{R}$ (archimedean regime); the combinatorial content is a finite non-negative sum.*

**Proposition (monotonicity of the body-order binding in its cutoff).**
*Write the jet-filtration binding of [Binding many-body series equals the jet-order filtration: $B(K)=\sum_n m_e\,a_D^{(n)}$](#conj:binding-manybody-eq-jet-filtration) as*

$$
  B(M) \;=\; \sum_{n=2}^{M} \mathfrak{m}_e \, a_D^{(n)} \, w_n ,
$$

*with $\mathfrak{m}_e \geq 0$, and $a_D^{(n)} \geq 0$, $w_n \geq 0$ for every body
order $n$, where $M$ is the body-order cutoff. Then $B$ is **monotone non-decreasing in $M$**:*

$$
  M \leq M' \;\Longrightarrow\; B(M) \leq B(M') ,
$$

*and it is **strictly increasing** whenever a new body order contributes
positively: if $\mathfrak{m}_e\, a_D^{(M+1)}\, w_{M+1} > 0$ (and $M+1 \geq 2$), then
$B(M) < B(M+1)$.*

Raising the body-order cutoff $M$ can only increase the binding, because each
term $\mathfrak{m}_e a_D^{(n)} w_n$ is non-negative. The cutoff $M$ is not the
nucleon number, and the proposition says nothing about how $B$ grows with the
nucleon number; in particular it does not establish extensivity.

The proof is elementary: it is the monotonicity of a finite sum of non-negative terms over
the nested index sets $\{2,\ldots,M\} \subseteq \{2,\ldots,M'\}$.

**Scope (what is *not* asserted here).** The three deeper inputs are carried as
non-negativity/positivity *hypotheses* on $a_D^{(n)}$ and $w_n$, **not** derived in
this proposition:

1. the **super-exponential magnitude** of the Seiberg–Witten period
   $a_D^{(n)} = \oint_{\mathcal{S}_c}\lambda_{\mathrm{SW}}^{(n)}$, which supplies the
   *quantitative* extensive channel;
2. the **non-abelian-Stokes identity** $a_D^{(n)} = \mathrm{lw}(n-1)$ (the mean
   quantum dimension; conjectural, with residue-sum
   form [the Seiberg–Witten period is an algebraic residue sum](#meqou-geometry-and-mass:prop:sw-period-residue-sum));
3. the per-atom **residue weight** $w_n(K)$ (the $\rho\cdot A$ scale rule, a
   $q$-difference recursion output).

What is established is monotonicity in the cutoff: given non-negative period and
weight data, the body-order binding does not decrease as $M$ grows.

**Status of hypotheses (1)–(3).** Being carried as a hypothesis *here*
is not the same as being open, and only one of the three now is. Item (2) is open:
it is stated as a conjecture and remains unproved. Item (1) is settled as a **growth class**: the period is
super-exponential by the $\surd$-branch argument of the colour cubic, confirmed
independently by the residue-sum route, and the object is identified as the
*q*-deformed involution number $T_q(n) = n\,\mathrm{lw}(n-1) \to I(n)$; what
remains open there is the exact *q*-statistic, for which no *q*-holonomic
recurrence exists at low depth. Note in particular that the falling factorial
$(1/2)_n$ is **not** a closed form for $\mathrm{lw}$, because it outgrows $\mathrm{lw}$ and no
constant geometric factor absorbs the difference. Item (3) is excluded rather than
open: $w_3$ is a required boundary condition of a rank-2 problem, an unconditional Newton-slope requirement.

The magnitude that matches experiment therefore depends on (1)–(3) as *inputs*, of
which (2) is the one still to be derived.
