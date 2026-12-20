For coprime integers $1 \le q < N$ let $b(N, q)$ be the two-bridge link whose rational tangle has slope $N/q$, i.e. whose continued fraction $N/q = [a_1; a_2, \dots, a_n]$ is a word in the Stern–Brocot generators of the [Stern–Brocot Lawvere-cut proposition](#quantum-observable-universe:prop:stern-brocot-lawvere-cuts). Write $\mathrm{Vol}(b(N,q))$ for the hyperbolic volume of its complement, set to $0$ when the complement is not hyperbolic, and define the *shell average*

$$
\overline{\mathcal{V}}(N) \;=\; \frac{1}{N} \sum_{\substack{1 \le q < N \\ \gcd(q, N) = 1}} \mathrm{Vol}\bigl(b(N, q)\bigr).
$$

**Conjecture (speculative).** *The limit*

$$
c_{\mathrm{SB}} \;=\; \lim_{N \to \infty} \frac{\overline{\mathcal{V}}(N)}{\dfrac{\varphi(N)}{N}\,\log N}
$$

*exists, where $\varphi$ is Euler's function.*

**What is known**

The order of magnitude is not conjectural. The complement of $b(N, q)$ is hyperbolic unless $q \equiv \pm 1 \pmod N$, in which case $b(N, q)$ is a $(2, N)$ torus link. For a hyperbolic two-bridge link whose reduced alternating diagram has $t$ twist regions, Futer's appendix to \cite{gueritaud2006} gives

$$
2 v_3\, t - 2.7066 \;<\; \mathrm{Vol} \;<\; 2 v_8\,(t - 1),
$$

with $v_3 \approx 1.01494$ and $v_8 \approx 3.66386$ the volumes of the regular ideal tetrahedron and octahedron. The twist number $t$ is the length $n$ of the continued fraction with positive partial quotients, up to a bounded correction at the ends. Porter's theorem gives the mean of $n$ over $q$ coprime to $N$ as $\frac{12 \log 2}{\pi^2} \log N + O(1)$. Together these give, for all large $N$,

$$
1.7107 \;\lesssim\; \frac{\overline{\mathcal{V}}(N)}{\dfrac{\varphi(N)}{N}\,\log N} \;\lesssim\; 6.1756,
$$

the constants being $2 v_3 \cdot \frac{12 \log 2}{\pi^2}$ and $2 v_8 \cdot \frac{12 \log 2}{\pi^2}$. The factor $\varphi(N)/N$ comes only from averaging over all $q < N$ rather than over the coprime ones. The conjecture asks whether the ratio converges, which needs the distribution of individual volumes over a shell rather than the two bounds.
