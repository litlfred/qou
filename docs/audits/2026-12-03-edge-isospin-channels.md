# Per-edge braid algebra by pair isospin: what it does and does not fix in ΔB (³H, ¹⁴C)

Date: 2026-12-03. Owner question (13:41Z): *"Now that we are computing the braid operator algebras on
all of the edges, can't we close the remaining binding energy issues now that we could compute the
foldings on the edges explicitly?"* Follows PR #10932 (binding pieces, ΔB is the bottleneck),
PR #10954 (weight-space twist, negative), PR #10923 (n–p Type-B kernel, negative).

| | file | commit |
|---|---|---|
| preregistration (first) | `computations/probes/edge_isospin_channels/preregistration.md` | `0a7dec9dd` |
| probe, output, witness | `edge_isospin_channel_probe.py`, `.out.txt`, `edge-isospin-channels.witness.json` | `ed9b60c69` |
| Lean | `QOU/Nuclear/EdgeIsospinChannelSymmetry.lean` (sorry-free, standard axioms only) | this PR |

mpmath 60 dps at the proton pin; 0 fitted parameters. AME/ENSDF numbers appear only as comparisons.
Scope (a) for every negative below.

## 1. What "the algebra on an edge" is here

One edge is two nucleon blocks on six strands, free word F = V(0)³V(3)³, bond letter X on the
interface generator σ₂ (the setting of `BondWordOptions`, `InterfaceScalar`, `PairTermSectorSymmetry`).
The probe puts H₆(q) into the Jimbo representation on (ℂ²)^{⊗6}. The quantum trace with
K = diag(q, q⁻¹) is the convention-D Markov trace: the probe checks z_D = q³/(q²+1), the corpus value
L₂(V³) = 0.0015039697629465839038 and r(e) = 1/[2] to all digits. Each block is projected to
isospin ½ (U_q Casimir on its three strands), and the edge is split by pair isospin T ∈ {0, 1}:

r_T(X) = tr(Π_T P_A P_B F X) / tr(Π_T P_A P_B F),  w_T = −ln r_T  (per-bond log binding).

The "foldings and edge changes on the electrical graph" (thread *Build dictionary of nuclear
operators*) are a different object; this note only uses the Hecke bond letter.

## 2. Results (all four preregistered expectations held)

**E1, charge symmetry and charge independence are theorems of the edge.** Every element of H₆(q)
commutes with U_q(sl₂), so on pair isospin T the edge is 1 ⊗ M (Schur). Its readout is the same on
every T_z: pp = nn = np(T=1). Numerically the T_z spread is below 10⁻⁴⁵ for all six letters. Lean:
`channel_ratio_weight_independent`. So the hypothesis `hcs : χpp = χnn` of the ³H work is not an
assumption about the strong edge; it is forced. (The cartan-sector readout of `PairTermSectorSymmetry`
also gives pp = nn; its np ≠ pn is the q-Clebsch–Gordan mixing of T = 0 and T = 1 in the T_z = 0
sector: probe rows `sector_np`, `sector_pn`.)

**E2, ³H: the strong mirror shift is exactly zero (likely-negative held).** A weight-space trace of an
equivariant operator is a sum over isotypic blocks with |T_z| ≤ T, which is symmetric under
T_z ↦ −T_z. On nine strands with the chain word and bonds at σ₂, σ₅, all blocks projected to isospin ½:

| bonds | L(³H) (4u5d) | L(³He) (5u4d) | difference |
|---|---|---|---|
| V(2)³, V(5)³ | 0.012926739283560920613 | same | −1.2·10⁻⁶⁰ |
| B10 at 2 and 5 | 2.5442704855015732957 | same | −2.2·10⁻⁶⁰ |

Lean: `weightSpaceTrace_mirror`, `mirror_ratio_eq`. **Per-edge computation cannot move ΔB(³H).**
The model value ΔB = 0.948 MeV (against 0.764, comparison) is entirely Coulomb, and the remaining
choices are the Coulomb ones already on record: cell radius c = 1 selected, shape derived only to A = 4.
Strong charge-symmetry breaking would need a non-equivariant ingredient; in this model the only one is
the EM charge itself.

**E3, the edge does separate pair isospin.** w₀ ≠ w₁ for every letter, including σ and T, whose plain
trace ratio is block-independent (`ratio_eq_tr2`): the channel projector is not a product of block terms.

| bond letter | status | w₀ | w₁ | (w₀ − w₁)/2 |
|---|---|---|---|---|
| V(2)³ | ruled (option B) | 0.003468 | 0.007958 | **−0.002245** |
| e = q − σ₂ | option D | 0.40383 | 0.81807 | −0.20712 |
| T = (σ₂+σ₂⁻¹)/2 | option C (fails reading 3) | 1.08563 | 0.57241 | +0.25661 |
| σ₂ | not a γγ letter | 0.81595 | 0.40243 | +0.20676 |
| B10 | option A, one chirality | 2.42374 | 1.14772 | +0.63801 |
| B10 reverse | option A | 2.28108 | 1.35742 | +0.46183 |

**E4, ¹⁴C: no T(T+1) term on the ruled graph; wrong sign and 0.8 % of the size on the complete one
(likely-negative held).** Σ_{a<b} t_a·t_b = [T(T+1) − 3A/4]/2 only when every pair bonds equally.
Then B ⊃ E₀(w₁ − w₀)/2 · T(T+1), i.e. κ = E₀(w₀ − w₁)/2 in the convention of PR #10932 (larger T binds
less iff κ > 0). Lean: `complete_graph_binding`, `isobar_split_complete`.

| letter | κ, E₀ = 4.22748 MeV (ruled 2026-09-05) | κ, E₀ = m_e/(q₀(q₀−1)) = 4.18598 | κ/κ* (comparison) |
|---|---|---|---|
| V(2)³ (ruled) | −0.00949 MeV | −0.00940 | **−0.0079** |
| e | −0.876 | −0.867 | −0.725 |
| σ₂ | +0.874 | +0.865 | +0.723 |
| T | +1.085 | +1.074 | +0.898 |
| B10 | +2.697 | +2.671 | +2.232 |
| B10 reverse | +1.952 | +1.933 | +1.616 |

κ* = 1.2084 MeV is the PR #10932 diagnostic (what ¹⁴C would need with ΔE_C as is); it is computed from
AME and is a comparison, not an input. With the ruled bond the edge isospin term has the wrong sign
(the T = 1 channel binds more) and is about 127 times too small. The other letters bracket κ* on both sides;
picking the one that lands closest (T, 0.90) would be selection against the target, and T is already
excluded by reading 3 (`tz_fails_reading3`). Not adopted.

Two further reasons the complete-graph number is not a prediction even if a letter were ruled:
the ruled atom word is a chain (A − 1 bonds), where Σ_edges t_a·t_b is not a function of T (it needs
the nucleus state: gap G5, the same wall PR #10954 hit from the twist side); and coordination saturation
(`QOU.Mass.CoordinationSaturation`, 2026-08-30) excludes the complete graph for bounded B/A.

## 3. What remains open (plain list)

1. **³H:** nothing on the strong side; Coulomb shape and the cell radius c (selected) carry the whole
   error. One mirror row cannot fix c.
2. **¹⁴C:** the isospin term needs (a) the graph or the nucleus state (G5), and (b) a bond letter whose
   w₀ − w₁ has the physical sign. The ruled V(2)³ has the wrong sign. That is a statement about the
   ruled letter in this readout, scope (a); it does not exclude other ruled words for larger graphs.
3. **Energy unit** for this channel: both E₀ arms are inherited, not derived for the isospin channel.
4. **Coulomb for A ≥ 5:** still the imported ball (unchanged here).

## 4. Corpus relation

- `PairTermSectorSymmetry.readout_eq_of_fixed` gives pp = nn for θ-fixed insertions in the Cartan
  sector readout. E1 here is the U_q-isotypic version: no fixedness hypothesis, and it adds np(T=1).
- The KZ β_AB² pair Casimir result (audit 2026-11-21 §28, pp = nn identically) is a special case.
- PR #10954 (weight-space twist, 10⁻³¹ MeV) and E4 are the two halves of one fact: a T(T+1) term
  needs the nucleus pinned to an isospin block, or every pair bonding equally.
