The QOU data of [Bring's surface](#prop:brings-is-qou) are verified as follows.

1. *:refterm[Quantum universe]{#meqou-foundations:quantum-universe}.*  Set $\mathbf{C} = \mathrm{Rep}(\mathrm{SU}_{q}(2))$ over $R$, $A$ the braided form of $\mathcal{O}_q(\mathrm{SU}(2))$ with integral the Haar state $h_q$, for which [exchanging two factors costs one turn of time](#meqou-foundations:prop:haar-pairing-time), and $\tau$ the forgetful functor to $R$-$\mathrm{Mod}$. The differential calculus $\Omega^1(A)$ is the Woronowicz $3$-dimensional left-covariant calculus \cite{woronowicz1987-twisted-su2,woronowicz1989}.
2. *Observability.* $\mathrm{Hom}(\emptystrand, \mathrm{Ad}(A)) = 0$ by the quantum Schur lemma. $\mathrm{SU}_q(2)$ has no non-trivial invariants in the adjoint representation.
3. *Quantum lifting.*  For central extensions of gerbes the :refterm[quantum lifting condition]{#meqou-foundations:yekutieli-lifting-condition} holds at every object that has local lifts with isomorphisms on the overlaps of some cover ([lifting criterion](#meqou-foundations:prop:yekutieli-lifting)), and along the :refterm[brane]{#meqou-annexes:brane} tower every torsor lifts ([tangent torsor lifting](#meqou-foundations:prop:tangent-torsor-lifting)). By item 3 of the [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou), when the Reeb bundle is the unit tangent bundle of the base, the Kummer obstruction $\chi(A) \bmod n$ with $\chi_{\mathrm{eu}}(M_0) = -6$ vanishes exactly for $n \in \{1, 2, 3, 6\}$ and persists for every $n \nmid 6$; the matching statement at the places $p \nmid 6$ is the [motivic perpetual obstruction conjecture, Euler form](#meqou-foundations:conj:motivic-perpetual-obstruction-euler), which is open; the [motivic perpetual obstruction theorem](#meqou-foundations:thm:motivic-perpetual-obstruction) gives non-triviality only at all but finitely many places, under a trace-growth hypothesis.
4. *Euler characteristic.*  By the [structural properties of a QOU](#meqou-foundations:thm:qu-to-qou), $\chi_{\mathrm{eu}}(M_0) = 2 - 2g = -6$ for the base curve; this is the topological Euler characteristic, not the categorical trace $\mathrm{tr}(\mathrm{id}_A)$.
5. *Geometric :refterm[descent]{#meqou-foundations:descent}* (for $n = 1$, $\dim M_S = 3$):

   $$
     M_S \xrightarrow{ \mathrm{Reeb}} \Sigma_4
     \xrightarrow{\pi} \mathbb{P}(V)
     \xrightarrow{ \mathrm{branch}} \{6 \text{ points}\}.
   $$

   The degree-$4$ covering $\pi$ has $6$ branch points with total ramification $R_{\mathrm{tot}} = 14$ by the [Riemann–Hurwitz formula](#meqou-foundations:lem:riemann-hurwitz) (applied to quotients of Bring's curve in \cite[§4.1]{braden-disney-hogg-2022}). The ramification profile is determined by the $S_5$-symmetry.
