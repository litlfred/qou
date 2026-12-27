*Part (i).* Suppose $N \ge 120$ and the equation holds with $g = 4$. In every case except $h = 0$ with three branch terms, step 2a of the proof of [the Hurwitz bound](#prop:hurwitz-bound-combinatorial-surface) gives $N \le 12(4 - 1) = 36$, which contradicts $N \ge 120$. So $h = 0$ and $k = 3$. Sort the orders as $p \le q \le r$. As in step 2b of that proof, the equation becomes

$$
  N\,\delta(p,q,r) \;=\; 6\,pqr ,
$$

with $\delta$ as in [the triangle defects](#prop:triangle-signature-defect). The right side is positive, so $\delta > 0$.

- If $(p,q) = (2,3)$, then $\delta = r - 6$ and the identity reads $N(r - 6) = 36r$. Then $r \ge 7$, and $N \ge 120$ gives $120(r - 6) \le 36r$, that is $84r \le 720$, so $r \le 8$. For $r = 7$ the identity gives $N = 252$, and for $r = 8$ it gives $N = 144$.
- Otherwise part (v) of the triangle result gives $pqr \le 20\,\delta$. Multiplying by $N$ gives $N\,pqr \le 20\,N\delta = 120\,pqr$, so $N \le 120$, and hence $N = 120$. The identity then reads $20\,\delta = pqr$, and the equality case of part (v) forces $(p,q,r) = (2,4,5)$.

*Part (ii).* Bring's regular map has $30$ vertices, $60$ edges and $24$ faces, so $V - E + F = -6 = 2 - 2 \cdot 4$; the Lean computes this on the barycentric subdivision, which has the same Euler characteristic. The edge reversal $A$ has order $2$, the vertex rotation $S$ has order $4$, and their product $AS$ has order $5$. So $a \mapsto A$, $b \mapsto S$ respects the three relations and defines a homomorphism from $\Delta^+(2,4,5)$ to $S_5$. It is onto because $S$ and $A$ generate $S_5$. The group $S_5$ has $5! = 120$ elements. Finally, with $N = 120$, $h = 0$ and $m = (2,4,5)$, the two sides of the equation are $8 + 240 = 248$ and $2 + 60 + 90 + 96 = 248$; each $m_i$ is at least $2$ and divides $120$.

*Part (iii).* Let $u$ and $v$ be the images of $a$ and $b$ in an abelian group. Then $u^2 = v^3 = 1$, so $(uv)^6 = u^6 v^6 = 1$, using commutativity. Together with $(uv)^7 = 1$ this gives $uv = 1$, so $v = u^{-1}$. Then $u^{-3} = v^3 = 1$, and $u = (u^2)^2\,u^{-3} = 1$, so $v = 1$ as well. A homomorphism that kills both generators is trivial.

*The largest group.* Let a group $G$ of biholomorphic maps act on a compact Riemann surface $X$ of genus $4$. By Hurwitz's bound $G$ is finite. Its order, the genus $h$ of $X/G$ and the orders of the stabilisers over the branch points are branching data in genus $4$, by the Riemann–Hurwitz formula. If $|G| > 120$, part (i) leaves two cases. In both one uses the formula for a subgroup $N$ of $G$ with quotient of genus $h'$,

$$
  6 \;=\; |N|\,(2h' - 2) + \sum_{x \in X} \bigl(|N_x| - 1\bigr) \;\ge\; -2\,|N| + \sum_{x \in X} \bigl(|N_x| - 1\bigr),
$$

where $N_x$ is the stabiliser of $x$. A normal subgroup of $G$ that contains too many stabilisers violates it.

- *Order $252$, indices $2, 3, 7$.* There are $36$ points with a stabiliser of order $7$, a Sylow $7$-subgroup, and $126$ with one of order $2$. The number of Sylow $7$-subgroups is $1$ or $36$. If it were $1$, this subgroup would fix all $36$ points, and the formula for it would read $6 = 7(2h' - 2) + 36 \cdot 6$, which is impossible. So there are $36$, a Sylow $7$-subgroup is its own normaliser, and by Burnside's transfer theorem it has a normal complement $N$ of order $36$. As $G/N$ has odd order, $N$ contains the stabilisers of order $2$. Then $126 \le 6 + 72$, a contradiction.
- *Order $144$, indices $2, 3, 8$.* There are $72$, $48$ and $18$ points with stabilisers of order $2$, $3$ and $8$. The number of Sylow $3$-subgroups is $1$, $4$ or $16$. If it is $1$, this subgroup, of order $9$, contains the $48$ stabilisers of order $3$, and $48 \cdot 2 \le 6 + 18$ is false. If it is $16$, a Sylow $3$-subgroup is its own normaliser and abelian, so it has a normal complement of order $16$, which contains the stabilisers of order $2$ and $8$, and $72 + 18 \cdot 7 \le 6 + 32$ is false. If it is $4$, then $G$ permutes the four subgroups. An element of $3$-power order in the kernel normalises each of them, so it lies in all four. The image in $S_4$ has order divisible by $3$, because a Sylow $3$-subgroup normalises no other one, and not by $9$. So these elements form a normal subgroup $\langle c \rangle$ of order $3$. Let $\tau$ generate a stabiliser of order $8$. It sends $c$ to $c$ or $c^{-1}$, so $\sigma = \tau^2$ commutes with $c$. No stabiliser has order divisible by $6$, so $c$ moves every fixed point of $\sigma$ and of $\sigma^2$, and the numbers $a$ and $b$ of these points are divisible by $3$. As $\tau$ has a fixed point, $a \ge 1$, so $3 \le a \le b$. The formula for $\langle \sigma \rangle$ gives $14 = 8h' + 2a + b$. So $h' = 1$, as $14 - 8h'$ is divisible by $3$ and not negative, and then $6 = 2a + b \ge 9$, a contradiction.

So $|G| \le 120$. The group $S_5$ acts faithfully on Bring's surface by permuting the coordinates, so it is the whole group there. Conversely, that a surface with $120$ biholomorphic maps is Bring's surface is proved in Lean: an element of order $5$ makes it a cyclic cover of the sphere with four branch points in symmetric position.
