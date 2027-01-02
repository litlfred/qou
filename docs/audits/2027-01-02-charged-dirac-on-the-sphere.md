# The Dirac operator on the sphere with a line of charge N, and the levels q[n][n+1]

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
It follows `2027-01-02-the-loop-as-spectral-operator.md` (PR #22828), where L = X_+X_- on the quantum
sphere has levels q[n][n+1].

Reading under test, from the swarm manager: on the round sphere, the Dirac operator twisted by a line of
charge N has D_N² = m² − (N/2)², with m = j + 1/2. So D_N² = (m − N/2)(m + N/2), and unit charge gives
l(l+1). On the quantum sphere, [n][n+1] would then be D_1², and 1/α the level 9 of it.

## 1. Rules, fixed before any check

- **R1, classical.** At q = 1, state the spectrum of D_N² on S² with its multiplicities and zero modes.
  Give the source read, or the derivation.
- **R2, quantum.** On the quantum sphere, find a twisted Dirac operator D_N in the book. If the book has
  none, use one from literature that I have actually read, and cite it. State whether
  D_N² = [m − N/2][m + N/2] up to a power of q, and whether L = D_1² holds *with* the factor q and the
  order X_+X_-. If the book has no D_N and the library holds no source, say so. Then the quantum part is
  *not established*, whatever holds at q = 1.
- **R3, the electron.** Name the page that puts the electron on the sphere P(V) with a charge. If no page
  does, say so.
- **R4, charge Q.** Write down D_Q² at level k for charge Q *before* comparing. Then compare with the
  rule that a coupling goes as Q². If the two disagree, say so plainly.
- **R5, the level.** A level is *derived* only if something in the axioms or the action picks it without
  a number chosen by hand. For the D²/D⁴ action: the two free numbers must not be set to reach 9. If the
  minimum of the action needs a cut-off function or a chosen number, the level is *selected*.
- **R6, zero modes.** State the index and the zero modes for charge N, and say whether they play any
  part in 1/α.

Known before this commit: the formula D_N² = m² − N²/4 (classical, from memory: Wu–Yang monopole
harmonics) and its product form, and the note in PR #22828.
