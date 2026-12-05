---
thread: Prove colour k≥2 bond lemma and recurrences
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMFLVkGPLQ1BhFTLzCgf3TzG
state: working
updated: 2026-12-05T09:10Z
---
# Prove colour k≥2 bond lemma and recurrences (mass-tower sibling M3)

## Goal and state
Brief: /mnt/project-files/mass-tower-staffing-2026-12-04/briefs.md §M3 (U-rb, U-qJ, Q8). DONE and merged (#11620, 963778eb91): ribbon bond lemma for every colour k (QOU/MassTheory/MTower/RibbonBondColour.lean, chain_R / cable_kink / ribbon_bond_colour_hecke); prop:mtower-framed-colour-tower restated for all k; q-6j fusion engine (computations/probes/mtower/m3_fusion/); nucleon towers to K=40 (1 ppQ at K≈25, S_40(p)=0.42633861292809408241, S_40(n)=0.70800715517172258766); tail cut in Lean over an ordered comm ring (ColourTailCut.lean). OPEN: (1) proof of the growth law J_k ≈ C q^(7k²+5k) (ratio of 1/r_k → q^-14), the one named input of the tail cut; (2) a recurrence in k for J_k(p), J_k(n) (q-Askey/q-Bessel already excluded by NucleonColourTowerRecurrence.lean).

## Open PRs and branches
- none open (#11620 merged).
  reset; cd ~/space_cats/qou && git fetch && git switch main && git pull

## Next derivation step
Growth law: J_k is carried by a stable window of fusion channels j ≈ 2k (five largest ≈ 29/26/18/13/7 %, all positive, shape k-independent). Write each channel j = 2k + d as a limit plus a geometrically small remainder in k and bound the remainder uniformly (head/tail stability: Armond 2013 adequate links, Garoufalidis–Lê 2015; they give only coefficientwise stability, the uniform bound at q0 is new). Then prove the remainder bound in Lean over an ordered comm ring.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMPnaSSdMYyVThvPsf6yBUET "Restate the framed colour tower proposition for every colour k?" — tapped "Restate for all k" (Carl's tap 2026-12-04 23:32Z, recorded in docs/coordination/owner-rulings.md); applied and merged.
- Nothing else waiting.

## Beans
- qou-mtrc (colour recurrence / tail) — open: recurrence in k and growth-law proof remain.
- qou-5a9z (colour k ≥ 2 on 9–12-strand words) — open; fusion engine is 3-strand only, extend the comb basis to n strands.
- Ledger row U-rb — proved (docs/audits/2026-12-04-mass-tower-unknowns-ledger.md).

## Notes for the next session
Memory note: colour-k-ribbon-bond-m3. Lean: scripts/lean-toolchain-cache-restore.sh + scripts/lean-cache-restore.sh, source scripts/lean-direct-env.sh; rebuild missing QOU deps with lean -o into folio/quantum-observable-universe/lean/.lake/build/lib/lean. Run scripts/strangler-ratchet-diff.py before handing a PR to the merge thread (base-ring: no Field class in new Lean). The fusion engine uses mpmath at two precisions (probe only, nothing wired into production). No empirical values in proofs, no fitting.
