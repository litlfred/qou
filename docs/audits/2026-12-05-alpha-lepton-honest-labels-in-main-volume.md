# Honest labels for the α / lepton / Koide results inside the main volume

**Date:** 2026-12-05 · **Kind:** doc only; lists proposed edits, makes none
**Ruling:** owner, 2026-12-05, verbatim: *"keep the results inside the main volume with honest label"*
(no standalone paper). Basis: `2026-12-05-outside-review-alpha-lepton-standalone-paper.md`.
No production number, row status or Lean statement is changed by this file. A change to any
Derived / Conditional / Selected label below goes to the owner on a card first; the one such case (m_τ) is answered.

## Proposed edits (all wording, no number moves)

| # | Where | Proposed caveat or relabel | Touches a status label? |
|---|---|---|---|
| 1 | `observations/alpha-em-two-loop-bloch-schwinger.md` and the α rows of `ACCURACY.md` §3.3 | State that the sub-ppb agreement holds at the **proton-pinned** q₀ only; at the CODATA-2022 muon-pinned q₀ the same Form B formula gives α⁻¹ = 137.0360100026, +79.0 ppb, +515σ. Keep **Conditional**. | No |
| 2 | Same block, selection list | List the choices together: index 9, prefactor q, `2/(3π)`, `H=[2]_q/(8π)`, `−h²`; cross-link `ParabolicPairFamily` (one family with the meson index; nothing derives either). The "no count of alternatives" remark is dropped (referee-facing only). | No |
| 3 | The proton identity block that fixes q₀ (`prop`/`conj` holding `2·Vol(4₁)·F_Bor/ℏ_q² − 12`) and `epistemic-status-of-calibrations.md` | State that the integer **12 is not derived** (`2026-11-21-proton-two-twelve-count-survey.md`), is load-bearing for α (d ln α⁻¹ / d ln q ≈ 6.84), and that the muon residual would vanish at 11.99955. | No |
| 4 | `observations/muon-lepton-relation.md` and the m_μ row | Say the 211 ppb / 9.7σ miss and the +515σ α shift at the muon pin are one proton/muon disagreement. | No |
| 5 | `mass-theory/koide-fibre-generation-weight.md`, intro key-results and the m_τ row | Credit Koide (1981/83) for Q = 2/3 and the m_τ relation; Foot, Brannen, Sumino for the geometry. State the QOU content as a derivation of Q = 2/3 from rank 2 plus the open-strand trace. State that scored m_τ/m_e (3477.442306) is Koide's relation fed (m_e, m_μ^QOU), and that the +61 ppm is Koide's residual (3477.441636 with the measured m_μ). | No |
| 6 | Same block | State that the untwisted open-strand trace was identified after the twisted Markov trace failed (Q = 0.659538, −1402.6σ). | No |
| 7 | **m_τ row label, `intro-named-choices` N14** | Owner card 11:08Z: keep Derived. Owner 11:09Z: keep a caveat only where it is a real math/physics caveat, not referee defence. Kept: the Q = 2/3 premise is the untwisted open-strand trace, which fails to hold for the twisted Markov trace (Q = 0.659538). Dropped: Koide-priority wording as a caveat (it stays a plain citation). | No (unchanged) |
| 8 | `observations/electroweak-vev-fixed-point.md` and the v row | State σ(v) = 256 ppb, so −29.37 ppb is 0.11σ: weak evidence. Keep **Conditional**. | No |
| 9 | Hopf-shell block (`TwoComponentSeifertOrbitalAndSpinStats`) | Say the `2l+1` count is a property of the chosen words `e_n`. | No |
| 10 | Intro key-results lines naming α, Koide, v | Dropped as a referee-facing edit. Only fix a line that is mathematically false ("locked by one q₀" is false at the muon pin: that is row 1). | No |

## Literature to cite (from memory; verify against sources before writing)

Eddington (1929–30s), Wyler (1969), Koide (1981, 1983), Foot (1994), Brannen (2006), Sumino (2009).

## Order

Rows 1–6 and 8–10 are wording only and can go in one content PR once the owner approves editing
content. Row 7 is decided (keep Derived, add the caveat) and is wording only.
