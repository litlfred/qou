Two braids are shown not to be conjugate by a number that conjugation cannot change, and shown to be conjugate by exhibiting the conjugator.

*Item 1.* Sending every generator $\sigma_i$ to $1 \in \mathbb{Z}$ respects the braid relations, because both sides of each relation have the same number of letters. So it extends to a homomorphism $e \colon B_n \to \mathbb{Z}$, and on the braid of a word it is the writhe. Since $\mathbb{Z}$ is commutative, $e$ takes the same value on conjugate braids. The mirror reverses every crossing, so $e(w^{\sigma}) = -e(w)$. If the two were conjugate, then $e(w) = -e(w)$, so $e(w) = 0$.

*Item 2.* The writhes are $3$ for the electron, $4 - 1 = 3$ for the :refterm[muon]{#muon}, $6 - 1 = 5$ for the tau, $1$ for the neutrino, $2$ for the charged :refterm[pion]{#pion}, and $4$, $6$ and $8$ for the last three. None is zero, so item 1 applies.

*Item 3.* The half twist $\Delta = \sigma_0\sigma_1\sigma_0$ exchanges the two generators: $\Delta\sigma_0\Delta^{-1} = \sigma_1$ and $\Delta\sigma_1\Delta^{-1} = \sigma_0$, both by the braid relation. Hence $\Delta V \Delta^{-1} = \sigma_1\sigma_0^{-1}$. Conjugating by $\sigma_0^{-1}$ moves the last letter to the front:
$$
  \sigma_0^{-1}\,(\sigma_1\sigma_0^{-1})\,\sigma_0 = \sigma_0^{-1}\sigma_1 = V^{\sigma} .
$$
So $u = \sigma_0^{-1}\Delta$ conjugates $V$ to $V^{\sigma}$, and the same $u$ conjugates $V^n$ to $(V^{\sigma})^n$.

*Item 4.* The words are $\sigma_0\sigma_1^{-1}\sigma_0\sigma_1^{-1}$ and $(\sigma_0\sigma_1^{-1})^3$. The mirror reverses each crossing and keeps the order, so it replaces each factor $V$ by $V^{\sigma}$. $\square$
