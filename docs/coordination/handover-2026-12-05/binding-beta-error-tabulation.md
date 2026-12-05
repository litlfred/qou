---
thread: Tabulate remaining binding and β-decay errors
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMQAAS4xYwKDSHoShNa1mWYK
state: working
updated: 2026-12-05T09:10Z
---
# Tabulate remaining binding and β-decay errors

## Goal and state
Carl asked for the exact remaining errors in binding and β-decay, then told this thread to address the parent→daughter binding difference.
Binding (2542 AME nuclides): 30.37 % mean, a uniform strong-part shortfall ×1.25–1.31 above A = 16 (owned by the sibling, qou-h1e0, PR #11745).
β⁻ (1009 transitions): production gives 7.72 of the 15.89 MeV needed per swap. The Pauli ladder adds 6.41, and the remaining 1.76 is mostly pairing (2.95 for an odd-odd parent, 0.35 for an even-even one).
Isospin bond classes (sibling, qou-o16c, PR #11744) found that the asymmetry is mostly kinetic, so the Pauli ladder is the right home for it.

## Open PRs and branches
- qou#11746 Scorecard: Pauli-ladder headline β⁻ row + isospin-step audit (open, watched)
  reset; cd ~/space_cats/qou && git fetch && git switch claude/qbeta-pauli-headline-2026-12-05 && git pull

## Pairing so far
Remainder = base 1.59 + P·s; P ≈ 1.16–1.22 for A > 56 and 2.12 for A 17–56. The corpus j=0 bond quantum is b_pair(1−0.788) = 0.4828 MeV. The multiplicity is not derived (3 would land, but was named post hoc and is not adopted). Audit section in #11746.

## Next derivation step
Derive a pairing gap (bean qou-r6r0, see qou-nvoq) from the strand picture: spin-paired like nucleons. Test it on the odd-odd vs even-even remainder.
The remainder is 4.24 MeV (A 17–56), 2.26 (57–150) and 2.41 (151+). Do not choose a scaling by its miss.

## Waiting on Carl (cards and taps)
- "Which remaining gap should a sibling derive next?" was answered by Carl's "Go", msg cmsg_01CLiYvjTLE97k3bqmy2GDQMGzv1m7x5PMxMSEdTehzPdY (both in parallel). A word reply, not a tap.
- "Use the Pauli ladder as the headline β⁻ row, and derive pairing next?" was answered by Carl's "go", msg cmsg_01CLiYvjTLE97k3bqmy2GDQMETU2RSFnGbQVaS21QKLmZN. Implemented in #11746.
- Open card cmsg_01CLiYvjTLE97k3bqmy2GDQM6vdMXFL6uc5NwmpMRmifS1 "How should we try to fix the pairing strength next?" (rec: count the j=0 channels in the (3,3) web, in Lean).

## Beans
- qou-h1e0 strong deficit (sibling), qou-o16c asymmetry (sibling), qou-r6r0 pairing (this thread, next), qou-jn4w shell

## Notes for the next session
Files: /mnt/project-files/error-tabulation-2026-12-05/ (binding-and-beta-errors.md, isospin-step.md, scripts). Memory: binding-beta-error-tabulation.md.
Re-running computations/mass_table_comprehensive.py needs `pip install mpmath` and takes about 35 s.
The scorecard check flags master-atlas-80dps self-stale on main already.
