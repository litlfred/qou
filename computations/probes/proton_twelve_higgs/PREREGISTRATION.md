# Preregistration: can the recent Higgs results derive the 12 in m_p? (2026-12-13)

Written and committed before any computation. Thread "Attack proton 12 with Higgs results".

## Target

Production identity (convention D): m_p/m_e = 2·(Vol(4₁)/ℏ_q²)·F_Bor(q) − 12. The 12 = 2·6 is
labelled a fit (owner ruling 2026-11-18; PR #12491). Prior work fixes what a derivation must be
(`docs/audits/2026-11-21-proton-minus-twelve-origin.md` §"What would count"): a map in the framework
that produces m_e·N with N a **q-independent** integer and N = 12 **by construction**. A q-dependent
constant 12 + a·h² needs |a| ≲ 0.01 at the muon pin. The value 12 is already over-determined by
readings (2·F_Bor(1), 4·F_e(1), 2·|S₃|, …), so another integer reading is not a derivation.

Routes already closed, not repeated: #12451, #12453, #12455, #12470, #12472, #12481, #12519.

## Higgs inputs under test (all open PRs, none merged)

- H1 (#14095): Higgs prefactor `6·m_H = [3]_q·v` = channel mean `[3]_q/3` on V₁ (premise) × classical
  half `m_H = v/2` (premise). EW tree `N_v^tree = q·([2]/2)·[4][6][8]`.
- H2 (#14082, #14109): Yukawa vertex word Y3 = Π_L(σ₀)·σ₁⁸·Π_R(σ₀), Π_L = σ₀ + q⁻¹, Π_R = σ₀ − q
  (the q and −q⁻¹ eigen-elements of the crossing), Y3 = h·(…), classical image 0.

## Tests and predictions

T1 (Yukawa word as a scalar term). Compute the convention-D Markov trace of Y3 in H₃(q), and of the
same sandwich with σ₁⁴ (W), σ₁⁶ (Z) and an arbitrary middle word. Prediction: **0 identically, for
every z**, because Π_R·Π_L = 0 and any trace is cyclic: τ(Π_L X Π_R) = τ(X Π_R Π_L) = 0. If so, the
Yukawa word cannot supply any scalar m_e-scale term (scope (b), invariant: cyclicity + orthogonality).

T2 (Yukawa squared as a mass-squared pairing). M = Y3·Ȳ3, Ȳ3 = Π_R σ₁⁸ Π_L (also the σ₁⁻⁸ variant,
and the W/Z middle words as a decoy family). Compute F(M) = tr_D(M)·[3]_q!/q³. Prediction: F(M) =
O(h²), so it vanishes at q = 1 and cannot be a q-independent nonzero integer (scope (b) by the
h-order). Diagnostic only: F(M)/h² at q = 1 and its (q−1) coefficient. **Decision rule fixed now:**
dividing by h² is a normalisation nobody has derived, so no value of F(M)/h² (6 and 12 included) is
accepted as a derivation. It is reported as a reading only if F(M)/h² is exactly q-independent;
otherwise it is excluded by the |a| ≲ 0.01 bound. Selection guard: report the hit count of {6, 12}
across all 2 × 3 decoy cells, not only Y3.

T3 (Higgs prefactor's 6). No computation. Prediction: the 6 in 6·m_H multiplies the electroweak
scale (m_H against v) and is a product of two premises; the 6 in 6·m_e multiplies CAL-1. No map in
the corpus takes v or m_H to m_e (m_e is an input; electron-mass-origin audit #11298 negative). So
at most "the same integer, from different premises" = one more reading.

T4 (EW tree integers {4,6,8}, classical value 192). No factor-matching against 12 is done: picking
factors of a known product to reach a known target is selection.

T5 (n–p gap). In production m_n = m_p + Q_β + m_e, so the 12 cancels exactly in m_n − m_p.
Prediction: the Higgs results reach the n–p gap only through Q_β or a Yukawa split; by T1 a single
Yukawa insertion is traceless, and #14109 gives one word to all four Yukawa rows, so the split from
the word alone is 0 (consistent with #8694: split ∝ y² differences, strengths not derived).

Expected overall verdict: negative. The Higgs results do not derive the 12 and do not move the n–p
gap; T1 and T2 are structural exclusions for the Yukawa route.

Arithmetic: exact sympy ℚ(q); no float, no measured value in any statement. Lean twin: the trace
vanishing of T1 over a generic ring.
