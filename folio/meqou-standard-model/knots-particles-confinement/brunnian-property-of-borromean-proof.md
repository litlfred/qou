The braid word makes the property visible. Each strand of
$(\sigma_0\sigma_1^{-1})^3$ is its own component, so deleting a component is
deleting a strand. Every strand takes part in four of the six crossings, and
the two crossings that remain between the other two strands have opposite
signs, so they undo each other.

*Components.* The permutation of $\sigma_0\sigma_1^{-1}$ is a $3$-cycle, so the
permutation of its cube is the identity. The components of the closure are the
cycles of this permutation, so there are three components, each made of one
strand. Removing component $K_i$ from the closure therefore leaves the closure
of the two-strand braid obtained by deleting strand $i$ and every crossing it
takes part in.

*Counting crossings.* The word has six crossings, each between two strands, so
there are twelve strand--crossing incidences, and by the cyclic symmetry of the
word each strand has four of them. Deleting one strand leaves $6 - 4 = 2$
crossings between the other two. One comes from a $\sigma_0$ and one from a
$\sigma_1^{-1}$, so they have opposite signs, and the result is
$\sigma^{+}\sigma^{-}$ or $\sigma^{-}\sigma^{+}$ in $B_2$, with exponent sum $0$.
This word is trivial in $B_2 \cong \mathbb{Z}$, so its closure is the closure
of the identity braid, the two-component unlink $U_2$. Geometrically this is
one Reidemeister II move. The same count holds for each $i$ by the cyclic
symmetry. So every two-component sub-link is $U_2$, which is the Brunnian
property \cite{kawauchi1996}.

The remarks in the statement on linking numbers are consistent with this: all
pairwise linking numbers vanish because each pair has crossings of total sign
$0$. The value $\mu_{123} = \pm 1$ is [proved separately](#meqou-foundations:prop:milnor-triple-number); its relation to
Pontryagin's $\nu$-invariant is cited \cite{dgkmsv2009} and is not used here.

The count can be checked by following each strand through the word with
Artin's strand-forgetting map. The two remaining crossings are $\sigma_0\sigma_0^{-1}$ (strands $0$ and $2$) or $\sigma_0^{-1}\sigma_0$
(strand $1$), and one Reidemeister II move closes them to $U_2$ in the
closed-braid equivalence, the Reidemeister and Markov moves, which by Markov's
theorem give equivalence of the closed links. Following the strand matters:
a strand changes column as it passes through the word, and deleting a fixed
column instead leaves $(\sigma_0^{-1})^3$, which is not the sub-link.

The link itself is non-trivial. Up to sign, the [triple linking number](#meqou-foundations:prop:milnor-triple-number) does not
depend on the order of the components, and braids whose closures have the same link type have the same value
up to sign. It is $\pm 1$ here, while for the three-component unlink, the closure of the identity braid, every
longitude is $1$ and the number is $0$. So $\mathcal{B}_3$ is Brunnian.
$\square$
