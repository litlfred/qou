# Preregistration: the logarithmic Turaev–Viro bridge to additive cell weights

Owner card 2026-12-26 22:00Z, "New math: derive cell weights" (owner-rulings row of that date). Bean qou-k0za.
Written and pushed before the script exists.

## Literature first
- Ponzano–Regge (1968), Roberts (1999): at q = 1, |6j| ~ cos(S_Regge)/√V, with S_Regge additive over edges.
- Taylor–Woodward, *6j symbols for U_q(sl₂) and non-Euclidean tetrahedra* (arXiv math/0305113): for q a root of unity
  or q real positive, the semiclassical 6j asymptotics are governed by non-Euclidean tetrahedra.
- Costantino, *6j-symbols, hyperbolic structures and the Volume Conjecture* (arXiv math/0611399), and Belletti–Yang
  (arXiv 2308.13864): the exponential growth rate of quantum 6j symbols is the volume of a (generalised, truncated)
  hyperbolic tetrahedron.
- So the literature's bridge from the multiplicative state sum to an additive quantity is the **logarithm**: log|6j| is
  asymptotically additive (a volume). All of these results hold for **large** spins. Here the labels are small (spin 1),
  so the literature motivates the rule but does not prove it at these labels. Abstracts read via export.arxiv.org on
  2026-12-26; the full texts are not in `library/`.
- Corpus: `bulk_coefficients_derived` RESULTS §22–24. §24 tested the *ratio* bridge (η₁ − 1) and the fixed-label
  connected part (exactly 0); both fail. The logarithm has not been tested.

## The rule (L)
Kauffman–Lins conventions as in `tv_hinge.py` (labels n = 2j). The Turaev–Viro weight of a labelled complex is
Π_e Δ_e · Π_t Tet_t / Π_f θ_f. The additive weight of a cell is its **cumulant of log|Z|**: log|Z(cell)| minus the
cumulants of its proper sub-cells (Möbius inversion over the face poset). One scale s is fixed by the bond:
s = b_pair / log|Δ₂|. No other number is chosen.

Labelling: every nucleon bond carries n = 2 (spin 1), as in §24.
- **L0.** All labels fixed. Then the cumulants are the local factors: bond log|Δ₂|, face −log|θ(2,2,2)|,
  tet log|Tet(2,2,2;2,2,2)|, hinge 0.
- **L1.** As §24's B1: the label of an edge shared inside a composite cell is summed over {0, 2, 4}. The hinge cumulant is
  then log η₁. The octahedron is cut into four tetrahedra about one diagonal, whose label is summed over {0, 2, 4}.
  That cut is a choice, so the octahedron is reported but not scored.

Targets (production, `derive.json`, ratio to b_pair): face ρ = 1.2205, tet ρ² = 1.4897, hinge/tet η_TV = 0.10621.

## Predictions
- **P1.** Under L0 the face cumulant is **negative** (|θ(2,2,2)| > 1), so L0 gives the face the wrong sign. *I expect this
  to hold, from §24's identity η_TV = −1/(Δ₂θ(2,2,2)).*
- **P2.** Under L0, log|Tet| / log|Δ₂| is **not** within 10 % of ρ² = 1.4897.
- **P3.** Under L1 the hinge weight s·log η₁ is more than 3 × production's w_hinge (so excluded by §23's linear demand).
- **P4.** No variant reproduces all three production ratios to within 10 %.

## Reading rule
If P4 fails (one variant reproduces all three), that is a derivation lead: the octahedron then gets scored, and a Lean
class is drafted before anything is wired. If P4 holds, the log bridge is a scope (a) negative at spin-1 labels.
Nothing is wired either way.
