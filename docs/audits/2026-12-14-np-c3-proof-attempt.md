# A proof attempt for C3, the nucleon mass-split scale (2026-12-14)

Bean `qou-tcnr`. Project thread "Prove the decay energy scale for n–p" (owner "Work all open gaps"; the
coordinator asked to stop the remainder sweeps and try to prove C3).
**Result: C3 is not proved. It reduces exactly to two premises, N and E, and neither follows from the current definitions.**
Scope (b) for the reduction and the channel identity; nothing wired, no scored row moves, no content block changes.

* Preregistration (pushed before any number): `computations/probes/np_c3_proof/PREREGISTRATION.md`, commit `8bdcd8f26`.
* Probe and output: `computations/probes/np_c3_proof/{probe.py,result.json}` (sympy exact on the Jimbo weight space of `V^{⊗3}`).
* Lean: `QOU/Nuclear/NPSplitScaleReduction.lean` (ring-first, no fractions, no `sorry`; lean-direct exit 0; axioms ⊆ {propext, Classical.choice, Quot.sound}).
* No measured value enters any step; CODATA is not used.

## Literature and corpus first

* Corpus: `conj:decay-energy-scale` and its carrier `NucleonSplitScale`; `def:sector-labelled-mass` (N33, per state);
  `def:mass-identity` (class form and the comparison step); premise H and K2 (owner 2026-12-07 20:15Z, 21:02Z);
  `2026-12-04-e0-pole-in-decay.md` T12b (`m_e = m_rw + m_free`); `2026-12-07-np-u1-unit-covariance.md` V2;
  `2026-12-08-np-second-order-remainder.md` B4 (one tower on a bound difference).
* External: the Q-value as a mass difference and the strong-plus-electromagnetic split of `m_n − m_p` are standard
  (see the 2026-12-07 and 2026-12-08 audits). No external result derives an isospin split from a Markov trace, so
  there is no prior proof to cite.

## Results (all five predictions held)

| id | step | result |
|---|---|---|
| P1 | Reduction | **Proved** (`c3_of_N_E`, `E_of_c3_N`, `nucleonSplitScale_of_N_E`). Under H, C3 holds iff (N) `𝔪_n − 𝔪_p = κ·T·ε` and (E) `𝔪_e·[2]² = κ·m_rw`; the normalisation κ cancels. Given H and N, C3 is equivalent to E. |
| P2 | Channel identity | **Holds, exactly** (probe; Lean `cell_eq`). The per-state functional is `ε = h·t/3` (equal plain traces on the two nucleon sectors, `t = 3 − h⁴[3]`), and `m_rw = h·[2]/q²`. The `h = q − q⁻¹` of the nucleon K-jump cancels the `h` of the electron's rewrite channel, leaving the wired cell `[2]·q²·t/3·T`. The probe reproduces the corpus `eps_flavour_v3_per_state` (up to the label sign, which `|·|` removes). |
| P3 | Is N a consequence? | **No.** The four sector traces sum to the whole-space trace, and the production nucleon mass (`F_Bor` from `tr_M(β_Bor)`, `β_Bor = V³`) is that whole-space functional. It takes no sector label, so it gives `𝔪_n − 𝔪_p = 0`. N needs the per-state sector mass to be part of the nucleon's own mass: a second definition of mass with no bridge to the production identity (the same gap the 2026-12-07 narrowing audit calls gap 2). |
| P4 | Is E a consequence of H? | **No.** Literal H divides by the whole electron class mass `[4]/q³`, which is 4 at `q = 1`, while `ε` vanishes there to first order (`ε/(q − 1) → 2`). The classical split is then 0 (Lean `literalH_classical_zero`). E keeps only the rewrite channel and reads it per state; that is the K2 reading, not H. |
| P5 | Channel uniqueness (finite list) | **Holds.** Of `[4]/q³`, `m_rw`, `m_free`, only `m_rw` vanishes at `q = 1`, so only it gives a finite nonzero classical value (`1/2`, and `2` with the count `[2]²`). This is uniqueness within the corpus's three electron channels, not over all functionals. |

## What this says

1. **C3 is exactly "N and E" under premise H.** Nothing else is hidden in it: the unit, the count and the tower are
   all accounted for by the two premises, and the Lean shows the cancellation of the class-mass normalisation.
2. **N is the real gap.** The production identity cannot see isospin. For C3 to be a theorem, the corpus needs a
   statement that the nucleon's mass is the label-blind production mass plus (tower times) its per-state sector
   functional. The per-state ruling of 2026-12-05 says that a particle's mass is an expectation in its own states,
   but `def:mass-identity` does not yet say so, and the production identity does not use it.
3. **E is a reading with a structural reason, not a theorem.** The channel identity (P2) shows why the rewrite
   channel is the natural denominator: both sides are first-order in `h`, and `h` cancels. P5 shows it is the only
   one of the three corpus channels that does this. But H alone points to the whole class mass, which gives zero.
4. **What would prove C3.** (N′) A definition, beside `def:mass-identity`, of the mass of a particle in a sector as
   the production mass plus the tower-dressed per-state deviation, from which N is a one-line consequence; and
   (E′) a rule that a mass *difference* that is first order in `h` is compared with the electron's `h`-channel
   (channel-wise H). Both are owner decisions about definitions; neither is chosen here.

## Not claimed

N and E are not proved. No reading is selected by residual; the −1.33 % remainder is not touched.

## Part 2: a Stokes reading of a 2p2n tetrahedron (owner 17:33Z, *"Preregister and test it"*, on premise N)

Preregistration `computations/probes/np_c3_proof/PREREGISTRATION-tetra-stokes.md` (commit `aaab4d411`, pushed first).
Probe `probe_tetra_stokes.py`, output `result_tetra_stokes.json` (sympy exact). Reading premise S: a face's nucleon
labels sit on the strands as weights (`p ↦ u`, `n ↦ d`), so a face omitting a `p` is in `udd` and one omitting an `n` in `uud`.

**Result: negative; all five predictions held.**

| id | reading | result |
|---|---|---|
| S1 | additive Stokes (coboundary) `Σ(−1)ⁱ 𝔪̂(fᵢ)` | `0` for ppnn, pnnp, nppn, nnpp; `+2ε` for pnpn; `−2ε` for npnp. Depends on the vertex order, so it is not a property of the cell, and where it is nonzero it is `2ε` for the whole cell. |
| S2 | unsigned face sum | `2(a + b)` for all six orders: symmetric under `p ↔ n`, no split. |
| S3 | non-abelian Stokes, sector-projected faces `P_s V³`, all 24 product orders | the zero operator in every case: holonomies preserve sectors and the 2p2n boundary mixes two sectors. |
| S4 | non-abelian Stokes, unprojected, `K^{⊗3}`-trace | one polynomial in `q`, the same for every labelling (`V³` commutes with `K^{⊗3}`). |
| S5 | control: faces omitting a `p` minus faces omitting an `n`, halved | exactly `ε`, but only because the labels are used to pick sectors, which is premise N restated. |

**What this says.** Every braid holonomy commutes with `K^{⊗3}`, so it keeps each weight sector separate. A Stokes
functional that traces over the whole space (S2, S4) cannot see the isospin label. One that does see it (S1, S3, S5)
sees it only through a boundary condition that picks the sector. That condition is N, in other words. So the
tetrahedral Stokes reading does not derive N; it moves N to "a nucleon's boundary label selects its weight sector".
Nothing is wired. Premise S, which puts nucleon labels on quark strands, crosses a layer; it was needed only to state
the test.
