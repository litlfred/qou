---
$schema: folio-memory/v1
id: a-finite-size-threshold-is-an-artifact-in-its-own-right-and-it-manufac
label: trap
summary: "a FINITE-SIZE threshold is an artifact in its own right, and it manufactures positives"
createdAt: 2026-12-26
processes:
  - Process_ComputeQA
  - Process_WitnessRefresh
references:
  - kind: agent
    id: compute-precision-auditor
---
Distinct from "thresholds that encode your prose": there the *assertion* was
wrong, here the *threshold* was. Measured on the XXZ two-magnon bound state
(`qou-6b9y`): a level was counted as "above the continuum" against a continuum
edge rebuilt from the FINITE-N one-magnon spectrum. At k = 0 that edge is exact
(the momentum pair `(a, -a)` contains `a = 0`), so the k = 0 numbers were fine —
but in ODD momentum sectors the same construction is short by
`8|cos(pi m/N)|(1 - cos(pi/N))`, which at N = 14 is **21-53x the quantity being
detected**. Eight sectors were reported bound that in fact sit BELOW the true
edge. **Whenever a detection reads "X exceeds T", measure T's own finite-size
error against the size of X** — and report the count against BOTH the finite and
the thermodynamic threshold, never only the one you built.

Two companions from the same measurement:

- **Before extrapolating in system size, compute the object's own length scale.**
  The bound state's extent is `xi = 1/log(Delta)` = **184 sites** at q0 against
  4.48 at a q = 2 control; N = 8..14 was 13x too small and NO accessible dense ED
  would have converged. The fix was not a bigger N, it was a **reduction**: the
  two-magnon block at fixed momentum is exactly real-symmetric TRIDIAGONAL in the
  relative coordinate (dim ~N/2, not ~N^2/2), and Sturm-sequence bisection gives
  its top eigenvalue in O(N). N = 4096 then costs **2.6 s** where N = 14 had been
  the ceiling. Ask for the reduction before asking for the cluster.
- **A finite-size ratio quoted as an order of magnitude is a FLOOR.** "1.5-2
  orders of magnitude below the control", read off N <= 14, is **3.23 orders**
  (1693.5) in the limit — the N = 14 reading was 24x short and still climbing.

_Converted 2026-12-27 from `.claude/agent-memory/compute-precision-auditor/memory-traps.md` (owner card "Traps and stable facts only")._
