# Preregistration: saturation budget redistributed variationally (light-nuclei cluster term)

Date 2026-12-13, committed before any number of this rule is computed. Thread "Derive light-nuclei
cluster binding term". Follows PR #14202 (bean `qou-6ldx`), Addendum F (hybrid port cap), negative.

## Literature first

- Saturation of nuclear forces: each nucleon binds with a fixed capacity, so a nucleon with few
  neighbours concentrates its capacity on them (Heisenberg 1932, Wigner 1933 exchange forces;
  Wefelmeier 1937 and Hafstad and Teller 1938 alpha-cluster model, constant energy per alpha-alpha
  contact; named from memory, not ingested).
- Wigner SU(4) and the alpha quartet: in an N = Z quartet all six pairs are spatially symmetric, so
  every pair bond is fully occupied (Wigner 1937). Myers and Swiatecki (1997) congruence energy,
  about -10 exp(-4.2|I|) MeV, is the phenomenological trace of this; comparison context only, it is
  empirical and enters nothing here.
- Corpus, read before writing: `docs/audits/2026-12-05-port-cap-is-the-valence-budget.md` (the
  contact budget's edge term equals the valence maximum 6 in the bulk, "W6"),
  `docs/audits/2026-12-13-strong-deficit-cluster-term-and-first-cycles.md` (cluster coefficients of
  the bond network: wrong sign, too small), `docs/audits/2026-12-06-alpha-multiple-excess-16o-20ne.md`,
  PR #14202 Addendum F (edge-local hybrids F1, F2: negative).

## Rule S6 (primary)

Production (contact budget, class `BondShareIsContactCount`) gives every contact the share 1/2. In
the FCC bulk a nucleon has 12 contacts, so its load is 12 x 1/2 = 6 bond units (the W6 budget).

S6 keeps that per-nucleon budget and lets the occupancy be chosen variationally:

    maximise  sum_e w_e x_e   subject to  0 <= x_e <= 1,  sum_{e at v} x_e <= 6  for every nucleon v,

on the production complex and the production placement (mirror placement, `p_pref` / `n_pref`),
with production weights w_e (a = `b_pair_mev` for unlike pairs, b = a x `w_like_ratio` for like
pairs). The pair term s sum w_e (s = 1/2) is replaced by the LP optimum; cells, Coulomb and shell are
production's, exactly as in Addendum F. The budget 6 is production's own bulk load, not a parameter.

Why this is not a local neighbour-count rule: the occupancy of an edge depends on the whole graph
through the LP (a surface edge can only grow if both its ends have room).

Arithmetic: HiGHS proposes the optimum; the primal is snapped to halves (fractional b-matching
vertices are half-integral) and certified exactly in mpmath by a dual of the same snapped form, as
in `classical_arms_probe.certify_lp` with cap 6. An uncertified row is reported as uncertified.

## Nuclides

Primary set (identical to Addendum F, for comparability): He4, C12, O16, Ca40, Fe56, Sn120, Pb208,
U238, C13, N13. Shape set (reported, not in the criterion): Li6, Li7, Be9, B10, B11, N14, Ne20,
Mg24, Si28, S32, Ar36, Ca48, Ni58, Zr90.

## Criterion (same as Addendum F)

Pass only if, on the primary set with shell, mean |error| is lower than production for both A <= 16
and A >= 40, and no nuclide is worse than production by more than 2 points. Otherwise scope-(a)
negative. Comparison values are AME2020 (comparison only; nothing measured enters the rule).

## Forecast (written now)

He4 has degree 3 everywhere, so S6 sets every edge to 1 and reproduces F1 there (-28.7 % to -6.3 %).
I expect the other light nuclei to gain too. For heavy nuclei I expect a surface gain that overbinds
Pb208 and U238 by a few points, and so a fail on the "no row worse by 2 points" clause. If it fails,
nothing is wired. If it passes, it is a Conditional candidate only, needing a Lean class and an owner
card before any wiring.

---

# Addendum A (2026-12-13, committed before any number of these rules): the flat piece and the spikes

Coordinator, relaying the owner's standing "try the other options as backups" rule: attack the flat
10 to 14 % piece first, then an N = Z quartet term against the spikes with a fixed saturation limit.
Base for both: the production assembly above (contact budget, shell after), same placement.

## Rule C2 (flat piece): cell-pair second neighbours

Literature/corpus: `docs/audits/2026-12-07-strong-second-neighbour.md` tested second-neighbour pairs
on the older ROW base (pass, but the tail did not converge, P4 failed) and named a structural cut-off
that was *not* preregistered there: in the FCC Delaunay complex (tetrahedra and octahedra) the pairs
that share a cell are exactly nearest neighbours (cell edges) and second neighbours (octahedron
diagonals, distance √2 d); third neighbours share no cell. It asked for a preregistered test on
something its table did not fix. This is that test, on the contact-budget production (a different
base) and on the flat piece.

C2 adds, for every pair of sites at squared lattice distance 4 (octahedron diagonals),
y₂ · (1/2) · w, with w = a (unlike) or a · w_like (like), y₂ = e^{−3(√2−1)}/√2 (one-density Yukawa
ratio, `OneDensity`, nothing new). No third neighbours.

Predictions: P-C1 the flat band (A = 17 to 58 in the two lists) moves up by 4 to 9 points;
P-C2 the heavy primaries (A ≥ 90) move up by 4 to 9 points too (C2 is roughly extensive), so U238
goes over-bound by several points; P-C3 light A ≤ 16 moves by less than 4 points.

Bar C2: pass if the flat-band mean |error| (shell on) drops by at least 3 points and no heavy
primary (Sn120, Pb208, U238) gets worse by more than 2 points. Forecast: fails on U238.

## Rule Q6 (spikes): N = Z quartets under the saturation limit 6

Literature: Wigner SU(4) quartet, all six pairs fully bound; Hafstad–Teller alpha model.

A quartet is a complete tetrahedron of the production complex with exactly 2 protons and 2 neutrons
(the tetrahedra production already counts). **Saturation limit, fixed here:** a nucleon belongs to at
most one quartet (vertex-disjoint quartets), and a quartet may be promoted only if every member keeps
load ≤ 6 (production's bulk load) after its 3 quartet edges go to share 1 and its other edges stay at
1/2, i.e. 3 + (deg − 3)/2 ≤ 6, deg ≤ 9. Q6 promotes a maximum vertex-disjoint set of eligible
quartets (exact ILP), raising their 6 edges from share 1/2 to 1. Tested on the production base (not
on C2) so the two effects read separately.

Predictions: P-Q1 He4 → −6.3 % (one quartet, deg 3); P-Q2 C12, N14, B11 move up by 5 to 15 points;
P-Q3 Li6 gets over-bound (it has a pnpn tetrahedron but no deficit); P-Q4 heavy nuclei gain a
surface-sized term (quartets only where deg ≤ 9) and overbind Pb208/U238 by 2 to 6 points.

Bar Q6: pass if the spike mean |error| (He4, B11, C12, N14) drops by at least 5 points, Li6 stays
within 5 %, and no heavy primary gets worse by more than 2 points. Forecast: fails on Li6 or U238.

---

# Addendum B (2026-12-13, owner card 23:53Z "Q6 plus non-quartet correction"; committed before any number)

Q6 failed only on Li6 (+21.5 %) and Li7 (+10.6 %): it adds 6.35 MeV per quartet while production
already binds the non-quartet pair in Li6 too strongly. The correction must come from the same
saturation picture, not from a new constant.

## Derivation of the correction (no new parameter)

Wigner saturation, as used for Q6: a promoted quartet member puts its 3 ports into the 3 quartet
bonds at share 1. Under the port rule a nucleon has 3 ports, and a four-clique of degree-≤3
nucleons has no outside neighbour (corpus Lean lemma `mem_of_adj_of_clique_four`,
`docs/audits/2026-12-13-strong-deficit-cluster-term-and-first-cycles.md`). So a saturated quartet
member has no port left for any bond to a nucleon outside its quartet: those edges go from share 1/2
to 0. Q6's own limit (load ≤ 6) was a bound; this replaces it by the port count it rests on, only on
promoted quartets.

## Rules

- **Q6s (primary):** Q6's quartet selection unchanged (vertex-disjoint pnpn tetrahedra, members
  deg ≤ 9, maximum set by exact ILP). Promoted quartet edges 1/2 → 1. Every edge with exactly one end
  in a promoted quartet, or with ends in two different promoted quartets, 1/2 → 0. Cells unchanged.
- **Q6s+ (secondary):** as Q6s, and every face, tetrahedron and hinge cell that contains a member of
  a promoted quartet and any vertex outside that quartet is removed (the same port argument applied
  to cells).

## Predictions

P-B1 He4 unchanged from Q6 (−6.3 %; no outside neighbour). P-B2 Li6 moves down from +21.5 % to
within ±8 % under Q6s; Q6s+ lower still. P-B3 Ca40, Ar36, S32 (several promoted quartets) lose
binding against Q6 and may end below production. P-B4 nuclei from Fe56 up are unchanged.

## Bar (same as Q6)

Pass if the spike mean |error| (He4, B11, C12, N14) drops at least 5 points below production, Li6 is
within 5 %, and no heavy primary (Sn120, Pb208, U238) is worse by more than 2 points. Also reported:
Li7 and the flat band. Forecast: Q6s fails narrowly on Li6 (about +7 %); Q6s+ may pass Li6 but lose
the spike gain at C12/N14.

---

# Addendum C (2026-12-13, the remaining card options run as backups; committed before any number)

## C2o: C2's heavy end, restricted to complete octahedra

C2 counted every pair at squared distance 4. In this FCC lattice every such pair is a diagonal
(offset ±2 on one axis) of the octahedron centred at its midpoint. The cell-pair reading of the
2026-12-07 audit says a diagonal pair acts because the two nucleons *share a cell*; a cell exists
only when all six of its sites are occupied. C2o therefore counts a diagonal only if its octahedron
is complete. Same y₂ and share 1/2 as C2. This is the only restriction the reading itself supplies;
no fall-off with A is put in.

Forecast: complete octahedra grow with the volume, so C2o is still extensive and removes mainly
surface diagonals. U238 stays over-bound (about +3 to +4 %); fail on U238 likely.

## C2+Q6 and C2o+Q6: combined

The two terms act on disjoint objects (diagonal pairs; promoted quartet edges), so they add. Bar:
the C2 bar (flat band −3 points, no heavy primary worse by > 2) **and** the Q6 bar (spikes −5
points, Li6 within 5 %). Forecast: fails on Li6 (Q6) and U238 (C2).

## D: load-conserving quartets (the non-quartet sharing)

Q6 raised a quartet member's load without paying for it; Q6s paid with all of its outside bonds.
D conserves load: a promoted quartet member keeps load ℓ = max(deg/2, 3) (its production load, or
its 3 ports if that is more), puts 3 into its quartet bonds at share 1, and spreads ℓ − 3 evenly over
its deg − 3 outside edges: share (ℓ − 3)/(deg − 3) (0 when deg ≤ 6). An edge between two nucleons
offering different shares takes the smaller (an edge needs both ends). Non-quartet nucleons offer
1/2. Quartet selection as Q6. Cells unchanged.

Predictions: He4 −6.3 % (deg 3); Li6 like Q6s (its quartet members have deg ≤ 6); C12 to Ar36 gain
less than Q6, roughly zero where members have deg near 9; nothing moves from Fe56 up. Bar as Q6.
Forecast: Li6 still near +9 %, fail.

The α–d separation (AME 1.47 MeV) is a measured value and appears only as comparison context.
