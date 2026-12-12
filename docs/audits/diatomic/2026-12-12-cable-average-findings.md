# Cable / braid averaging of the q-spiral shell rule: findings (scope a)

Preregistration: 2026-12-12-cable-average-preregistration.md (commit 445af35ee, before scoring).
Probe: computations/probes/diatomic_cable_average_probe.py. Output: 2026-12-12-cable-average-output.json.
Nothing wired. Conditional at most.

## (a) Corpus averaging results found
- Vertex average, handed factor 1/(1+tanh(w ln q)), unhanded 1 (2026-12-06-vertex-average-strong-em-and-consumers.md).
- Gibbs level average E[z_D^K] (2026-12-06-edge-share-gibbs-level-average.md).
- Relabelling average, weights q^{2l(v)}/[A]_{q^2}! (2026-12-05-braided-averaging-connected-channel.md).
- Cable symmetriser Sym (2026-12-07-colour-k-cable-symmetriser.md; Lean CableSymmetriser.lean).
- Arithmetic mean is the only K0-linear mean (2026-12-12-n15-average-is-k0-additivity.md).

## (b) Where one interaction was single-selected here
- Shell depth: the current rule uses the mean period pbar and a single level step (1+(pbar-1)c). Averaging over levels l=0..p-1 is the corpus-consistent alternative.
- Bond length and bond order were each taken as one value. Bond order is not used in the r_e rule. NO (2.5) is already a resonance average.

## (c) Result (pass = within 15%, 15 molecules; non-alkali 13)
| map | c=1/r | 1/2 | 1/q | 1 | q | r |
|---|---|---|---|---|---|---|
| control (current rule) | 13 | | | | | |
| U uniform | 4 | 4 | 8 | 11 | 12 | 3 |
| Q+ weights q^{2l} | 5 | 4 | 11 | 12 | 12 | 2 |
| Q- weights q^{-2l} | 4 | 3 | 7 | 8 | 8 | 7 |

Alkali dimers fail in every version.

## Reading
No averaged map beats the control (13 of 15). Level averaging roughly halves the step, so U and Q+ with c=1 or q reach 11 to 12: an equivalent reading with a rescaled step, not a gain. Q- is worse. The rule stays underived (why 1/r, why mean period). Scope (a): this constrains this combination, not the idea of averaging.
