Feynman noted \cite{feynman1963} that three color primaries cannot reproduce all visible spectral colors using strictly positive coefficients. The CIE chromaticity diagram makes this precise. The spectral locus is a curve that no inscribed triangle contains. Certain spectral colors require negative coefficients for at least one primary.

In the Descartes universe, this geometric constraint transplants to the Skein algebra. It provides a mechanism for color confinement.

**Analogy.**
See [Table](#tbl:color-confinement-observation-table-data).

**Three-color canonicity.**
The automorphism group $S_5$ of :refterm[Bring's surface]{#meqou-foundations:brings-surface} contains the subgroup $S_3$ that permutes $x_2, x_3, x_4$ and fixes $x_0, x_1$. It is a quotient of the trefoil knot group, and it permutes the three color fibers. The number three is read from the geometric structure:
1. The Bring curve has degree $6$ in $\mathbb{P}^4$, with five homogeneous coordinates.
2. The resolvent structure factors as $5 = 1 + 1 + 3$ (one base for the pair coordinates, one longitudinal backbone, three chiral fibers).
3. The elements of $S_5$ that fix the two pair coordinates form the group $S_3$ of permutations of the other three.

In the CIE diagram, three primaries model human color vision. In this paper, the three color coordinates of Bring's surface give three color tubes.

**Confinement strength.**
The Skein asymmetry $q - q^{-1}$ controls the necessity of negative coefficients:
- At $q = 1$ (:refterm[classical limit]{#meqou-foundations:classical-limit-functor}): the Skein relation simplifies to $[L_+] = [L_-]$. All coefficients can be made positive. Confinement vanishes. Individual colors are separately observable.
- At $q = q_0$ (Descartes value): $q - q^{-1} = 0.209$. This produces roughly $20\%$ negativity in Skein coefficients. Individual quarks have negative $\tau$-evaluations and remain confined.
- At $q \to \infty$: negativity saturates and confinement becomes absolute.

Confinement strength is finite and depends on $q$. This provides a geometric basis for asymptotic freedom. At short distances (high energies), the effective $q$ flows toward $1$ under Reeb dynamics. This reduces the Skein asymmetry. At the QCD scale, the running $q$ requires more energy for color extraction than pair creation. This reproduces the standard confinement mechanism via the $q$-chromaticity constraint.

**Quantitative prediction.**
The Skein negativity at a single crossing is $q^{-1} = 0.901$ (the antisymmetric $R$-matrix eigenvalue). For a baryon with $n$ internal crossings, the probability of isolating a single quark scales as

$$
  P_{\mathrm{isolation}} \sim (-q^{-1})^n \to 0
$$

This decays exponentially in the number of crossings. The :refterm[proton]{#meqou-standard-model:categorical-proton} consists of three trefoils linked by $T_{2,9}$, forming a Borromean structure. It requires $9$ binding crossings from the force carrier and $9$ matter crossings from the three trefoils, giving

$$
  P_{\mathrm{isolation}} \sim q^{-18} \approx 0.153
$$

at the bare level. Confinement is probabilistically suppressed rather than topologically absolute, as the knots embed freely. The fibre functor assigns exponentially small weight to single-color states.

A complete proof of confinement requires demonstrating that $\tau(\psi_{\mathrm{color}}) < 0$ for all single-color states $\psi_{\mathrm{color}}$ at $q = q_0$. This reduces to a positivity theorem for the $S_3$-invariant Skein submodule.

**Deep inelastic scattering sum rules and the Gottfried pion sea.**
At short distances where quarks scatter incoherently, spin-$1/2$ kinematics enforces the Callan--Gross identity $F_2 = 2 x F_1$ and Nachtmann bounds $1/4 \le F_2^n/F_2^p \le 4$. Four-loop perturbative QCD evaluated with zero fitted parameters matches the polarized Bjorken sum rule at $-0.10\sigma$ to $+0.20\sigma$ and the Gross--Llewellyn Smith valence-quark sum rule for $N_c = 3$ at $-0.32\sigma$ (ruling out $N_c = 2$ and $N_c = 4$ at the $10\sigma$ level), while the large-$x$ neutron-to-proton structure-function limit $F_2^n/F_2^p \to 3/7$ matches JLab MARATHON at $-0.71\sigma$. Incorporating the model's pion-cloud probability $P_L$ accounts for the flavor asymmetry $\bar{d} > \bar{u}$ of the nucleon sea, matching both the NMC Gottfried sum rule ($-0.41\sigma$) and the E866 Drell--Yan measurement ($-0.76\sigma$).
