Let $R$ be a commutative ring and let $U = R^\times \otimes \mathbb{Q}$, written additively, with $\log u \in U$ the element given by a unit $u$. A **weight-two dilogarithm model** over $R$ is a $\mathbb{Q}$-vector space $A$ with

- a bilinear map $U \times U \to A$, the product of two logarithms;
- a linear map $\Delta \colon A \to U \otimes U$, the reduced coproduct, with $\Delta(ab) = a \otimes b + b \otimes a$ for $a, b \in U$;
- an element $\mathrm{Li}_2(z) \in A$ for each unit $z$ such that $1 - z$ is a unit, with $\Delta\, \mathrm{Li}_2(z) = -\log(1 - z) \otimes \log z$.

It is the part of weight two of a commutative Hopf algebra whose part of weight one is $U$. Let $P \subseteq A$ be the span of the products. The antisymmetrised coproduct vanishes on $P$, so it defines the **cobracket** $\delta \colon A/P \to U \otimes U$, with

$$
\delta\bigl(\mathrm{Li}_2(z)\bigr) = \log z \otimes \log(1 - z) - \log(1 - z) \otimes \log z .
$$

The **primitive part** of the model is the space of the linear combinations of the classes of the $\mathrm{Li}_2(z)$ in $A/P$ whose cobracket is zero.

Let $\mathfrak{P}(R)$ be the pre-Bloch group: the abelian group with a generator $\{z\}$ for each unit $z$ such that $1 - z$ is a unit, and with the five-term relations

$$
\{x\} - \{y\} + \left\{\tfrac{y}{x}\right\} - \left\{\tfrac{1 - x^{-1}}{1 - y^{-1}}\right\} + \left\{\tfrac{1 - x}{1 - y}\right\} = 0
$$

for units $x, y$ such that $1 - x$, $1 - y$ and $x - y$ are units \cite{suslin1991}. The model **has only the five-term relations** if there is an injective linear map $\mathfrak{P}(R) \otimes \mathbb{Q} \to A/P$ that sends $\{z\}$ to the class of $\mathrm{Li}_2(z)$.
