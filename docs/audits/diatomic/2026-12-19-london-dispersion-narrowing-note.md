# London dispersion from the corpus: what it supplies and what it lacks (bean qou-zf5a), 2026-12-19

Written before running anything. Scope (a). Nothing wired, nothing run.

## Literature first
- F. London, Trans. Faraday Soc. 33 (1937) 8: second-order dipole-dipole coupling gives V = -C6/R^6, and in the single-effective-frequency (Unsold) closure
  C6 = (3/2) alpha_A alpha_B I_A I_B/(I_A + I_B), with alpha the static polarizability and I an ionisation energy.
- Casimir and Polder, Phys. Rev. 73 (1948) 360: retardation turns R^-6 into R^-7 beyond R of order lambda; exact form
  C6 = (3 hbar/pi) integral over iw of alpha_A(iw) alpha_B(iw) dw, so it needs the dynamic polarizability.
- Slater and Kirkwood, Phys. Rev. 37 (1931) 682: alpha from the electron count and the radius, the standard semi-empirical route.
- Dalgarno and Lewis, Proc. R. Soc. A 233 (1955) 70: exact static polarizability of hydrogen, alpha = (9/2) a0^3, hence C6(H-H) = 6.499 a.u.
No corpus paper or audit treats dispersion: a corpus search on London, Casimir-Polder, Drude, Slater-Kirkwood, Unsold and polarizability finds only the unrelated Compton polarizability of the nucleon
(`qbeta_chirality_and_compton_polarizability`). The bean's target, alpha(C_nH_2n+2)/alpha(CH4) and C6 ratios, is therefore new ground, and the bean's own note says it is a derivation task.

## What the corpus supplies
1. The scales: a0 = lambda_C/alpha (Bohr radius), E_h, and the hydrogen-like level ladder (zf2a, passes Z = 1..10 with a stated Selected Z scaling), which would give the I_A of H and hydrogen-like atoms.
2. The size of an atom from the q-spiral rule, r_e = a0(|Q|/alpha)(1 + (pbar-1)/r) per period (Conditional, PR 13854), and the exponential strand-decay class (shape only, PR 15810).
3. Additive bond and atom data are not in the corpus.

## What it lacks (the gap)
- **Dipole matrix elements of the Coulomb states.** alpha = 2 sum |<n|d|0>|^2/(E_n - E_0) needs them; this is the same missing object that blocks zf1b (the Einstein A ratio). Without it even alpha_H = 9/2 a0^3 is a quantum-mechanics import, not a corpus result.
- **A polarizability of any atom heavier than H**, and the Casimir-Polder dynamic alpha(iw). The Unsold closure also needs I_A for many-electron atoms, which the corpus gives only for hydrogen-like ions and noble-gas peak positions (zf2c, a position test not a value).
- **A bond or group additivity rule**, which the alkane ratio test needs; zf5b waits on zf5a.
- The R^-6 form itself is not corpus-derived: it follows from second-order perturbation theory with a dipole operator, which the corpus has no tower for.

## Verdict
Nothing is derivable now. The dependent chain is dipole matrix elements, then hydrogen alpha, then Unsold C6 for H-H, then heavier atoms; the first link is the zf1b blocker. The only corpus-side move that is not an import is a Conditional reading
alpha ~ (r_e/2)^3 with the q-spiral r_e, which is a scaling guess with no derivation and a free proportionality (it would be a fit); it is not proposed. Missing objects, in order: Coulomb dipole matrix elements; many-electron I and alpha; a dispersion tower.
Stopping at the gap as instructed. A later test, if wanted, can be preregistered on the H-H value 6.499 a.u. and the noble-gas C6 series only after the matrix elements exist.
