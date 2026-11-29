**Proof.** Item (1) concerns $\rho_3$ for transcendental $q$; items (2) and (3) concern the homomorphism $\psi\colon B_3 \to \mathrm{SU}(2)$, $\sigma_1 \mapsto \beta$, $\sigma_2 \mapsto \alpha^2\beta$. The two cannot be the same representation: $B_3$ is infinite and torsion-free, so a faithful $\rho_3$ has infinite image, whereas $\mathrm{Dic}_3$ has order $12$.

*Item (1).* The braiding on $V^{\otimes 3}$, with $V$ the $2$-dimensional
fundamental representation of $\mathrm{SU}_q(2)$, defines $\rho_3$ by
[braid action on tensor products](#prop:braid-action-tensor); the braiding
$c_{V,V}$ is computed by the $R$-matrix of $\mathcal{U}_q(\mathfrak{su}(2))$
([$R$-matrix braiding](#rem:r-matrix-braiding)) and has eigenvalues $q$ and
$-q^{-1}$.  The decomposition $V^{\otimes 3} \cong V_{3/2} \oplus V_{1/2}^{\oplus 2}$
is preserved by $\rho_3$.  On the $2$-dimensional multiplicity space of
$V_{1/2}$, $\rho_3$ is, up to a character of $B_3$, the reduced Burau
representation at $t = q^{2}$, the character being $b \mapsto q^{m\,e(b)}$ for a
fixed integer $m$, where $e(b)$ is the exponent sum of $b \in B_3$.  The reduced Burau representation
of $B_3$ is faithful over $\mathbb{Z}[t, t^{-1}]$ (Magnus--Peluso 1969), hence
at every transcendental $t$.  If $\rho_3(b) = 1$, the summand $V_{3/2}$,
on which every $\sigma_i$ acts by $q$, gives $q^{e(b)} = 1$, so
$e(b) = 0$, the character is trivial on $b$, and faithfulness of the
Burau specialisation gives $b = 1$.  Distinct eigenvalues of $c_{V,V}$
alone do not imply faithfulness.

For *item (2)*, the fibre functor $\tau$ sends the braiding to the
matrix $\check{R} = P \circ \mathcal{R}$ acting on
$\mathbb{C}^2 \otimes \mathbb{C}^2$.  Under $\psi$ the generators $\sigma_1, \sigma_2$
map to $s_1 = \beta$ and $s_2 = \alpha^2\beta = \alpha s_1 \alpha^{-1}$
([SU(2) generators](#def:su2-generators)). These satisfy the braid relation $s_1 s_2 s_1 = s_2 s_1 s_2$, as
verified in [trefoil operator algebra](#ex:trefoil-operator-algebra), so $\psi$ is a homomorphism. Its image contains $s_1^2 = -I$ and $s_1 s_2 = \beta\alpha^2\beta = -\alpha^{-2}$, hence $\alpha^{2}$, hence $\alpha^{-1} = -\alpha^{2}$ (as $\alpha^3 = -I$); so $\alpha$ and $\beta = s_1$ lie in the image, which is therefore $\mathrm{Dic}_3$. The generators $\alpha, \beta$ themselves do not satisfy the braid relation ($\alpha\beta\alpha = \beta$ while $\beta\alpha\beta = -\alpha^{-1}$), which is why $\sigma_1 \mapsto \alpha$, $\sigma_2 \mapsto \beta$ does not define a homomorphism.

*Item (3)*: the projection $\mathrm{Dic}_3 \to S_3$ sends
$\alpha \mapsto (123)$ and $\beta \mapsto (12)$, so the composite sends $\sigma_1 \mapsto (12)$ and $\sigma_2 \mapsto (123)^2(12)$, two distinct transpositions, which generate $S_3$.  The three
copies of $S_3$ inside $S_5$ are the stabilisers of the three pairs
of color coordinates
([color sector coords](#def:color-sector-coords)), and conjugation by
elements of $S_5 \setminus S_3$ permutes these copies.

*Ground ring.* The braided monoidal structure of
$\mathrm{Rep}(\mathrm{SU}_q(2))$ is defined over $R[q, q^{-1}]$
with $30 \in R^{\times}$
([Bring's surface is QOU](#prop:brings-is-qou)(1)), and
[braid action on tensor products](#prop:braid-action-tensor) requires no topological
input beyond the hexagon axioms.
