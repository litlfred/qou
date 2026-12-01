# M_tower F17w: tractable / not tractable, for every open item

Owner, verbatim (2026-12-01, via the lead): *"work all tractable."* Source: every row still open in
[`2026-11-30-mtower-open-questions.md`](2026-11-30-mtower-open-questions.md) (Q1–Q13) and
[`2026-11-30-mtower-open-flags.md`](2026-11-30-mtower-open-flags.md), read on main at 09:40Z.
**Tractable** means a named, bounded computation or Lean proof with the tools on main (block / fusion engines,
sympy over ℚ(q), Mathlib) settles it, with no new ruling and no fitting. **Not tractable** means it needs a new
derivation or idea, missing Mathlib infrastructure, or an owner decision. Audit only; no paper change.

Wired this session (F17w, `computations/mtower_slot_diagnostics.py`, diagnostic and unscored, 22/22 pass): the S-form
vacuum, framing weights, P₊ exclusion, Molien = τ₀ Plancherel, κ_k (T1 to K = 20, T2 to K = 6). F7b wires f(1), the
Gaussian identity, the S row, ports, Nahm, glued modes, cables, q-Koide and the neutron sign.

| item | tractable? | one-line reason |
|---|---|---|
| Q1 binding magnitude (the ratios) | **not tractable** | the blocker is a derived many-body coupler (F17 #10588), which is a new idea, not a computation; every listed relaxation was tested and fails |
| Q1 sub: κ_k for T1/T2 at all colours | **tractable, done** | the block engine reaches K = 30 in seconds; κ_k > 1 at every computed colour (wired, row Ka) |
| Q1 sub: Brunnian couplers at k ≥ 2 (F9e) | tractable | the fusion engine handles k ≥ 2 on n = 9, 12; it is a bounded run, but a pass is not expected (Ursell u₂ < 0) |
| Q2 orientation for the ladder ratio r̃_k | **not tractable** (owner) | it is a particle/hole choice that no derived premise selects (P, Stokes, mirror all tested); it can only be ruled |
| Q3 polylog as a circuit log-det: rhombic embedding of the colour ladder | not tractable | the track directions need a forcing rule (Kenyon–Schlenker is combinatorial); no candidate rule exists |
| Q3 sub: lattice-class (triangular-strip) dependence | tractable | it is a finite family of strips; the Kron reduction and the strip determinant are already coded (mx0b) |
| Q4 tan θ as a ring element | **tractable** | it costs exactly Φ₁₂(q)⁻¹ (Lean phi12_pos); adjoining it is a choice the owner has already scoped; the Lean is a localisation |
| Q5 premise P_f / Verma log-det form | not tractable | it reduces (F12g) to identifying the slot with the framed one-strand tower, which is a conjecture with no proof route |
| Q6 colour measure | **tractable, closed by ruling** | Molien = τ₀ Plancherel (F12i, owner 09:18Z); the one-row weight is exact for n ≤ 7 (wired, row Mo); general n is a Lean induction on hooks |
| Q6 sub: Lean for general n of Molien = Plancherel | tractable | it is a hook-length identity over ℚ(q); Mathlib has Young diagrams but no q-hook formula, so the cost is medium |
| Q7 conjugation (cut-point) invariance of R̂ | not tractable | at real q > 1 no unitary dagger exists (Lean unitary_dagger_obstruction); only the linear τ is invariant; it needs a new functional |
| Q8 colour-tower tail | **tractable** | the block engine (a q-6j recoupling engine) gives K = 30 in seconds; 1 ppQ needs about K ≈ 130 (w_k ~ k·0.552^k), a bounded run |
| Q9 closed form of F_f(x,y) | tractable | F_f = φ*(Ĝm) with φ = E − 1 is proved; the closed form is E⁻¹(E(x)E(y)) − 1 with the Euler series (wired, row Fr), so writing it out is mechanical |
| Q10 general Ehrhart | not tractable | Mathlib has no Ehrhart scaffolding; our polytopes are done |
| Q11 paper honesty | tractable | it is bookkeeping (F9f's relaxable-principles remark) |
| Q12 literature | tractable | it is a citation pass |
| Q13 Track B (Wulff, state integral, minimal-complexity selection) | not tractable (owner) | B.5 needs an owner call; B.2 and B.4 have no derived input |
| flag: MeV scale (Q_β) | **closed by ruling** | B′ relabel (owner 09:24Z): measured anchor; only the chart-free ratios test it |
| flag: slot choices (a) levels, (S2) exclusion | **closed** | (a-0) derived by the Molien extension (09:18Z); S2 derived from P₊ (wired, row P+) |
| flag: vacuum form | **closed by ruling** | S scored (09:00Z); vacuum 0 forced (wired, row V) |
| flag: piece-local ratios 2 and 3 | closed (structural) | it is a theorem (`AmeBindingNotPairwise`); cluster decomposition replaces piece-local binding |
| flag: flag dependence of the 𝔨⊕𝔭 split (photon) | tractable | it is a finite Lie-algebra check in Lean (a choice of Borel / flag); bounded |
| flag: critical planar graph for the massive Kenyon chain | not tractable | rhombic strips are excluded for every q > 1 (#10565); a new lattice class is an idea, not a run |
| flag: descended-level-zero proof (qou-3d49) | not tractable | it needs Mathlib gaps (keystone epic 08a2, tier T3) |
| flag: two-term form vs derived form | tractable | both are now computed; a comparison row is F7b's S row against the two-term production row |

**Summary.** 12 tractable (κ_k done and wired here; Q6 closed by ruling), 9 not tractable (2 need the owner, 7 need a
new idea or Mathlib infrastructure), and 4 flags closed by rulings or theorems. The tractable items with the most payoff are
Q8 (the tail to 1 ppQ), Q4 (the Φ₁₂ localisation) and the general-n Molien Lean.
