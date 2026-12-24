---
# qou-8t9i
$schema: bean/1.0.0
title: 'Probe: induced Markov weights on H_3 from the 9-strand Q_beta coupler via conditional expectation (pre-registered, no target)'
status: draft
type: task
priority: normal
created_at: 2026-12-03T13:02:43Z
updated_at: 2026-12-22T11:20:20Z
parent: qou-10v9
---

From the 2026-12-03 review (thread 'Vet nine-gap closure proposals').

The external doc offered y3^fid = y3^2 q^6/(y3^2 q^6 + y21^2) = 0.886510 for the y3 needed by Q_beta eps (~0.88). Rejected as numerology: it was chosen from at least seven candidates (0.7776, 0.8414, 0.8812, 0.8790, 0.8896, 0.8911, 0.8865) after seeing the target, and y_lambda^2 is not a Plancherel/Parseval norm (tau(e_lambda) = y_lambda * d_lambda). The linear version gives 0.656.

The doc's Approach B is a real computation and is worth running: restrict the 9-strand coupler C (as defined in PR #10848's model) to H_3 via the Jones/Ocneanu conditional expectation, phi_eff(x) = tr_M,9(x C)/tr_M,9(C), and read off (y3_eff, y21_eff) with y3_eff + 2 y21_eff = 1. Pre-register: write the coupler definition and the predicted quantity before computing; report whatever it gives. Exact arithmetic over Q(q). Depends on qou-99qc / the C9 conditions; do not close qou-99qc.

## 2026-12-03 pre-registration check — the probe as filed has no object to compute

Before computing, I looked for the 'coupler' the external doc named. The 9-strand model (PR #10848, qbeta_nine_strand_kms_amplitude_probe.py) is a KMS release 2Λ ln q₀; it defines no element C ∈ H_9(q) to restrict. So:
- With C = 1 the induced functional on H_3 is the Markov trace itself (Markov property of the Ocneanu trace), so y3_eff = z_D-weight 0.5054. Nothing new.
- With C a projector onto an isospin/charge block, the answers are already on record (PR #8618: τ(J) = z_D, 1/3, 0, 1).
- Any other C is a choice; choosing it to hit ~0.88 would be selection against the target.
Status set to draft: blocked until the 9-strand model itself specifies a coupler element. Not closed (touches qou-99qc, open conjecture).

## 2026-12-03 — Markov family classified; the needed y₃ is excluded by positivity (PR #11134)
Lean `QBetaChiralityMarkovGap.lean` (sorry-free): for a Markov trace on H₃, (q²+1)τ(J) = 2qz+1−q²; a positive one gives τ(J) = 1 or τ(J) ≤ y_D. The needed 0.889/0.880 is in (y_D, 1), so a conditional expectation with C = 1 (Markov) can't reach it, and any blind coupler that does must give a non-Markov functional. Form A (z = 1) has y₁₁₁ < 0. Bean stays draft; qou-99qc stays open.

## 2026-12-03 — four routes (owner: "try all options"), PR #11145
Preregistered. Route 1: no corpus scale (8 listed) or admissible γγ element supplies ×1.76. Route 2: Lean QBetaIsospinHalfBlind — a trace on the isospin-½ (2,1) block gives τ(Δ_S) = 0, so label C needs a new Δ. Route 3: cJ/2 +0.33/+1.32 %, non-Markov, not n↔p. Route 4 (reading): Fermi ±3.4 %, worsens best candidate. y₃ not derived; qou-99qc stays open.

2026-12-03 23:10Z: label B as decay channel tested (PR #11150). Not derived: the weak vertex changes the round trip (4(q^4+1)/(q^4+q^2+1)^2, -19.4 %); in C-lep J4 does not commute with the n/p projector; the model own n<->p round trip is (q^2+1)/(q^4+q^2+1) (-33.1 %) or 2/3 (-25.0 %). Class LabelBDecayChannel, no instance.


## 2026-12-03T23:20Z 9-strand blind expectation, corpus coupler (PR #11150)

Coupler V0^3 V3^2 V4 (corpus beta word). Induced functional phi(x)=tau(x V^3)/tau(V^3), V=s1 s2^-1. Lean: tau(Delta_S V^3)=tau(Delta_S) for all block weights. At z_D: y_eff=0.506132, Q_beta -43.08% / -42.51%. Scope (a) negative: the Markov value back. Needs tau(V^3)~0.568 to reach 0.889. Bean stays open.


## 2026-12-03T23:35Z preregistered couplers K1-K4 (PR #11150, audit section 7)

Electron s1s2s1: y3_eff=0.644141 (-27.55%). nuc11 p/n: 1.3309/1.4932 (+49.7/+67.9%, not positive). V: (q^4+1)/q^2 (+130%). Photon: free phi, not tuned. Scope (a) negative. Bean stays open.


## 2026-12-03 weak-vertex functionals W1-W5 (PR #11154, audit section 8)

Density J(s1): 1.2420 (+39.7%); density J(s1)J(s2) = 1/y_D (+122.5%); substitution W_L 0.3489 (-60.8%), W_R 0.4540 (-48.9%). Scope (a). Bean stays open.
