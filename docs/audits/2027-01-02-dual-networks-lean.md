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
- `QOU/Electromagnetism/DualNetworks.lean`: 32 theorems over a commutative group or ring; order only in `thomson_unique` and `face_two_four`.
- `QOU/Transcendental/Observations/StarPlaquetteResistance.lean`: 1 theorem, the one archimedean statement (ℝ, π).
Both pass lean-direct (`-DautoImplicit=false -s 65536`) with exit 0 and no warnings. All 33 theorems use at most `propext`, `Classical.choice`, `Quot.sound`, with no `sorry`.
Check script: `docs/audits/scripts/dual_networks_check.py` (integers and sympy, exact, 31/31).

**1. Time on the powers of a line.** Take a commutative group M, a function t: ℤ → M and a full turn λ, with the balance law t(a + b) = t(a)·t(b)·λ^{ab}.
- If u² = λ and g·u = t(1), then t(n) = gⁿ u^{n²} for every integer n (`line_time`). The proof shows t/(gⁿu^{n²}) is a homomorphism equal to 1 at 1 (`hom_one`, `gauss_balanced`). Also t(0) = 1 (`time_zero`).
- If the time of L\* is the time of L, that is t(−1) = t(1), then g² = 1 (`dual_time_sign`).
- *Not proved here:* the step from the category to this equation. It needs T to be a scalar t(n) on every Lⁿ and the full turn of L^a with L^b to be λ^{ab}. `Time.balance` (MathlibExt/CategoryTheory/LineCrossing) gives T(X ⊗ Y) = (T X ⊗ T Y) ∘ turn(X, Y), and `turn_line` gives the full turn of the line. Whether both are scalars on every power is a premise, and the premise note tests it.
- *Sharper, with no root needed* (`line_time_square`; the checker's improvement). If t(−1) = t(1), balance alone gives t(1)² = λ: put a = 1, b = −1. Then u = t(1) and g = 1 is a valid choice, and t(n) = t(1)^{n²} exactly. So the sign g of `line_time` is only the choice of the root u, not a property of the edge.
- *Answer to "does an edge cost exactly one twist of L per tick":* for charge ±1, yes. For charge n, exactly n² times the time of L, under the premises above.

**2. One loop.** (r₁ + r₂)(r₁(n − m)² + r₂m²) = ((r₁ + r₂)m − r₁n)² + r₁r₂n² (`one_loop`).
- At the minimum, (r₁ + r₂)m = r₁n, and the two branches have the same voltage: r₂m = r₁(n − m) (`one_loop_parallel`, the parallel law).
- The least energy is r₁r₂n²/(r₁ + r₂) (script).
- This is the scalar case of `parallel_two_channel_completion_of_squares` and matches `returns_are_parallel`.
- *Exact only for real currents.* If the loop charge m runs over the integers, the sum over m is the parallel law times a theta factor that depends on n·r₁/(r₁ + r₂) modulo 1 (the premise note, #22966, §3). The identity above holds for every m; what fails for whole charges is that the minimum is attained.

**3. Thomson's principle, on any finite network** (`thomson`, `thomson_unique`). Take edges E with head and tail in vertices V, resistances r, and a flux i whose voltage drops come from a potential, r_e·i_e = p(head e) − p(tail e) (no mesh currents).
- For every flux z without divergence, E(i + z) = E(i) + E(z), with E(z) = Σ r_e z_e². The cross term vanishes because a gradient pairs with a flux only through its divergence (`gradient_pairing`).
- Over an ordered ring with r_e > 0, a flux with the same divergence and no more energy is i itself. So it is unique, with no freedom left.
- Two fluxes with the same divergence differ by a flux without divergence (`div_sub`). So the mesh currents are exactly the fluxes without divergence.
- *Not in Lean:* that this space has dimension |E| − |V| + (number of components), the number of independent cycles. That is the standard dimension of the cycle space (Kirchhoff). It is cited.
- *Not in Lean either: the existence of the potential flux* for a given divergence. `thomson` takes the flux i and the potential p as given. Existence is standard for a connected network with positive resistances and total divergence 0, over a field.

**4. Resistances and planar duality.** With unit resistances, the effective resistance across an edge is read off an exact integer potential ψ with Lψ = k(δ_a − δ_b), R = (ψ_a − ψ_b)/k. Each potential is checked in Lean by `decide`. That it is the only one up to a constant (the graph is connected) is standard and not in Lean.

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
- *The statement.* Give every face of the plaquette action on the four-dimensional star lattice the weight κ, with κ·r = 1. For a charge at rest the face spanned by p₀ and p_b acts as the space link along p_b, and κ is the conductance of that link. The field of a unit charge at rest then solves κ·div = source, and it equals r/(4π|x|) up to C|v|⁻³. So the strength of the 1/|x| tail is the edge resistance divided by 4π. The proof uses that the field equation is linear (`div_static_smul`, proved over a commutative ring in `DualNetworks.lean`) on top of `star_plaquette_coulomb`.
- *The lattice.* The star lattice in four dimensions has the ten steps ±p₀, …, ±p₄ with Σ pₐ = 0. A charge at rest along p₀ sees the projected lattice, whose neighbours are the body-centred cubic steps (±1, ±1, ±1). |x| is the position in space in those units.
- *What it assumes:* the plaquette action with equal weights, the linear coupling of the charge, and the direction of rest p₀ (from `star_plaquette_coulomb`). Whether light is this lattice is not claimed.

**7. Squared charges over the states of N letters** (`sum_sq_even`, `alt_sum_charge`, `alt_sum_sq_charge`, `vw_instance`).
- Already on main: `GenericChargeVertex.sum_sq_exterior`, 4·Σ_{all subsets} Q² = 2^N (Σ c² + (Σ c)²), and `matter_eq_antimatter`, which gives even = odd for N odd with total charge 0.
- New here: for every N ≥ 3, with no condition on the total, the even subsets carry exactly half, 8·Σ_{even} Q² = 2^N (Σ c² + (Σ c)²). The reason is that the alternating sum Σ_S (−1)^{|S|} Q_S² vanishes for N ≥ 3, which is also proved.
- *Instance V + W\*:* charges 1, 0, −1/3, −1/3, −1/3, written times 3 as 3, 0, −1, −1, −1 to stay in ℤ. The total is 0, the sum of squares is 12 (that is 4/3), and the even states give 48 (that is 16/3, one generation). Checked by `decide`.

**8. The time operator on bound strands** (`bound_time`, `strand_time`, `generation_exponents`). Two strands cross themselves with the factors s·q and −s·q⁻¹, have curls s·q^d (V, degree d) and s·q^e (W, degree e), and a full turn of the two is s². Balance then gives, on Λᵃ W ⊗ Λᵇ V, the scalar τ = (s qᵉ)ᵃ (s q^d)ᵇ (s q⁻¹)^{a(a−1)+b(b−1)} s^{2ab}.
- If s^{d+e} q = 1, which `strength_of_bound_line` gives for d + e odd, then τ^{d+e} = q^{(d+e)(ea + db − a(a−1) − b(b−1)) − (a+b)²}.
- For the single strands: T_W^{d+e} = q^{e(d+e)−1} and T_V^{d+e} = q^{d(d+e)−1}.
- *Instance d = 2, e = 3:* T_V⁵ = q⁹ and T_W⁵ = q¹⁴. On the six multiplets (a, b) = (0,0), (2,0), (1,1), (3,1), (0,2), (2,2), T⁵ = q⁰, q¹⁶, q²¹, q⁹, q⁶, q¹⁴, which agrees with the manager's list.
- On the line, `strength_of_bound_line` already gives u^{de(d+e)m²} = q, that is u^{30m²} = q at 2, 3. Not repeated.
- *Premises, not proved here:* the curl s·q^d of a degree-d strand, the formula for τ from balance and the exterior crossing factor, and which multiplets the generation has. This is the algebra after them.
- Following the manager's correction (a), nothing here is called an electric part of T. The twists q^{9/5} and q^{14/5} are the fifth roots of the values above.

**(c) A pair beside an edge** (`pair_beside`). For an edge of charge n with a pair of charge Q beside it in either direction, U^{−(n−Q)²} + U^{−(n+Q)²} = U^{−n²} U^{−Q²} (U^{2Qn} + U^{−2Qn}). This is exact, for a unit U of any commutative ring. With weight w the sum is U^{−n²}(1 + w′(U^{2Qn} + U^{−2Qn})), where w′ = w·U^{−Q²}.
- *Second order* (script, analytic): with U = e^a the cost is a_eff n² + … with a_eff = a − 4a²Q²w′/(1 + 2w′), where w′ = w·U^{−Q²} as above. Using w in place of w′ changes only the next order. So 1/a_eff = 1/a + 4Q²w/(1 + 2w) to leading order: the pair acts as a parallel path whose conductance grows as Q². This agrees with #22966 §6.

**(d) Weights that see the charge, and the 2-3 move** (`face_two_three`, `face_two_four`, `edge_two_three`; the form the checker agreed to).
- *(i) Faces, 2 → 3.* The weights sit on the faces. The outer faces are nowhere zero and cancel. The premise is that for all phases, W(φ) = C·Σ_z W₀(x₀+z)W₁(x₁+z)W₂(x₂+z), with φ and the xᵢ chosen independently. Then W is constant. The independence comes from the figure: the inner face before the move and the three new faces after it share no relation between φ and the differences xᵢ − xⱼ.
- *(ii) Faces, 2 → 4* (four dimensions). All four faces carry the same weight W ≥ 0, over a finite group of phases. If Σ_z ∏ᵢ W(xᵢ + z) does not depend on the xᵢ, then W is constant.
  - The proof is elementary and needs no charge parts. At (0, 0, a, a) and (0, 0, 0, 0) the sums agree, so Σ_z (W(z)² − W(z+a)²)² = 0. Hence W² is constant, and W ≥ 0 makes W constant.
  - A finite group of phases is enough for the Lean statement.
- *(iii) Edges.* Take any commutative group of phases, with values in a commutative group. If f(a − b)·G(a)·H(b) = K(a)·K′(b) for all a and b, then f(x + y)·f(0) = f(x)·f(y). So f is a constant times a character: it sees one fixed charge and nothing else. G, H, K and K′ collect the nine old edges and the corner factors.
- *Not covered:* weights on tetrahedra, and corner weights that depend on all the charges meeting at a corner.

## 3. Not done here

No number is compared with a measured value, and nothing is said about 137 (D3). No page definition and no new choice. Whether the time of a charge-n edge is a scalar, and whether light is a network of strands Lⁿ, are premises for the premise note.
