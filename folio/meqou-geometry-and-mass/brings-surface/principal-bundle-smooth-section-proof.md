A continuous section is made smooth in one small region after another. In a small region the section is a map into $G$, and a chart of $G$ turns it into a map into a vector space, where smoothing is easy. The change has to be small, so that the section stays in the chart during the next steps, and it must not spoil the smoothness already obtained.

**Sections as maps into $G$.** Let $s$ be a continuous section. Every other continuous section is $x \mapsto g(x) \cdot s(x)$ for a continuous $g : M \to G$. Over a neighbourhood $V$ with a local section $\sigma$ as in the definition, put $k(x) = \kappa(s(x))$. Then $g(x) \cdot s(x) = g(x) k(x) \cdot \sigma(x)$, and $\kappa(g(x) \cdot s(x)) = g(x) k(x)$. So the section $g \cdot s$ is $C^n$ at a point of $V$ exactly when $g k$ is $C^n$ there. The task is to find a continuous $g$ for which all these local conditions hold. It is built in steps, and within a compact set each step multiplies $g$ by a factor close to $1$.

**One step.** Let $x_0 \in V$ and let $\varphi$ be a chart of $G$ at $1$. Choose neighbourhoods $N_0$ and $W$ of $1$ with $N_0 W$ inside the domain of $\varphi$, and a smooth function $b : M \to [0, 1]$ that is $1$ near $x_0$ and whose support $C$ is compact, lies in $V$, and satisfies $k(x) k(x_0)^{-1} \in W$ for $x \in C$. Let $g$ be continuous with values in $N_0$. Then
$$
h(x) = \varphi\bigl(g(x) k(x) k(x_0)^{-1}\bigr)
$$
is defined and continuous on $C$. By a partition of unity there is a smooth map $f$ from $M$ to the model space of $G$ that is as close to $h$ on $C$ as wanted. Replace $g k$ on $C$ by
$$
\varphi^{-1}\bigl(h + b\,(f - h)\bigr)\, k(x_0)
$$
and leave it unchanged elsewhere. This defines a new continuous map $g'$. It has three properties.

- Where $b = 1$, the new $g' k$ is $\varphi^{-1}(f)\, k(x_0)$, which is $C^n$. So the condition holds near $x_0$.
- Where $g k$ was $C^n$, so is $h$, and so is $g' k$. Nothing already achieved is lost.
- The set $h(C)$ is compact, so $g' g^{-1}$ is uniformly as close to $1$ as wanted once $f$ is close enough to $h$.

The region where $b = 1$ depends on $x_0$ and not on $g$. The only demand on $g$ is that its values lie in $N_0$.

**A compact set.** Let $K$ be compact and $O \supseteq K$ open. Finitely many of the regions above cover $K$, with supports inside $O$. Choose the tolerances backwards, from the last step to the first, so that before each step the values of $g$ lie in the neighbourhood $N_0$ that the step needs. Take $s$ to be the section to be improved, and start from $g = 1$. The steps give a continuous $g$ that is $1$ outside $O$, meets the condition at every point of $K$, and keeps it wherever it held at the start. The section $g \cdot s$ is the section $s$ of the next stage.

**All of $M$.** Write $M$ as an increasing union of compact sets $K_0 \subseteq K_1 \subseteq \dots$, each in the interior of the next. First treat $K_1$. If after some steps the section is $C^n$ at the points of $K_{j+1}$, treat the compact set $K_{j+2} \setminus \mathrm{int}\, K_{j+1}$ inside the open set $M \setminus K_j$. The new section is $C^n$ at the points of $K_{j+2}$ and agrees with the previous one on $K_j$. So near each point the sequence of sections is eventually constant, and its limit is a $C^n$ section. This proves part 1.

**Part 2.** The map $(x, g) \mapsto g \cdot s(x)$ is $C^n$ because the action and $s$ are. Its inverse sends $p$ to $(\pi(p), t(p))$, where $t(p) \in G$ is the element with $t(p) \cdot s(\pi(p)) = p$. This element exists because $G$ acts transitively on the fibres, and it is unique because the action is free. Near a given point $t(p) = \kappa(p)\, \kappa(s(\pi(p)))^{-1}$, which is $C^n$. $\square$
