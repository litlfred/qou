The idea is that $\mathbb{P}(V) = G_q / T_q$ carries exactly one circle action that comes from the group itself, namely left multiplication by the :refterm[maximal torus]{#maximal-torus} $T_q$. Both the Reeb flow and the chart-swap rotation are circle actions built from $T_q$, so each must be that action, and two subgroups that both equal the image of $T_q$ are equal to each other.

**Step 1: $T_q$ acts on $\mathbb{P}(V)$.** The projective-line object $\mathbb{P}(V) = G_q / T_q$ is the quotient of $G_q$ by the right action of $T_q$. Left multiplication commutes with right multiplication, so left multiplication by $T_q$ descends to the quotient and gives a homomorphism $T_q \to \mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$. Its kernel is the centre $\{\pm 1\}$, which acts trivially on the quotient, so the image is again a circle; this image is the subgroup written $T_q$ in the statement.

**Step 2: the Reeb flow is this action.** In the [constructive Reeb derivation on Bring's coordinate ring](#ex:categorical-reeb-brings) the Reeb generator is $\xi = e_3 = \tfrac{i}{2}\mathrm{diag}(1,-1) \in \mathfrak{su}(2)$, which spans the Lie algebra of $T_q$. A one-parameter group is determined by its generator, so $\{\phi_t = \exp(t\xi)\}$ is $T_q$ itself, and its action on $\mathbb{P}(V)$ is the left action of Step 1. Hence $\langle \phi_t \rangle = T_q$.

**Step 3: the chart-swap rotation is this action.** By the [affine-chart origin of $i$ and $q$](#rem:affine-chart-origin-of-i-and-q), the chart-swap family $\rho_\varTheta : Z \mapsto e^{i\varTheta} Z$ rotates the coordinate $Z = y x^{-1}$ of the [contact affine chart](#def:contact-affine-chart). The torus grades the generators, $x$ with weight $+\tfrac12$ and $y$ with weight $-\tfrac12$, so $Z$ has weight $-1$ and an element of $T_q$ multiplies $Z$ by a phase. Every phase occurs, so the left $T_q$-action of Step 1 is exactly the family of all rotations $\rho_\varTheta$, and $\langle \rho_\varTheta \rangle = T_q$.

**Step 4: conclusion.** Steps 2 and 3 identify both subgroups with the same image of $T_q$, so they coincide in $\mathrm{Aut}_{\mathbf{C}}(\mathbb{P}(V))$.

**The two parameterisations.** The weights of Step 3 also give the dictionary between the parameters. The element $\exp(t\xi)$ multiplies $x$ by $e^{it/2}$ and $y$ by $e^{-it/2}$, so

$$
  \phi_t \cdot Z = e^{-it}\, Z = \rho_{-t}(Z),
$$

that is, $\varTheta = -t$. The flow is a rotation, as Step 2 requires, because $\xi$ is anti-Hermitian. The Hermitian element $\tfrac12\mathrm{diag}(1,-1) = -i\xi$ lies in the complexification $\mathfrak{sl}_2(\mathbb{C})$ and not in $\mathfrak{su}(2)$; its flow $Z \mapsto e^{-t} Z = \rho_{it}(Z)$ is a real dilation and is not in $T_q$. The two are exchanged by the Wick rotation $t \mapsto -it$, under which real dilation time corresponds to the imaginary chart-swap angle $\varTheta = i t$.

**What the Lean declaration proves.** The record `ChartSwapReebData` takes the equalities of Steps 2 and 3 as two of its fields, because the quantum group $G_q$, its quotient $\mathbb{P}(V)$ and the automorphism group are not available in Mathlib. The theorem `eqReeb` therefore checks only Step 4, the transitivity through $T_q$; Steps 1 to 3 are carried by the argument above. $\square$
