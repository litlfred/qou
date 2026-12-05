---
thread: Close physics derivation gaps with new math
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQM9YhAMj5exSsCRMdnqm7KMz
state: working
updated: 2026-12-05T09:10Z
---
# Close physics derivation gaps with new math

## Goal and state
Hub for Carl's ask (Dec 4, 23:00Z): close physics derivation gaps from the γγ red team (`docs/audits/2026-12-04-gg-derivation-chain-red-team.md` §3/§5) using the math that landed Dec 4. The map is at /mnt/project-files/physics-gap-closure-2026-12-04/gap-map.md, with fronts A–H. This thread owns front A; B–H are sibling threads. Carl (Dec 4 23:26Z, msg cmsg_01CLiYvjTLE97k3bqmy2GDQMSEf4USC9ExzEdCGeVDWrQw): "Have siblings pursue all leads and keep trying to derive".
- A (here): a Markov trace on H_n(q) exists for every n (red-team row 3.4). Next lead checked: both Markov moves hold for all n already; only Markov's theorem (topology) is missing.
- B, Frobenius form on H_n/ker tr_D: thread cmsg_01CLiYvjTLE97k3bqmy2GDQMTFfCfVem4Z42U9fVrXXteT. The radical of D = the ≥3-row blocks is available from C's JimboImageTower.
- C, KZ tower: cmsg_01CLiYvjTLE97k3bqmy2GDQM8Vd8Wy4vZEtgA29Ju9UkrZ. Merged #11624: a level-wise instance at generic κ; KZForcesConventionD (z ∈ {q, q³/(q²+1)}). Next: the q→1 shadow as a κ-family.
- D, derived bounds replacing C_q / δ≡0: cmsg_01CLiYvjTLE97k3bqmy2GDQMMYCm33hZei7iRyLKXgVAzT.
- E, c_k ladder + qou-q2oa: cmsg_01CLiYvjTLE97k3bqmy2GDQM5VxAsbdmVHNo2DRtCPcyWi. The E₀ tower sum belongs to mass-tower sibling M4.
- F, GB spectral sequence: cmsg_01CLiYvjTLE97k3bqmy2GDQMGfFoXASgbuLrc7embRyvtZ. Merged #11631: the H₃ degree-one row degenerates exactly at E₅. The d_{2(n−1)} guess is false (d₂, d₄, d₆, d₁₀ for n = 2..5). Conjecture: the last class survives iff H_n is non-semisimple. Next: n = 4 in Lean.
- G, flavour C1: cmsg_01CLiYvjTLE97k3bqmy2GDQMAfN37CCMh2Bd5eJ1wPvun2. Merged #11622 and #11656. Its stack #11685 → #11688 coordinates with M6 (#11699).
- H, q₀ pin: cmsg_01CLiYvjTLE97k3bqmy2GDQMK96tajpWi7z5Hu53qrkxfY. a = 2 is a theorem plus a named reading (merged #11608 and the rulings row). k = −3 is the crystal-normalisation convention (#11637). c = 12 is still fitted.

## Open PRs and branches
- qou#11607 Markov trace on H_n(q) for every strand count — open, clean, no checks. Waiting on the merge thread.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/markov-trace-every-strand-count-2026-12-04 && git pull
- qou#11637 k = −3 is the unique crystal normalisation of [3]_q! (theorem only) — open, clean.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/crystal-normalisation-exponent-2026-12-04 && git pull
- qou#11628 (a = 2 named reading) — closed Dec 5. Its commit already landed on main with #11576.

## Next derivation step
Front A is at its boundary: only Markov's theorem is missing. The useful next step from this hub is to check fronts B, D and E for results and pass on reuse (C's JimboImageTower to B). Then keep each front deriving until its leads run out.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMP2czW3WE8A31hcXybZHVY5 "Which physics gap fronts should run now?" — no tap seen. Run under the standing pick (recommended "All eight").
- Factor-2 named reading — tapped (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQMAYP92djTURCH7WfpE4ZMk4, 23:25Z, decision row cmsg_01CLiYvjTLE97k3bqmy2GDQM8duSAZFobrVb88SWvtRnYk). Recorded on main.
- Flavour C1 wiring (Cartan-refined labelled trace extends def:mass-identity) — needs Carl's own card, owned by front G / M6. "Per-state ÷ dim W" was tapped by Carl (card cmsg_01CLiYvjTLE97k3bqmy2GDQME7M5jDmrTtdWQQQr6e6fNF, 01:43:48Z) per the staffing hub.
- q₀ itself is untouched. Any change needs Carl's tap.

## Beans
- qou-694w proton-pin pieces (a, k, c) — open; a done (theorem + reading), k is a convention, c is fitted.
- qou-alds C_q fitted (front D), qou-cds1 c_k ladder (front E), qou-q2oa ladder phase α (E), qou-js8z lepton mass tower and qou-ovud (H; ovud suggested for re-scope or scrap), qou-n2un Markov existence (closable by #11607), qou-d0qq aether = KZ (C, still a choice), qou-1j51 flavour C1 (G).

## Notes for the next session
- Memory: /channel_private/physics-gap-closure-hub.md.
- Push needs add_repo litlfred/qou access=push for the session. Push with `git -c push.negotiate=true push`.
- Lean: scripts/lean-toolchain-cache-restore.sh, then scripts/lean-cache-restore.sh, then `source scripts/lean-direct-env.sh`, then `lean -DautoImplicit=false -s 65536 <file>` from folio/quantum-observable-universe/lean. Oleans are from Nov 21, so compile new modules locally.
- No empirical values in proofs; no fitting.
