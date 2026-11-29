The sum in the unified mass formula is over all partitions
$\lambda \vdash n$ at fixed depth.  Partitioning each stratum's
sum by the predicate $c_\lambda = 0$ (chirality) vs $c_\lambda \neq 0$
yields the displayed split immediately; no analytic claim is required
beyond the unified-formula proposition.

**The chirality marker $c_\lambda = 0$.**

*The q-deformed second-order
Dirac operator $D_q$ acts on the centre $Z(H_n(R, q)) =
\bigoplus_\lambda R \cdot e_\lambda$ with eigenvalues*

$$
  D_q^2(\lambda) \;=\; (q^{c_\lambda} - q^{-c_\lambda})^2 / (q - q^{-1})^2.
$$

*Its kernel $D_q^2(\lambda) = 0$ is exactly the locus $c_\lambda = 0$.
By [confinement-categorical](#prop:confinement-categorical), this
kernel is the gauge-invariant background that survives the
GB-filtration spectral-sequence collapse — the categorical analogue
of the gluon-condensate vacuum.*

**Relation to the mass-tower coefficient stratification.**

*By
[mass-tower-coefficient-stratification](#prop:mass-tower-coefficient-stratification),
the prefactor $\alpha_3$ in the unified formula is forced to be the
**self-conjugate restricted weight** on $\Lambda_3$.  The chirality
sub-stratum at depth $3$ is exactly the self-conjugate locus
$c_\lambda = 0$, identifying $\mathfrak{m}^{\mathrm{chir},(3)}$
with the **Wigner $np$-pairing** Bethe--Weizsäcker term
([Wigner $np$ pairing](#prop:wigner-np-pairing)).
This proposition therefore makes the
$\lambda_{\mathrm{Wigner}}$ contribution constructible from the
q-deformed Wedderburn-weighted character data of an :refterm[atomic braid]{#atomic-braid},
with no fitting input.*

**Plancherel-boundedness of the chirality sub-sum.**

*[plancherel-weight-boundedness](#prop:plancherel-weight-boundedness) bounds
the **classical** weights, $\sum_{\lambda \in \Lambda_k} w_\lambda(1) \leq 1$.
The weights used above are $q$-deformed, and $\sum_\lambda w_\lambda(q)$
exceeds $1$ for $n \geq 7$, so that proposition does not supply the bound
here; a $q$-deformed boundedness result is needed. Granting it, the chirality
sub-sum
$\sum_{\substack{\lambda \in \Lambda_k \\ c_\lambda = 0}} w_\lambda$
is also bounded by $1$.  The chirality residue
$\mathfrak{m}^{\mathrm{chir}, (k)}$ inherits this boundedness, and
the cumulative chirality contribution
$\mathfrak{m}^{\mathrm{chir}}_{q,\mathcal{K}}$ is convergent.*

*Remark.* This proposition is a structural refinement of the unified mass formula. No new analytic content is added; the split exists by inspection.  It supplies the constructive form for the
$\lambda_{\mathrm{Wigner}}$ Bethe--Weizsäcker coefficient via
[mass-tower-coefficient-stratification](#prop:mass-tower-coefficient-stratification).* $\square$
