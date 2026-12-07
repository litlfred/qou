# F15d pre-registration: the resistance network as a collision cushion (no numbers)

Owner, verbatim (2026-12-01 ~09:53Z, owner-rulings row of that time): *"resistence elecrticla
network act as cushinos ontwo particles interactingcollding. it is where collision energy is
absorbed and districbuted through the tetrahdra k graph tower.."* and *"all forces/ lie-braid
operators act on network in sub q-scale lengths... (see recent discussion on not jsut going up
but going down to subplanck tower)"*. A modelling direction to formalise first; nothing is
adopted (#10604). Text that already exists elsewhere is cited, not copied (#10637). Written
before any proof or computation.

## (0) What the corpus already establishes

Cited, not restated:
- **Sub-Planck discussion.** `docs/external/2026-11-30-owner-paste-triage-steps-photon-charp.md`,
  addendum rows P16–P22 and G3, G6–G9.
- **Downward (refinement) tower.** `MathlibExt/Electrical/StellarRefinement.lean`,
  `StellarTower.lean` and `RefinementTower.lean` (`effRes_tower`).
- **Braid relation as Y–Δ.** `CitedStarTriangle.lean` (`electrical_braid`,
  `lp_braid_params_eq_kks_reverse`, `kennelly_is_starMesh`) and
  `QOU/GrobnerShirshov/ElectricalTL.lean`.
- **Rayleigh monotonicity.** `Kron.lean` (`rayleigh`).

## (1) The cushion, stated precisely

A nucleon is a positive definite grounded network `M` (the colour ladder `T`, by item 5 of
`prop:colour-ladder-massive-kenyon-chain`). `A` nucleons are glued pairwise on `K_A` by a PSD
coupler `C` at the same sites (the attachment is a CHOICE, as in F15c). The absorbed collision
energy for a unit injected current is the Dirichlet energy of the response, `E = e·L⁻¹e`
(Thomson). Two readings, both CHOICES, neither adopted:
- **R-A (one port).** Current enters at site `t` of nucleon 1 and leaves to ground.
  `E_A = R_A = e_{1t}·L_A⁻¹e_{1t}`.
- **R-B (two-port collision).** Current enters at nucleon 1, site `t`, and leaves at nucleon 2,
  site `t`. `E_B = (e_{1t} − e_{2t})·L_A⁻¹(e_{1t} − e_{2t})`.

Binding is the energy drop on gluing, `D = E_free − E_glued`. Per level, `κ = E_glued/E_free`.

## Hypotheses (H) and what decides them

- **H1 (sign, κ < 1).** Gluing adds PSD conductance, so `E` cannot rise (Rayleigh); `κ ≤ 1` in
  every reading. Expect PASS (cited plus the Lean below).
- **H2 (block solution).** With `M u = e_t` and `(M + A C) w = e_t`: the glued system is solved
  by `x₁ = (u + (A−1)w)/A` and `x_b = (u − w)/A` (`b ≠ 1`). Hence
  `R_A = (R(0) + (A−1)R(A))/A` and `E_B = 2 R(A)`, with `R(y) = e_t·(M + yC)⁻¹e_t`.
  Pass = Lean (vector identity).
- **H3 (decisive: convexity).** `y ↦ R(y)` is convex for `M` positive definite and `C` PSD
  (variational form `R(y) = max_x [2e·x − x·(M + yC)x]`). Hence `δ(y) = R(0) − R(y)` is concave
  with `δ(0) = 0`, and:
  - R-A: `D(3)/D(2) ≤ 2` and `D(4)/D(2) ≤ 3`;
  - R-B: `D(3)/D(2) ≤ 3/2` and `D(4)/D(2) ≤ 2`.
  Both are far below AME `3.813`, `12.72` (comparison only). Pass = Lean. If convexity failed,
  the cushion could escape.
- **H4 (downward tower inert).** Along a Kron-exact refinement tower every effective resistance
  between coarse vertices is the same at every level (`effRes_tower`, cited). So summing the
  cushion over up and down levels multiplies `E` by a common count and leaves every ratio
  unchanged.
- **H5 (braid moves inert).** The electrical braid move is the Y–Δ move (cited), which preserves
  the response matrix. So braid moves change no cushion energy. The generators `u_i(a)` add a
  conductance, which is a PSD edge term, so H1–H3 cover them.

Verdict rule: if H3 passes, the cushion is a no-go for the ratios in both readings (the sign is
right, κ < 1, but the binding is sub-pairwise). Report as REFUTED-(a) with the Lean name.
