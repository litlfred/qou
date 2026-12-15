The whole proposition comes from one braid identity, $e^{-1}\sigma_0^2 = \sigma_1\sigma_0^{-1}\sigma_1^{-1}$. To see it, multiply out $e\,\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0\,(\sigma_1\sigma_0\sigma_1)\,\sigma_0^{-1}\sigma_1^{-1}$ and replace the bracket by $\sigma_0\sigma_1\sigma_0$ using the braid relation. What is left is $\sigma_0^2\,\sigma_1\sigma_0\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^2$.

*One conjugator.* Write the conjugate as $\sigma_0^{-2}\sigma_0^{n}\sigma_1^{-1}\,\bigl(e^{-1}\sigma_0^2\bigr)$ and substitute the identity: $\sigma_0^{n-2}\sigma_1^{-1}\sigma_1\sigma_0^{-1}\sigma_1^{-1} = \sigma_0^{n-3}\sigma_1^{-1}$. The conjugator $\sigma_0^2$ does not depend on $n$, which is why every word of this shape is handled at once.

*Images.* $R^k$ is $\begin{pmatrix} 1 & k \\ 0 & 1 \end{pmatrix}$, by induction on $k$, and $\rho(\sigma_1^{-1}) = L$. Multiplying gives $\begin{pmatrix} k+1 & k \\ 1 & 1 \end{pmatrix}$, whose trace is $k + 2$.

*The two connectors.* Item 1 at $n = 4$ gives $\sigma_0\sigma_1^{-1}$ and at $n = 6$ gives $\sigma_0^3\sigma_1^{-1}$. A group homomorphism carries conjugate elements to conjugate elements, so by item 2 the images are conjugate to $RL$ and to $R^3L$, of traces $3$ and $5$. The matrix of $\rho(\tau e^{-1})$ is the product of $\rho(\tau) = R^6L = \begin{pmatrix} 7 & 6 \\ 1 & 1 \end{pmatrix}$ with the inverse of $\rho(e) = \begin{pmatrix} 0 & 1 \\ -1 & 0 \end{pmatrix}$.

*Tau over muon.* $\sigma_0^6\sigma_1^{-1}\,(\sigma_0^4\sigma_1^{-1})^{-1} = \sigma_0^6\sigma_1^{-1}\sigma_1\sigma_0^{-4} = \sigma_0^2$, and $\rho(\sigma_0^2) = R^2$ has trace $2$.

*Four layers.* The layering is a finite computation on integer slopes: starting from the Farey triangle $\{(1,0), (0,1), (1,1)\}$, each letter flips one edge and contributes one tetrahedron. Running it on $LLLR$ gives four tetrahedra and final triangle with closing map $\begin{pmatrix} 4 & 3 \\ 1 & 1 \end{pmatrix} = R^3L$, and the two checks (every edge assigned, every face pairing matching) evaluate to true. $\square$

Every step is an identity in $B_3$ or in $\mathrm{SL}_2(\mathbb{Z})$; the volume statements after the proposition are cited, not proved here.
