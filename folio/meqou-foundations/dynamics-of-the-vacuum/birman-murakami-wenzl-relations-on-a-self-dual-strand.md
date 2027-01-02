Let $K$ be a commutative ring and $V$ an object of a braided monoidal category that is linear over $K$, with a $K$-bilinear tensor product. Let $V$ be its own dual: there are a cap $\mathrm{ev} \colon V \otimes V \to \emptystrand$ and a cup $\mathrm{coev} \colon \emptystrand \to V \otimes V$ that satisfy both [snake identities](#def:snake-identity), with $V^\vee = V$. Put $e = \mathrm{coev} \circ \mathrm{ev}$ and let $\beta$ be the braiding of $V$ with itself. Suppose that there are a unit $r \in K$ and $z, \delta \in K$ with
$$
  \beta \circ \mathrm{coev} = r\,\mathrm{coev} , \qquad
  \mathrm{ev} \circ \mathrm{coev} = \delta\,\mathrm{id} , \qquad
  \beta - \beta^{-1} = z\,(1 - e) .
$$
For $1 \le i \le n - 1$ let $\beta_i$ and $e_i$ act by $\beta$ and $e$ on the strands $i$ and $i + 1$ of $V^{\otimes n}$.

*Then for every $n$ the following relations hold, where $i$ and $j$ are neighbours, $\lvert i - j\rvert = 1$, in all but the first line:*
$$
\begin{gathered}
  \beta_i, e_i \ \text{commute with}\ \beta_j, e_j \quad \text{for } \lvert i - j\rvert \ge 2 , \\
  \beta_i \beta_j \beta_i = \beta_j \beta_i \beta_j , \qquad \beta_i^2 = 1 + z\,\beta_i - z r\,e_i , \\
  e_i^2 = \delta\,e_i , \qquad e_i e_j e_i = e_i , \qquad \beta_i e_i = e_i \beta_i = r\,e_i , \\
  \beta_i \beta_j e_i = e_j e_i , \qquad e_i \beta_j \beta_i = e_i e_j , \qquad e_i \beta_j e_i = r^{-1} e_i .
\end{gathered}
$$
*So $V^{\otimes n}$ is a module over [the Birman–Murakami–Wenzl algebra](#def:hecke-curvature-2-cocycle) with the parameters $z$, $r$, $r' = r^{-1}$, $\delta$.*

The relations between the $e_i$ alone are those of Temperley and Lieb, which are on [an earlier page](#prop:tl-relations-from-self-dual-strand) for three strands. Here the crossing is added. The three numbers are not independent: applying the third assumption to the cup gives $(r - r^{-1})\,\mathrm{coev} = z\,(1 - \delta)\,\mathrm{coev}$, so $r - r^{-1} = z\,(1 - \delta)$ if the cup is not killed by a non-zero scalar.

*Two examples.*

- Let $\beta = A + A^{-1} e$ with a unit $A$ and $\delta = -(A^2 + A^{-2})$, the crossing of Kauffman. Then the assumptions hold with $z = A - A^{-1}$ and $r = -A^{-3}$. So whenever the braiding has this form, the action of the Temperley–Lieb algebra on $V^{\otimes n}$ extends to one of the Birman–Murakami–Wenzl algebra, with the same $e_i$.
- If $\beta^2 = 1$, we can take $z = 0$. Let $K$ be an integral domain and let the cup not be killed by a non-zero scalar. Then $r = \pm 1$, and the operators $r\beta_i$ and $e_i$ satisfy the relations of the Brauer algebra. For the vector representation of an orthogonal group $r = 1$, and for a symplectic group $r = -1$.

The algebra was found by Birman and Wenzl \cite{birmanwenzl1989} and by Murakami \cite{murakami1987}, from the two-variable link polynomial of Kauffman. That it acts on tensor powers in this way is known; for quantum groups of types $B$, $C$ and $D$ see Turaev \cite{turaev1988} and Wenzl \cite{wenzl1990}.
