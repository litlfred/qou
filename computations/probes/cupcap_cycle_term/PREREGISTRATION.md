# Relabelling-averaged triangle (K3) cup–cap term, preregistration

Written and committed before any averaged number is computed. Bean qou-brng; derivation in
`docs/audits/2026-12-11-cupcap-cycle-term.md` (PR 13472). Owner, 2026-12-11 10:12 ET: "see corpus on braid
averaging techniques".

## Corpus technique adopted (no new choice)
The relabelling average of `docs/audits/2026-12-05-braided-averaging-connected-channel.md` (bean qou-3q7t),
`computations/probes/braided_averaging/PREREGISTRATION.md`: the trace is conjugation invariant, so only the
part of the rule that depends on how the A identical-type nucleons are labelled is averaged, over the A!
labellings v, with
* primary weight μ(v) = q^{2ℓ(v)} / [A]_{q²}! (Poincaré/Mallows, the q-divided-power denominator, owner
  ruling 2026-12-04: averaging must be divided-power friendly);
* arm (u): uniform μ(v) = 1/A!.
Here the labelling dependence is which nucleon sits in the middle of the K3 route (the exact result: the
ratio is d⁻³ R(c_mid)). Arrangement v of the reference order (proton(s) first: ³H = p n n, ³He = p p n) has
inversion length ℓ(v). The averaged ratio is Σ_v μ(v) d⁻³ R(c_mid(v)) (the trace is linear: average the
word, not the logarithm). B = −E0_tower · ln(ratio), E0 from `gg-hadron-datum-table.witness.json`.

## Not averaged
Over versus under transport is the mirror q ↔ q⁻¹ on the bond (Y_under = Y_over with q ↔ q⁻¹ on the
e₁e₂ terms). By the owner's 2026-12-05 tap ("Record findings, adopt nothing", one-ordering sign bits) the
relative orientation χ is an open bit. Both are reported, neither is chosen.

## Predictions (scored after the run; AME enters only here)
P0. Bare cells: B = 3 E0 ln[2]_q exactly, under every weight (R = 1).
P1. Primary and uniform weights differ by under 2 % in B (q₀ near 1).
P2. Charge symmetry of the strong part: AME ³H − ³He = 0.764 MeV, almost all Coulomb. Pass if
    |B(³He) − B(³H)| < 0.3 MeV in the model (strong part only). Expected to FAIL: R_p < R_n, and ³He has more
    proton middles.
P3. Bar: B(³H) within 10 % of AME 8.482 MeV under the primary weight, for at least one transport.
Nothing is wired whatever the outcome.

# Amendment 1 (2026-12-11, owner card "Use the port rule", before any number): K3 under port rule P1
P1 of the derived port placement (`QOU/Nuclear/ThreeStrandPortCapDerivation.lean`): one strand pair per bond,
so each quark strand carries at most one bond. The corpus K3 route breaks it (strands 2 and 6 carry two bonds).
Route: bonds in the corpus order (0,1), (1,2), (0,2); (0,1) on strands 2–3 and (1,2) on strands 5–6 (adjacent,
no transport), (0,2) from a free strand a ∈ {0, 1} of nucleon 0 to a free strand b ∈ {7, 8} of nucleon 2,
transported over (or under) the strands between, cup–cap at (b−1, b), transported back (as `k4_quark_disjoint.py`).
Averages: the four (a, b) strand choices uniformly (no derived weight exists; uniform is the classical Haar
weight of `S3HaarUniformThreePortPlacement.lean`), then the nucleon relabelling average with the primary
q^{2ℓ}/[3]_{q²}! weight as before (uniform arm reported). Over/under reported separately (χ bit).
Q1. Bare cells: every strand choice reads exactly 3 ln[2]_q (strand graph is a matching).
Q2. ³H within 10 % of AME (primary weight, either transport). Q3. |B(³He) − B(³H)| < 0.3 MeV.

# Amendment 2 (2026-12-11, owner card "Check 4He, then close bean", before any number): ⁴He under P1
Route: the corpus quark-disjoint (Tait) route of `bond_word_cupcap/k4_quark_disjoint.py` (TAIT pairs, every
strand carries exactly one bond; six bonds, a perfect matching of the 12 strands). It is the only P1 route in
the corpus; other P1 matchings are not averaged (stated as a limit). Relabelling average over the 4! orders of
p p n n, primary q^{2ℓ}/[4]_{q²}! weight, uniform arm. Over/under separately.
R1. Bare cells: exactly 6 ln[2]_q (already observed Dec 7; restated as a check).
R2. Cell term |L − 6| ≤ 0.15 ln[2]_q (same size as at A = 3).
R3. B(⁴He) within 10 % of AME 28.296 MeV. Expected to FAIL: six bonds give about 17.7 MeV, so A = 4 would need
    a many-body term the bonds do not supply.

# Amendment 3 (2026-12-11 15:33Z, owner "try closing" the ⁴He gap, before any number): spin-½ nucleon cells
Physical reading: three quark strands carry spin 3/2 ⊕ 1/2 ⊕ 1/2; the two-row blocks of TL_3 are (3) (spin 3/2,
the Δ) and (2,1) (spin 1/2). A nucleon is spin 1/2, so its cell is the central idempotent P_(2,1) = 1 − p₃ (p₃ the
Jones–Wenzl projector, exact in TL_3), not the raw word. Arm: P_(3) (Δ-like) for contrast. Same P1 routes:
²H one bond (2–3), ³H/³He the Amendment 1 route (cells identical, so no relabelling), ⁴He the Tait route.
Over/under separately. Ratio = τ(cells · bonds)/τ(cells).
S1. Report B for A = 2, 3, 4 against AME; bar: ⁴He within 10 % (pass/fail as is; nothing tuned).
S2. Expectation (not a bar): a spin-½ projector is a sum over the (2,1) block, so the bond can see the cell; the
    readout per bond moves away from ln[2]_q.

# Amendment 4 (2026-12-11 15:37Z, standing pick "Evaluate the tetrahedron", before any number)
A single TL network for the nucleus: each nucleon is a trivalent vertex, the TL_3 element that joins its three
quark lines into one component, V = e₁e₂ (arm e₂e₁); bonds are the cup–caps of the P1 routes (edges). The
ratio τ(V-cells · bonds)/τ(V-cells) is then the ribbon-graph evaluation: τ(D) = d^{loops − n}, so the readout is
L = (loops of the unbonded cells) − (loops of the bonded network). For a planar tetrahedron (⁴He) the ribbon
faces are 4: prediction L = 4 − ... computed, not assumed; the face count is what the run reports.
T1. Report L and B for A = 2, 3, 4 (over/under), against AME; bar: ⁴He within 10 %.
T2. Report the closure loop counts (exact, from tl_exact.py).
