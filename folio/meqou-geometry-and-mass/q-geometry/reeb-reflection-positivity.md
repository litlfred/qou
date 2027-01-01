Let $A$ be an algebra equipped with a flow $\varphi_u$ indexed by units $u$ of a linearly ordered commutative ring, an additive functional $h$, and a product-reversing reflection $a \mapsto a^*$ that inverts the flow: $(\varphi_u a)^* = \varphi_{u^{-1}}(a^*)$. An *insertion* $(u, a)$ evaluates the observable $a$ at the parameter $u$; a word of insertions $(u_1, a_1)\cdots(u_k, a_k)$ has value $\varphi_{u_1}(a_1)\cdots\varphi_{u_k}(a_k)$, with correlation value given by $h$. Define the word reflection
$$
  \Theta\bigl((u_1, a_1)\cdots(u_k, a_k)\bigr) \;=\; (u_k^{-1}, a_k^*)\cdots(u_1^{-1}, a_1^*).
$$

For a fixed collection of admissible words (the *half circle*), the functional $h$ satisfies **:defterm[Reeb reflection positivity]{#reeb-reflection-positivity}** on that half circle \cite{osterwalder1973,osterwalder1975} if
$$
  \sum_{l,\, l' \in F} h\bigl(\Theta(l)\, l'\bigr) \;\ge\; 0
$$
for every finite list $F$ of admissible words. Whenever the half circle contains at least one point $u$ admitting every insertion $(u, a)$, reflection positivity is equivalent to $h(x^* x) \ge 0$ for every $x \in A$.

For $A = \mathcal{O}_q(\mathrm{SU}(2))$ ($q > 1$) with its star involution and Haar state $h$, $\varphi_u$ is the Reeb flow of the two-sided grading on the :refterm[thermal circle]{#meqou-foundations:reeb-thermal-circle} $q^{-2} \le u \le 1$, and the half circle consists of words with $q^{-1} \le u_k \le \dots \le u_1 \le 1$.
