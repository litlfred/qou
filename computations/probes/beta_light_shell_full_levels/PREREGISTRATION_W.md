# Reading W: β₂ and β₄ selected together by energy minimisation (2026-12-27)

Written and pushed before the run. Probe only; nothing wired. Issue #19860, PR #19861. Follow-on to reading V
(owner chose "Probe a derived deformation" 2026-12-26; owner 2026-12-27: siblings pick up follow-on work).
I know V's results.

## Literature

Equilibrium shapes in the shell-correction method are found by minimising over β₂ and β₄ together; β₄ is
the first shape degree of freedom beyond β₂ and is standard in such minimisations (Brack et al., Rev. Mod.
Phys. 44 (1972) 320; Möller, Nix, Myers and Swiatecki, At. Data Nucl. Data Tables 59 (1995) 185). γ is not
added (axial ground states are the norm for these nuclei).

## What W computes

As V (`PREREGISTRATION_V.md`), for nuclides with both Z and N in 1…28:

    tot_def_sh = max over (β₂, β₄) of [S_Z(β₂,β₄) + S_N(β₂,β₄)]·ħω(A) − (Y₂₀/2)·C₂·β₂² − (Y₄₀/2)·C₄·β₄²,

with C₂ = c2_bw and C₄ = c4_bw, the producer's own liquid-drop stiffnesses. Grid β₂ = −0.40…0.60 step
0.02, β₄ = −0.12…0.12 step 0.03. No fitted input. Everything else as V.

## Amendment A2 to the validity check

V2 failed in A1, H and V only at β₂ = 0.6, a point no conclusion rested on. A2 checks convergence where it
is used: V2(A2) = max |Δδe| between N_max 22 and 20, for M ≤ 28, over every selected (β₂, β₄) grid point and
its eight grid neighbours; limit 10⁻⁴ ħω, unchanged. The whole-grid maximum is reported, not a pass
criterion. V1 is unchanged (β = 0 against matched N ≤ 12 reference, ≤ 10⁻⁶). Report only: fraction of W
nuclides whose selection sits on a grid edge.

## Predictions

- W1. V1 and V2(A2) pass.
- W2. W fails the pass test (Q median, proton-magic, binding median against production).
- W3. W's Q median is lower than V's (12.462 %).

Scope (a). Failed predictions are reported.
