**The picture.**

Hydrogen couples an electron to a small Borromean :refterm[proton]{#meqou-standard-model:categorical-proton}. The proton occupies the center as a compact $\mathcal{B}_3$ formed of three unknots with $\mathrm{Vol} \approx 7.328$. The electron is the word $e^- = \sigma_0\sigma_1\sigma_0 \in B_3$ ([electron knot](#meqou-standard-model:def:electron-knot)), whose closure is the Hopf link. It loops around the proton and Hopf-links to it.

```tex
\begin{tikzcd}[row sep=4em, column sep=5em]
  & \underset{\text{electron } e^- = \sigma_0\sigma_1\sigma_0}{\bigcirc\!\!\!\bigcirc}
    \ar[d, "\oplus"', "\text{Hopf}", dashed] & \\
  & \underset{\text{small } \mathcal{B}_3}{\bullet}
    & \\
  & \underset{\text{proton (anchor)}}{\mathrm{Vol} \approx 7.328} &
\end{tikzcd}
```

The Borromean volume pins the massive proton in place. The Hopf link has no hyperbolic volume. The electron mass $m_e$ is an input ($\mathrm{Cal}_e$). The Hopf link $\oplus$ provides the electromagnetic binding.

**Shell transitions as strand-adding curls.**

The ground state is $e_1 = e^- = \sigma_0\sigma_1\sigma_0$, with writhe $w = 3$. :refterm[Photon]{#meqou-standard-model:photon} absorption is the strand-adding curl: it appends the next generator,

$$
  e_n = \sigma_0\sigma_1\sigma_0\,\sigma_2\cdots\sigma_n \in B_{n+2}
  \;\longmapsto\;
  e_{n+1} = e_n\,\sigma_{n+1} \in B_{n+3}.
$$

Appending $\sigma_{n+1}$ is a Markov stabilisation, so the closure stays the Hopf link. The word stays Gröbner–Shirshov reduced, and the level shows as its length. Each curl raises the writhe by $1$:

$$
  n \to n + 1
  \qquad\Longleftrightarrow\qquad
  w \to w + 1,
  \qquad\text{so}\qquad
  n = w - 2 = 1, 2, 3, \ldots
  \quad\text{for}\quad w = 3, 4, 5, \ldots
$$

This is [the shell--writhe correspondence](#prop:hydrogen-shell-writhe). Where the added curls sit in the :refterm[brane]{#meqou-annexes:brane} tower is not derived for the three-strand electron braid $\sigma_0\sigma_1\sigma_0$.

**Backup reading.** If the electron is the trefoil $\sigma_0^3 \in B_2$, a level step adds two Reidemeister I curls on the same strand, $w \to w + 2$, and $n = (w - 1)/2$. That reading puts the ground state ($w = 3$) in the base space $\mathcal{S}_0$ and the extra curls of $w = 5$ in the blow-up $\mathcal{S}_1$. The sub-shell count below is also built on it.

**Sub-shells from resonance modes (backup reading).**

This count has not been derived for the three-strand electron braid $\sigma_0\sigma_1\sigma_0$. Its closure has two components, and no counterpart of the trefoil normal-bundle construction below is on record for it.

The embedded backup trefoil $T_{2,3}$ vibrates transversely within its normal bundle $N_{T_{2,3}}$ in the Bring surface. Laplacian eigenvalues on the trefoil curve govern the resonance frequencies. The mode integers $\ell = 0, 1, 2, \ldots$ label the standing-wave patterns:

- Mode $\ell = 0$: Uniform (no oscillation) — the $s$ orbital.
- Mode $\ell = 1$: One wavelength around the curve — the $p$ orbital.
- Mode $\ell = 2$: Two wavelengths — the $d$ orbital.

At linking level $n$, the Seifert surface has effective length proportional to $n$. Only modes with wavelength $\geq L/n$ fit. This yields the cutoff $\ell = 0, 1, \ldots, n - 1$. Each mode $\ell$ vibrates transversely in ambient $3$-space. Projected onto the sphere, the $2\ell + 1$ standing-wave orientations match the spherical harmonics $Y_\ell^m$. Thus:

$$
  \sum_{\ell=0}^{n-1} (2\ell + 1) =  n^2
  \quad\text{orbitals per shell.}
$$

This sum reproduces the observed capacity for all $n$.

**Note on geometric counting.**

The sum $\sum(2\ell + 1) = n^2$ matches standard quantum mechanics. The backup trefoil model identifies $\ell$ with trefoil resonance modes and $n$ with the writhe framing number. The natural candidate for the remaining step,

*the space of sections of the normal bundle $N_{T_{2,3}}$ of the trefoil in the :refterm[Bring's surface]{#meqou-foundations:brings-surface}, at total framing twist $k = 2(n-1)$, has dimension $n^2$,*

is false as written: a curve in a surface has a rank-one normal bundle, and even with rank two the modes $\ell < n$ span a space of dimension $4n - 2$, not $n^2$. [The mode count](#meqou-standard-model:prop:circle-modes-miss-atomic-shells) proves that for $n \ge 2$ no other knot, link or bundle rank gives $n^2$ either.

The two ingredients of the count have different sources, and only one of them is representation-theoretic. The $2\ell + 1$ orientations are the dimension of the irreducible $\mathrm{SO}(3)$ representation $V_\ell$ carried by the mode, matching the spherical harmonics $Y_\ell^m$. The cutoff $\ell \leq n - 1$ is not: it is the length-and-framing bound already used above, that only modes of wavelength at least $L/n$ fit along the Seifert surface. In the eigenvalue form $\lambda_\ell \leq \lambda_{n-1}$ this is an arithmetic consequence rather than a group-theoretic one, and it is proved with no symmetry group entering the argument.

**Fifteen-digit Hydrogen $1S$--$2S$, Rydberg $R_\infty$, exotic optical $1S$--$2S$ ladder, and $51\times$ proton-radius lock.** Evaluating the exact cleared Dirac--Sommerfeld bound-state equations (including exact $2S_{1/2} = 2P_{1/2}$ relativistic degeneracy, $\mathcal{O}((Z\alpha)^4)$ coefficient $11/64$, exact $1/n^3$ finite-nuclear-size scaling $6\,\delta\nu_{\mathrm{FNS}} = -7 c R_\infty (\alpha r_N / \lambda_C)^2 f_r^3$, and the exact positronium $\mathcal{O}(\alpha^4)$ Breit--annihilation coefficient $-719/1536$) strictly at QOU's zero-fit Form-C fine-structure constant $1/\alpha(0) = 137.035999173696$ and native cloudy-bag proton radius $r_p = 0.841433\;\mathrm{fm}$ tests atomic QED to parts per trillion. Because $d\ln(c R_\infty)/d\ln(\alpha^{-1}) = -2$, QOU's Form-C $\alpha(0)$ fixes the Rydberg constant to $R_\infty = 10{,}973{,}731.5686622\;\mathrm{m}^{-1}$ ($+0.0460\;\mathrm{ppb}$, or $+151.46\;\mathrm{kHz}$ on $c R_\infty$, against CODATA 2022 \cite{codata2022}). On the Hydrogen $1S$--$2S$ finite-nuclear-size shift, QOU's native $r_p = 0.841433\;\mathrm{fm}$ ($-968.835\;\mathrm{kHz}$) lies within $-1.573\;\mathrm{kHz}$ ($-0.638\;\mathrm{ppt}$) of the CREMA/CODATA-2022 muonic-hydrogen value $0.84075\;\mathrm{fm}$ ($-967.262\;\mathrm{kHz}$), whereas the pre-CREMA 2014 legacy radius $0.8751\;\mathrm{fm}$ (superseded in CODATA-2018 \cite{codata2018}) shifts the transition by $-80.65\;\mathrm{kHz}$ ($51\times$ larger), independently locking the smaller proton radius. Across the full four-system optical $1S$--$2S$ comparison boundary, QOU reproduces Hydrogen $1S$--$2S$ at $2{,}466{,}061{,}413{,}268{,}338\;\mathrm{Hz}$ ($+0.0330\;\mathrm{ppb}$ vs. Parthey/Matveev), the Deuterium--Hydrogen $1S$--$2S$ isotope shift at $670{,}994{,}334{,}559.8\;\mathrm{Hz}$ ($-0.0688\;\mathrm{ppb}$, $-46.2\;\mathrm{Hz}$ out of $671\;\mathrm{GHz}$), purely leptonic Muonium $1S$--$2S$ at $2{,}455{,}528{,}942.74\;\mathrm{MHz}$ ($+0.178\sigma$, $+0.709\;\mathrm{ppb}$), and pure $e^+ e^-$ Positronium $1^3S_1$--$2^3S_1$ at $1{,}233{,}607{,}216.48\;\mathrm{MHz}$ ($+0.024\sigma$, $+0.063\;\mathrm{ppb}$), while multi-loop bound-state Lamb-shift coefficients remain explicitly separated as comparison-boundary inputs.
