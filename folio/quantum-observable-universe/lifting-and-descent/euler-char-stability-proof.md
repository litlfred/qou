**Proof sketch.** **Part (1).** The categorical trace $\mathrm{tr}(\mathrm{id}_{A_n}) = \mathrm{ev}_n \circ \mathrm{coev}_n$ is the rigidity trace of the identity, the composition $\mathbf{1} \xrightarrow{\mathrm{coev}_n} A_n \otimes A_n^{\vee} \xrightarrow{\mathrm{ev}_n} \mathbf{1}$; in a :refterm[pivotal category]{#pivotal-category} this is the quantum dimension $\dim_q(A_n)$.

The [jet prolongation](#prop:jet-prolongation) supplies at each level only the Hopf structure of $A_{n+1}$ and the splitting $r_{n+1} \circ \ell_{n+1} = \mathrm{id}_{A_n}$, which exhibits $A_n$ as a direct summand of $A_{n+1}$; it does not supply a Frobenius form on $A_{n+1}$, and nothing identifies the rigidity morphisms $\mathrm{ev}_{n+1} \colon A_{n+1} \otimes A_{n+1}^{\vee} \to \mathbf{1}$ and $\mathrm{coev}_{n+1}$ with $\mathrm{ev}_n$ and $\mathrm{coev}_n$, which are morphisms of different objects. The categorical trace is additive on direct sums, so on the degree-$\le 1$ part $J^1(A_n) = A_n \oplus \Omega^1_{A_n}$ one has

$$
  \mathrm{tr}(\mathrm{id}_{J^1(A_n)})
  =
  \mathrm{tr}(\mathrm{id}_{A_n}) + \mathrm{tr}(\mathrm{id}_{\Omega^1_{A_n}}),
$$

whenever $\Omega^1_{A_n}$ is dualisable. The equality $\mathrm{tr}(\mathrm{id}_{A_{n+1}}) = \mathrm{tr}(\mathrm{id}_{A_n})$ therefore requires the complement of $A_n$ in $A_{n+1}$ to have quantum dimension $0$ (and, for the full tangent algebra $T(A_n)$, to be dualisable at all), and this is not established here. Granting it, induction gives $\mathrm{tr}(\mathrm{id}_{A_n}) = \mathrm{tr}(\mathrm{id}_{A_0})$ for all $n \geq 0$. The statement concerns the categorical trace only; it says nothing about the base. $\square$
