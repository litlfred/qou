**Proof.** Smoothness is a Jacobian computation, and it reduces to a fact about Vandermonde determinants: the three power sums can fail to be transverse only at a point whose coordinates take at most two values, and the equations rule such points out.

By the Jacobian criterion, $\mathcal{S}=\{p_1=p_2=p_3=0\}\subset\mathbb{P}^4$ is a smooth curve at a point $x\neq0$ as soon as the $3\times5$ Jacobian $\partial(p_1,p_2,p_3)/\partial(x_0,\dots,x_4)$ has rank $3$ there. Its columns are $(1,2x_i,3x_i^2)^{\mathsf T}$, so the minor on columns $i,j,k$ is $6$ times a Vandermonde determinant,
$$
  \det J_{ijk}(x)=6\,(x_j-x_i)(x_k-x_i)(x_k-x_j).
$$
Rank $3$ fails only if every such minor vanishes, that is, if among any three coordinates two are equal, so that the coordinates take at most two distinct values $a$ and $b$. Then $(x_r-a)(x_r-b)=0$ for every $r$, and summing over $r$ gives $p_2-(a+b)p_1+5ab=0$, hence $ab=0$ on $\mathcal{S}$. Say $a=0$: the coordinates are $0$ or $b$, and $p_1=m\,b=0$ with $m$ the number of coordinates equal to $b$, so $b=0$ or $m=0$. Either way $x=0$, which is not a point of $\mathbb{P}^4$. So the Jacobian has rank $3$ everywhere on $\mathcal{S}$, the three hypersurfaces meet transversally, and $\mathcal{S}$ is smooth. (The equation $p_3=0$ is not needed for this step.) $\square$
