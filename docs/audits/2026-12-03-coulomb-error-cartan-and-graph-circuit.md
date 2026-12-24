# The ³H Coulomb error: Cartan sector, graph circuit, and the cell radius c

Date: 2026-12-03. Issue #10973, PR #10975. Preregistration (committed first, `4858a0dc2`):
`computations/probes/coulomb_error_attack/preregistration.md`. Probe:
`computations/probes/coulomb_error_attack/coulomb_error_attack_probe.py` → witness
`coulomb-error-attack.witness.json` (mpmath, 16/16 checks; E7 predictions recorded in the witness). Lean:
`QOU/Nuclear/CoulombMirrorCartanLinear.lean`. Scope (a) except where a Lean statement is cited.
AME2020/ENSDF values are comparisons only.

## Answer in one paragraph

The ³H error is electromagnetic, but it is not in the Cartan sector and not in the braid
sector. The Cartan part (which pairs carry charge) is exact: one pp pair in ³He, none in ³H. Its
quantum versions change it by at most 0.55 %, and the error needs −19.4 %. The braid/Hecke
sector contributes exactly zero to a mirror pair (#10965). What is wrong is the size of the
pair kernel, α·ħc·⟨1/r_pp⟩: a length and a shape. A circuit on the nuclear graph alone cannot
supply that size: its usual energy ½qᵀL⁺q is identical for every mirror pair on every graph
(proved). A circuit grounded at infinity, the FCC lattice of #10871, does carry the size, and on
a c-free test it gets the A-dependence (³H against ¹⁴C) to about 4 %, where the continuum shape
factor misses by 9–17 %. It still needs one length, the lattice spacing, which is not derived.

## E1. Decomposition (held)

ΔE_C(³He−³H) on main = C_Q · α·m_π · f / (√(3/5)·3^{1/3}·c) = 0.948167 MeV, against 0.763755
(comparison), ratio 1.2415.

| piece | value | status |
|---|---|---|
| C_Q = Δ[Z(Z−1)] | 2 (one pp pair) | exact |
| α | derived, 1/α = 137.035935 | conditional on the Witten-κ Gram `sorry` |
| EM unit α·m_π | 1.01849 MeV | CAL-3. Not the α·m_N = 6.85 MeV of #10923, which is the n−p self-energy unit |
| shape f | 0.520011 (q-Hankel 0s) | derived for A ≤ 4; it is 11.9 % above the uniform ball |
| A^{1/3} | | conditional (volume extensivity) |
| c | 1 | selected |
| exchange | 0 | exact at A ≤ 4: the two 0s protons have opposite spins |
| correlation, centre of mass | — | not in the model |

Equivalent pp distance 1/⟨1/r_pp⟩: 1.519 fm at c = 1; the comparison needs 1.885 fm. Any one of
these would close it alone: c = 1.2415, or f = 0.4189 (0.90 of the uniform ball, i.e. a charge
more spread out than a ball, which the derived 0s density is not). No derived piece is that size.

## E2. Cartan versus Hecke (held)

Lean, sorry-free over any commutative ring (`mirror_split_eq`): for a symmetric pair kernel W
and charges Q = s·𝟙 + μ,

  E(s·𝟙 + μ) − E(s·𝟙 − μ) = 4 s · (𝟙 ⬝ W μ).

Mirror nuclei are μ ↦ −μ. So the mirror split is linear in the U(1) shift s = B/2 and linear in
the Cartan weight μ; W (spatial or Hecke/braid) enters only through 𝟙 ⬝ Wμ. With no shift the
split is zero (`mirror_split_zero_shift`): a pure sl₂ Cartan weight cannot make a Coulomb mirror
split; the electric charge Q = T_z + B/2 needs the baryon shift. This matches #10967's finding
that the only mirror-odd quantity is the Cartan factor q^{4μ}: it is the linear term.

Quantum charge candidates, factor relative to the classical coefficient at A = 3 (list fixed in
the preregistration):

| candidate | factor |
|---|---:|
| C1 classical Q = ½ + μ | 1 |
| C2 q-number pair count [Z]_q[Z−1]_q / Z(Z−1) | 1.00545 |
| C3a q-number linear weight [2μ]_q | 1 |
| C3b q-number from q^{4μ}, [2μ]_{q²} | 1 |
| C4 R-matrix Cartan phase q^{2μ_iμ_j} | mirror split 0 (even in μ) |
| needed | 0.8055 |

q₀⁻² = 0.8116 was known before the preregistration (#10932, #10871) and is not counted.

## E3. Finite graph circuit (held)

Nodes carry the charges, edges unit conductance, energy ½qᵀL⁺q.

* Total energy: exactly the same for q and 𝟙 − q on every graph, because L⁺𝟙 = 0
  (`pairEnergy_one_sub_of_mulVec_one`). Mirror split 0 on K₃ and on the path P₃ (both
  placements); on K₁₄ it gives ¹⁴C = ¹⁴O. The null vector 𝟙 of the Laplacian is exactly the
  B/2 shift, so this is E2 again.
* Pair energy only (self terms removed): −1/9 on K₃, −1/9 or −4/9 on P₃. Wrong sign.
* Grounded, (L + εI)⁻¹: positive, = 1/(ε(n+ε)) on K_n. It is set by ε, a capacitance to ground,
  which is a length. So the finite circuit renames c, it does not remove it.

## E4. Infinite lattice circuit, already on main (held)

#10871 (merged, Conditional) is the classical circuit grounded at infinity: the FCC lattice
Green's function. At the nearest neighbour it is 1.0209 × 1/r. It needs the spacing d. #10871
uses d_Bor = 8 G_q ħc/m_p = 1.542 fm (selected) and multiplies by q₀⁻² (a field of the
hypothesis class `WatsonFccThomsonBlobCoulombClass`, not derived). Without q₀⁻² the ³H row is the
same miss as main (equivalent c = 1.016). Its −0.78 % ³H row rests on q₀⁻², the factor flagged
post hoc in #10932. Not edited here; owner call.

## E5. c-free shape test (prediction "none within 5 %" FAILED for the lattice)

ρ = ΔE_C(¹⁴C→¹⁴N) / ΔE_C(³H→³He) does not depend on c (one c for all A). Comparison:
Coulomb displacement of ¹⁴C / ¹⁴N(2.3128 MeV, T = 1) = 2.93867 MeV, ρ_cmp = 3.8477.

| model | ρ | ρ / ρ_cmp |
|---|---:|---:|
| main (q-Hankel at 3, ball at 14) | 3.2090 | 0.834 |
| uniform ball at both | 3.5905 | 0.933 |
| p-shell shape at 14 (test only, not wired) | 3.5068 | 0.911 |
| FCC lattice, point charges, 1/r | 4.0246 | 1.046 |
| FCC lattice circuit (Watson Green's function) | 3.9931 | 1.038 |

The preregistration predicted no model within 5 %. That failed: the lattice circuit is at
+3.8 %. Lattice rows use #10871's shell ordering of sites and Thomson (energy-minimising) proton
placement, both choices; the comparison value also contains any non-Coulomb isospin breaking.
One ratio is one datum. Read narrowly: on main the larger defect is the A-dependence (shape and
A^{1/3}, including the jump at the A = 4 cut), not c, and the lattice circuit handles the
A-dependence much better. Wiring the p-shell shape alone (¹⁴C ΔE_C 3.043 → 3.325 MeV at c = 1)
helps the ratio but leaves −8.9 %.

## E6. Can c be derived? (held: no)

A circuit Green's function is a pure number. To get MeV it needs α·ħc/ℓ, so c = ℓ/λ̄_π must be a
pure number fixed by the framework. Candidates (list fixed in the preregistration):

| candidate | c | c / needed |
|---|---:|---:|
| c = 1 (main) | 1 | 0.806 |
| c³ = 3/2 (#10962 arm) | 1.1447 | 0.922 |
| d_Bor as the pp distance (#10871) | 1.0156 | 0.818 |
| d_Bor·q₀² (#10871 with its postulated factor) | 1.2513 | 1.008, post hoc |

None is forced. A resistance distance on the nuclear graph is a pure number until an edge length
is ruled, and no nuclear graph or edge length is ruled (G5). So c stays a selection; with the
lattice circuit it becomes the lattice spacing d, one number for all A.

## E7. c-free test on every mirror pair (addendum, preregistered; P1, P2, P3 held)

ρ(A) = ΔE_C(A)/ΔE_C(³H→³He) over the comparison ρ_cmp(A) (AME mirror binding splits). Not
blind for the lattice rows (#10871's chain is on main); blind for the shape-factor rows.

| pair | main | ball | p-shell | lattice 1/r | lattice circuit |
|---|---:|---:|---:|---:|---:|
| ⁷Li/⁷Be | 0.939 | 1.051 | 1.029 | 1.197 | 1.192 |
| ¹¹B/¹¹C | 0.801 | 0.896 | 0.876 | 1.067 | 1.050 |
| ¹³C/¹³N | 0.837 | 0.936 | 0.914 | 1.131 | 1.126 |
| ¹⁵N/¹⁵O | 0.790 | 0.884 | 0.863 | 0.999 | 0.987 |
| ²³Na/²³Mg | 0.787 | 0.881 | — | 1.067 | 1.044 |
| ²⁷Al/²⁷Si | 0.763 | 0.853 | — | 1.061 | 1.038 |
| ³⁹K/³⁹Ca | 0.755 | 0.845 | — | 1.070 | 1.043 |
| median \|ρ/ρ_cmp − 1\| | 21.0 % | 11.6 % | 10.5 % | 6.7 % | **4.4 %** |

* P1 held: the lattice circuit beats main's shape factor.
* P2 held: every main ratio is below comparison, and they fall with A (0.94 → 0.75). The ball
  falls the same way (1.05 → 0.84), so the drift is the A^{1/3} law with one c, not only the
  shape jump at A = 4.
* P3 held: the p-shell rows sit between main and the lattice.
* ⁷Li/⁷Be is the lattice's worst row (+19 %).

So the main lever on the Coulomb term is how size grows with A. A^{1/3} with a fixed c cannot
match ³H and the heavier mirrors at once; a lattice circuit nearly can, with one spacing.

## E8. A radius from the quantum pressure (addendum, preregistered; Q1 held, Q2 held, Q3 failed)

Owner: a radius not tied to a metric or a volume, stated through the quantum pressure of #10906,
Q_A = −(Δa)_A/a_A. Graph: the A-site FCC cluster of #10871 (shell ordering), unit bonds, each
missing lattice neighbour grounded, so L_D = 12·I − Adj. Only adjacency is used. The ground amplitude
a₀ of L_D has constant pressure Q = λ₀(A) (Bohm balance, `qp_eq_of_stationary`). Define the pressure
radius R_Q(A) = 1/√λ₀(A) in bond units and use it in place of A^{1/3}.

| pair | ρ_cmp | R_Q(A)/R_Q(3) | (A/3)^{1/3} | V1, main f | V1, ball f | V2, L_D⁻¹ kernel |
|---|---:|---:|---:|---:|---:|---:|
| ¹⁴C/¹⁴N | 3.848 | 1.294 | 1.671 | 1.077 | 1.205 | 0.822 |
| ⁷Li/⁷Be | 2.153 | 1.132 | 1.326 | 1.100 | 1.231 | 1.131 |
| ¹¹B/¹¹C | 3.619 | 1.232 | 1.542 | 1.002 | 1.121 | 0.888 |
| ¹³C/¹³N | 3.932 | 1.279 | 1.630 | 1.066 | 1.193 | 1.056 |
| ¹⁵N/¹⁵O | 4.630 | 1.314 | 1.710 | 1.028 | 1.150 | 0.764 |
| ²³Na/²³Mg | 6.335 | 1.453 | 1.972 | 1.068 | 1.195 | 0.783 |
| ²⁷Al/²⁷Si | 7.325 | 1.505 | 2.080 | 1.054 | 1.179 | 0.732 |
| ³⁹K/³⁹Ca | 9.567 | 1.643 | 2.351 | 1.080 | 1.209 | 0.753 |
| median \|ρ/ρ_cmp − 1\| (7 mirror pairs) | | | | **6.6 %** | 19.3 % | 21.8 % |

* Q1 held: λ₀ is in 1/(bond length)². To get MeV one still needs α·ħc/ℓ with ℓ the bond length.
  So the pressure gives c-free ratios only; c becomes the bond length, one number for all A.
* Q2 held: with the ball, V1 overshoots at every pair.
* Q3 failed: the grounded kernel L_D⁻¹ is mixed (above 1 at ⁷Li and ¹³C, below elsewhere).
* What is new: with main's shape factors, V1 removes the drift with A. Main's ratios fall from 0.94
  to 0.75; V1's sit between 1.00 and 1.10 with no trend, including ¹⁴C (1.077). The pressure radius
  grows much more slowly than A^{1/3} on these clusters (×1.64 from A = 3 to 39, against ×2.35),
  and that slower growth is what the comparison asks for. The constant +6 % that remains is at the
  A = 3 end (³H's q-Hankel shape against the heavier shapes), not an A trend.
* Choices, all inherited from #10871: FCC lattice, shell ordering of sites, nearest-neighbour bonds
  with unit conductance, missing neighbours grounded. No fitted number. One datum per pair.

## E9. The lattice spacing d and the placement (addendum, preregistered; T1a, T1b, T2 held)

* T1, placement. The strong sector is isospin-blind (#10965), so an isospin eigenstate with a
  site-symmetric spatial part has ⟨Q_iQ_j⟩ = Z(Z−1)/(A(A−1)) on every pair: a uniform average, not
  the Thomson minimum. Thomson is forced only for a definite classical placement, and nothing on
  record forces that. Uniform average with the Watson kernel: ρ/ρ_cmp = 1.09 to 1.21, median
  13.1 %, closer to the ball (11.6 %) than to Thomson (4.4 %). So the lattice's good E7 result
  depends on the Thomson choice.
* T2, spacing. The d each lattice row needs to land ³H (comparison only, not adopted):
  1.885 fm (Thomson, 1/r), 1.925 fm (Thomson, Watson). Candidates over the Watson value:
  λ̄_π 0.735, d_Bor = 8 G_q ħc/m_p 0.801, √2·d_Bor 1.133, d_Bor·q₀² 0.987 (the post-hoc factor of
  #10932). In #10871 the factor 8 G_q and the choice of m_p are not derived, and
  `WatsonFccThomsonBlobCoulombClass` carries the energy scale as a field. None is forced.
* T3: E8 supplies the radius in bond units, so it cannot supply d.

## E10. Pressure radius with the p-shell shape and c = q₀² (addendum, preregistered; R1 failed, R2 held, R4 held)

The shape is PR #11007's derived one: q-Hankel for A ≤ 4, p-shell f(Z) for 5 ≤ A ≤ 16 and Z ≤ 8,
and the ball otherwise. c = q₀² is #11007's Conditional row, post hoc per #10932. The numbers are
absolute errors against AME mirror splits (¹⁴C: the T = 1 Coulomb displacement), comparison only.

| pair | A^{1/3} (#11007) | N3: R_Q anchored at A = 3 | N1: R_Q anchored at one site | NL: ℓ·R_Q, ℓ = q₀²λ̄_π |
|---|---:|---:|---:|---:|
| ³H/³He | +0.8 % | +0.8 % | +32.7 % | +360 % |
| ¹⁴C/¹⁴N | −8.2 % | +18.6 % | +56.2 % | +441 % |
| ⁷Li/⁷Be | +3.7 % | +21.5 % | +59.9 % | +454 % |
| ¹¹B/¹¹C | −11.8 % | +10.4 % | +45.4 % | +404 % |
| ¹³C/¹³N | −7.9 % | +17.4 % | +54.6 % | +435 % |
| ¹⁵N/¹⁵O | −13.0 % | +13.2 % | +49.0 % | +416 % |
| ²³Na/²³Mg | −20.7 % | +7.6 % | +41.7 % | +391 % |
| ²⁷Al/²⁷Si | −23.2 % | +6.2 % | +39.8 % | +384 % |
| ³⁹K/³⁹Ca | −23.9 % | +8.9 % | +43.3 % | +397 % |
| median \|err\|, 7 mirror pairs | 13.0 % | 10.4 % | 45.4 % | 404 % |

* R1 failed. Under N3 the heavy pairs (ball shape, A ≥ 23) sit at +6 to +9 %, but the p-shell
  pairs sit at +10 to +22 %. With main's ball shape at A ≥ 5 (E8) the same radius was flat. So
  the derived p-shell shape, which is about 9.5 % above the ball, is what now sticks out. The A drift
  of #11007 (+0.8 % to −24 %) is replaced by a smaller one in the other direction.
* R2 held: anchored at one site, every pair overshoots, ³H by +33 %. c = q₀² does not survive that
  anchor.
* R4 held: the light-nuclei thread's absolute law ℓ·R_Q overshoots by a factor of about 4.6. Its
  "³H within 15 %" expectation failed. The lowest-mode radius in bond units is about 0.32 at A = 3,
  so a factor of order 1 is not enough; the missing constant is about 4.6.
* R3: no anchor is derived, and c stays a selection.

## E11. Electric graph + representation block (addendum, preregistered; H2a, H2b failed)

Probe `coulomb_graph_hartree_probe.py`, witness `coulomb-graph-hartree.witness.json`.

* **H1, the anchor.** The continuum limit of the FCC Laplacian L = 12I − Adj is −2d²∇². A Dirichlet ball
  then has λ₀ = 2π²d²/R², so R(A) = π√2·d·R_Q(A). That supplies the order-one constant E10 lacked;
  it is derived from the operator, not fitted. Lean: PR #11013, `QOU/Nuclear/FccContinuumPressureRadius.lean`
  (moment and Laplacian-on-quadratics steps proved; the ball matching itself is the conjecture class
  `BallMatching`, from which R = π√2·d·R_Q follows). With #11007's shapes the errors against AME are:
  - at d = q₀²λ̄_π: ³H +3.4 %, ²³Na to ³⁹K +9 to +12 %, p-shell pairs +13 to +25 %;
  - at d = λ̄_π: +27 to +54 %.
  The c-free median over the 7 mirror pairs is 9.6 %.
* **H2, graph Hartree.** The charge density is a₀², the ground mode of the grounded cluster. The kernel
  is the lattice circuit. The pair correlator Z(Z−1)ρ_iρ_j comes from the isospin block. The c-free
  ratios are 1.57 to 1.95 and rise with A (median 72 %). The ³H error is −26 % at d = q₀²λ̄_π and
  −9 % at d = λ̄_π. **Both predictions failed.** The reason is that one orbital holds every proton,
  so the charge is far too compact at large A. This puts all Z protons in the lowest mode, which
  ignores the Pauli principle.
* The next step this points to is Pauli filling on the graph: protons fill the lowest ⌈Z/2⌉ modes
  of L_D, two spins each, so ρ = Σ_k a_k². That is the graph version of the s- and p-shell filling
  #11007 uses, and it needs no new input. Not computed here.

## E12. Pauli filling on the graph (addendum, preregistered in `72ffe8154`)

Probe `coulomb_graph_pauli_probe.py`, witness `coulomb-graph-pauli.witness.json`. Protons fill the
lowest modes of the grounded cluster Laplacian L_D, two spins each; a partly filled degenerate level
is filled evenly. The pair density is the Slater one, P(i,j) = n(i)n(j) − Σ_σ g_σ(i,j)², with the
exchange term ("HF") and without it ("direct"). Kernel and anchor as in E11. No new input.

c-free ratios ρ/ρ_cmp against ³H, 8 mirror pairs:

| pair | HF | direct |
|---|---|---|
| ⁷Li/⁷Be | 1.39 | 0.83 |
| ¹¹B/¹¹C | 1.43 | 0.80 |
| ¹³C/¹³N | 1.80 | 0.90 |
| ¹⁴C/¹⁴N(T=1) | 1.76 | 0.89 |
| ¹⁵N/¹⁵O | 1.52 | 0.83 |
| ²³Na/²³Mg | 1.55 | 0.82 |
| ²⁷Al/²⁷Si | 1.56 | 0.82 |
| ³⁹K/³⁹Ca | 1.68 | 0.87 |
| **median dev** | **55 %** | **17 %** |

Absolute errors at d = q₀²λ̄_π (HF): ³H −26 % (equal to H2 by construction), ⁷Li +2.5 %,
¹¹B +5.1 %, ¹⁵N +12 %, ²³Na to ³⁹K +14 to +24 %, ¹³C/¹⁴C +29 to +33 %.

* **P12a held:** HF median 55 % is below H2's 72 %, and the rise in A is weaker (1.39 → 1.68,
  not monotone).
* **P12b held:** still above 10 %. Pauli filling is not enough.
* **P12c held:** d is not derived; the ³H row fixes the scale and it is −26 % / −9 % as in H2.
* The direct (no exchange) variant is flatter (0.80–0.90) but sits ~17 % low throughout: the
  exchange hole is what drives the ratio up, because at A = 3 there is a single proton and no
  exchange, so the ³H reference is the outlier. The ¹³C/¹⁴C bump sits at the p-shell closure,
  where the graph modes fill unevenly.
* Post hoc, not a result: the direct variant's near-constant ratio suggests the ³H normalisation,
  not the A-law, is the remaining miss. That reading is not tested here.

## E13. Capacitance kernel: the cluster's own grounded Green function (preregistered in `713e45c4f`)

Probe `coulomb_graph_capacitance_probe.py`, witness `coulomb-graph-capacitance.witness.json`. E12's
Pauli density, kernel K_C = k·(L_D⁻¹)_ij: each missing neighbour is a bond to ground, so surface bonds
leak charge. The prereg took k = 8π. The infinite-lattice check it required measured k = 8π/3 instead
(the evaluator's I_FCC(0) is W/3); the probe uses the measured value. c-free ratios do not depend on k.

| pair | HF | direct |
|---|---|---|
| ⁷Li/⁷Be | 1.25 | 0.76 |
| ¹¹B/¹¹C | 1.35 | 0.77 |
| ¹³C/¹³N | 1.91 | 0.96 |
| ¹⁵N/¹⁵O | 1.45 | 0.80 |
| ²³Na/²³Mg | 1.31 | 0.70 |
| ²⁷Al/²⁷Si | 1.35 | 0.72 |
| ³⁹K/³⁹Ca | 1.65 | 0.86 |
| **median dev** | **35 %** | **23 %** |

* P13a failed (⁷Li, ²³Na, ²⁷Al ratios went down, not up). P13b failed (direct 23 % > 17 %).
  P13c failed (HF 35 % < 55 %; HF improved). P13d held: absolute ³H at d = q₀²λ̄_π is −93 %.
* Grounding screens far too hard in absolute terms (−86 to −93 % everywhere): a grounded surround is
  not what a nucleus sits in. As a shape correction it helps HF and hurts direct.

## E14. Braid-eigenvalue bond stiffness, a discrete step (preregistered in `465c78837`)

Probe `coulomb_braid_stiffness_probe.py`, witness `coulomb-braid-stiffness.witness.json`, applied on
top of E12. Bond stiffness |eigenvalue of σ|²: q₀² in T = 1, q₀⁻² in T = 0, weighted by the isospin
pair count p₁(A,T) (½ at ³H, 0.64 at ⁷Li, 0.73 at ³⁹K). Energy × √w̄(A) via the H1 anchor.

* The factor relative to ³H is +2.9 % (⁷Li) to +4.6 % (³⁹K): a real step, but small.
* Direct median 17 % → **14.4 %** (P14b held); HF 55 % → 62 % (P14a held). P14c held: no d.
* So the braid step moves the A-law in the right direction for the direct density, by a few
  percent. It does not close the gap, and it rests on the stated reading "stiffness = |eigenvalue|²".

## E15. Working BallMatching (#11013); why the graph radius over-binds the p-shell (prereg `7f63404f2`)

Probe `ball_matching_probe.py`, witness `ball-matching.witness.json`. BallMatching as stated in #11013
is a definition (an instance exists for every λ₀ > 0); this tests what its content should be.
R_b = π√2·d·R_Q from the grounded cluster, R_V = volume-equivalent radius of A FCC cells, in units of d.

| A | 2 | 3 | 7 | 11 | 15 | 23 | 39 | 60 | 120 |
|---|---|---|---|---|---|---|---|---|---|
| R_b/R_V | 1.92 | 1.76 | 1.50 | 1.41 | 1.35 | 1.30 | 1.23 | 1.20 | 1.15 |
| R_b − R_V (bonds) | 0.64 | 0.61 | 0.53 | 0.50 | 0.48 | 0.47 | 0.43 | 0.43 | 0.40 |

* BM1 held: R_b/R_V → 1 from above. BM2 partly held: the shift δ = R_b − R_V is of order half a bond
  but still drifts (0.61 → 0.40 over A = 3..120). BM3 held: at A ≤ 16 the ratio is 1.35 to 1.76.
* **This accounts for E11's p-shell excess quantitatively.** E11 fixes d at ³H, where the grounding
  shift is the largest share of the radius (R_b/R_V = 1.76). Larger nuclei then get a radius that is
  too small by the factor (R_b/R_V)_A / (R_b/R_V)₃. Predicted E11/main energy ratio vs observed:
  ⁷Li 1.17 vs 1.20, ¹¹B 1.25 vs 1.28, ¹⁵N 1.30 vs 1.34, ³⁹K 1.43 vs 1.47. The constant ~2.6 %
  residual is the ³H normalisation (E11 ³H +3.4 % vs main +0.8 %). So E11 = main × surface factor.
* Consequence: the graph radius splits into a bulk part R_V ∝ A^{1/3}, which is main's law, now
  derived as the continuum limit of the grounded graph mode, plus a surface shift that should not
  enter a sharp-ball Coulomb radius. Removing it returns main's numbers, including main's heavy-pair
  drift (−21 to −24 %), which is therefore the real open problem, not the p-shell.
* A non-vacuous BallMatching: λ₀(S) = 2π²/(R_V(|S|) + δ)² with a fixed δ. The drift of δ means
  it holds only asymptotically; δ is not yet derived.

## What would move this

1. Derive the bond length ℓ (E8) or lattice spacing d (E9): it is now the only absolute length,
   one number for all A. E8 suggests the A-dependence can come from the pressure radius.
   PR #11013 (`CoulombCellGammaGammaVertex.lean`): if the cell is one γγ vertex, the step count 2 is
   forced, but the value is 1 under signed holonomy and q₀² under unsigned. d = q₀²λ̄_π rests on the
   unsigned reading, which the owner adopted 2026-12-03 ~15:59Z (owner-rulings.md, PR #11015); still Conditional on CellFibreSteps.
2. A reason for a definite (Thomson) placement over the isospin average, or the average with a
   different kernel.
3. Owner call on #10871's q₀⁻² factor.

Nothing here is wired. No content block changed.
