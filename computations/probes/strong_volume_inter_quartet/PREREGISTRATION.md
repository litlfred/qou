# Preregistration: the strong-volume deficit as inter-quartet contacts (2026-12-05)

Beans `qou-h1e0`, `qou-brng`; issue #11836. Written and pushed **before** any AME2020 row is
scored by the probe in this directory. Diagnostic only; nothing is wired, nothing enters a proof.
AME2020 is the comparison boundary.

## Structural observation (geometry only, no AME; measured by `quartet_geometry_probe.py`)

Production edges carry the strand-pair cap `min(1, 3/deg)`. In the bulk (deg 12) that is 3/2
bond weights per nucleon. A disjoint tiling of the FCC lattice by Wigner quartets (regular
tetrahedra with one vertex on each sublattice, i.e. one per spin-isospin coset,
`prop:tetrahedral-simplicial-network-saturation` item 2) has 6 internal bonds per 4 nucleons,
also 3/2 per nucleon. Of a bulk nucleon's 12 contacts, 3 are inside its quartet and 9 go to
other quartets. So in the bulk the capped edge term weighs exactly the intra-quartet bonds and
nothing between quartets.

Literature frame: Wigner (1937, key `wigner1937`) supermultiplet saturation, in which a nucleon
saturates against the 3 partners of its spin-isospin quartet; Hafstad and Teller (1938, key
`hafstad-teller1938`): binding of 4n nuclei beyond their alpha particles is a constant per
alpha-alpha contact; Cook and Dallacasa (1987, key `cook-dallacasa1987`): FCC lattice nuclei
whose binding is a count of nearest-neighbour bonds, with no per-nucleon cap. The production
model has the Wigner saturation (the cap) but not the Hafstad-Teller term.

## Hypothesis C1

The missing bulk strong binding is a weight `w_x` per **inter-quartet** nearest-neighbour
contact, uncapped, added to production.

Quartet tiling rule, fixed in advance and not selected by score: the tiling by the translates
`(0,0,0)+2Z^3` of the tile `{000, 110, 101, 011}`. That tile is the production fill's own first
quartet (the four sites around the tetrahedral hole (1/2,1/2,1/2), closure A = 4). The other 7
offsets `o in {0,1}^3` give the other tilings; they are reported as an average and spread, never
used to choose.

## Predictions (scored by `inter_quartet_score.py`, written after this file is pushed)

Residual `R = B_AME + E_C - B_strong` (production strong part, corpus Coulomb), rows A >= 16.

- **Q1 (shape).** R is fitted through the origin better by inter-quartet contacts `X` than by
  raw contacts `E` or by `A` (higher R^2).
- **Q2 (flatness).** Mean R / X by band A 41-100, 101-160, 161-300 agrees within 3 %.
- **Q3 (surface).** R/A = m_V - m_S A^(-1/3) with m_S > 0, and the surface-to-volume ratio of X
  lies between 1.0 and 1.6 (raw contacts measure 1.27; AME a_s/a_v is 1.09).
- **Q4 (tiling robustness).** The spread of w_x across the 8 tilings is below 5 % for A > 40.
- **Q5 (light band).** C1 does not fix A <= 16 (that is the asymmetry/pairing gap, `qou-o16c`).

The implied `w_x` is a measurement against AME, not a derived weight. Recorded for a derivation
to be checked against: the bulk deficit 5.73 MeV per nucleon (a_v 15.41 - 9.68) over 9/2
inter-quartet contacts per nucleon gives about 1.27 MeV, near b_pair/2 = 1.139 MeV. Taking 1/2
from that would be numerology.

## What would make C1 derived

A corpus weight for a contact between two quartets that does not draw on the strand-pair budget,
for example the trace of the junction word between two tetrahedral words that share no vertex
(a colour-singlet exchange at the next order). That object is the open step on `qou-brng`.
The octahedral 6-cell weight (q-6j with a repeated colour, `qou-h1e0` audit of 2026-12-05) is a
different route to the same deficit and is not duplicated here.

## Run before scoring (disclosed)

`quartet_geometry_probe.py` was run before this file was pushed. It uses no AME value. It
reports: bulk inter-quartet contacts 4.40 per nucleon (tile 000; 4.44 averaged over the 8
tilings; 9/2 in the bulk), surface-to-volume 1.23 (tile 000) and 1.27 (average), and a
geometric tiling spread of the inter count up to 18 % at some A > 40. The Q4 threshold above
was written before that spread was seen and is left as written.
