# Light as a network: the mathematics, proved

Owner, verbatim, relayed by swarm manager #2 (2027-01-02):
- *"keep pushing on FSC with the dual networks.   formalize and lean prove all."*
- *"does an edge cost exactly one twist of L per tick"*
- *"T"*

Roles: swarm manager #2 coordinates; this note and its Lean prove the mathematics; the all-strands worker (session_01EucfRm6QEdDzqJjxFoTDu5) writes the note that tests the premises; the checker reads.

Setting, given by the manager and not read from a page: light is a network whose edge with charge n is the strand L^n, and each such edge turns once per tick under the time operator T.

## 1. Rules, fixed before the proofs

- **D1.** General statements first, with the line L as one instance. The proofs are over a commutative ring or a commutative group where possible. Order, fields and π are used only where a statement needs them, in a separate archimedean file.
- **D2.** Search first and reuse. Nearby results already in the corpus:
  - `twist_tpow` (T2TwistTensorPower), `turn_line` and `Time.balance` (MathlibExt/CategoryTheory/LineCrossing);
  - `parallel_two_channel_completion_of_squares` (TopologicalFoldingRebound), `returns_are_parallel` (Electromagnetism/LastTick);
  - `star_plaquette_coulomb`, `static_star_coulomb`.
- **D3.** Nothing about 137, no definition for a page, no new choice. Which statements are proved and which are cited is said for each.
- **D4.** Numbers for small networks are given as exact integer potentials (cleared), checked in Lean and by a script. They are not compared with any measured value.

## 2. What is proved

Lean:
- `QOU/Electromagnetism/DualNetworks.lean`: 20 theorems over a commutative group or ring; order only in `thomson_unique`.
- `QOU/Transcendental/Observations/StarPlaquetteResistance.lean`: 1 theorem, the one archimedean statement (ℝ, π).
Both pass lean-direct (`-DautoImplicit=false -s 65536`) with exit 0 and no warnings. All 21 theorems use at most `propext`, `Classical.choice`, `Quot.sound`, with no `sorry`.
Check script: `docs/audits/scripts/dual_networks_check.py` (integers and sympy, exact, 19/19).

**1. Time on the powers of a line.** Take a commutative group M, a function t: ℤ → M and a full turn λ, with the balance law t(a + b) = t(a)·t(b)·λ^{ab}.
- If u² = λ and g·u = t(1), then t(n) = gⁿ u^{n²} for every integer n (`line_time`). The proof shows t/(gⁿu^{n²}) is a homomorphism equal to 1 at 1 (`hom_one`, `gauss_balanced`). Also t(0) = 1 (`time_zero`).
- If the time of L\* is the time of L, that is t(−1) = t(1), then g² = 1 (`dual_time_sign`).
- *Not proved here:* the step from the category to this equation. It needs T to be a scalar t(n) on every Lⁿ and the full turn of L^a with L^b to be λ^{ab}. `Time.balance` (MathlibExt/CategoryTheory/LineCrossing) gives T(X ⊗ Y) = (T X ⊗ T Y) ∘ turn(X, Y), and `turn_line` gives the full turn of the line. Whether both are scalars on every power is a premise, and the premise note tests it.
- *Answer to "does an edge cost exactly one twist of L per tick":* on the edge of charge n the time is gⁿ u^{n²}. The cost is quadratic in the charge, u^{n²}, not n times one twist. The linear part gⁿ is a sign with g² = 1.

**2. One loop.** (r₁ + r₂)(r₁(n − m)² + r₂m²) = ((r₁ + r₂)m − r₁n)² + r₁r₂n² (`one_loop`).
- At the minimum, (r₁ + r₂)m = r₁n, and the two branches have the same voltage: r₂m = r₁(n − m) (`one_loop_parallel`, the parallel law).
- The least energy is r₁r₂n²/(r₁ + r₂) (script).
- This is the scalar case of `parallel_two_channel_completion_of_squares` and matches `returns_are_parallel`.

**3. Thomson's principle, on any finite network** (`thomson`, `thomson_unique`). Take edges E with head and tail in vertices V, resistances r, and a flux i whose voltage drops come from a potential, r_e·i_e = p(head e) − p(tail e) (no mesh currents).
- For every flux z without divergence, E(i + z) = E(i) + E(z), with E(z) = Σ r_e z_e². The cross term vanishes because a gradient pairs with a flux only through its divergence (`gradient_pairing`).
- Over an ordered ring with r_e > 0, a flux with the same divergence and no more energy is i itself. So it is unique, with no freedom left.
- Two fluxes with the same divergence differ by a flux without divergence (`div_sub`). So the mesh currents are exactly the fluxes without divergence.
- *Not in Lean:* that this space has dimension |E| − |V| + (number of components), the number of independent cycles. That is the standard dimension of the cycle space (Kirchhoff). It is cited.

**4. Resistances and planar duality.** With unit resistances, the effective resistance across an edge is read off an exact integer potential ψ with Lψ = k(δ_a − δ_b), R = (ψ_a − ψ_b)/k. Each potential is checked in Lean by `decide`.

| Network | Edge | R | Lean |
|---|---|---|---|
| tetrahedron | any | 1/2 | `K4_edge` |
| two joined tetrahedra (bipyramid) | rim (between two rim corners) | 2/5 | `bipyramid_rim` |
| bipyramid | spoke (rim corner to tip) | 7/15 | `bipyramid_spoke` |
| triangular prism | triangle edge | 8/15 | `prism_triangle` |
| prism | rung | 3/5 | `prism_rung` |

- *Duality.* The prism is the planar dual of the bipyramid. A rim edge lies between a face on each tip, so its dual is a rung; a spoke lies between two faces on one tip, so its dual is a triangle edge.
- *The pairs sum to 1:* 2/5 + 3/5 = 1, 7/15 + 8/15 = 1, and 1/2 + 1/2 = 1 for the self-dual tetrahedron (`dual_pairs`, cleared).
- *Cleared tree form* (script): R_e = 1 − T(G − e)/T(G) = T(G/e)/T(G), with T = 16, 75, 75 spanning trees. For example, rim 1 − 45/75 and spoke 1 − 40/75.
- *Not in Lean:* the general deletion–contraction identity T(G) = T(G − e) + T(G/e), Kirchhoff's R_e = T(G/e)/T(G), and the planar duality R_e + R\*_e = 1 in general. They are cited as standard and checked on these five cases only.

**5. The shift of charges** (`gauss_shift`). For a unit u of a commutative ring and a finite set S of charges shifted by n,
Σ_{m ∈ S + n} u^{−m² + 2mn} = u^{n²} Σ_{k ∈ S} u^{−k²},
because −(k + n)² + 2(k + n)n = −k² + n². For a subgroup H of charges with n ∈ H the shift maps H to H. An infinite sum over H needs convergence or a formal setting, which is not supplied here.

**6. The far field and the edge resistance** (`star_plaquette_resistance`).
- *The statement.* Give every link of the four-dimensional star lattice the conductance κ, with κ·r = 1. The field of a unit charge at rest then solves κ·div = source, and it equals r/(4π|x|) up to C|v|⁻³. So the strength of the 1/|x| tail is the edge resistance divided by 4π. The proof uses that the field equation is linear (`div_static_smul`, proved over a commutative ring in `DualNetworks.lean`) on top of `star_plaquette_coulomb`.
- *The lattice.* The star lattice in four dimensions has the ten steps ±p₀, …, ±p₄ with Σ pₐ = 0. A charge at rest along p₀ sees the projected lattice, whose neighbours are the body-centred cubic steps (±1, ±1, ±1). |x| is the position in space in those units.
- *What it assumes:* the plaquette action with equal weights, the linear coupling of the charge, and the direction of rest p₀ (from `star_plaquette_coulomb`). Whether light is this lattice is not claimed.

## 3. Not done here

No number is compared with a measured value, and nothing is said about 137 (D3). No page definition and no new choice. Whether the time of a charge-n edge is a scalar, and whether light is a network of strands Lⁿ, are premises for the premise note.
