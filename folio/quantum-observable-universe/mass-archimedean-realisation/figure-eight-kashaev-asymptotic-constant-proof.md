Write $g_k = \prod_{j=1}^{k} 4\sin^2(\pi j/N)$ for the $k$-th term, so that $\langle 4_1 \rangle_N = \sum_{k<N} g_k$. The proof is a saddle-point argument that is made exact in every step. The sum is compared with a Gaussian model centred at its largest term, and each factor of the model is then sent to its limit.

*The saddle and the model.* The ratio of consecutive terms is $g_{k+1}/g_k = 4\sin^2(\pi(k+1)/N)$. It crosses $1$ where $2\sin(\pi k/N) = 1$ past the middle, that is at $k/N = 5/6$. Take $k_* = \lfloor 5N/6 \rfloor$. In integers $|6k_* - 5N| \le 6$, so the angle $\theta_* = \pi k_*/N$ is within $\pi/N$ of $5\pi/6$. Put
$$
L = \log\bigl(2\sin\theta_*\bigr),
\qquad
a = -\frac{\pi\,\cot\theta_*}{N}.
$$
Here $a > 0$ because $\theta_*$ lies past $\pi/2$. Near the saddle, $\log g_{k_*+j} - \log g_{k_*} \approx 2Lj - a j^2$: the slope is the logarithm of the ratio, and the curvature is its derivative in $k$. Completing the square, $\sum_j e^{2Lj - aj^2} \approx e^{L^2/a}\sqrt{\pi/a}$. The model for the whole sum is therefore
$$
g_{k_*}\; e^{L^2/a}\, \sqrt{\pi/a}.
$$

*Step 1: the sum against the model.* Split $\{0, \ldots, N-1\}$ at three points. Let $W$ be the largest integer $W \le N$ with $W^8 \le N^5$, so that also $N^5 < (W+1)^8$. Let $w = \lfloor (2N+2)/3 \rfloor$. The four pieces are the range below $w$, the left tail $[w, k_* - W)$, the window $[k_* - W, k_* + W]$ and the right tail $(k_* + W, N)$. On the window, a Taylor expansion of $\log(2\sin)$ to third order compares each term with the Gaussian. The third-order remainder is of size $W^3/N^2$. The two inequalities defining $W$ give $(W^3/N^2)^8 \le 1/N$, so this ratio tends to $0$. They also give $(W+1)^{16}/N^8 > N^2$, so the Gaussian mass outside the window, which is controlled by $e^{-a W^2}$ with $aW^2$ of order $W^2/N$, tends to $0$. The telescoping and quadratic-form estimates used here are pure ordered-ring algebra. On the two tails the terms are bounded by a Gaussian in the distance to $k_*$, giving errors $N e^{-\pi W(W+1)/(\sqrt3 N)}$ and $N e^{-\sqrt3\,\pi W(W+1)/N}$. Below $w$ the terms are smaller still: the contribution of $[0, w)$, relative to the model, is at most the explicit constant $57$ times a factor that tends to $0$. Each error is a multiple of $g_{k_*}$ that becomes negligible compared with the model, so
$$
\frac{\langle 4_1 \rangle_N}{g_{k_*}\, e^{L^2/a}\sqrt{\pi/a}} \;\longrightarrow\; 1 .
$$

*Step 2: the largest term.* $\log g_{k_*}$ is twice a Riemann sum of $\log(2\sin)$. Comparing it with the integral, with explicit error terms, gives
$$
\Bigl|\, \log g_{k_*} - \frac{N\,\mathrm{Vol}(4_1)}{2\pi} - \log\bigl(2N\sin\theta_*\bigr) - \frac{\pi}{6N}\cot\theta_* \Bigr| \;\le\; e_N ,
$$
with $e_N \to 0$. The leading term is $-(2N/\pi)\,\Lambda(\theta_*)$, with $\Lambda$ the Lobachevsky function. Because $\Lambda'(\theta) = -\log(2\sin\theta)$ vanishes at $5\pi/6$, replacing $\theta_*$ by $5\pi/6$ costs only $N\cdot O\bigl((\theta_* - 5\pi/6)^2\bigr) = O(1/N)$, which is absorbed in $e_N$. Since $\Lambda(5\pi/6) = \tfrac12\mathrm{Cl}_2(5\pi/3) = -\tfrac12\mathrm{Cl}_2(\pi/3)$, the leading term is $N\,\mathrm{Vol}(4_1)/2\pi$ up to $e_N$. As $N \to \infty$, $2\sin\theta_* \to 2\sin(5\pi/6) = 1$ and $\cot\theta_*$ stays bounded. So $\log g_{k_*} - \log N - N\mathrm{Vol}(4_1)/2\pi \to 0$, that is
$$
\frac{g_{k_*}}{N\, e^{N\mathrm{Vol}(4_1)/2\pi}} \;\longrightarrow\; 1 .
$$
This is where the first factor $N$ comes from.

*Step 3: the tilt.* $2\sin\theta_*$ is within $O(1/N)$ of $1$, so $L = O(1/N)$. Also $a$ is of exact order $1/N$, by Step 4. Hence $L^2/a = O(1/N) \to 0$ and $e^{L^2/a} \to 1$.

*Step 4: the width.* $N a = -\pi\cot\theta_* \to -\pi\cot(5\pi/6) = \pi\sqrt3$. Therefore $\pi/(Na) \to 1/\sqrt3$, and
$$
\frac{\sqrt{\pi/a}}{\sqrt N} \;=\; \sqrt{\frac{\pi}{Na}} \;\longrightarrow\; \frac{1}{\sqrt{\sqrt3}} \;=\; 3^{-1/4}.
$$
This is the factor $\sqrt N$ and the constant.

*Conclusion.* For $N \ge 6$ every factor below is positive (in particular $a > 0$, since $\theta_* > \pi/2$), and the ratio of the theorem factors exactly as
$$
\frac{\langle 4_1 \rangle_N}{N\sqrt N\, e^{N\mathrm{Vol}(4_1)/2\pi}}
\;=\;
\frac{\langle 4_1 \rangle_N}{g_{k_*}\, e^{L^2/a}\sqrt{\pi/a}}
\cdot
\frac{g_{k_*}}{N\, e^{N\mathrm{Vol}(4_1)/2\pi}}
\cdot
e^{L^2/a}
\cdot
\frac{\sqrt{\pi/a}}{\sqrt N} .
$$
By Steps 1–4 the four factors tend to $1$, $1$, $1$ and $3^{-1/4}$, which proves the first limit.

*The other two forms.* The ratio $r_N$ is positive, since $\langle 4_1 \rangle_N \ge g_{k_*} > 0$. The map $x \mapsto x^4$ is continuous, so $r_N^4 \to (3^{-1/4})^4 = 1/3$. Conversely, $x \mapsto x^{1/4}$ is continuous on $[0, \infty)$, so $r_N^4 \to 1/3$ together with $r_N > 0$ gives back $r_N \to 3^{-1/4}$. The two limits are therefore equivalent, and the second needs no fractional power. Writing out $r_N^4$ gives the displayed quotient, because $(N\sqrt N)^4 = N^6$ and $\bigl(e^{N\mathrm{Vol}/2\pi}\bigr)^4 = e^{2N\mathrm{Vol}/\pi}$. For the logarithmic form, $\log$ is continuous at $3^{-1/4} > 0$. Moreover $\log r_N = \log\langle 4_1 \rangle_N - N\mathrm{Vol}(4_1)/2\pi - \tfrac32\log N$, and $\log 3^{-1/4} = -\tfrac14\log 3$. $\square$
