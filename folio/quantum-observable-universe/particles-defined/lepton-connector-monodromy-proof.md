The whole proposition comes from one braid identity, $e^{-1}\sigma_0^2 = \sigma_1\sigma_0^{-1}\sigma_1^{-1}$. To see it, multiply out $e\,\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0\,(\sigma_1\sigma_0\sigma_1)\,\sigma_0^{-1}\sigma_1^{-1}$ and replace the bracket by $\sigma_0\sigma_1\sigma_0$ using the braid relation. What is left is $\sigma_0^2\,\sigma_1\sigma_0\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^2$.

*One conjugator.* Write the conjugate as $\sigma_0^{-2}\sigma_0^{n}\sigma_1^{-1}\,\bigl(e^{-1}\sigma_0^2\bigr)$ and substitute the identity: $\sigma_0^{n-2}\sigma_1^{-1}\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^{n-3}\sigma_1^{-1}$. The conjugator $\sigma_0^2$ does not depend on $n$, which is why every word of this shape is handled at once.

*Images.* $\rho$ is a homomorphism with $\rho(\sigma_0) = R$ and $\rho(\sigma_1^{-1}) = (L^{-1})^{-1} = L$, so $\rho(\sigma_0^k\sigma_1^{-1}) = R^kL$.

*The two connectors.* Item 1 at $n = 4$ and $n = 6$ writes $\mu e^{-1} = \sigma_0^2\,(\sigma_0\sigma_1^{-1})\,\sigma_0^{-2}$ and $\tau e^{-1} = \sigma_0^2\,(\sigma_0^3\sigma_1^{-1})\,\sigma_0^{-2}$. Applying $\rho$ and item 2 gives $R^2(RL)R^{-2}$ and $R^2(R^3L)R^{-2}$.

*Tau over muon.* $\sigma_0^6\sigma_1^{-1}\,(\sigma_0^4\sigma_1^{-1})^{-1} = \sigma_0^6\sigma_1^{-1}\sigma_1\sigma_0^{-4} = \sigma_0^2$, and $\rho(\sigma_0^2) = R^2$.

*Four layers.* The layering is a finite computation on integer slopes: starting from the Farey triangle $\{(1,0), (0,1), (1,1)\}$, each letter flips one edge and contributes one tetrahedron. Running it on $LLLR$ gives four tetrahedra and final triangle with closing map $\begin{pmatrix} 4 & 3 \\ 1 & 1 \end{pmatrix}$, whose entries are those of $R^3L$ and whose trace is $5$, and the two checks (every edge assigned, every face pairing matching) evaluate to true.

*Every generation.* $\ell_{g+1} = \sigma_0^{2g+2}\sigma_1^{-1} = \sigma_0^2\,\ell_g$ by adding exponents. Item 1 at $n = 2g + 4$ gives the conjugate $\sigma_0^{2g+1}\sigma_1^{-1}$, and item 2 gives its image. So the generation step is always the same twist $\sigma_0^2$, and on the connector it adds two letters $R$.

*Layers per generation.* The layering consumes the word one letter at a time and emits one tetrahedron per letter, by induction on the word. The two closing maps and the two checks are the same finite computation as for $LLLR$. $\square$

Every step is an identity in $B_3$ or in $\mathrm{SL}_2(\mathbb{Z})$; the volume statements after the proposition are cited, not proved here.
