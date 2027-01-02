Continuing [$\mathrm{SU}(2)$ as a quantum universe](#ex:quantum-universe-su2), the simple objects are the irreducible representations $V_n$ ($n \ge 0$) of dimension $n + 1$, and the [Grothendieck group](#def:grothendieck-group-of-a-qou) is the polynomial ring $\mathbb{Z}[x]$ with $x = [V_1]$.

**Characters.** Restricted to the :refterm[maximal torus]{#maximal-torus} $\{\mathrm{diag}(t, t^{-1})\}$, the weights of $V_n$ are $n, n-2, \dots, -n$, so its character is the Laurent polynomial

$$
  \mathrm{ch}(V_n)(t) \;=\; t^{n} + t^{n-2} + \cdots + t^{-n} \;=\; t^{-n}\bigl(1 + t^{2} + \cdots + t^{2n}\bigr).
$$

Because characters are additive on direct sums, multiplicative on tensor products, and determine every finite-dimensional representation of $\mathrm{SU}(2)$ up to isomorphism, $[V] \mapsto \mathrm{ch}(V)$ identifies $K_0(\mathrm{Rep}\,\mathrm{SU}(2))$ with the symmetric Laurent ring $\mathbb{Z}[t, t^{-1}]^{S_2}$ \cite{fulton-harris1991}. In the class-function presentation of $HH_0$, this map is the [Chern character](#def:chern-character) of the category: the class $[\mathrm{id}_{V_n}]$ corresponds to the character $\mathrm{ch}(V_n)$ on the torus.

**Two evaluations.** At $t = 1$, every summand equals $1$ and $\mathrm{ch}(V_n)(1) = n + 1 = \dim V_n$. At $t = q$ (the [aether deformation parameter](#def:aether-parameter)), the :refterm[quantum group]{#quantum-su2} $\mathrm{SU}_q(2)$ has the same simple objects and the same formal characters, but its rigid [categorical trace](#def:categorical-trace) is weighted by the pivotal element; the quantum dimension is therefore the evaluation of the character at $t = q$,

$$
  \dim_q(V_n) \;=\; \mathrm{ch}(V_n)(q) \;=\; \frac{q^{n+1} - q^{-(n+1)}}{q - q^{-1}} \;=\; [n+1]_q ,
$$

the symmetric quantum integer \cite{kassel1995}. For the degree-two :refterm[fundamental strand]{#fundamental-strand}, $\dim_q(V_1) = q + q^{-1} = [2]_q$. Three algebraic identities govern the evaluation: $\mathrm{ch}(V_n)(1) = n+1$, $(q - q^{-1})\,\mathrm{ch}(V_n)(q) = q^{n+1} - q^{-(n+1)}$, and $\mathrm{ch}(V_1)(q) = q + q^{-1}$.

**Structural consequences.** The character has $n + 1$ terms and is independent of $q$, whereas the quantum dimension is a single scalar depending on $q$; they are related by $\dim_q = \mathrm{ev}_q \circ \mathrm{ch}$ ([factorisation](#rem:chern-character-dimension-factorisation)), where $\mathrm{ev}_q$ evaluates a class function at the pivotal element. Two consequences follow immediately. First, $\dim_q(V_n) > 0$ for every real $q > 0$ and every $n \ge 0$, so a negative integer such as $-6$ cannot occur as the quantum dimension of an object in this category. Second, for the coordinate algebra $A = \mathcal{O}(\mathrm{SU}(2))$, the Peter--Weyl decomposition $[A] = \sum_{n \ge 0} (n+1)[V_n]$ lies in a completion of $K_0$, and its formal quantum dimension $\sum_{n \ge 0} (n+1)[n+1]_q$ (or $\sum_{m \ge 1} [m]_q^{2}$ as a bimodule) diverges for every real $q \neq 1$; assigning a finite value to it requires regularisation, taken up when the modular base curve is constructed in Volume II.
