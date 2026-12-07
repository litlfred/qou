*Proof.* Because $\phi$ is alternating, the pairing
$B = \mathrm{ev}_V \circ (\mathrm{id} \otimes \phi)$ satisfies
$B \circ \tau_{V,V} = -B$, where $\tau_{V,V}$ is the symmetry (or
braiding) isomorphism. Hence $B$ vanishes on symmetric tensors and
factors as $B = \epsilon \circ \pi$, where
$\pi \colon V \otimes V \twoheadrightarrow \Lambda^2 V$ is the
canonical projection. Non-degeneracy of $\epsilon$ follows from
non-degeneracy of $\mathrm{ev}_V$ (guaranteed by rigidity) and the
isomorphism $\phi$. The duality axioms
$(\mathrm{ev}_V \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \mathrm{coev}_V) = \mathrm{id}_V$ ensure that
$\epsilon$ is preserved by the rigid dualities of $\mathbf{C}$.

*Rank.* If $\epsilon \colon \Lambda^2 V \to \mathbf{1}$ is an isomorphism,
then $\mathrm{rank}(\Lambda^2 V) = 1$. The count
$\mathrm{rank}(\Lambda^2 V) = \binom{\mathrm{rank}(V)}{2}$ holds when the braiding on the fibre is the
symmetry, and for a braiding that deforms the symmetry flatly (the antisymmetric
channel keeps its rank as $q \to 1$, where the braiding becomes the flip, so
$\operatorname{tr}\beta = \mathrm{rank}(V)$). Under that hypothesis the rank is forced to be
$\mathrm{rank}(V) = 2$. Without it the count fails: for $q \neq 1$ there are fibres of every
dimension $n \geq 2$ with a rank-one antisymmetric channel (the self-dual two-channel
Temperley--Lieb category), and then $\Lambda^2 V \cong \mathbf{1}$ fixes only the categorical
dimension $|\dim V| = q + q^{-1}$, not $n$. The alternating condition alone does not give
this: symplectically self-dual simple objects of every even rank exist,
and for them $\epsilon$ is an epimorphism from an object of rank
$\binom{\mathrm{rank}(V)}{2} > 1$. This is why the rank conclusion carries the hypothesis
$\Lambda^2 V \cong \mathbf{1}$.
