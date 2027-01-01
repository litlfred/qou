*For each sector $s$ fix a hereditary relation* apart *between disjoint clusters of bodies, and take [cell terms and connected clusters](#meqou-standard-model:def:cell-term) as defined there.*

1. *The addresses. Let $O = \sum_s O_s$ be a finite sum over sectors $s$ in which each $O_s$ is separable for its own relation: it vanishes on the empty cluster and adds up over clusters that are apart for $s$. Then for every finite set $X$ of bodies*
$$
  O(X) \;=\; \sum_s \;\sum_{\substack{S \subseteq X \\ S \text{ connected for } s}} \varphi_{O_s}(S),
$$
*and $\varphi_{O_s}(S) = 0$ when $S$ is not connected for $s$. If a family $\psi_s(S)$ satisfies $\sum_{S \subseteq X} \psi_s(S) = O_s(X)$ for all $s$ and $X$, then $\psi_s(S) = \varphi_{O_s}(S)$ for all $s$ and $S$.*
2. *The square of a charge. Let $y_i$ be elements of a commutative ring, one for each body, and let $O(X) = \bigl(\sum_{i \in X} y_i\bigr)^2$. Then $\varphi_O(\{i, j\}) = 2 y_i y_j$ for $i \ne j$, and $\varphi_O(S) = 0$ for every cluster $S$ of three or more bodies.*

So a complete formula has one term for each sector and each connected cluster. A term that is left out has an address, and it can be left out only by showing that its value is zero or by bounding it. The premise is that the observable is such a sum, and the independence of the strands does not supply it. A readout that multiplies the factors of [a pair](#prop:sm-pair-terms), such as a trace, produces products of terms of different sectors until it is read additively. Item 2 is a case where the list is short: an energy proportional to the square of a total charge stops at pairs. Such an energy acts at any distance, so for it no two charged bodies are apart. This is why each sector has its own relation. An energy with a short range may use a relation in which distant bodies are apart.
