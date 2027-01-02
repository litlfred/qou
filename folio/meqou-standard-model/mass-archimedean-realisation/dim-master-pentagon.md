*Let $e_{(a,b)}$, $(a,b) \in \mathbb{Z}^2 \setminus \{0\}$, be the standard generators of the
Ding–Iohara–Miki algebra, the quantum toroidal algebra of $\mathfrak{gl}_1$ with generic
parameters $q_1, q_2, q_3$ and $q_1q_2q_3 = 1$. Put*

$$
  T_{(a,b)}(u) \;=\; \exp\Bigl( -\sum_{n \ge 1} \frac{(-u)^n}{n}\, e_{(na,\,nb)} \Bigr).
$$

*Then, as an identity of formal power series in $u$ and $v$,*

$$
  T_{(0,1)}(v)\; T_{(1,0)}(u) \;=\; T_{(1,0)}(u)\; T_{(1,1)}(uv)\; T_{(0,1)}(v) .
$$

The identity was conjectured by Zenkevich \cite[Conj. 1]{zenkevich2023}. Hu proved the
corresponding pentagon in the skein algebra of the punctured torus
\cite[Thm. 2.12]{hu2025-skein-pentagon}, which maps onto the positive part of the elliptic Hall
algebra and carries that pentagon to this one \cite[Rem. 2.13]{hu2025-skein-pentagon}.

**A proof from the relations.** Hu's proof is topological. There is also a short algebraic one. The
relations of the algebra give, for the three rays of the identity,

$$
  T_{(0,1)}(v)\,e_{(1,0)} = \bigl(e_{(1,0)} + v\,e_{(1,1)}\bigr)\,T_{(0,1)}(v), \qquad
  T_{(1,1)}(w)\,e_{(1,0)} = \bigl(e_{(1,0)} + w\,e_{(2,1)}\bigr)\,T_{(1,1)}(w),
$$

$$
  e_{(1,1)}\,T_{(1,0)}(u) = T_{(1,0)}(u)\,\bigl(e_{(1,1)} + u\,e_{(2,1)}\bigr),
$$

while $e_{(1,0)}$ commutes with $T_{(1,0)}$ and $e_{(1,1)}$ with $T_{(1,1)}$. Moving $e_{(1,0)}$ through each side
of the pentagon, one finds that both sides $X$ satisfy

$$
  X\, e_{(1,0)} = \bigl(e_{(1,0)} + v\,e_{(1,1)}\bigr)\, X .
$$

On the right-hand side the two terms with $e_{(2,1)}$ combine, and that is why the factor $T_{(1,1)}(uv)$ has to
be there. So the difference $D$ of the two sides satisfies the same equation. Let $D_b v^b$ be its lowest term in $v$. Then $D_b$
commutes with $e_{(1,0)}$. At $v = 0$ both sides are $T_{(1,0)}(u)$, so $b > 0$. But the part of the
algebra with positive second degree embeds in the shuffle algebra of symmetric rational functions
\cite{schiffmann-vasserot2013}, where the commutator with $e_{(1,0)}$ is, up to sign, multiplication by
$x_1 + \dots + x_b$. This is injective, so $D = 0$.

This argument is proved in Lean, except for the embedding. The Lean theorem has the injectivity as
a hypothesis.

**What it contains.** A homomorphism of algebras carries a pentagon to a pentagon, so every
representation in which the series act gives one. Zenkevich identifies two of them
\cite[§3]{zenkevich2023}. In the vector representation the identity becomes the pentagon of
Faddeev and Kashaev for the [$q$-dilogarithm](#meqou-foundations:def:q-dilogarithm), and in the
Fock representation the five-term relation of Garsia and Mellit for operators on Macdonald
polynomials \cite{garsia-mellit2016}. For the first of these, two variables with
$YX = qXY$, the injectivity is easy to check, and the proof above is complete in Lean: it gives the pentagon of
Faddeev and Kashaev \cite{faddeev-kashaev1994} directly.
