# Research queue: M_tower swarm (lead session_01EucfRosd83tRSqn9uD9X2X)

Rule: [`swarm-sibling-launch`](../../skills/local/swarm-sibling-launch.md) §1 (reuse idle siblings first; keep this queue).

**Size cap: 14 concurrent siblings.** Reason: the owner asked to "work all tractable" (2026-12-01), and fourteen siblings exist; the binding constraint is the lead's merge throughput (one merge every couple of minutes) and Lean/compute CPU (F10's compiled run, F8's H₄ build). No new session while any sibling below is idle.

## Siblings (updated 2026-12-01 ~10:00Z)

| Sibling | Session | Niche | Current task | State |
|---|---|---|---|---|
| F3c | session_01EucfRmdPJPaA1LWfsZ3Gyd | Koide, traces, paper wording | intros pass (19 blocks), cat-harness-tools forward-ref exemption + re-pin | busy |
| F7 | session_01EucfRn6ANqeegzX4wZKJNu | electrical layer, diagnostics producer | the 4 red precision ratchets on main (queue item Q2) | busy |
| F8 | session_01EucfRmpUoCbNt176pGuE5M | tower as network, H₄ model | H₄ normal-form model | busy |
| F9 | session_01EucfRoSktpBNjJEdXaNnYH | write-up, ports | F15c escapes: non-PSD glue, non-log-det slot (Q3) | busy |
| F10 | session_01EucfRqdHx8qPSVGBwEEdwG | Haar, binding, nucleon recursions | F10n K = 450 guess, then stop | busy |
| F12 | session_01EucfRqbTahMRmJVKhaFcEe | literature, K₀ / states | F12m upstream (#10643), rank-τ premise block | busy |
| F14 | session_01EucfRoJZHRR3emEiTpHpQN | binding compute engine | — | idle |
| F15 | session_01EucfRoEpJNHY6SXPuAA3Cj | Kenyon chain, networks | F15d collision cushion, downward tower | busy |
| F16 | session_01EucfRnGJKhaT2dpdYA3AsQ | Stokes, recursions | passagemath + ore_algebra route (Q4) | busy |
| F17 | session_01EucfRn65fbEFWxxyrbFzju | rulings relaxation, wiring | F17w wiring + tractable table (#10652) | busy |
| F18 | session_01EucfRoxSamsGzwAaaG5phd | dilog, braid ↔ polylog | evaluation character −h²F⊗E ↦ x (Q5) | busy |
| F19 | session_01EucfRmX8GjCTPYrkN7YCVX | downstream states | R1: Lean Σw_k = [2]², relabel w_k | busy |
| F20 | session_01EucfRpBBJiWbADzfrHBT36 | trace classification | full classification; is rank τ = 2 forced | busy |
| light-hadron | session_01EucfRowGPyakJE5gJBJafF | hadron error budget | Q_β cross-check dedupe | busy |

## Waiting tasks

| # | Task | Intended owner | Note |
|---|---|---|---|
| Q1 | v_weak tree mixes pivotal and classical states (F19 mismatch 2): card | F19, after R1 | value-changing, so a card |
| Q6 | removed-modes escape (F15c's third) | F14 when it reports idle, or F15 after F15d | binding niche |
