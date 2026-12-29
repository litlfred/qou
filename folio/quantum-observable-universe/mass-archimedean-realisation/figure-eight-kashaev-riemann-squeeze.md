*For $N \ge 2$ put $h = \pi/N$ and*

$$
E(N) \;=\; \Bigl|\tfrac{1}{2}\mathrm{Cl}_2(2h)\Bigr| \;+\; h\,\bigl|\log(2\sin h)\bigr|
\;+\; 7h\bigl(\bigl|\log(2\sin h)\bigr| + \log 2\bigr).
$$

*Then $E(N) \ge 0$, $E(N) \to 0$ as $N \to \infty$, and for $N \ge 4$ and every
$1 \le k \le N-1$,*

$$
\Bigl|\, h \sum_{j=1}^{k} \log\bigl(2\sin(jh)\bigr) \;+\; \tfrac{1}{2}\,\mathrm{Cl}_2(2kh) \Bigr| \;\le\; E(N).
$$

*Moreover $-\tfrac12 \mathrm{Cl}_2(2kh) \le \tfrac12 \mathrm{Cl}_2(\pi/3)$ at every interior grid
point, and*

$$
\frac{2\pi}{N}\,\log \langle 4_1 \rangle_N \;\longrightarrow\; 2\,\mathrm{Cl}_2(\pi/3) \qquad (N \to \infty).
$$

*Proof.* The bound compares each log-sine Riemann sum with the integral
$-\tfrac12\mathrm{Cl}_2(2kh) = \int_0^{kh} \log(2\sin t)\,dt$; the error term $E(N)$ does not
depend on $k$, which is the point. The grid bound is item 4 of the
[saddle lemma](#lem:figure-eight-kashaev-saddle). For the limit, the upper envelope uses
$\log\langle 4_1 \rangle_N \le \log N + \log \max_k P_N(k)$ and
$\log P_N(k) = 2\sum_{j \le k} \log(2\sin jh)$, so that

$$
\frac{2\pi}{N}\log\langle 4_1 \rangle_N \;\le\; \frac{2\pi}{N}\log N + 2\,\mathrm{Cl}_2(\pi/3) + 4E(N).
$$

The lower envelope keeps the single term at $k^{*} = \lfloor 5N/6 \rfloor$, the saddle $x = 5/6$:
$\frac{2\pi}{N}\log\langle 4_1 \rangle_N \ge -2\,\mathrm{Cl}_2(2k^{*}h) - 4E(N)$, and continuity of
$\mathrm{Cl}_2$ at $5\pi/3$ with $\mathrm{Cl}_2(5\pi/3) = -\mathrm{Cl}_2(\pi/3)$ sends the right
side to $2\,\mathrm{Cl}_2(\pi/3)$. Both envelopes tend to the same value. $\square$

This is the analytic half of
[the volume conjecture for the figure-eight knot](#thm:volume-conjecture-figure-eight-borromean),
proved by elementary means: a uniform Riemann-sum estimate and the location of the minimum of
$\mathrm{Cl}_2$, with no saddle-point theorem for contour integrals. The limit itself was first
proved by Ekholm \cite[§3.2]{murakami-h2010}, and Andersen and Hansen obtain it as a corollary of their finer
asymptotic formula \cite{andersen-hansen2006}; the conjecture is Kashaev's
\cite{kashaev1997} in the form of Murakami–Murakami \cite{murakami-murakami2001}.
