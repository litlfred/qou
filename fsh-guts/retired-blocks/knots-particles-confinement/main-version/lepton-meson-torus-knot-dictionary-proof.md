The lepton assignment follows from the torus-knot mass tower \cite{jones1987}. In the backup reading used here, the :refterm[electron]{#electron-knot} is the trefoil $T(2,3)$ (3 crossings), the muon is the cinquefoil $T(2,5)$ (5 crossings), and the tau is the septafoil $T(2,7)$ (7 crossings), each a braid $\sigma_1^n$ in $H_2(q)$. In the canonical Hopf-link model the electron is instead the word $\sigma_0\sigma_1\sigma_0 \in B_3$, whose closure is the Hopf link; its crossing count is still $3$, so the first-generation label is unchanged, while the muon and tau entries are read in the two-strand tower.

The :refterm[meson]{#categorical-meson} assignment uses the quark flavour–lepton partner relation. Each quark is an unknot strand carrying one crossing letter, whose orientation ($\sigma$ or $\sigma^{-1}$) is the quark's own. Its index is the crossing count of its lepton partner: $3$ for the $u$- and $d$-quarks (partner $T(2,3)$) and $5$ for the $s$-quark (partner $T(2,5)$). These indices are generation labels, not crossings carried by the quark strands. A meson $q_1\bar{q}_2$ at $H_3$ is assigned the label sum $n_1 + n_2$:

- $\pi$: $\bar{u}d = 3 + 3 = 6$
- $K$: $\bar{u}s = 3 + 5 = 8$
- $\phi$: $s\bar{s} = 5 + 5 = 10$; $\eta$ sits at the same rung but is an $\mathrm{SU}(3)_{\mathrm{f}}$-octet mixture of $u\bar{u}$, $d\bar{d}$ and $s\bar{s}$ rather than pure $s\bar{s}$

The meson's braid word is the Hopf class $\sigma_0^{\pm 2} \in B_2$ (:refterm[meson]{#categorical-meson}), with normal forms $\sigma_0^2 = \mathbf{1} + h\sigma_0$ and $\sigma_0^{-2} = (1+h^2)\mathbf{1} - h\sigma_0$ in $H_2(q)$. The label sums above index the meson rows; they are not crossing counts of the word.

## Lepton and meson words

| Feature | Lepton ($H_2$) | Meson ($H_2$) |
|---|---|---|
| Braid type | $\sigma^n$ (all positive) | $\sigma^{\pm 2}$ (Hopf link; $\pi^\pm$) |
| Hecke eigenvalue | $q$ only (highest weight) | $q^{\pm 2}$ on $(2)$, $q^{\mp 2}$ on $(1,1)$ |
| Mass formula input | $\mathrm{Vol}(4_1)/\hbar_q^2$ (hyperbolic volume) | none from volume: the Hopf link has volume $0$, so $m_\pi$ is a calibration |

Both words lie in the two-strand torus family. The lepton mass ratio is read from a hyperbolic volume, and the meson, whose closure is the Hopf link, has no volume-derived mass. An earlier form of the meson word, $(\sigma_0\sigma_1)^2\sigma_1\sigma_0 \in B_3$ with six crossings, gave a different comparison, with a symmetric-channel share of the Markov trace; that word closes to a knot and is no longer the meson. $\square$
