---
thread: 5₂ Kashaev: algebraic route and horn split
thread_id: cmsg_01CLiYvjTLE97k3bqmy2GDQMEQBbwcwBiFW8e4cUVZro7E
state: working
updated: 2026-12-11T15:00Z
---
# 5₂ Kashaev: algebraic route and horn split

## Goal and state
Get an unconditional exponential growth rate for the 5₂ Kashaev/Ohtsuki sum, proved in Lean (the true rate is 0.4501). The following are merged on main: PR 11468 (q-Zeilberger recurrence), PR 11475 (Gaussian κ_i), PR 11482 (horn split with rate bound 0.4846, the cyclic recurrence for the inner sum F, and the size law with explicit loss). The size law is proved for every i except N/2..2N/3. It reduces the conditional rate 0.4588 to a single open boundary lemma: |F(1)|, |F(ζ)| ≤ e^{o(N)}.

## Open PRs and branches
- 11468, 11475, 11482 merged. New branch (no PR yet; card cmsg_01CLiYvjTLE97k3bqmy2GDQMGZPVJggcSA7fuKWdtPG1HS asks Carl to open it): BOPR + finite Fine identity in Lean, head c060568.
  reset; cd ~/space_cats/qou && git fetch && git switch claude/five-two-boundary-fine-2026-12-11 && git pull

## Next derivation step
Done Dec 11: F(ζ) = F_KZ(ζ)/N² (BOPR, proved in Lean) so |F(ζ)| = O(N^{-1/2}) by Zagier (cited). F(1) = conj(Σ a_n²)/N² and Σ a_n² = Σ Ψ_n b_n (finite Fine identity, proved in Lean). Remaining: polynomial growth of Σ Ψ_n b_n (strange identity / Eichler integral). Older notes:
Prove the boundary lemma. F(1) = conj(S)/N², with S = Σ_{m<N} (ζ;ζ)_m² = N²·Σ_{m<N} ζ^{m(m+1)}/(ζ;ζ)_m².
- Measured: S ≈ i·N²·e^{−iπN/6}, plus an oscillation of order N^{−1/2}. Also |F(ζ)|·√N → 1.
- Formal identity, checked to order 40: (q)_∞·Σ q^{n²+n}/(q)_n² = Σ_{n≥0} (−1)^n q^{n(n+1)/2}, a false theta. A root-of-unity "strange identity" version would give the lemma.
- The step ratio r = (1−ζ^k)² always satisfies |1−r| ≥ 1, so there is no real stationary phase. A complex saddle at ζ^k = 2 blocks the naive summation by parts.

## Waiting on Carl (cards and taps)
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMDNjv6F7Ya3Mp5rYjubb528 (keep deriving): closed by Claude on the recommended option per the standing rule; no tap.
- Card cmsg_01CLiYvjTLE97k3bqmy2GDQMGZPVJggcSA7fuKWdtPG1HS "Open a PR for the two 5₂ boundary identities?": open, no tap.

## Beans
- None filed for the boundary lemma yet.

## Notes for the next session
- Audit: docs/audits/2026-12-04-five-two-horn-split.md.
- Lean: QOU/Transcendental/MassTheory/FiveTwo{HornSplit,InnerRecurrence,InnerGronwall,InnerMirror}.lean.
- Probes: computations/probes/five_two_horn_split/.
- Memory: five-two-recursion. Literature: Hikami math/0303250 treats Σ(q)_n only, not Σ(q)_n². Chen–Zhu arXiv 2307.13670 covers the twist-knot asymptotics.
