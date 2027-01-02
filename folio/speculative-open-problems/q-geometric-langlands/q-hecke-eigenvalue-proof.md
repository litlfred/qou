Two eigenvalues for the same functor give an isomorphism $M^{n_j} \simeq M^{n'_j}$. Since the endomorphisms of $M$ are scalars, this isomorphism is a matrix over $R$, and all the equations between maps of powers of $M$ become equations between matrices.

**Maps between powers of $M$.** A map $M^m \to M^n$ is determined by its $mn$ components $M \to M$, and every choice of components occurs. Each component is $a \cdot \mathrm{id}_M$ for exactly one $a \in R$. So the maps $M^m \to M^n$ are in bijection with the matrices of size $n \times m$ over $R$. The composite of two maps corresponds to the product of the matrices, and the identity corresponds to the identity matrix.

**The change of basis.** Let $U_j$ be the matrix of $e'_j \circ e_j^{-1} \colon M^{n_j} \to M^{n'_j}$, and $W_j$ that of $e_j \circ e_j'^{-1}$. The two maps are inverse to each other, so $W_j U_j = 1$ and $U_j W_j = 1$.

**Compatibility.** Let $f \colon i \to j$. By assumption $e_j \circ N(f) \circ e_i^{-1}$ has the matrix $A(f)$ and $e'_j \circ N(f) \circ e_i'^{-1}$ has the matrix $A'(f)$. Then

$$
  (e'_j e_j^{-1})\,(e_j N(f) e_i^{-1}) = e'_j N(f) e_i^{-1} = (e'_j N(f) e_i'^{-1})\,(e'_i e_i^{-1}),
$$

which reads $U_j A(f) = A'(f) U_i$. $\square$
