For real $q > 1$ the positive Markov traces form [an interval and two sequences](#meqou-geometry-and-mass:prop:markov-trace-positive-window). There the involution fixes the crossing. Here we take the value $u = e^{i\pi/e}$ on the unit circle, where the crossing is a unitary operator, so that its adjoint is its inverse. We ask again which traces are positive. Now there are only $e - 1$ of them. Each one is a weighted sum over lattice paths whose coordinates stay within the distance $e$ of each other.

*The algebra.* Let $e \ge 3$ and $u = e^{i\pi/e}$. So $u^2$ is a primitive $e$-th root of unity and $u^e = -1$. Put $[d] = (u^d - u^{-d})/(u - u^{-1})$. This is a real number, positive for $0 < d < e$, and $[e] = 0$, $[e - d] = [d]$. Let $H_n$ be the Hecke algebra over $\mathbb{C}$ on $n$ strands, with $\sigma_i^2 = (u - u^{-1})\,\sigma_i + 1$ and the braid relations. Let $x \mapsto x^*$ be the conjugate-linear anti-automorphism with $\sigma_i^* = \sigma_i^{-1}$. The elements
$$
  p_i = \frac{u - \sigma_i}{[2]}
$$
are projections, $p_i^2 = p_i = p_i^*$. A *Markov trace* with the parameter $\eta \in \mathbb{C}$ is a family of linear maps $\mathrm{tr} : H_n \to \mathbb{C}$, compatible with $H_n \subset H_{n+1}$, with $\mathrm{tr}(1) = 1$, $\mathrm{tr}(x y) = \mathrm{tr}(y x)$ and $\mathrm{tr}(x\,p_n) = \eta\,\mathrm{tr}(x)$ for $x \in H_n$. [There is at most one](#thm:markov-trace-ring-level-unique) for each $\eta$. Its value on a crossing is $z = u - [2]\,\eta$.

*Star representations.* By this we mean a sequence of algebras $A_1 \subseteq A_2 \subseteq \cdots$ over $\mathbb{C}$ with a conjugate-linear involution, in which $a a^* = 0$ implies $a = 0$, and compatible unital homomorphisms $\rho : H_n \to A_n$ with $\rho(x^*) = \rho(x)^*$. For example the $A_n$ can be $C^*$-algebras. A trace *factors over* $\rho$ if $\rho(x) = 0$ implies $\mathrm{tr}(x) = 0$.

*The paths.* Let $1 \le k \le e - 1$. Let $\mathcal{A}$ be the set of $y \in \mathbb{Z}^k$ with $y_1 > y_2 > \dots > y_k > y_1 - e$, and let $o = (0, -1, \dots, 1 - k) \in \mathcal{A}$. A *path* with $n$ steps starts at $o$, adds $1$ to one coordinate in each step, and stays in $\mathcal{A}$. Let $P_n$ be the set of these paths and $V_n$ the Hilbert space with the orthonormal basis $P_n$. If $y$ is the end of a path, then $\lambda_r = y_r + r - 1$ is a partition of $n$ with at most $k$ rows and $\lambda_1 - \lambda_k \le e - k$. For $0 < |d| < e$ let
$$
  a_d = \frac{[d+1]}{[2]\,[d]} , \qquad s_d = \sqrt{a_d\,a_{-d}} = \frac{\sqrt{[|d|+1]\,[|d|-1]}}{[2]\,[|d|]} .
$$
Let $w$ be a path that adds to the coordinate $r$ in step $i$ and to $t$ in step $i+1$. Let $d = y'_t - y_r$, where $y$ is the point before step $i$ and $y'$ the point before step $i+1$. Let $w'$ be the path with these two steps exchanged, if $r \ne t$ and it stays in $\mathcal{A}$. Then put
$$
  \pi(p_i)\,w = a_{-d}\,w + s_d\,w' ,
$$
without the second term if there is no $w'$.

1. *There is a star representation and a Markov trace with the parameter $\eta$ that factors over it if and only if*
$$
  \eta = \frac{[k-1]}{[2]\,[k]} , \quad \text{that is} \quad z = \frac{u^k}{[k]} , \qquad \text{for some } 1 \le k \le e - 1 .
$$
2. *For each such $k$ the formula for $\pi$ defines a star representation, with $A_n = \pi(H_n) \subseteq \mathrm{End}(V_n)$, and the Markov trace is*
$$
  \mathrm{tr}(x) = \sum_{w \in P_n} W(w)\,\langle w, \pi(x)\,w \rangle , \qquad
  W(w) = \frac{1}{[k]^n} \prod_{1 \le r < t \le k} \frac{[y_r - y_t]}{[t - r]} ,
$$
*where $y$ is the end of $w$.*
3. *For this trace $\mathrm{tr}(x x^*) \ge 0$ for all $x \in H_n$, and $\mathrm{tr}(x x^*) = 0$ if and only if $\pi(x) = 0$.*
4. *A Markov trace satisfies $\mathrm{tr}(x x^*) \ge 0$ for all $n$ and all $x \in H_n$ if and only if its parameter $\eta$ is one of the $e - 1$ numbers in part 1.*

The values $z = u^k/[k]$ are the first of the two sequences for real $q$, with $q = u$. As $[k] = [e - k]$ and $u^e = -1$, they are also the values $-u^{-k'}/[k']$ of the second sequence, with $k' = e - k$. So the two sequences become one finite list.

*Examples.* For $k = 1$ there is one path for each $n$, and $\pi(p_i) = 0$. For $k = e - 1$ there is also one path for each $n$, and $\pi(p_i) = 1$. So $e = 3$ has only these two. For $e = 4$, $k = 2$ we have $\eta = 1/2$, and the numbers of paths with $2, 3, 4, 5$ steps are $2, 2, 4, 4$. For $e = 5$, $k = 2$ the numbers of paths are $2, 3, 5, 8$, which are Fibonacci numbers.

**Earlier work.** The list of parameters and the weights are Ocneanu's, who announced them. Wenzl gives proofs. Parts 1 to 3 are Theorem 3.6(b) in \cite{wenzl1988}, with the representations of his section 2, and part 4 is stated in his introduction. He uses $C^*$-representations, writes $l$ for $e$ and takes $q = e^{\pm 2\pi i/l}$, which is $u^{\pm 2}$ here. For $k = 2$ we have $\eta = [2]^{-2}$, and $1/\eta = 4 \cos^2(\pi/e)$ are the index values of Jones \cite{jones1983}. The theorem needs $u$ on the unit circle. It says nothing about [the parameter $q$ of the aether](#def:aether-parameter), which is a variable.
