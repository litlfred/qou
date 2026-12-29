Everything comes from one braid identity, $e^{-1}\sigma_0^2 = \sigma_1\sigma_0^{-1}\sigma_1^{-1}$. To see it, multiply out $e\,\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0\,(\sigma_1\sigma_0\sigma_1)\,\sigma_0^{-1}\sigma_1^{-1}$ and replace the bracket by $\sigma_0\sigma_1\sigma_0$ using the braid relation. What is left is $\sigma_0^2\,\sigma_1\sigma_0\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^2$.

*One conjugator.* Write the conjugate as $\sigma_0^{-2}\sigma_0^{n}\sigma_1^{-1}\,\bigl(e^{-1}\sigma_0^2\bigr)$ and substitute the identity: $\sigma_0^{n-2}\sigma_1^{-1}\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^{n-3}\sigma_1^{-1}$. The conjugator $\sigma_0^2$ does not depend on $n$, which is why every word of this shape is handled at once.

*Images.* $\rho$ is a homomorphism with $\rho(\sigma_0) = R$ and $\rho(\sigma_1^{-1}) = (L^{-1})^{-1} = L$, so $\rho(w_k) = R^kL$; multiplying $R^k = \begin{pmatrix} 1 & k \\ 0 & 1 \end{pmatrix}$ by $L$ gives the matrix stated.

*Even words.* $\ell_{g+1} = \sigma_0^{2g+2}\sigma_1^{-1} = \sigma_0^2\,\ell_g$ by adding exponents. Item 1 at $n = 2g + 4$ gives the conjugate $w_{2g+1}$, and item 2 gives its image. So passing from $\ell_g$ to $\ell_{g+1}$ is always the same twist $\sigma_0^2$, and on the word $\ell_{g+2}e^{-1}$ it adds two letters $R$.

*Layers.* The layering consumes the word one letter at a time, flipping one edge of the current Farey triangle and emitting one tetrahedron per letter, so by induction on the word the count is its length. The closing maps for $k = 3, 5, 7$ and the edge and face checks for $k = 3, 5$ are finite computations on integer slopes starting from the triangle $\{(1,0), (0,1), (1,1)\}$. $\square$

Every step is an identity in $B_3$ or in $\mathrm{SL}_2(\mathbb{Z})$, or a finite computation.
