The Artin presentation reduces the claim to three checks on the proposed
images of the generators: each is invertible, two generators that are far
apart commute, and two adjacent generators satisfy the braid relation. A map
from the generators into a group that respects every relation extends uniquely
to a group homomorphism out of $B_n$, so these three checks are the whole proof.

*The generators.* Build $V^{\otimes n}$ one factor at a time,
$V^{\otimes (n+1)} = V^{\otimes n} \otimes V$. On $V^{\otimes 2}$ the only
generator is $c_{V,V}$. Passing from $n$ to $n+1$ factors, the old generators
are tensored with $\mathrm{id}_V$ on the right, and one new generator appears:
$c_{V,V}$ on the last two factors, that is
$\mathrm{id}_{V^{\otimes (n-1)}} \otimes c_{V,V}$ after the associator moves
those two factors together. Unwinding this recursion gives exactly
$\mathrm{id}^{\otimes(i-1)} \otimes c_{V,V} \otimes \mathrm{id}^{\otimes(n-i-1)}$
of the statement. Each generator is invertible because $c_{V,V}$ is: its inverse
is the same expression with $c_{V,V}^{-1}$.

*Far commutation.* When $\lvert i - j\rvert \geq 2$ the two generators braid
disjoint pairs of factors, and the reason they commute is that $\otimes$ is a
functor in each variable: $(f \otimes \mathrm{id}) \circ (\mathrm{id} \otimes g)
= f \otimes g = (\mathrm{id} \otimes g) \circ (f \otimes \mathrm{id})$. The
recursion makes this precise. If neither generator is the newest one, both are
old generators tensored with $\mathrm{id}_V$, and the relation is the one already
known on one factor fewer. If one of them is the newest, the other has the form
$h \otimes \mathrm{id}_V \otimes \mathrm{id}_V$ with $h$ acting on the first
$n-1$ factors; naturality of the associator moves $h$ past it, and the
interchange law above moves $h$ past $\mathrm{id} \otimes c_{V,V}$.

*Braid relation.* The same recursion pushes the relation for an adjacent pair
$\sigma_i, \sigma_{i+1}$ down to the case where $\sigma_{i+1}$ is the newest
generator. Then both generators act only on the last three factors, written
$X \otimes V \otimes V \otimes V$ with $X = V^{\otimes (n-3)}$, and a single
structural isomorphism (associators only) carries them to
$\mathrm{id}_X \otimes (c \otimes \mathrm{id})$ and
$\mathrm{id}_X \otimes (\mathrm{id} \otimes c)$ on $X \otimes V^{\otimes 3}$.
By Mac Lane's coherence theorem every bracketing of the same factors is
identified by one canonical isomorphism, so this re-bracketing changes nothing.
What remains is $\mathrm{id}_X$ tensored with the Yang--Baxter equation

$$
  (c \otimes \mathrm{id})
  \circ (\mathrm{id} \otimes c)
  \circ (c \otimes \mathrm{id})
  = 
  (\mathrm{id} \otimes c)
  \circ (c \otimes \mathrm{id})
  \circ (\mathrm{id} \otimes c)
$$

on $V^{\otimes 3}$. That equation is where the braiding axioms enter. The
hexagon axiom of a :refterm[braided monoidal category]{#braided-monoidal-category}
says that braiding $V$ past the pair $V \otimes V$ in one step, $c_{V, V\otimes V}$,
equals braiding it past each factor in turn:
$(\mathrm{id} \otimes c) \circ (c \otimes \mathrm{id}) = c_{V, V\otimes V}$
up to associators. Naturality of $c_{V,-}$ applied to the morphism
$c_{V,V}$ of $V \otimes V$ says that $c_{V,V\otimes V}$ turns
$\mathrm{id} \otimes c$ into $c \otimes \mathrm{id}$. Both sides of Yang--Baxter
are therefore $c_{V,V\otimes V}$ composed with one more crossing on the same
pair of strands, and they agree.

So the generators satisfy every Artin relation, for every $n \geq 2$, and
define $\rho_n$. The Lean sibling follows this argument with the generators
indexed from $0$ (`gen V n i` braids factors $i$ and $i+1$ of $V^{\otimes n}$):
`far_comm` and `braid_rel` are the two relations, proved by the induction
on $n$ above; `topGen_braid` is the reduction to Yang--Baxter through the
coherence isomorphism; and `braid_action_tensor V m` is the homomorphism
$B_{m+1} \to \mathrm{Aut}(V^{\otimes(m+1)})$ out of the Artin presentation of the
braid group already in the corpus.
