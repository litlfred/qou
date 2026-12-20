# What the pair-mean definition would move (2026-12-14)

Owner card tap 19:52Z, *"PR, then draft pair-mean card"*. Follows `2026-12-14-np-n-production-sector.md` Part 2:
under the undressed K-jump reading, the dressed nucleon functional is the pair mean `[2]t/6`, not the four-sector
`tr_M(V³)` of the production identity. Preregistration `computations/probes/np_c3_proof/PREREGISTRATION-pair-mean-impact.md`
(commit `81ccdaf53`, pushed first). Probe `probe_pair_mean_impact.py`, output `result_pair_mean_impact.json`
(mpmath 50 dps). The `m_p/m_e` pin is CAL-1; the other CODATA/AME values are comparison only. Nothing wired.

| quantity | now (`tr_M`) | pair mean `[2]t/6` |
|---|---|---|
| `q₀` (solved from the CAL-1 `m_p/m_e` pin) | 1.1099785827513808 (reproduces the witness) | 1.1102424162385625 (`+2.64 × 10⁻⁴`) |
| `m_μ/m_e = Vol(4₁)/ℏ²` (CAL-2 carrier) | 206.768326, `+0.21 ppm` | 205.877666, **−0.431 %** |
| `m_n − m_p` (C3 cell) | 1.276089 MeV, −1.333 % | 1.276760 MeV, −1.281 % |
| `Q_β` | 0.765090 MeV, −2.204 % | 0.765761 MeV, −2.118 % |

**Prediction held.** The re-solved `q₀` moves by `2.6 × 10⁻⁴`, which moves the muon carrier by −0.43 %. That is about
20,000 times its present agreement. The n–p row improves by only 0.05 points.

**Scope of a change.** Every producer that reads the proton-pinned `q₀` would need regenerating: the master atlas,
ACCURACY.md and the witnesses. A grep for the pin helpers under `computations/` matches about 1,275 files; they were
not checked one by one.

**This does not decide the definition.** The numbers are a comparison. The question for the owner is which object is
a nucleon's dressed mass: the four-sector average (current: it includes the `uuu` and `ddd` sectors), or the
nucleon-pair mean (needed if the K-jump is undressed).

## Part 2: the averaging in the ribbon category (owner 19:56Z)

Preregistration `PREREGISTRATION-ribbon-averaging.md` (commit `a8941de04`, pushed first). Probe
`probe_ribbon_averaging.py`, output `result_ribbon_averaging.json`. All predictions held.

Schur–Weyl–Jimbo duality: `V^{⊗3} = V_{3/2} ⊗ M_{(3)} ⊕ V_{1/2} ⊗ M_{(2,1)}`, with dimensions `8 = 4·1 + 2·2` and quantum
dimensions `[2]³ = [4] + 2[2]`. On `V³`, `χ_{(3)} = 1` and `χ_{(2,1)} = t − 1`. A uud or udd weight sector holds one Δ
state (from `V_{3/2}`) and two nucleon states (one from each `V_{1/2}` copy).

| id | averaging | weight on Δ block : nucleon block | `− A1` | `q₀` re-solved | muon carrier | n–p (K2 unit) |
|---|---|---|---|---|---|---|
| A1 | whole object, quantum dims = the current `tr_M` (proved equal) | `[4] : [2]` over `[2]³` | 0 | 1.10997858 | +0.21 ppm | −1.333 % |
| A2 | whole object, classical dims | `4 : 2` over 8 | 0 to 4th order | 1.10997775 | +14 ppm | −1.333 % |
| A3 | weight sector per state (the `t/3` of C3) | `1 : 1` over 3 | `−4(q−1)⁴ + …` | 1.10995195 | +0.044 % | −1.338 % |
| A4 | nucleon pair mean `[2]t/6` | `[2] : [2]` over 6 | `−(q−1)²/2 + …` | 1.11024242 | −0.43 % | −1.281 % |
| A5 = A6 | nucleon isotypic block alone, per state or categorical | `0 : 1` over 2 | `−12(q−1)⁴ + …` | 1.10990048 | +0.128 % | −1.444 % |

**What the ribbon picture says.**
1. **The current production average is the ribbon trace.** `[2]³ tr_M(V³) = [4]χ_{(3)} + [2]χ_{(2,1)}` exactly. The
   Markov trace in convention D is the categorical trace of the whole object `V^{⊗3}` divided by its quantum dimension.
   So the label-blind nucleon mass already averages the Δ quartet (weight `[4]/[2]³ ≈ ½`) with the nucleon doublet.
2. **The categorically clean nucleon is the `V_{1/2}` isotypic block** (A5 = A6). There the proton and neutron are
   the two weight vectors of the simple object `V_{1/2}`. The braid acts only on the multiplicity space, and the
   K-weight is the n–p jump. Restricting to it drops the Δ and moves the muon carrier by +0.13 % and n–p to −1.44 %.
3. **Two different weightings are in use now.** The production mass uses A1 (`[4] : [2]`); the C3 split uses A3,
   the weight sector, where the Δ and nucleon states count `1 : 1` per state. The ribbon category would read both
   from one weighting. A1 and A2 agree to fourth order, and the per-state options differ from them only at fourth
   order (A3, A5) or second order (A4).
4. **Combinatorial possibilities.** There are four natural weightings of the two blocks: by quantum dimension (A1,
   canonical), by classical dimension (A2), by weight-sector state count (A3, A4), or by projecting to one simple
   object (A5). Only A1 keeps the muon carrier at sub-ppm. Its consistency with a split read on the same weighting
   (the K-jump of A1, sector by sector) is not computed here.

Nothing is wired or selected; the CODATA columns are comparisons.
