*Let $H_n(R, q)$ be the Iwahori–Hecke algebra of the anyonic :refterm[aether]{#aether}, and specialise $q$ to a root of unity on the unit circle, with $e \ge 2$ the order of $q^2$. Two cited facts fix what becomes finite.*

1. *The simple $H_n(q)$-modules $D^\lambda$ are labelled by the $e$-restricted partitions $\lambda \vdash n$, those with $\lambda_i - \lambda_{i+1} < e$ for every $i$, and they form the depth-$n$ vertices of the crystal $B(\Lambda_0)$ of $\widehat{\mathfrak{sl}}_e$ \cite[Thms. 3.27, 3.31]{ariki2007finite}. For $n = 4$, $e = 2$ these are $(2,1,1)$ and $(1^4)$.*
2. *The fusion category at this root of unity is not a category of Hecke or cyclotomic KLR modules. It is the quotient of the tilting modules of $U_q(\mathfrak{sl}_2)$ by the negligible morphisms \cite{andersen1992}, \cite[§3.3]{bakalovkirillov2001}: with $\ell = e \ge 3$ the order of $q^2$, its simple objects are $V_0, \ldots, V_{\ell-2}$, with the truncated Clebsch–Gordan fusion $V_i \otimes V_j = \bigoplus V_m$ over $m \equiv i + j \pmod 2$, $|i - j| \le m \le \min(i + j,\, 2\ell - 4 - i - j)$, and the braiding of $V_1^{\otimes n}$ factors through $H_n(q)$. It is a ribbon fusion category, modular for $q = e^{\pi i/\ell}$.*

*Conjecture. The simple objects $V_0, \ldots, V_{\ell-2}$ of this category are the aether's non-abelian anyons at the chosen root of unity \cite{kitaev2006, nayak2008}: their fusion is the truncated Clebsch–Gordan rule above, and their braiding is the action of $B_n$ through $H_n(q)$.*

**Algorithmic role.**
Switching the :refterm[aether deformation parameter]{#aether-parameter} to a root of unity converts the open-ended Hecke evaluation into a finite fusion calculation: the engine enumerates $V_0, \ldots, V_{\ell-2}$ and reads the $F$- and $R$-matrices of the truncated category from the $\sigma_i$ generators at the chosen root.

**Conjectural status.**
Items 1 and 2 are cited theorems. The conjecture is the identification of the simple objects with the aether's anyon spectrum. To falsify it, exhibit a QOU particle at the chosen root of unity whose fusion does not follow the truncated Clebsch–Gordan rule.
