---
# km42
$schema: bean/1.0.0
title: 'Dashboard m_can brane tower: level-0 E0·Δtr + convergent higher orders (fix divergent impl)'
status: in-progress
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - compute-accuracy
created_at: 2026-06-28T21:14:46Z
updated_at: 2026-12-31T16:22:34Z
parent: qou-2002
---

## SCOPE (2026-06-29) — GATED, do not naively "fix"

The "divergent impl" is the **owner-gated T2/T3 brane-tower trace-invariance pathology**, not a
clean dashboard bug. T1 (level-0 `E0·Δtr`, `|tr_M|`) is the convergent canonical part; the
higher-order brane-tower terms (T2/T3) **diverge at q₀** because archimedean `Φ_q` is not
Markov-invariant (~10⁵× amplification; T−³He ≈ −737 MeV). All brane-tower compute is in
`computations/_deprecated/`.

Making the higher orders "convergent" = the **open trace-invariant reformulation / `α_M`
substrate derivation** — the binding-closure frontier (`z2bn`/`w5tg`/`thb7`), under the standing
"do not wire pathological Φ_q T2/T3" directive (`adhb` / PR #2846) and the Subgoal-2 decline
(2026-05-08; narrow s5-so3 reversal only). **Needs explicit owner sign-off.**

Only non-gated slice = a *display-only* robustness fix (show T1, label higher orders as
"divergent/gated"); optional, not the underlying fix. Full scoping:
`docs/audits/2026-06-29-km42-mcan-tower-scoping.md`. Keep parked unless owner re-scopes.

## 2026-12-31T15:36:45Z — re-check (swarm qou-sw31, mass-tower lane; session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X)

Still gated, not worked. One premise of the gate has moved: the divergence was attributed to the archimedean Φ_q, and #21133 (2026-12-27) rewrote every tower text with the bounded symmetric q-dilogarithm −Li₂^q(−|V|). Whether T2/T3 still diverge with −Li₂^q is unmeasured. Re-scoping needs the owner (ask-before-changing); raised with swarm manager #2.

## 2026-12-31T15:42:02Z — OWNER CARD (relayed by swarm manager #2)

Verbatim: *"A Measure only (Recommended)"* ("One exact probe of T2/T3 convergence; nothing wired; the gate stays."). Applied: one exact-arithmetic probe of level-2/level-3 convergence under the symmetric q-dilogarithm; diagnostic only, nothing wired to the dashboard; the "do not wire Φ_q T2/T3" gate stays. Claimed by the mass-tower lane (session https://claude.ai/code/session_01EucfRosd83tRSqn9uD9X2X).

## RESULT — measure-only probe (draft PR #22230, docs/audits/2026-12-31-km42-t2t3-li2q-convergence.md; preregistration 16e984b0f3)

Proton q₀, z_D, Hecke units, 80-digit kernels, three read-only |V̂| sources (V_G grouped, V_I interleaved, V_P per-gen volumes); nuclei p, n, ²H, ³H, ³He, ⁴He; Φ_q and −Li₂^q(−x) side by side.
- **The blow-up is gone.** Under −Li₂^q, T2 and T3 are O(1–14) where Φ_q gave 1e4–1e9. The ³He−³H mirror amplification is 0.75–0.81 (it cannot exceed 1, since −Li₂^q(−x) has slope ≤ 1 for x ≥ 0), against 5e4–2e9 under Φ_q. C2 (amplification ≤ 10) PASSES.
- **A scaling mismatch remains.** (|T2|+|T3|)/T1 is ~3 at A = 1, 30–43 at A = 2, 164–436 at A = 3, and 1332–1951 at ⁴He. T1 shrinks with each added nucleon while the number of tower terms grows. C1 (ratio ≤ 1e3) FAILS at ⁴He. So it is "still divergent" in the preregistered sense, but as a scaling mismatch, not a pathology. The tower is also still larger for ³He than ³H (wrong ordering, as found 2026-06-18).
- **C3:** some V_G/V_P arguments exceed q₀ (up to 1.645), where the Li₂^q series diverges; values there exist only through the proved log-product identity.
- **Side finding, not fixed:** `_li_2_q_util.compute_t2_t3_from_vols` (lines 686–717, used by derive_m_p_hecke_full_tower_50dps.py:272) computes Li₂^q(+|V̂|), not the −Li₂^q(−|V̂|) that knot-mass-formula-unified.md:9-11 states; Li₂^q(+x) has a pole at x = q. An owner decision on which is intended.
Nothing wired; the adhb gate stays. Scope (a): this measures one construction, it excludes nothing.

## 2026-12-31 ~18:00Z: Q10 sign fix, PR #22247 (head b58707a3b5, awaiting owner approval)
- compute_t2_t3_from_vols now uses −Li₂^q(−|V̂|) and raises Li2qOutsideProvedDomain when an argument is outside 0 < x < max(q, q⁻¹), the domain of neg_Li2q_neg_pos.
- Proton: T2 3.3999→1.6641, T3 0.6244→0.3149, m_p/m_e 21.628→17.626, residual against CODATA 99.04%.
- The production full channel (p, n, ²H, ³H, ³He) is inside the domain. The std arm of vhat_std_vs_full_tower_compare and a benchmark probe now refuse.
- Follow-up: two stale docstrings (convergence_safe_vhat_tower.py, per_braid_tower.py).
