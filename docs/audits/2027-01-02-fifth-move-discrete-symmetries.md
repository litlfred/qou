# The fifth move: discrete symmetries of the atomic braid

Draft, 2027-01-02. Nothing is merged before the owner has seen it.

## What moves

The section "Atomic Braid Mass: Discrete Symmetries and CPT Closure" of *Nuclear Interactions and Binding* is dissolved. It has twelve pages with proofs, table and opening. I read all of them in full.

| Page | Where it goes | Why |
|---|---|---|
| `prop:type-b-fold-not-parity` with its proof | *Knots, Particles, and Confinement*, after the page on charge conjugation of braid words | a proved negative about the electron word; it says nothing about nuclei. Text unchanged |
| `conj:c-from-color-flavor-swap` | speculations, shortened, still open (bean qou-abke) | it rests on colour weights that nobody has constructed |
| `prop:isovector-chiral-residue` with its proof | speculations, as a short remark | its conclusion is arithmetic on an assumption; see below |
| `prop:bar-involution-plancherel` with its proof | Recycle Bin; two sentences in `prop:q-plancherel-measure-conjugation-identities` keep the fact | the same symmetry of the same hook products stands there. Its Lean file stays in the library, where seven other files use its definitions |
| `prop:mirror-baseline-cancellation` with its proof and Lean | Recycle Bin | counts crossings by an old rule; the rest is: a function of $Z + N$ does not change when $Z$ and $N$ are exchanged |
| `rem:soft-confinement-at-q0` with its table | Recycle Bin | its numbers are wrong (below) |
| section opening | Recycle Bin | |

The speculations get a section "Antiquarks and mirror nuclei" in *Open Questions on Nuclei*. The old texts are in the Recycle Bin, `retired-blocks/2027-01-02-braid-mass-discrete-symmetries`.

Three pages differ from the accepted plan. The plan kept the fold page in the nuclear chapter, shortened. It put the symmetry of the Plancherel weights on another page of that chapter. It sent the soft-confinement remark to the speculations.

## What was wrong

1. **Soft confinement.** The table said that the ten largest weights for 9 strands, and the twenty largest for 12 strands, carry more than $0.99$ of the total. I computed them at $q = 1.1085$ with the weights of the table, $1/H_\lambda(q)^2$ divided by their sum:

   | strands | partitions | largest | share |
   |---|---|---|---|
   | 9 | 30 | 10 | $0.84$ |
   | 12 | 77 | 20 | $0.82$ |
   | 15 | 176 | 20 | $0.62$ |

   The three weights for 3 strands were right. So the weight spreads out as strands are added, and there is no sharp cut. The remark also linked its level $\ell_* \approx 9.6$ to the defined confinement level, which is another quantity. No page used it.

2. **Mirror nuclei.** The old proposition assumed that the odd part of the binding is $2\kappa(Z - N)$ with one $\kappa$. The model takes the strong binding to be the same for mirror partners (`def:strong-charge-symmetric`), and this forces $\kappa = 0$ there. The Coulomb energy differs between mirror partners, but its difference $a_C (Z-N)(A-1)/A^{1/3}$ grows with the mass number $A$, so it does not have that form either. The remark now says so.

3. **Charge conjugation.** The old page listed what would follow, but its one open claim is an equation for the colour weights. The check it cited, over sixteen pairs of nucleons, used equal weights, for which the equation is trivially true. The page now says that it holds for equal weights and fails for some others; both are proved in Lean.

## What changes in the main volumes

- The chapter opening loses its link to the section.
- `reverse-limit-q-to-infinity`: a link to the conjecture becomes plain words, because the main volumes do not link into the speculations.
- `prop:q-plancherel-measure-conjugation-identities`: two sentences are added below the statement.

## Literature

The symmetry of hook lengths and of the balanced $q$-integers is standard; the page that keeps it cites Féray and Méliot. No claim is new, except the short argument for $\kappa = 0$, which uses only the definition of strong charge symmetry.

## Before it can merge

- The owner's yes to this cut.
- A fresh reading of the two pages in the speculations and of the two added sentences.
- One Lean file moved with its page and one went to the Recycle Bin. No Lean build was run.
