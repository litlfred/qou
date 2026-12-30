*What the axioms supply, and what they do not.* Three facts are relevant to the hypothesis of the Wigner–Euler conjecture.

**Step 1: Observability kills $HH^0$.**
The QOU axiom $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$
([observability](#meqou-foundations:def:quantum-observable-universe)) is the statement

$$
HH^0(\mathcal{U}_q, \mathrm{Ad}) = \mathrm{Ad}^G = 0.
$$

The adjoint representation of a semisimple group has no invariant vectors (equivalently: $\mathfrak{g}$ has trivial centre).

**Step 2: Duality is cohomology-to-homology, with a twist.**
For a Noetherian Hopf algebra $H$ that is Artin--Schelter Gorenstein of dimension $d$ — this covers $\mathcal{U}(\mathfrak{g})$, $\mathcal{O}(G)$, $\mathcal{U}_q(\mathfrak{g})$ and $\mathcal{O}_q(G)$ — Brown and Zhang \cite{brown-zhang-2008} prove the twisted Poincaré duality

$$
HH^{i}(H, M) \;\cong\; HH_{d-i}(H, {}_{\nu}M),
$$

where $\nu$ is the Nakayama automorphism of $H$: trivial up to an inner automorphism for $\mathcal{U}(\mathfrak{g})$ and $\mathcal{O}(G)$, and non-trivial for the quantum groups. The untwisted form fails at $q \neq 1$: the :refterm[Hochschild homology]{#meqou-foundations:hochschild-homology} of $\mathcal{O}_q(\mathrm{SL}_2)$ drops in top degree \cite{feng-tsygan-1991}, and the one-dimensional top group reappears only in the twisted theory \cite{hadfield-krahmer-2005}. With $d = \dim G = 3$ the relevant identification is $HH^2(H, \mathrm{Ad}) \cong HH_1(H, {}_{\nu}\mathrm{Ad})$ — first Hochschild *homology* with twisted coefficients, not the dual of $HH^1$.

**Step 3: At the classical point the space is zero.**
For $H = \mathcal{U}(\mathfrak{g})$ one has $HH^n(\mathcal{U}(\mathfrak{g}), M) \cong H^n(\mathfrak{g}, M)$ with $M$ carrying the adjoint action \cite{cartan1956}, and [Whitehead's lemmas](#thm:whitehead-lemmas) give $H^1(\mathfrak{g}, M) = H^2(\mathfrak{g}, M) = 0$ for $\mathfrak{g}$ semisimple in characteristic $0$ and $M$ a union of finite-dimensional submodules, in particular for $\mathrm{Ad}(A)$. So $\mathrm{Obs} = 0$ at $q = 1$. The one-dimensionality of the obstruction space at $q \neq 1$ is therefore not a consequence of the axioms; it is the first clause of the Wigner–Euler conjecture, and the identification of its generator with the Euler class is the second.

*Proof of (a).* Hypothesis (1) at $i = 2$ gives $\dim HH^2(\mathcal{U}_q, \mathrm{Ad}) = \dim HH_1(\mathcal{U}_q, {}_\nu\mathrm{Ad})$, which is $1$ by hypothesis (2). By hypothesis (4), $\varphi_1$ is the trace of the obstruction class and the trace pairing sends $\chi_A$ to $\kappa_0$; since $HH^2$ is one-dimensional, the class and its trace determine each other, and identifying $\chi_A$ with its trace value gives $\varphi_1 = \chi_A = \kappa_0$. $\square$

*Proof of (b).* By hypothesis (3) the obstruction vanishes at Kummer level $n$ iff $n \mid \kappa_0$, and $\kappa_0 = \chi_A$ by (a). $\square$

*On the identification $\chi_A = \chi_{\mathrm{eu}}(M_0)$.* If, as the second clause of the Wigner–Euler conjecture proposes, the generator $w(A)$ maps to $e(\xi) = e(TM_0) \in H^2(M_0; \mathbb{Z})$, then Poincaré–Hopf gives $\langle e(TM_0), [M_0] \rangle = \chi_{\mathrm{eu}}(M_0) = 2 - 2g(M_0)$, and (b) becomes the Kummer specialisation ([Kummer](#conj:ns-kummer-specialisation)): $\kappa_0 \bmod n = 0$ in $H^2(\mathcal{S}, \mathbb{G}_m) / nH^2(\mathcal{S}, \mathbb{G}_m)$ iff $n$ divides $\chi_{\mathrm{eu}}(M_0)$. The corresponding statement at the finite places, that the motivic Galois character $\chi^{\mathrm{mot}}_A$ is non-trivial at every $p \nmid \chi_{\mathrm{eu}}(M_0)$, is the [motivic perpetual obstruction conjecture, Euler form](#meqou-foundations:conj:motivic-perpetual-obstruction-euler); the [motivic perpetual obstruction theorem](#meqou-foundations:thm:motivic-perpetual-obstruction) gives non-triviality only at all but finitely many places, under a trace-growth hypothesis. This identification is not used in (a) or (b).
