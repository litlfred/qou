**Where the Bring resolvent is used**

The [Bring resolvent](#def:bring-resolvent) $F_n(q) = 1/(1 - h_q\,q^n)$ is a definition. The equation $(1 - h_q\,q^n)\,F_n(q) = 1$ holds in every commutative ring in which $1 - h_q\,q^n$ is a unit, and nothing else is needed for the algebra below.

**When it exists.** Over the aether ring $1 - h_q\,q^n$ has the norm $1 - (\delta^2 - 4)(1 + u_n(\delta))$ in the vacuum ring, with $u_n(\delta) = (q^n - q^{-n})/(q - q^{-1})$, and it is a unit, or a non-zero-divisor, exactly when that norm is. Over $\mathbb Z[\delta]$ it is a non-zero-divisor and not a unit for every $n$, so $F_n$ lives in a localisation. This decides whether $F_n$ exists; it says nothing about a residue on :refterm[Bring's surface]{#meqou-foundations:brings-surface}.

**Construction without an inverse hypothesis.** Item 2 of [the cleared Cauchy--Clark spectral duality theorem](#meqou-foundations:thm:spectral-duality-and-cleared-clark-saddles) defines the depth-$M$ Cauchy--Clark moment pairing $\mathcal{C}_{\le M}[\delta_a](w) = \sum_{m=0}^M a^m w^m$ \cite{cima-matheson-ross2006} over any commutative ring $R$ and proves $(1 - h_q q^n)\,\mathcal{C}_{\le M}[\delta_{q^n}](h_q) = 1 - (h_q q^n)^{M+1}$. In the $(h_q)$-adic tower $\varprojlim_M R/(h_q^{M+1})$ this produces $(1 - h_q q^n)^{-1}$.

**What is open.** No differential on Bring's surface with $F_n$ as a residue is constructed. One differential cannot serve every torus knot: a finite set of poles carries only finitely many values, while the values $F_{k(p-1)}$ for coprime $p, k \ge 2$ are pairwise different for different exponents whenever $h_q(q^a - q^b) = 0$ only for $a = b$.

**Use.** The resolvent [is not a normalised colour weight](#prop:bring-resolvent-not-average-weight) for $q > 1$, for any $n$, and does not enter the [p-n averaging](#prop:pn-averaging-uniqueness). The meson ratio $m_K^2/m_\pi^2 = [3]_q\,[4]_q$ of the [meson color-tube remark](#rem:meson-color-tube-uniqueness) does not contain $F_n$.
