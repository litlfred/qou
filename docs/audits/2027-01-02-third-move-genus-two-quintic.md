# The third move: the curve of genus 2, and the end of the nuclear chapter

2027-01-02. The owner agreed to this cut on 2027-01-02, with the paragraph on giant dipole resonances and neutron stars kept in the speculations.

## What moves

The last section of *Nuclear Interactions and Binding*, "Varying Euler Characteristic, Mirror Bundle, and Geometric Universality", is dissolved. I read each of its 14 pages in full. None of them is a conjecture, so no work item is needed.

| Page | Where it goes | What happens to the text |
|---|---|---|
| `rem:hyperelliptic-z5-classification-interpretation` | speculations | one error corrected, one unrelated paragraph to the Recycle Bin |
| `rem:bring-z5-descent` | speculations | **its claim was false**; it now says the opposite, with the reason |
| `rem:x5-bring-prym-jacobian` | speculations | **two statements were false**; corrected |
| `rem:weight-identification-consequences` | speculations | three sentences claimed more than the proposition they read; weakened |
| `rem:branch-phase-mass-tower-witness` | speculations | takes over the two rows of its table; the rest unchanged |
| `rem:e-minus-one`, `rem:q-zero-stokes-region-identification` | speculations | no word changed |
| `rem:u1-phase-tube` | stays in the main volumes, beside the one proof that uses it, in *Fluid Dynamics of the Brane* | shortened, 232 words to about 75 |
| `prop:tetrahedron-edge-q-weyl-bridge` with its proof, and `rem:tetrahedron-compact-vs-noncompact-duality` | stay for now | no word changed; the proposition is planned for MathlibContrib, and the remark explains it |
| section opening, table | Recycle Bin | |
| chapter closing | first paragraph to the Recycle Bin; second to the speculations, *Open Questions on Nuclei* | the second is now two pages, checked sentence by sentence (see below) |

The new chapter in the speculations is "Bring's Surface and the Curve $y^2 = x^5 - 1$". The old text of every changed or removed page is in the Recycle Bin, `retired-blocks/2027-01-02-varying-euler`.

## What was wrong

The paper proves, in Lean too, the genus of every quotient of Bring's surface by a group of its symmetries (`prop:bring-quotient-genus`). Three pages contradict it.

1. **`rem:bring-z5-descent`** said:

   > Picking one such $5$-cycle $\tau$, the quotient $\mathcal{B}_{\mathrm{Br}} / \langle \tau \rangle$ is a hyperelliptic curve of genus $2$ [...]. Up to isomorphism this genus-$2$ quotient is $\mathcal{X}_5 \colon y^2 = x^5 - 1$.

   The quotient has genus $0$. The page now says:

   > One could hope that $\mathcal{X}_5$ is the quotient of $\mathcal{B}_{\mathrm{Br}}$ by a $5$-cycle $\tau$ of $S_5$. It is not. A $5$-cycle has four fixed points on $\mathcal{B}_{\mathrm{Br}}$, and the quotient has genus $0$.

   It adds why no other map leads from Bring's surface to $\mathcal{X}_5$.

2. **`rem:x5-bring-prym-jacobian`** said that each character of $\mathbb{Z}_5$ occurs once in the cohomology of Bring's surface, with a "remaining weight-$0$ summand". Each occurs twice, and weight $0$ does not occur. It also said that Bring's surface has no Galois quotient of genus $2$. It has two, up to conjugation.

3. **`rem:x5-bring-weight-geometric-content`**, in *$q$-Geometry*, which stays, said:

   > Furthermore, $\mathcal{B}_{\mathrm{Br}}$ has no genus-$2$ Galois quotient because $S_5$ has no subgroups of index $2$ or $3$ with the requisite ramification.

   Now:

   > There is none $\mathcal{B}_{\mathrm{Br}} \to \mathcal{X}_5$ either: the Jacobian of $\mathcal{B}_{\mathrm{Br}}$ is isogenous to $E^4$ for an elliptic curve $E$, while that of $\mathcal{X}_5$ is simple, because the field $\mathbb{Q}(\zeta_5)$ acts on it and contains no imaginary quadratic field.

Smaller: the genera of hyperelliptic curves with such a symmetry are $2, 4, 5, 7, \ldots$, not every number from $4$; and Bring's curve is not near them, because it is not hyperelliptic.

I checked the fixed points by computer: four for a 5-cycle; two for a product of two transpositions.

## What the main volumes say now

- The last section of the nuclear chapter is "Quantum Gluing of a Tetrahedron", with this opening:

  > An ideal tetrahedron has three pairs of opposite edges, and each pair carries a cross-ratio. The proposition replaces the three cross-ratios by operators that commute up to powers of $q$, and says when the operators of glued edges commute. No other result of this chapter uses it. A remark compares these operators with those of the compact quantum tetrahedron.

- The page on the single phase tube:

  > Under the $\mathrm{U}(1)$-equivariant reduction observables depend on a single phase $\varphi \in S^1$. The three colour tubes of Bring's surface are then pictured as one $\mathrm{U}(1)$ phase tube; no proof of this is given. In this limit, $q = 1$, the braiding is symmetric, and an exchange of particles acts through the symmetric group $S_n$. The next proposition treats the case where the braiding is not symmetric.

- The chapter opening no longer announces "other Euler characteristics".
- In `symmetry-preserving-leptons` the last sentence goes. It said that the electron and the muon "fit into the $\mathbb{Z}_5$-graded structure" of $\mathcal{X}_5$, and pointed to a page that leaves. No page shows such a fit.

## The paragraph that is kept

The chapter closing had one paragraph on giant dipole resonances and neutron stars. It is now `rem:giant-dipole-resonances` and `rem:neutron-stars-five-equations`. I compared each statement with its Lean file and its computation. Three did not hold, or said too much.

| The paragraph said | What is there | The page says |
|---|---|---|
| two equations of state clear "all four astrophysical benchmarks" | the second, touching bags, has $\Lambda_{1.4} = 603$; the bound is $580$ | five equations were tried; one meets all four; the model does not say which to take, so this is not a prediction |
| the stars are "unconditionally causal" | the speed of sound was computed up to eight times the normal density, and one equation is capped by hand | that |
| the invariants of the lattice "extend directly" to both subjects, "without fitted parameters" | the lattice supplies the density and the symmetry energy; the rest are known models of nuclear physics; for the resonances, several versions were computed and none is selected | both said openly |

A fresh reading found that three measured values carried the wrong source. Corrected, with five new entries in the bibliography:

- the radius $12.45 \pm 0.65$ km is from Miller et al. (2021), not Riley et al.;
- the bound on $\tilde\Lambda$ is from the later paper on GW170817 (2019);
- the polarizabilities of tin and lead are the corrected values of Roca-Maza et al. (2015). For nickel the computation uses the uncorrected value; the page says so. With the corrected one the largest deviations are still $1.2$ and $2.8$.

The mass $2.02$, the radius $12.60$ km and the relation between polarizability and neutron skin are as in the files. Lean proves the relations between the formulas, not the formulas and not the stars.

A correction to what I wrote before: I had said that no other page covers this work. That is true of the resonances. For neutron stars, *Predictions and Falsifiers* has a passage (`prose:dense-matter-and-palatini-gravity-falsifiers`) with two of the five equations and other values of the binding and symmetry energies. The new page links to it. That passage is unchanged here.

## What the reader should know about the Recycle Bin

- **The unrelated paragraph** is on the weak mixing angle, the hyperbolic volumes of knots for the leptons, and a Stokes multiplier. *Observations* has the first and the third. The second is a negative result: with the rule used for the muon, the volumes of a whole class of knots fall short of the tau mass by a factor of at least $4.65$. In the paper it stood only here. It stays recorded in `docs/audits/2026-12-30-f8-f33-f45-strand-equality-volume-and-stokes-audit.md`.

## Literature

Riera and Rodríguez (1992) and Braden and Northover (2012) for the Jacobian of Bring's surface, both already cited. That a Jacobian with an action of $\mathbb{Q}(\zeta_5)$ in genus $2$ is simple is classical (Shimura and Taniyama); the reason is given on the page. No claim is new here.

## Before it can merge

- A fresh reading of the two new pages. The corrected pages have been read.
- No Lean file changes. No Lean build was run.
