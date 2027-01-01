First, $\Lambda$ is the grading automorphism. Write $\theta = u\,\partial_u + v\,\partial_v$. From the commutation rules, $\partial_u(uf) = f + q^2 u\,\partial_u f + (q^2-1) v\,\partial_v f$ and $\partial_v(uf) = q\,u\,\partial_v f$, so $u\,\partial_u(uf) + v\,\partial_v(uf) = uf + q^2 u^2\,\partial_u f + (q^2-1)\,uv\,\partial_v f + q\,vu\,\partial_v f$. Since $q\,vu = uv$, this is $uf + q^2\,u\,\theta f$. Hence
$$
  \Lambda(uf) = uf + (q^2-1)\bigl(uf + q^2\,u\,\theta f\bigr) = q^2\,u\bigl(f + (q^2-1)\theta f\bigr) = q^2\,u\,\Lambda f,
$$
and the same computation with $\partial_u(vf) = q\,v\,\partial_u f$, $\partial_v(vf) = f + q^2 v\,\partial_v f$ and $q\,uv = q^2\,vu$ gives $\Lambda(vf) = q^2\,v\,\Lambda f$. The grading automorphism $\sigma$ with $\sigma(u) = q^2u$, $\sigma(v) = q^2v$ obeys the same two rules and $\sigma(1) = 1 = \Lambda(1)$, so $\Lambda = \sigma$ on everything built from $1$ by left multiplication, that is, on all of $\mathcal{O}_q$. In particular $\Lambda(v^a u^b) = q^{2(a+b)}\,v^a u^b$, and likewise $\Lambda^{-1}(v^a u^b) = q^{-2(a+b)}\,v^a u^b$.

Now compare both sides on a monomial of degree $k = a + b$. By [diagonality by degree](#prop:q-laplacian-diagonal-by-degree), $\Delta_q$ scales $v^a u^b$ by $q^{k+1} + q^{-(k+1)}$, so $\Delta_q^2$ scales it by
$$
  \bigl(q^{k+1} + q^{-(k+1)}\bigr)^2 = q^{2k+2} + q^{-2k-2} + 2 = q^2\cdot q^{2k} + q^{-2}\cdot q^{-2k} + 2,
$$
which is the scalar by which $q^2\Lambda + q^{-2}\Lambda^{-1} + 2$ acts. Both sides are linear and the monomials span $\mathcal{O}_q$, so they agree everywhere.
