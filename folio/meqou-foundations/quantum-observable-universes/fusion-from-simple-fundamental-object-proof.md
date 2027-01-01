An endomorphism of $V_0 \otimes V_0$ can be slid along two strands past a third strand that crosses over them, or under them. After transcription this is a system of linear equations for a $4 \times 4$ matrix. The third strand can enter and leave in the states $e_0$ and $e_1$, and these states act like the torus, a raising operator and a lowering operator of the quantum group. That is enough to leave only the identity and $E$.

**Step 1: the equations.** The braiding of $V_0 \otimes V_0$ with $V_0$ is natural, so $\beta_{V_0 \otimes V_0, V_0} \circ (f \otimes \mathrm{id}) = (\mathrm{id} \otimes f) \circ \beta_{V_0 \otimes V_0, V_0}$. By the hexagon axiom the third strand passes the second and then the first: $\beta_{V_0 \otimes V_0, V_0} = (\beta_{V_0, V_0} \otimes \mathrm{id}) \circ (\mathrm{id} \otimes \beta_{V_0, V_0})$. Apply $\tau$, which is monoidal, and cancel the unit $r^2$. With $\Phi = \tau(f)$ and $B = (c_q \otimes \mathrm{id})(\mathrm{id} \otimes c_q)$ on $V^{\otimes 3}$ one gets
$$
  B\,(\Phi \otimes \mathrm{id}) = (\mathrm{id} \otimes \Phi)\,B . \tag{1}
$$
The inverse braiding $\beta_{V_0, V_0 \otimes V_0}^{-1}$ is natural too, so the same equation holds for the inverse crossing:
$$
  B'\,(\Phi \otimes \mathrm{id}) = (\mathrm{id} \otimes \Phi)\,B', \qquad B' = (c_q^{-1} \otimes \mathrm{id})(\mathrm{id} \otimes c_q^{-1}), \quad c_q^{-1} = c_q - (q - q^{-1}) . \tag{2}
$$

**Step 2: every solution is a combination of $\mathrm{id}$ and $E$.** Write $\Phi(ab, cd)$ for the coefficient of $e_a \otimes e_b$ in $\Phi(e_c \otimes e_d)$.

*Weights.* Compare in (1) the coefficients where the third strand enters and leaves in the state $e_0$. There $B$ multiplies $e_a \otimes e_b$ by a power of $q$ that depends only on $a + b$: it is $q^2$, $q$, $1$ for $a + b = 0, 1, 2$. So an entry $\Phi(ab, cd)$ with $a + b \neq c + d$ is killed by $q - 1$ or by $q^2 - 1$. Neither is a zero divisor, since $q - 1$ divides $q^2 - 1$, and the entry is $0$.

*The raising and the lowering operator.* Six entries remain. Compare in (1) the coefficients where the third strand enters in the state $e_0$ and leaves in the state $e_1$. All of them have the factor $q - q^{-1}$, which is not a zero divisor. What is left is
$$
\begin{aligned}
  \Phi(00,00) &= \Phi(01,01) + q\,\Phi(10,01), & q\,\Phi(00,00) &= \Phi(01,10) + q\,\Phi(10,10),\\
  \Phi(11,11) &= \Phi(01,01) + q\,\Phi(01,10), & q\,\Phi(11,11) &= \Phi(10,01) + q\,\Phi(10,10).
\end{aligned}
$$
In (2) the third strand enters in the state $e_1$ and leaves in the state $e_0$. The coefficient of $e_0 \otimes e_1$ in the image of $e_0 \otimes e_0$ has the same factor $q - q^{-1}$, up to a unit, and leaves
$$
  \Phi(00,00) = \Phi(01,01) + q\,\Phi(01,10) .
$$
Compare this with the first equation of the first column: $\Phi(10,01) = \Phi(01,10)$. Then the second equation of that column gives $\Phi(11,11) = \Phi(00,00)$. Put $s = \Phi(00,00)$ and $t = -q\,\Phi(10,01)$. The equations then read
$$
  \Phi(01,01) = s + t, \qquad \Phi(10,10) = s + q^{-2} t, \qquad \Phi(01,10) = \Phi(10,01) = -q^{-1} t ,
$$
and these are the entries of $s \cdot \mathrm{id} + t E$. The pair is unique: $s$ is the entry at $(00,00)$ and $s + t$ is the entry at $(01,01)$. This proves item 1.

**Step 3: the coaction.** Let $u$ be the matrix of generators of $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2))$. Its relations say that $e_i \otimes e_j \mapsto \sum e_k \otimes e_l \otimes u_{ki}u_{lj}$ fixes $v$, and that the linear form $\epsilon_v$ with values $0, 1, -q^{-1}, 0$ is invariant. Since $E = v\,\epsilon_v$, the map $E$ commutes with the coaction, and so does $s \cdot \mathrm{id} + tE$. A homomorphism $\mathcal{O}_{q^{-1}}(\mathrm{SU}(2)) \to H$ keeps the relations. This proves item 2.

**Step 4: the algebra.** Let $e = \eta \circ \epsilon$, so that $e^2 = \delta e$, and write $\tau(e) = s \cdot \mathrm{id} + tE$ by item 1. One shows that $s = 0$. The map $\tau(e)$ passes through $\tau(\emptystrand) \cong R$. So its matrix is a column times a row, and all its $2 \times 2$ minors vanish. The minor in rows and columns $00, 11$ is $s^2$, and the minor in rows and columns $00, 01$ is $s(s + t)$, so $s^2 = st = 0$. The row times the column is $\tau(\epsilon) \circ \tau(\eta) = \delta$, and it is also the trace of the matrix:
$$
  \delta = 4s + t\,(1 + q^{-2}).
$$
Multiply by $s$ to get $s\delta = 0$. Since $\delta$ is a unit, $s = 0$. Then $\delta = t\,(1 + q^{-2})$, so $t$ is a unit too.

Now $E = t^{-1}\tau(e)$. By item 1 and the injectivity of $\tau$, every $f$ is $x \cdot \mathrm{id} + y\,e$ for exactly one pair $(x, y)$. The element $p = \delta^{-1} e$ satisfies $p^2 = p$, so $\operatorname{End}_{\mathbf{C}}(V_0 \otimes V_0) = R\,p \oplus R\,(1 - p) \cong R \times R$, and $e = \delta p$ corresponds to $(\delta, 0)$. This proves item 3.
