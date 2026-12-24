*Let $R$ be a commutative ring, $q \in R^{\times}$ and $[2]_q = q + q^{-1}$. Let $V = R^2$ be the two-dimensional module of $\mathcal{U}_q(\mathfrak{sl}_2)$: $E e_1 = e_0$, $F e_0 = e_1$, $E e_0 = F e_1 = 0$, $K = \mathrm{diag}(q, q^{-1})$. Let $V \otimes V$ carry the coproduct $\Delta E = E \otimes 1 + K \otimes E$, $\Delta F = F \otimes K^{-1} + 1 \otimes F$, $\Delta K = K \otimes K$. Write $c = e_0 \otimes e_1 - q\, e_1 \otimes e_0$, and let $\cap \colon V \otimes V \to R$ be the form with $\cap(e_1 \otimes e_0) = 1$, $\cap(e_0 \otimes e_1) = -q^{-1}$ and $\cap(e_i \otimes e_i) = 0$. Then:*

1. *$\cap$ and $c$ are invariant, and $\cap(c) = -[2]_q$.*
2. *Suppose $[2]_q$ is not a zero divisor in $R$. A linear map $B$ of $V \otimes V$ commutes with $E$ and $F$ exactly when $B = a + d\,U$ with $a, d \in R$, where $U(x) = -\cap(x)\,c$ is the Temperley–Lieb generator. The only such $B$ that is $q$ on $e_0 \otimes e_0$ and $-q^{-1}$ on $c$ is Jimbo's braiding $\check{R}(q) = q - U$: $e_i \otimes e_i \mapsto q\, e_i \otimes e_i$, $e_1 \otimes e_0 \mapsto e_0 \otimes e_1$, $e_0 \otimes e_1 \mapsto e_1 \otimes e_0 + (q - q^{-1})\, e_0 \otimes e_1$.*
3. *$V \otimes V = Rc \oplus \ker \cap$ exactly when $[2]_q$ is a unit.*
4. *$\ker \cap$ is isomorphic, as a $\mathcal{U}_q(\mathfrak{sl}_2)$-module, to the traceless $2 \times 2$ matrices $\mathfrak{sl}_2(R)$ with the quantum adjoint action*
$$
E \cdot Y = E Y - K Y E K^{-1}, \qquad F \cdot Y = F Y K - Y K F, \qquad K \cdot Y = K Y K^{-1} .
$$
*In particular it is free of rank $3$. At $q = 1$ the action of $E$ and $F$ is the commutator.*

*Proof.* Write a vector of $V \otimes V$ as a matrix $X = (X_{ij})$, the coefficient of $e_i \otimes e_j$. Then

$$
E X = \begin{pmatrix} X_{10} + q X_{01} & X_{11} \\ q^{-1} X_{11} & 0 \end{pmatrix}, \qquad
F X = \begin{pmatrix} 0 & X_{00} \\ q^{-1} X_{00} & q X_{01} + X_{10} \end{pmatrix}, \qquad
\cap(X) = X_{10} - q^{-1} X_{01} .
$$

**Item 1.** For $c$ we have $X_{01} = 1$ and $X_{10} = -q$, so $Ec = Fc = 0$ and $\cap(c) = -q - q^{-1}$. Both $EX$ and $FX$ have their $(1,0)$ entry equal to $q^{-1}$ times their $(0,1)$ entry, so $\cap(EX) = \cap(FX) = 0$.

**Item 2.** Every $a + dU$ commutes with $E$ and $F$, by item 1. Conversely let $B$ commute with them. The idea is that $B$ is determined on the ladder $e_0 \otimes e_0,\ F(e_0 \otimes e_0),\ F^2(e_0 \otimes e_0)$ by its value at the top, and on $c$ separately; the factor $[2]_q$ appears because the ladder and $c$ together span only a submodule in which $[2]_q$ is not yet divided out.

Let $v = e_0 \otimes e_0$. Since $Ev = 0$, also $E(Bv) = 0$, so $Bv = a v + b c$ for some $a, b \in R$. Now $EFv = [2]_q v$ and $Fc = 0$, so applying $EF$ to $Bv$ gives $[2]_q a v$, while $B(EFv) = [2]_q(av + bc)$. Hence $[2]_q b = 0$ and $b = 0$. So $B(Fv) = aFv$, and from $F^2 v = [2]_q\, e_1 \otimes e_1$ also $B(e_1 \otimes e_1) = a\, e_1 \otimes e_1$, after cancelling $[2]_q$. The vectors killed by $E$ and $F$ are the multiples of $c$, so $Bc = \gamma c$ with $\gamma \in R$. Finally let $w = e_0 \otimes e_1$. Then $[2]_q w = q^{-1} c + q F v$, so

$$
[2]_q\,(Bw - a w) = q^{-1}(\gamma - a)\, c .
$$

The $(0,1)$ entry of $c$ is $1$, so $q^{-1}(\gamma - a) = [2]_q\, d_0$, where $d_0$ is the $(0,1)$ entry of $Bw - aw$, and cancelling $[2]_q$ gives $Bw = aw + d_0 c$. Since $e_1 \otimes e_0 = q^{-1}(w - c)$, the map $B$ is now known on a basis, and it agrees with $a + q d_0\, U$ there.

If $B = a + dU$ is $q$ on $v$, then $a = q$. Since $Uc = [2]_q c$, the value $-q^{-1}$ on $c$ gives $q + d[2]_q = -q^{-1}$, so $(d + 1)[2]_q = 0$ and $d = -1$. Expanding $q - U$ in the basis gives the formula for $\check{R}(q)$.

**Item 3.** If $V \otimes V = Rc \oplus \ker\cap$, write $e_1 \otimes e_0 = tc + z$ with $\cap(z) = 0$ and apply $\cap$: $1 = -t[2]_q$. Conversely, if $[2]_q$ is a unit, then $x = -[2]_q^{-1}\cap(x)\,c + z$ with $\cap(z) = 0$, and $tc \in \ker\cap$ forces $t[2]_q = 0$, so $t = 0$.

**Item 4.** Contract the second factor with the form: $Y = XM$ with $M = \begin{pmatrix} 0 & 1 \\ -q^{-1} & 0\end{pmatrix}$, which is invertible. Then $\mathrm{tr}\,Y = X_{10} - q^{-1}X_{01} = \cap(X)$, so $\ker\cap$ goes to the traceless matrices. In matrix form $EX = E X + K X E^{\mathsf T}$, and $M^{-1} E^{\mathsf T} M = -qE = -E K^{-1}$, so $E$ acts on $Y$ by $EY - KYEK^{-1}$. In the same way $M^{-1}K^{-1}M = K$ and $M^{-1}F^{\mathsf T}M = -q^{-1}F = -KF$ give the action of $F$, and $M^{-1}KM = K^{-1}$ that of $K$. A traceless matrix is given by its entries $Y_{00}, Y_{01}, Y_{10}$. $\square$

The three formulas in item 4 are one rule, $a \cdot Y = \sum a_{(1)}\, Y\, S^{-1}(a_{(2)})$ with $S$ the antipode. For the finite-dimensional modules over a field see \cite{kassel1995}. If the two basis vectors are interchanged, the form $\cap$ becomes the pairing $\begin{pmatrix} 0 & 1 \\ -q^{-1} & 0\end{pmatrix}$ of [the circuit laws below](#prop:suq2-kirchhoff-gyrator-right-hand-rule).
