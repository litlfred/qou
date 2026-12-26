*Part (i).* Suppose $N \ge 120$ and the equation holds with $g = 4$. In every case except $h = 0$ with three branch terms, step 2a of the proof of [the Hurwitz bound](#prop:hurwitz-bound-combinatorial-surface) gives $N \le 12(4 - 1) = 36$, which contradicts $N \ge 120$. So $h = 0$ and $k = 3$. Sort the orders as $p \le q \le r$. As in step 2b of that proof, the equation becomes

$$
  N\,\delta(p,q,r) \;=\; 6\,pqr ,
$$

with $\delta$ as in [the triangle defects](#prop:triangle-signature-defect). The right side is positive, so $\delta > 0$.

- If $(p,q) = (2,3)$, then $\delta = r - 6$ and the identity reads $N(r - 6) = 36r$. Then $r \ge 7$, and $N \ge 120$ gives $120(r - 6) \le 36r$, that is $84r \le 720$, so $r \le 8$. For $r = 7$ the identity gives $N = 252$, and for $r = 8$ it gives $N = 144$.
- Otherwise part (v) of the triangle result gives $pqr \le 20\,\delta$. Multiplying by $N$ gives $N\,pqr \le 20\,N\delta = 120\,pqr$, so $N \le 120$, and hence $N = 120$. The identity then reads $20\,\delta = pqr$, and the equality case of part (v) forces $(p,q,r) = (2,4,5)$.

*Part (ii).* Bring's regular map has $30$ vertices, $60$ edges and $24$ faces, so $V - E + F = -6 = 2 - 2 \cdot 4$; the Lean computes this on the barycentric subdivision, which has the same Euler characteristic. The edge reversal $A$ has order $2$, the vertex rotation $S$ has order $4$, and their product $AS$ has order $5$. So $a \mapsto A$, $b \mapsto S$ respects the three relations and defines a homomorphism from $\Delta^+(2,4,5)$ to $S_5$. It is onto because $S$ and $A$ generate $S_5$. The group $S_5$ has $5! = 120$ elements. Finally, with $N = 120$, $h = 0$ and $m = (2,4,5)$, the two sides of the equation are $8 + 240 = 248$ and $2 + 60 + 90 + 96 = 248$; each $m_i$ is at least $2$ and divides $120$.

*Part (iii).* Let $u$ and $v$ be the images of $a$ and $b$ in an abelian group. Then $u^2 = v^3 = 1$, so $(uv)^6 = u^6 v^6 = 1$, using commutativity. Together with $(uv)^7 = 1$ this gives $uv = 1$, so $v = u^{-1}$. Then $u^{-3} = v^3 = 1$, and $u = (u^2)^2\,u^{-3} = 1$, so $v = 1$ as well. A homomorphism that kills both generators is trivial.
