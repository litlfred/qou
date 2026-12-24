**5.2.3.1.** We record here the S-polynomials which are guaranteed to vanish by virtue of [Proposition 5.2.2](#prop:dist-presentation) where we take $\zeta < \eta < \nu\in X$. The first is the analog to the S-polynomial appearing in the proof of [Proposition 3.2.1](#prop:jacobi-gs):

```tex
\[
\begin{aligned}
S_1(\nu,\eta,\zeta) &= \nu(\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta)) - (\nu\eta - \eta\nu - \pi_<(\nu,\eta))\zeta\\
&= -\nu\zeta\eta - \nu\pi_<(\eta,\zeta) + \eta\nu\zeta + \pi_<(\nu,\eta)\zeta\\
&= -\zeta\nu\eta - \pi_<(\nu,\zeta)\eta - \nu\pi_<(\eta,\zeta) + \eta\zeta\nu + \eta\pi_<(\nu,\zeta) + \pi_<(\nu,\eta)\zeta\\
&= -\zeta\eta\nu - \zeta\pi_<(\nu,\eta) - \pi_<(\nu,\zeta)\eta - \nu\pi_<(\eta,\zeta) + \zeta\eta\nu + \pi_<(\eta,\zeta)\nu + \eta\pi_<(\nu,\zeta) + \pi_<(\nu,\eta)\zeta\\
&= -\zeta\pi_<(\nu,\eta) - \pi_<(\nu,\zeta)\eta - \nu\pi_<(\eta,\zeta) + \pi_<(\eta,\zeta)\nu + \eta\pi_<(\nu,\zeta) + \pi_<(\nu,\eta)\zeta
\end{aligned}
\]
```

The second two compare the commutator relation with the $p$-power relation:

```tex
\[
\begin{aligned}
S_2(\zeta,\eta) &= (\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta))\zeta^{p-1} - (\zeta^p - R(\zeta))\eta\\
&= -\zeta\eta\zeta^{p-1} - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta)\\
&= -\zeta(\zeta\eta + \pi_<(\eta,\zeta))\zeta^{p-2} - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta)\\
&= -\zeta^2\eta\zeta^{p-2} - \zeta\pi_<(\eta,\zeta)\zeta^{p-2} - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta)\\
&\ \ \vdots\\
&= -\zeta^p\eta - \zeta^{p-1}\pi_<(\eta,\zeta) - \zeta^{p-2}\pi_<(\eta,\zeta)\zeta - \dots - \zeta\pi_<(\eta,\zeta)\zeta^{p-2} - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta)\\
&= -R_<(\zeta)\eta - \zeta^{p-1}\pi_<(\eta,\zeta) - \zeta^{p-2}\pi_<(\eta,\zeta)\zeta - \dots - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta)
\end{aligned}
\]
```

and

```tex
\[
\begin{aligned}
S_2'(\zeta,\eta) &= \eta^{p-1}(\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta)) - (\eta^p - R_<(\eta))\zeta\\
&= R_<(\eta)\zeta - \zeta R_<(\eta) - \bigl(\eta^{p-1}\pi_<(\eta,\zeta) + \eta^{p-2}\pi_<(\eta,\zeta)\eta + \dots + \pi_<(\eta,\zeta)\eta^{p-1}\bigr)
\end{aligned}
\]
```

**5.2.3.2.** Returning to the dilation by $\lambda\in k$ of the coordinate system $x$, one can check that it has the effect of homogenizing the relations $\eta^p - R_<(\eta)$ and $\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta)$ where $\lambda$ is assigned degree one. One checks also that the homogenized form of the Gröbner–Shirshov basis of the proposition remains a Gröbner–Shirshov basis for the homogenized ideal. Thus we have that replacing the relations by their homogenized versions in the above proposition illustrates $\mathrm{Dist}(G)$ as a deformation of $k$-algebras of $\mathrm{Dist}(\mathfrak{g}_a)$. One sees that $\Delta$ descends to the homogenized quotient, so that we in fact have a deformation as a bialgebra, and by \cite{gerstenhaberschack1992} Thm. 1 as a Hopf-algebra.

There are two disadvantages with this construction. The first is that it deforms every $G$ to $\mathfrak{g}_a\simeq\mathbb{G}_a^n$ and thus we lose sight of commutative formal subgroups of $\mathrm{Dist}(G)$ which are not isomorphic to $\mathbb{G}_a^m$. The second disadvantage is that this deformation is not infinitesimal: one cannot in general recover $\mathrm{Dist}(G)$ from looking at this deformation $\pmod{\lambda^2}$. For these reasons, we introduce the "commutative approximation to $\mathrm{Dist}(G)$" in the following section.

> **Erratum E5.9.** The first line of $S_2$ is printed $(\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta))\zeta^{p-1} - (\zeta^p - R(\zeta))\eta$. The overlap of the leading words $\eta\zeta$ and $\zeta^p$ is $\eta\zeta^p$, so the S-polynomial is $G_{\eta,\zeta}\zeta^{p-1} - \eta F_\zeta = (\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta))\zeta^{p-1} - \eta(\zeta^p - R_<(\zeta))$; the second line, $-\zeta\eta\zeta^{p-1} - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta)$, is what this corrected form gives, and the remaining lines follow. $S_1$ and $S_2'$ were checked by the editor and are correct. Typographical: "we loose sight" for "lose", "$R(\zeta)$" for $R_<(\zeta)$.

> **Erratum E5.10.** Gap: the two claims of 5.2.3.2 (the homogenised set stays a Gröbner–Shirshov basis; $\Delta$ descends to the homogenised quotient) are stated with "one checks" and no argument.


**Corrected first line of $S_2$ (this edition, erratum E5.9).**

```tex
\[
\begin{aligned}
S_2(\zeta,\eta) &= G_{\eta,\zeta}\,\zeta^{p-1} - \eta\,F_\zeta = (\eta\zeta - \zeta\eta - \pi_<(\eta,\zeta))\zeta^{p-1} - \eta(\zeta^p - R_<(\zeta))\\
&= -\zeta\eta\zeta^{p-1} - \pi_<(\eta,\zeta)\zeta^{p-1} + \eta R_<(\zeta),
\end{aligned}
\]
```

and the remaining lines are as printed. (Lean: `Leitner2005.Thesis.sPoly_S2_expand`, the identity of the first two lines in any ring.)
