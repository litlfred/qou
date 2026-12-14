*Let $e = \sigma_0\sigma_1\sigma_0$ be the [electron](#def:electron-knot) word, $V = \sigma_0\sigma_1^{-1}$ the photon vertex, $4_1 = V^2$ and $H = \sigma_0^8$ the [Higgs boson](#def:higgs-boson) word, all in $H_3(q)$ with $h = q - q^{-1}$. Then:*

1. *$e\,V\,e^{-1} = V^{-1}$, so $e\,4_1\,e^{-1} = 4_1^{-1}$ and $e\,V^3\,e^{-1} = V^{-3}$;*
2. *$e\,\sigma_0^8\,e^{-1} = \sigma_1^8$;*
3. *$e\,4_1 - 4_1\,e = (1 + h^2)\bigl(\sigma_1 - \sigma_0 + h(\sigma_0\sigma_1 - \sigma_1\sigma_0)\bigr)$;*
4. *if $q$ and $q^2 + 1$ are invertible, then*
   $$
     \sigma_0 \mapsto \begin{pmatrix} q & 0 \\ 0 & -q^{-1} \end{pmatrix}, \qquad
     \sigma_1 \mapsto \begin{pmatrix} -\dfrac{1}{q(q^2+1)} & \dfrac{q^4+q^2+1}{(q^2+1)^2} \\[4pt] 1 & \dfrac{q^3}{q^2+1} \end{pmatrix}
   $$
   *is a two-dimensional representation of $H_3(q)$, and in it $e^2 = 1$ and $\operatorname{tr} e = 0$.*

**Proof.** The electron word is the half twist $\Delta = \sigma_0\sigma_1\sigma_0$, and conjugation by $\Delta$ exchanges the two generators. Items 1 and 2 are that exchange applied to words; item 3 measures how far $e$ is from commuting with $4_1$; item 4 is the half twist seen in a two-dimensional representation, where its square is the identity.

*Items 1 and 2.* The braid relation $\sigma_1\sigma_0\sigma_1 = \sigma_0\sigma_1\sigma_0$ gives $\Delta\sigma_0 = \sigma_0\sigma_1\sigma_0\sigma_0 = \sigma_1\sigma_0\sigma_1\sigma_0 = \sigma_1\Delta$, and in the same way $\Delta\sigma_1 = \sigma_0\Delta$. The word $e$ is invertible, with $e^{-1} = \sigma_0^{-1}\sigma_1^{-1}\sigma_0^{-1}$, and $V^{-1} = \sigma_1\sigma_0^{-1}$ (using $\sigma_i^{-1} = \sigma_i - h$). So $e\sigma_0 e^{-1} = \sigma_1$ and $e\sigma_1^{-1}e^{-1} = \sigma_0^{-1}$, hence $e V e^{-1} = \sigma_1\sigma_0^{-1} = V^{-1}$. Conjugation is multiplicative, so $e V^k e^{-1} = V^{-k}$, which for $k = 2, 3$ gives $e\,4_1\,e^{-1} = 4_1^{-1}$ and $e V^3 e^{-1} = V^{-3}$; and $e\sigma_0^8 e^{-1} = (e\sigma_0 e^{-1})^8 = \sigma_1^8$.

*Item 3.* Both $e\,4_1$ and $4_1\,e$ are reduced to the normal basis $1, \sigma_0, \sigma_1, \sigma_0\sigma_1, \sigma_1\sigma_0, \sigma_0\sigma_1\sigma_0$ with $\sigma_i^2 = h\sigma_i + 1$ and the braid relation; their difference has no component on $1$ or on $\sigma_0\sigma_1\sigma_0$, and the remaining coefficients share the factor $1 + h^2$.

*Item 4.* A direct matrix computation shows that both matrices satisfy $X^2 = (q - q^{-1})X + 1$ and that they satisfy the braid relation, so they define a representation of $H_3(q)$ with $h = q - q^{-1}$. In it $e$ is the product of the three matrices; its square is the identity matrix and its diagonal entries cancel. The reason is structural: $\Delta^2$ is central and acts on the irreducible $V_\lambda$ by $q^{2c(\lambda)}$, where $c(\lambda)$ is the sum of the contents of $\lambda$, and $c(2,1) = 0$; since $e$ is not scalar there, its eigenvalues are $1$ and $-1$.

All four items are checked together in Lean as `QOU.ParticleSPolyRelations.electron_higgs_conjugation`: items 1–3 in $H_3$ over any commutative ring and any $h$, item 4 in the matrix representation over any commutative ring in which $q$ and $q^2 + 1$ are units. $\square$

Item 1 says that the electron acts on the figure-eight word by the mirror map. The knot $4_1$ is amphichiral, so its closure does not distinguish $4_1$ from $4_1^{-1}$; the braid algebra does, and the electron exchanges them. Item 2 says that the electron moves the boson word from the strand pair $(1,2)$ to the strand pair $(2,3)$. Both are automorphisms; neither is a coupling constant.

Over a field the representation of item 4 is the irreducible block $(2,1)$ of $H_3(q)$. Among the vertex, its powers, the lepton words and the trefoil word, the electron is the only word whose $(2,1)$ character vanishes; this comes from the character computation of the particle-word table and is not formalised here. With the Markov weight of the alternating block equal to zero, as in convention D, the Markov trace of $e$ is carried by the trivial block alone, $\mathrm{tr}(e) = y_{(3)}\,q^3$. Whether this single-channel value is the electron's weight in the mass chart is not decided by the axioms.
