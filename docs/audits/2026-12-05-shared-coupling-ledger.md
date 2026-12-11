# Shared coupling for g_A, V_ud, tau_n and the moments: one error ledger

Beans `qou-serz`, `qou-jbnv` (epic `qou-2tzh`). Date 2026-12-05. Probe and pre-registration:
`computations/probes/shared_coupling_ledger/`. Verdict: **scope-(a) negative for closing the
5.2 % G gap; two corpus findings that need an owner call.** Nothing is wired.

## 1. Literature first
- Dashen, Jenkins, Manohar, hep-ph/9405431 (baryon magnetic moments): the isovector moment is
  `N_c mu(K) X^{i3} [1 + O(1/N_c^2)]` and has the same operator form as the axial couplings;
  ratios of isovector moments to axial couplings are N_c-exact up to **O(1/N_c^2)** (11 % at
  N_c = 3). The isoscalar moment is O(1), with 1/N_c corrections of its own.
- FLAG / lattice g_A and Cirigliano et al. PRL 129 121801 (physical lambda includes
  delta_RC 1.4-2.6 %): as in `ga-vud` scheme verdict of 2026-12-04; PDG 1.2754 vs QCD-only 1.263.
- Seng et al. 2018/2019 and Marciano-Sirlin 2006 for the inner radiative correction: see
  `2026-12-05-neutron-inner-gamma-w-box.md`.

## 2. Findings
1. **Two G's in the corpus.** The g_A row uses the q-independent `5/3`, `g_A = (5/3)[3]/[2]^2`
   = 1.254504 (-1.64 % PDG, -0.67 % FLAG). The mu row and `SharedSpinIsospinElement` use
   `G(q) = 3 - 4/[3]_q` = 1.685813, which gives `g_A = G d` = 1.268915 (-0.51 % PDG, +0.47 %
   FLAG). The two differ by 1.149 %. The class text says the rows share G, but the g_A row does
   not read it. The `5/3` form also carries the Cayley skein identity `12 g_A^num - 15 g_A^den
   = 5 h^2` that ties g_A to V_us, so switching forms breaks that link: an owner call.
2. **tau_n(f_C) ledger** (log attribution, 5.689 %): V_ud -1.092 %, g_A (5/3 form) +2.734 %,
   remainder +4.046 %. The remainder is the size of the omitted radiative correction
   (3.9 % in the standard master formula, theory side, not scored here; the inner part is not
   derivable, see the gamma-W box audit). With the shared-G g_A the total drops to about +3.8 %
   but the remainder rises to +5.9 %, so the improvement is a g_A reassignment, not a closure.
3. **The shared-G gap is inside the large-N_c band.** Needed G: mu ratio 1.78293, g_A 1.69443,
   gap 5.22 % < 1/N_c^2 = 11.1 %. So "one G cannot close both" (`both_close_iff`) is what large
   N_c predicts; the conjecture `SharedSpinIsospinElement` asserts exact equality, which is
   stronger than the literature supports. It is a hypothesis about the nucleon at order 1/N_c^2
   accuracy. Closing it needs the 1/N_c^2 operators (two-body), which earlier tests A-J did not
   supply. Recorded: d_M/d_A = 1.05223 is not searched (that would be a fit).

## 3. What stays open
V_us (-9.2 %, the Cabibbo angle), the radiative corrections, and the 1/N_c^2 operator.
No new Conditional row, so no Lean class was added.

## 4. Caveat
`q_parameter` import fails in this container (`E_CROSS_MP` missing in
`qou_substrate/_constants_mp.py`); the probe uses the recorded 17-digit q0, so values are good to
about 1e-16.
