*Volume 1 core:* The general mathematical statement below is promoted to Volume 1 in [the Reeb reflection positivity definition](#meqou-geometry-and-mass:def:reeb-reflection-positivity); this annex entry preserves the original cross-reference target and annex context.

Let $A$ be an algebra with a flow $\varphi_u$, for units $u$ of an ordered commutative ring, with a functional $h$, and with a reflection $a \mapsto a^*$ that reverses products and inverts the flow, $(\varphi_u a)^* = \varphi_{u^{-1}}(a^*)$. An *insertion* $(u, a)$ is the observable $a$ at the point $u$ of the flow. A word of insertions has the value $\varphi_{u_1}(a_1) \cdots \varphi_{u_k}(a_k)$, and its correlation function is $h$ of that value. Let
$$
  \Theta\bigl((u_1, a_1) \cdots (u_k, a_k)\bigr) = (u_k^{-1}, a_k^*) \cdots (u_1^{-1}, a_1^*) .
$$

Fix a set of words, the *half circle*. The functional $h$ has **:defterm[reflection positivity]{#thermal-reflection-positivity}** on the half circle if
$$
  \sum_{l,\, l' \in F} h\bigl(\Theta(l)\, l'\bigr) \ge 0
$$
for every finite list $F$ of words in it.

For $A = \mathcal{O}_q(\mathrm{SU}(2))$ with $q > 1$, its star and its Haar state $h$, the flow is the Reeb flow of the two-sided grading, not the one along the Hopf fibre, and the :refterm[thermal circle]{#meqou-foundations:reeb-thermal-circle} runs over $q^{-2} \le u \le 1$. The half circle consists of the words with $q^{-1} \le u_k \le \dots \le u_1 \le 1$.

The reflection sends weight $n$ to weight $-n$. A rotation of the circle does not: the half turn $Z \mapsto -Z$ is the step $\varphi_{-1}$ of the flow and keeps every weight.
