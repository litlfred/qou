---
thread: Research flavour C1 from the labelled trace
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMAfN37CCMh2Bd5eJ1wPvun2
state: review_ready
updated: 2026-12-05T09:15Z
---
# Research flavour C1 from the labelled trace (front G)

## Goal and state
Front G: derive the flavour ingredient C1 (ε_n − ε_p) from the labelled colour⊠weak trace.
- **Merged:** PRs 11622, 11643, 11656, 11685 and 11688. Together they cover:
  - N30 is flavour-blind;
  - C1 = the Cartan-refined sector-mass difference (N33, adopted on Carl's tap);
  - C2 transport to every k;
  - at q = 1 the sector masses are the binomial row (1,3,3,1)/8, and per-sector units must share one residue;
  - the weak-current loop J = N² has block weights ([2]², 1), gives 2×C1 at q = 1, and carries g_A's [3]/[2]²;
  - 5/3 = ½Σ tr(M_i²), the one-strand spin eigenweights (1, −1/3) on the (2,1) block.
- **Latest (PR 11747, open):** the Q-value functional must not carry the current insertion. This is derived, conditional on N33 and def:mass-identity.
- **Open:** the ×2.04 classical Q_β gap. It is in neither the element nor the block weights. What remains is g(1)/U-1 (Carl's tap) or the reading D1.

## Open PRs and branches
- qou#11747 "Q-value functional must not carry the current insertion (given N33)" — open, CI pending; hand it to merge management.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qvalue-no-current-insertion-2026-12-05 && git pull

## Next derivation step
Lean the SU(6) pairing: show that ⟨p↑|Σσ_z τ₃|p↑⟩ = ½Σ_i tr(M_i²) by building the S₃-invariant in (spin (2,1)) ⊗ (isospin (2,1)). Today only the numbers are shown equal (`AxialBlockEigenweight.eq_spinFlavour_value`). After that, compare the block deformation 3 − 4/[3] with the corpus g_A⁽⁰⁾ = (5/3)(1 − [2]⁻²). Record the comparison only; adopt nothing.

## Waiting on Carl (cards and taps)
- Taps already applied: "Add sector mass beside it" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVVqLJfTQDbT1k9gQL59oUk, 23:43:03Z Dec 4); "Keep as tapped (4 sectors)" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMEEL3vjsJrdrDpWBrgqAt7h, 00:09:09Z Dec 5); "Yes, merge 11656" (00:11:58Z, merge thread card).
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMMhtWA2UxGfFbD7hcfMHgWN (current-inserted reading): closed by the coordinator under the standing rule with "Record it, test it on the rate". That is NOT Carl's own tap. Replacing C1 would need Carl's own tap, and §13 now argues against it.
- Nothing else is waiting.

## Beans
- None of this thread's own. Related: qou-99qc and qou-ales (flavour split), and qou-myts (accuracy umbrella).

## Notes for the next session
- Lean files in folio/quantum-observable-universe/lean/QOU/Nuclear/: FlavourC1LabelledTrace, NucleonPositionSplit, SectorMassClassicalLimit, WeakCurrentInsertedTrace, AxialBlockEigenweight, QValueNoCurrentInsertion. All are CommRing with q·qi = 1, using sympy Gröbner cofactors with `linear_combination (norm := ring1)`.
- Audit: docs/audits/2026-12-04-flavour-c1-labelled-trace.md, §1–§13. Probes: computations/probes/flavour/.
- Memory note: flavour-c1-labelled-trace.md.
- Gotchas:
  - `ring` falls back to ring_nf without failing, so use `ring1` inside `first`.
  - A python string containing "\bigl" writes a backspace; use raw strings.
  - The (1,3) entries of coproduct blocks are q·qi, which is 1 only under hq.
- No measured value appears in any proof. Comparisons at q₀ are in the audit only.
