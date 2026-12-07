---
name: isobar-ground-state-chain
description: 2026-12-03 14C T(T+1) term on the ruled chain via most-bound state at fixed T_z: ruled V(2)^3 gives 0 (T=7 both); PR #11063, issue #11061
metadata:
  type: project
  modified: 2026-12-03T19:23:43.078Z
---
- Hypotheses H-add (edge channel logs add as operator) + H-var (nucleus = most-bound state at fixed T_z). Under them, Lieb–Mattis on the chain forces T(14C)=1, T(14N)=0 when w0>w1. This answers G5 for the graph conditionally.
- Chain A=14 gap λ(1)−λ(0) = 0.24623 vs 1 on the complete graph; the tower is close to rotor (ratio 0.25–0.37), not exact.
- Ruled V(2)^3 (and e) have w1>w0, so the ferro T=7 state wins in both isobars and strong ΔB = 0 exactly (scope b under H-add/H-var).
- Unruled σ₂, T, B10 give κ_eff/κ* 0.18, 0.22, 0.40–0.55; none adopted.
- Open: Lean class for H-add/H-var; a ruled letter with w0>w1; E₀ for this channel.
- Branch claude/project-thread-kbsok6; probe computations/probes/isobar_ground_state_chain/. Related: [[edge-isospin-channels]]
- Later (same PR): chain gap g(A)~1/A (A·g 2.95→3.56, A=6..18). Knot convolution on total isospin colour N=2T+1: twist = G2 T(T+1) exactly; at T=1, 4₁ 0.88× twist, trefoils both negative. Fold-ribbon words (#11067) are 3-strand and amphichiral → no handedness, no nucleon slot; need fold-count + link-to-colour rules (unruled). No ruled braid word for 14C exists.
