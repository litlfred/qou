# Preregistration: the spin-½ Turaev–Viro bridge with a third strand

Owner card 2026-12-26 22:07Z, "Both, Wigner first", second part (owner-rulings row of that date). Bean qou-k0za.
Written and pushed before the script exists.

## The admissibility obstruction, and the construction it forces
With Kauffman–Lins labels n = 2j, a triangle (a, b, c) is admissible only if a + b + c is even. Three spin-½ edges give
1 + 1 + 1 = 3, so **no face of an all-spin-½ complex is admissible**. This is a parity fact, so a third strand must
change the edge labels. The symmetric way to do that, the same for every edge, is to let each edge carry its nucleon
strand **and** one third strand, both spin ½. The edge then carries ½ ⊗ ½ = 0 ⊕ 1, so its label runs over n ∈ {0, 2},
and every triangle becomes admissible or zero. No other number enters. This is the construction tested; it is a
Reading (owner-chosen premise), not a derivation of why the third strand is there.

## Amplitude and additive weights
Turaev–Viro weight of a labelled simplicial complex: Π_e Δ_e · Π_t Tet_t / Π_f θ_f (Kauffman–Lins, as in
`bulk_coefficients_derived/tv_hinge.py`), summed over every edge label in {0, 2}. Inadmissible labellings contribute 0.
Two bridges, both from §24 and `tv_log_bridge`:
- **Log (L½).** A cell's weight is its Möbius cumulant of log|Z| over its sub-simplices, times one scale
  s = b_pair / log|Z(edge)|.
- **Ratio (R½).** A cell's weight is b_pair · (exp(cumulant) − 1) / (Z(edge) − 1), so that the bond is b_pair.

Cells: bond, face, tetrahedron, hinge (two tetrahedra sharing one edge). The octahedron is not a simplicial complex; it
is not scored. Targets (production, ratio to b_pair): face 1.2204, tet 1.4893; hinge/tet 0.10621.

## Predictions
- **P1.** Under L½ the face/bond ratio is not within 10 % of 1.2204.
- **P2.** Under L½ the tet/bond ratio is not within 10 % of 1.4893.
- **P3.** Under R½ neither the face nor the tet is within 10 % of its target.
- **P4.** In neither bridge is the hinge/tet ratio within a factor 2 of 0.10621.

## Reading rule
If any bridge gets all three of face, tet and hinge within its window (10 %, 10 %, factor 2), that is a derivation
lead. The octahedron then gets a stated triangulation, and a Lean class is drafted before any wiring. Otherwise the
spin-½ bridge is a scope (a) negative under this construction. Nothing is wired either way.
