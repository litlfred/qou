We continue the assumption that $G$ is a smooth connected finite dimensional formal group over an $\mathbb{F}_p$-algebra $k$.

We would like to identify $\mathrm{Dist}(G)$ as the quotient of a free associative algebra in a manner analogous to identifying in the zero characteristic case

$$
\mathrm{Dist}(G) = U\mathrm{Lie}(G) = T\mathrm{Lie}(G)/(\eta\zeta - \zeta\eta - [\eta,\zeta] \mid \eta,\zeta\in\mathrm{Lie}(G)).
$$

We have two main problems. The first, indicated by the example of (1.0.2) ([display](#ex:abelian-p-lie)), is that the Lie algebra of a formal group in characteristic $p$ does not carry enough information to recover the group. The second main problem is that although the discussion of [Multiplicative basis](#sec:multiplicative-basis) gives a set of generators $X = \{\delta_{x_i^{p^r}} \mid 1\le i\le n,\ r\ge 0\}$ and relations (Rmk. 2) for $\mathrm{Dist}(G)$, these relations are not in general linear in the $\delta_{x_i^{p^r}}$ as was the case with $[\eta,\zeta]$ for $\eta,\zeta\in\mathrm{Lie}(G)$. In order to surmount this problem we fix an ordered coordinate system $x_< = \{x_1 < \dots < x_n\}$ and make use of the multiplicative basis where we have used the ordering on the set $X$ as follows: $\delta_{x_i^{p^r}} < \delta_{x_j^{p^s}}$ if and only if $i < j$, or $i = j$ and $r < s$. Recalling the notation of (Rmk. 4), the ordered coordinate system gives us a $k$-module embedding $\iota_<\colon\mathrm{Dist}(G)\hookrightarrow TX$. If we identify $\mathrm{Dist}(G)$ with its images in $TX$ under $\iota_<$, we may obtain a pairing on $X\times X$ as follows:

```tex
\[
\pi_<\colon X\times X\to TX,\qquad
\pi_<(\eta,\zeta) := \begin{cases}\iota_<\circ\pi(\eta,\zeta) & \eta > \zeta,\\ 0 & \eta\le\zeta.\end{cases}
\]
```

Let us also denote $R_<(\eta) := \iota_<\circ R_\eta$ for $\eta\in X$.

> **Erratum E5.7.** "(Rmk. 2)" is [Remark 5.1.4](#rem:change-of-basis-remarks), 5.1.4.2 (the two rules), and "(Rmk. 4)" is Remark 5.1.4, 5.1.4.1. The thesis draws $\pi_<$ as a diagram $X\times X\to\mathrm{Dist}(G)\to TX$; it is written here as a case definition. Typographical: "that Lie algebra".
