A surface inside another surface brings its closed curves with it, and with them the numbers that count how the curves cross. A surface of genus $k$ with one boundary circle has $2k$ independent curves whose crossing numbers form an invertible matrix, and such a matrix does not fit into a surface with fewer curves. This gives one direction. The other direction is a construction: the missing genus is glued on.

**Step 1: an embedding forces $k \le G$.** Let $F$ have genus $k$ and one boundary circle. Then $H_1(F; \mathbb{Z})$ is free of rank $2k$. Let $B$ be the matrix of its intersection form in a basis. Its determinant is invertible, for the following reason. Glue a disc to the boundary circle; the result is the closed surface $\Sigma_k$. The circle already bounds $F$, so it is zero in $H_1(F; \mathbb{Z})$, and gluing the disc changes neither the homology group nor the crossings of curves in $F$. So $B$ is also the matrix of the intersection form of $\Sigma_k$, which is unimodular by Poincaré duality \cite{hatcher2002}.

Now let $F$ be embedded in $\Sigma_G$, and orient $\Sigma_G$ so that the orientations agree on $F$. Let $J$ be the matrix of the intersection form of $\Sigma_G$, of size $2G$, and let $P$ be the matrix of the map $H_1(F; \mathbb{Z}) \to H_1(\Sigma_G; \mathbb{Z})$. Two curves in $F$ cross at the same points and with the same signs whether they are seen in $F$ or in $\Sigma_G$, so
$$
  P^{\mathsf{T}} J P = B .
$$
Multiplying by $B^{-1}$ gives $(B^{-1} P^{\mathsf{T}} J)\,P = 1$. So $P$ has a left inverse and is injective, and an injective map from a free module of rank $2k$ to one of rank $2G$ needs $2k \le 2G$. This last part holds over every nontrivial commutative ring. It is the inverse of $B$ that matters: the annulus also lies in the sphere, although its homology has rank $1$, because its one curve does not cross itself and its intersection form is zero.

**Step 2: $k \le G$ gives an embedding.** Take a second surface $F'$ of genus $G - k$ with one boundary circle and glue it to $F$ along the two circles, with matching orientations. The result is closed, connected and oriented. A surface of genus $k$ with one boundary circle has Euler characteristic $1 - 2k$, and the common circle has Euler characteristic $0$, so the result has Euler characteristic
$$
  (1 - 2k) + \bigl(1 - 2(G - k)\bigr) = 2 - 2G .
$$
By the classification of closed surfaces \cite{martelli2016} it is $\Sigma_G$, and $F$ lies in it. In the matrices of Step 1 this is the remark that the standard alternating form of rank $2k$ is the restriction of the one of rank $2G$ to the first $k$ pairs of basis vectors. Steps 1 and 2 prove part 1.

**Step 3: knots.** A knot is one circle, so a connected Seifert surface of a knot is a surface with one boundary circle. One of smallest genus has genus $g(K)$, and part 1 with $k = g(K)$ is part 2. For the unknot this surface is a disc, with $k = 0$.

**Step 4: the genus of a torus knot bounds both indices.** The Seifert genus of $T_{m,n}$ is [$(m-1)(n-1)/2$](#meqou-foundations:prop:positive-braid-genus). Coprime integers are not both even, so $(m-1)(n-1)$ is even and the condition $g(T_{m,n}) \le G$ is the same as $(m-1)(n-1) \le 2G$. A product of two positive integers can only stay small if both factors do: since $m - 1 \ge 1$, we get $n - 1 \le 2G$, and with $m < n$ this gives $2 \le m < n \le 2G + 1$. This leaves finitely many pairs for every $G$.

**Step 5: the list for $G = 4$.** Now $(m-1)(n-1) \le 8$. With $m = 2$ this reads $n \le 9$, and coprimality keeps the odd values $3, 5, 7, 9$. With $m = 3$ it reads $n \le 5$, which leaves $4$ and $5$. With $m \ge 4$ the smallest product is already $3 \cdot 4 > 8$. These are the six pairs of part 3. The unknot is not of the form $2 \le m < n$, so it is a seventh element of $\mathcal{G}$.

**What is checked formally and what is cited.** The matrix argument at the end of Step 1, the restriction of the standard form in Step 2, and the bounds and the list of Steps 4 and 5 are checked formally. The topological steps are not: that the intersection form of $F$ is unimodular and is preserved by an embedding, the gluing in Step 2, and the classification of closed surfaces. They are classical and are argued here from the two cited facts. The Seifert genus of a torus knot is taken from [the proposition on positive braids](#meqou-foundations:prop:positive-braid-genus). $\square$
