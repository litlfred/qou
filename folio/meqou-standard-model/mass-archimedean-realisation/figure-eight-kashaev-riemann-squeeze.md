> *General Volume 1 foundation:* The uniform Riemann-sum bound and squeeze $\frac{2\pi}{N}\log\langle 4_1\rangle_N \to 2\,\mathrm{Cl}_2(\pi/3)$ are proved in Volume 1 ([figure-eight Kashaev squeeze](#meqou-geometry-and-mass:lem:figure-eight-kashaev-squeeze)).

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

*Proof.* Write $f(t) = \log(2\sin t)$ and $c_N = h\bigl(\lvert f(h)\rvert + \log 2\bigr)$. Since $h = \pi/N \ge 0$ and $\log 2 \ge 0$, every summand of $E(N)$ is non-negative, giving $E(N) \ge 0$. As $N \to \infty$, $h \to 0^+$ so $\mathrm{Cl}_2(2h) \to \mathrm{Cl}_2(0) = 0$ by continuity of $\mathrm{Cl}_2$, while $\sin h / h \to 1$ implies $h\log(2\sin h) = h\log(2\sin h / h) + h\log h \to 0$; thus $c_N \to 0$ and $E(N) \to 0$. For the uniform Riemann-sum bound ($N \ge 4$, $1 \le k \le N - 1$), compare the log-sine sum with $-\tfrac12\mathrm{Cl}_2(2kh) = \int_0^{kh} f(t)\,dt$, noting that $\lvert f(t)\rvert \le \lvert f(h)\rvert + \log 2$ on $[h, \pi - h]$: on the rising half $(0, \pi/2]$ ($k + 1 \le \lfloor N/2\rfloor$), $f$ increases monotonically, so integral comparison leaves only the first cell $[0, h]$ and one endpoint term, bounded by $\bigl|\tfrac12\mathrm{Cl}_2(2h)\bigr| + h\lvert f(h)\rvert + c_N$; each of the two midpoint steps $k = \lfloor N/2\rfloor$ and $k = \lfloor N/2\rfloor + 1$ straddling $\pi/2$ adds at most $2c_N$; and on the falling half $[\pi/2, \pi)$ ($k \ge \lfloor N/2\rfloor + 2$), $f$ decreases monotonically, so comparing the tail from $\lfloor N/2\rfloor + 2$ to $k$ adds at most $2c_N$, giving $1 + 2 + 2 + 2 = 7$ copies of $c_N$ uniformly in $k$. The grid bound is item 4 of the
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
