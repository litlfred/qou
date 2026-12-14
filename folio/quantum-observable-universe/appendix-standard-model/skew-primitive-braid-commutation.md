**Proposition.** *Let $\mathbf{C}$ be a monoidal preadditive category, $X$ an object and $c\colon X\otimes X\to X\otimes X$ a crossing. Write $X^{\otimes n}$ for the right-nested tensor power and $\sigma_i$ for $c$ placed on strands $i, i+1$ of $X^{\otimes(n+2)}$ (strands numbered from $0$, so $0\le i\le n$). Let $P, l, r\colon X\to X$, and define the iterated coproduct of the skew-primitive $P$, with $\Delta P = P\otimes r + l\otimes P$, by*

$$
  X^{\otimes 0} = \mathbb{1}, \qquad \Delta^{(0)}P = 0, \qquad \Delta^{(m+1)}P = P\otimes r^{\otimes m} + l\otimes \Delta^{(m)}P ,
$$

*so that $\Delta^{(1)}P = P$ up to the unitor and $\Delta^{(2)}P = \Delta P$.*

*If $c$ commutes with $\Delta P$, with $l\otimes l$ and with $r\otimes r$, then every $\sigma_i$ commutes with $\Delta^{(n+2)}P$, for every $n$. If $\mathbf{C}$ is braided and $c$ is the braiding $\beta_{X,X}$, the conditions on $l\otimes l$ and $r\otimes r$ hold automatically, so only $\Delta P$ needs checking.*

*Proof.* The argument is an induction on the position $i$ of the crossing.

First the grouplikes. If $c$ commutes with $g\otimes g$, then $\sigma_i$ commutes with $g^{\otimes(n+2)}$. At $i = 0$, the associator turns $g^{\otimes(n+2)}$ into $(g\otimes g)\otimes g^{\otimes n}$, and $c\otimes 1$ commutes with that because $c$ commutes with the first factor. At $i+1$, $\sigma_{i+1} = 1\otimes\sigma_i$ and $g^{\otimes(n+3)} = g\otimes g^{\otimes(n+2)}$, so the interchange law reduces the claim to the case $i$.

Now $P$. At $i = 0$, expand two steps of the recursion and reassociate:

$$
  \Delta^{(n+2)}P = (\Delta P)\otimes r^{\otimes n} + (l\otimes l)\otimes \Delta^{(n)}P .
$$

This is only reassociation: the outer two strands carry the two-strand coproduct, or the grouplike $l\otimes l$. The crossing $c\otimes 1$ commutes with both terms by hypothesis. At $i+1$, $\Delta^{(n+3)}P = P\otimes r^{\otimes(n+2)} + l\otimes\Delta^{(n+2)}P$. The generator $1\otimes\sigma_i$ commutes with the first term by the grouplike case for $r$, and with the second by the induction hypothesis.

In the braided case, naturality of the braiding gives $\beta_{X,X}\circ(f\otimes f) = (f\otimes f)\circ\beta_{X,X}$ for every $f$, which is the grouplike condition. $\square$

**Remark.** Jimbo's generators of $U_q(\mathfrak{sl}_3)$ are skew-primitive: $E_i$ with $(l, r) = (K_i, 1)$, $F_i$ with $(1, K_i^{-1})$, and the grouplike $K_i$ with $(0, K_i)$ \cite{jimbo1986}. So the proposition reduces the action on $n$ strands to the two-strand check, which is [the three-strand colour action](#prop:sm-colour-three-strand-action) at $n = 3$. This is the half of quantum Schur–Weyl duality that says the $U_q$ action commutes with the Hecke action \cite{kassel1995}. The other half, that each action generates the commutant of the other, is not proved here.
