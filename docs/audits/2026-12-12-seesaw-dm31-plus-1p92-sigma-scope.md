# Seesaw cell √Δm²₃₁ = 0.05053 eV (+0.80 %, +1.92σ): what the +1.61 % on Δm²₃₁ is, and what already tested it (2026-12-12)

Scope (a). Nothing wired, no number moves, no Lean change. Row: ACCURACY.md Table 3.1a, "Weinberg-locked Type-I seesaw √Δm²₃₁ & Bring-A₄ PMNS", Conditional on `conj:bring-a4-seesaw-pmns-weinberg-lock`. Requested by the SM thread (S5 PMNS depends on it).

## Literature first
Type-I seesaw: Minkowski 1977; Yanagida; Gell-Mann–Ramond–Slansky; Mohapatra–Senjanović 1979. Running of the dimension-5 Weinberg operator: Babu–Leung–Pantaleone 1993; Antusch–Drees–Kersten–Lindner–Ratz 2001 (the corpus probe cites these). Corpus: `computations/standard_model/weinberg_dim5_rg_and_chiral_ckm_alpha_probe.py` and its witness (zero free parameters, 85 dps, proton pin).

## Finding 1: the cell is the ribbon-framed TREE arm
In the witness `seesaw_neutrino_spectrum_arms`, arm 1 (`LR_k14_ribbon_q0_mtau_tree_no_RG`, m_{D,3} = √q₀·m_τ(q₀) at M_R^{(k=14)}) gives Δm²₃₁ at **+1.6124 %** vs NuFIT (+1.93σ), i.e. √Δm² +0.80 %. Arm 0, the same without the ribbon factor, gives **−17.526 %**. The ratio is q₀² (m_D⁴ ∝ q₀²): (1 − 0.17526)·q₀² − 1 = +1.62 %, as printed. So the cell's sign and size are set by one premise (the ribbon framing √q₀ on m_D), not by a loop or threshold effect.

## Finding 2: the loop-level corrections already run, and none is selected
The same witness evaluates the full 1-loop two-way running [y_τ(M_R)/y_τ(M_Z)]²·κ₃ transport. Δm²₃₁ vs NuFIT: −17.63 % (upward y_τ only, arm 2), −52.74 % (bare, full two-way, arm 3), −41.78 % (ribbon, full two-way, arm 4), −27.81 % (Pati–Salam threshold, arm 5), −78.18 % (SU(4)_c, arm 6), +277 % (SO(10), arm 7). `weinberg_dim5_rg_intervals.selected = "none"`. So the standard 1-loop correction does not close or reduce the +1.61 %; every two-way arm moves Δm²₃₁ far past the +1.61 % cell, to −17.6 % through −78.2 % for the SM-like and threshold arms and +277 % for SO(10); none lands near zero. This is a scope-(a) negative for "RG running closes the cell".

## Finding 3: the size of the residual against the error
Δm²₃₁ is +1.61 % against a 0.84 % one-sigma (NuFIT) error; √Δm² +0.80 % against 0.42 %. The residual is 1.9σ, below 3σ (a conventional discrepancy threshold; the project's own flag level was not verified here). At this size an honest scope note is appropriate and no derivation is warranted.

## Verdict and recommended wording (no change made)
The cell should read: tree-level Type-I seesaw at M_R^{(k=14)} with ribbon-framed Dirac mass; +1.92σ; the ribbon factor √q₀ is the single premise that sets it; one-loop dimension-5 running was tested (zero free parameters) and moves it to −17.6 %, −27.8 %, −41.8 %, −52.7 %, −78.2 % or +277 % depending on the arm (arms 2 to 7), so no loop correction is claimed. Not selected, not tuned.

## What is not tested
Threshold corrections at M_R beyond the PS arm; the second-order ribbon factor on m_D (is it exactly √q₀ or q₀^{1/2}(1+O(q₀−1)²)); NuFIT ordering and θ₂₃ dependence of the comparison value. None has a corpus derivation to test without selecting against the target, so none is run.
