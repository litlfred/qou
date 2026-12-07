**Theorem.** *Let $\zeta_N = e^{2\pi i/N}$. For the figure-eight knot,*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \langle 4_1 \rangle_N
  = 2\,\mathrm{Cl}_2(\pi/3) = \mathrm{Vol}(4_1),
\qquad
\langle 4_1 \rangle_N = \sum_{k=0}^{N-1} \prod_{j=1}^{k} \bigl|1 - \zeta_N^{\,j}\bigr|^2 ,
$$

*and for the Borromean rings $B_3$, with $\langle B_3 \rangle_N$ the root-of-unity
evaluation of Habiro's cyclotomic formula,*

$$
\lim_{N \to \infty} \frac{2\pi}{N} \log \langle B_3 \rangle_N
  = 8\,\mathrm{Cl}_2(\pi/2) = \mathrm{Vol}(S^3 \setminus B_3).
$$

These are the cases $K = 4_1$ and $K = B_3$ of the
[Kashaev–Murakami–Murakami volume conjecture](#conj:kashaev-volume-conjecture).
Both limits are known: for $4_1$ by Andersen and Hansen \cite{andersen-hansen2006},
for $B_3$ by Garoufalidis and Lê \cite{garoufalidis-le-2011} and by van der Veen
\cite{vanderveen2008}. What is new here is the form of the proof.

**Proof.** The argument has an algebraic part and an analytic part, and the
analytic part is confined to the last step.

*Algebraic part.* The invariant $\langle 4_1 \rangle_N$ is the value at $\zeta_N$
of the figure-eight element of the [Habiro ring](#def:habiro-ring),
$\sum_{k \ge 0} (q;q)_k (q^{-1};q^{-1})_k$. At a root of unity the series
terminates, and the factor identity
$(1 - \zeta_N^{-j})(1 - \zeta_N^{\,j}) = 2 - 2\cos(2\pi j/N)$ turns the value
exactly into the positive sum displayed above. For $B_3$ the terms of Habiro's
formula with $2l + 1 < N$ vanish at $\zeta_N$, and each surviving term is the cube
of a figure-eight product divided by a product of squared sines, so
$\langle B_3 \rangle_N$ is again a finite sum of positive terms.

*Analytic part.* The logarithm of the largest term is, up to $O(\log N)$, a Riemann
sum of the Clausen function $\mathrm{Cl}_2$, and the number of terms contributes
only $\log N$. A uniform bound on the deviation of the Riemann sums from the
integral, together with the location of the minimum of $\mathrm{Cl}_2$
(at $5\pi/3$ for $4_1$ and at the saddle $l/N \to 3/4$ for $B_3$), squeezes
$(2\pi/N)\log\langle K \rangle_N$ between two envelopes with the same limit.
$\square$

The proof is formalised in Lean without `sorry`. The algebraic part is stated over
the Habiro ring (for $4_1$); only the limit uses the real numbers, and that part sits in the
transcendental layer of the formalisation (`FigureEightVolumeSqueeze`,
`BorromeanVolume`). Two points of scope. The Lean statements are about the Habiro
element and the explicit positive sums; that these equal the coloured Jones
invariants at $\zeta_N$ is Habiro's cyclotomic expansion \cite{habiro2008}
(for $B_3$ together with a sign check), cited and not itself formalised. No
statement about the transcendence of the volumes is made.
