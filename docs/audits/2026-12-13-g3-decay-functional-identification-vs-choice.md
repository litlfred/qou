# G3 decay functional: identification fields versus choice fields (2026-12-13)

Thread "Close mass-tower and nuclear named choices". Group G3 of
`docs/audits/2026-12-13-derived-vs-conditional-audit.md` §6. Premise labels D1–D8 are those of
`ACCURACY.md` §"Conditional premises". Corpus read first; no new probe.

## Literature

Andersen–Hansen, J. Knot Theory Ramif. 15 (2006): the Kashaev invariant of `4₁` has the full
asymptotic expansion `log⟨4₁⟩_N = (N/2π)Vol + (3/2)log N + c + Σ_k a_k N^{-k}`; Garoufalidis–Zagier
(quantum modularity, 2013–) give the series `Φ(ħ)` with non-zero coefficients beyond the constant.
Corpus: 2026-12-07 weak-amplitude-e0-narrowing, 2026-12-06 hbar-derivative-reading-conditional,
2026-12-06 kashaev-4_1-explained-and-proved, PR #10488 (n above p).

## Field split

| Premise (class) | Field | Kind | Status |
|---|---|---|---|
| D1 `NucleonSplitScale` | `split_eq : Δnp = |ε|·Λ` | identification, ruled (owner card 2026-12-07 17:10Z, "R2: it is m_n − m_p") | ruled; becomes a `def` under the owner's 2026-12-13 distinction |
| same | the value of `Λ` (and `scale_pos`) | choice: the energy unit, the same E₀ / U-1 question as G4's spectral prefactor | open, one choice (E₀ thread) |
| D2 neutron offset (`[2]/2` per strand, `[2]⁶`) | normalisation of the doubled space | choice | open (PR #12778 passes) |
| D5 n above p | u/d split | derived from the ruled pivotal convention (`WeightSpaceWordIsospin.word_trace_eq`, pivot `q^{2T³}`) | not a blocker |
| D4 `EMInsertionAddsToQ` | all-pairs insertion adds to Q_β | choice (labelled comparison column) | open |
| D8 `HbarDerivativeCarrier` | `carrier : −L'(ħ) = V/ħ²` | conjecture about the remainder of the log-mass | see below |
| tritium closure | `StrongChargeSymmetryK3` | **derived for pair readouts** (G4, `StrongChargeSymmetryK3FromWeightMirror.lean`) | remaining: readout identification |
| nine-strand closure | `NineStrandConditionalDischarge` classes | not re-examined here | open |

## D8 is exact only at leading order

The class holds for the stripped shape `V/ħ + c` (`normLog_carrier`). The literature expansion
(Andersen–Hansen; Garoufalidis–Zagier) has non-zero terms `a_k N^{-k}` beyond the constant, so for
the actual Kashaev family the remainder is not constant and `−L'(ħ) = V/ħ²` holds only as the
leading asymptotic term. This agrees with the corpus probe (+1.54 % at `N = 63`). So D8, read as
an exact identity at the pin, is a choice (keep the leading term), not a derivable fact; read as a
leading-order statement it is a cited theorem. Which reading the row uses is the decision.

## Verdict

G3 stays Conditional. What blocks it after the split: the energy unit `Λ` (shared with G4's
spectral prefactor and the E₀ choice), the neutron offset normalisation (D2), the EM insertion
(D4, comparison only), the leading-order reading of D8, and the nine-strand closure. D1's split
equation is an identification the owner has already ruled; the tritium charge symmetry is now
derived given the readout identification. No row, register or Lean change.
