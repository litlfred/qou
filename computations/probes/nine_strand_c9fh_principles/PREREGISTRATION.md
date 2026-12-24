# Preregistration: principles that could force C9-F and C9-H

Issue #10927. Written 2026-12-03 before any computation in this directory.

## Setting (from the corpus, unchanged)

- C9-F = `NineStrandSaddleFactorises`, C9-H = `NineStrandHopfQuantum`
  (`QOU/Nuclear/NineStrandBetaAmplitude.lean`).
- The lepton weights in the corpus are traces on the 15-dim weight space of six strands with
  2 ups and 4 downs (`trWL6MinWord`), for both the pre-split sector Ω and the final sector L.
- The quark K-weight is `kWeight q u n = q^(2u−n)`, a product of one factor `q^(±1)` per strand.
- Under C9-H, C9-F and C9-Λ the 9-strand value is Q_β = 2Λ·ln q₀ = 0.7814 MeV.

## C9-F candidates

F1. **One group-like K on all nine strands, conserved by the transition.** The same `kWeight`
grading applies to the lepton strands, and the total number of up strands is conserved
(n: 1 up, Ω: 2 ups ⇒ p: 2 ups, L: 1 up). Expected: the K-weights cancel (`uniform_release`), the
lepton sector after the transition lies in the 1-up weight space (dim 6), not the 2-up space,
so `Z_L ≠ Z_Ω` and C9-F fails. The release is then Λ·ln(t_L¹/t_Ω²), a derived number. I expect
it to differ from 2 ln q₀ by more than 10 %. Classification: derived negative for C9-F.

F2. **Per-sector GNS normalisation** (divide each sector's weight by the trace of the identity
on the same weight space). Expected: the factor is the same for n and p (same 3-dim space), so
it does not touch the quark q²; for the leptons it depends on which weight space L lives in,
so it does not decide C9-F. Classification: neither forces nor refutes.

F3. **Hadron-only grading** (leptons carry no K-weight). Expected: gives C9-F exactly, but
contradicts F1's conservation and is not implied by anything in the corpus. Classification:
selected.

## C9-H candidates

H1. **Rest energy of a sector is a function f of its weight Z** (any f; the log law
`f = −Λ·L` is one case). Expected: together with C9-F's `Z_L = Z_Ω` this forces `E_Ω = E_L`,
hence (given the balance class and `E_L = m_e`) C9-H fails whenever `m_e ≠ 0`. Generalises
`closure_rest_refutes_hopf`. Classification: derived negative for C9-F ∧ C9-H jointly.

H2. **GNS vacuum normalisation** (`E = −Λ·ln(Z/Z_vac)`, vacuum = identity braid on the same
weight space). Expected: `E_Ω = 0` needs `t_Ω` equal to the identity trace (15 on the 2-up
space). At q₀ I expect `t_Ω ≈ 1.80`, so `E_Ω ≠ 0`. Classification: negative.

H3. **Zero discrete quantum pressure** (#10906, `Q_A = deg(A) − d_X` on the U_q(sl₂) fusion
graph). Expected: for real q > 1 every node has `Q < 0` (end node `1 − [2]_q`, bulk
`2 − [2]_q`), so no sector has zero pressure and the rule cannot select Ω. Classification:
negative (no node qualifies).

H4. **Ω created from the vacuum by an energy-conserving pair-creation cobordism.** Expected:
this gives `E_Ω = 0` by assumption, i.e. it restates C9-H, and is inconsistent with H1 because
the closure of `V₀²V₁` is not split (linking number 1). Classification: selected (restatement).

## What would change the conclusion

A principle in the corpus, not chosen for this purpose, that makes the lepton sector weightless
under K, or that assigns the pre-split γγ sector zero rest energy while assigning the final
lepton sector `m_e`. None is known to me at the time of writing.
