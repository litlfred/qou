We will need a detailed understanding of the structure of the co-variant bialgebra $\mathrm{Dist}(G)$ of a formal group. We will take up a more detailed description of $\mathrm{Dist}(G)$ in the following section, but take the time to recall some generalities here. More details may be found in \cite{dieudonne1973} II.10, \cite{jantzen2003} I.7, \cite{demazuregabriel1980} II.4.6 at varying levels of abstraction.

**4.2.5.1.** The topology of $k[[G]]$ induces an increasing filtration on $\mathrm{Dist}(G)$, so that if we define $\mathrm{Dist}_n(G) := \mathrm{Hom}_k(k[[G]]/\mathfrak{m}^{n+1}, k)$ we have

$$
\mathrm{Dist}(G) = \mathrm{Hom}^c_k(k[[G]], k) = \mathrm{Hom}_k\bigl(\varprojlim_n k[[G]]/\mathfrak{m}^n, k\bigr) = \varinjlim_n \mathrm{Hom}_k(k[[G]]/\mathfrak{m}^n, k) = \varinjlim_n\mathrm{Dist}_n(G).
$$

We note that the unit and co-unit maps give a splitting $\mathrm{Dist}_n(G) = k\oplus\mathrm{Dist}^+_n(G)$ where we may identify $\mathrm{Dist}^+_n(G) = \mathrm{Hom}_k(\mathfrak{m}/\mathfrak{m}^{n+1}, k)$.

**4.2.5.2.** Let us return to the zero characteristic setting and suppose, for example, that $G$ is a local Lie group with Lie algebra $\mathrm{Lie}(G)$. We may obtain from $G$ a profinite $k$-algebra $k[[G]]$ by completing the algebra of functions of $G$ at its identity element. The multiplication map $G\times G\to G$, together with $\mathrm{inv}\colon G\to G$ and $e\colon\{\mathrm{point}\}\to G$, induces the structure of a co-group object on $k[[G]]$. We have canonical identifications (c.f. \cite{jantzen2003} 7.10, \cite{demazuregabriel1980} II.6.1) $\mathrm{Dist}^+_1(G) = \mathrm{Lie}(G)$ and $\mathrm{Dist}(G) = U\mathrm{Lie}(G)$.

> **Erratum E4.10.** In the second equality of 4.2.5.1 the middle term $\mathrm{Hom}_k(\varprojlim_n\dots, k)$ should be the *continuous* $\mathrm{Hom}^c_k$; it is the continuity that turns the inverse limit into the direct limit. Typographical: "of a formal group We", "the the unit".
