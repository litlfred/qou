---
# qou-679y
$schema: bean/1.0.0
title: 'GAP: α_s(M_Z) row selects six things (anchor arm, MS-bar reading, n_f=3, τ-based thresholds, Koide τ, 2L/4L midpoint)'
status: todo
type: task
created_at: 2026-12-26T13:04:29Z
updated_at: 2026-12-26T13:04:29Z
parent: qou-8lxd
targets:
    - 'prop:exact-two-loop-qcd-upward-compression'
---

# What the α_s Selected row selects (2026-12-26)

**Row.** `ACCURACY.md` line 837: "Strong coupling α_s(M_Z) & α_s(m_τ) (closed-form Lambert-W₋₁ upward RG)", value `0.115863`, **Selected**, footnote [18].
**Block.** `prop:exact-two-loop-qcd-upward-compression`.
**Producer.** `computations/standard_model/strong_coupling_upward_rg_probe.py`. The headline is the arm `dressed_pure_q0_thresholds`.
The figures below were recomputed this session from the producer's own functions (mpmath, `WORK_DPS`, proton pin). Nothing has been changed on main.

## Inputs that are already derived (not selections)
- q₀ (proton pin) and m_e (CAL-1).
- m_μ(q₀) = m_e·Vol(4₁)/ℏ_q² and m_p(q₀) = 938.272089427 MeV. The second uses the muon-anchored Borromean formula with the −12 offset, which belongs to the proton-twelve thread.
- M_Z(q₀) = 91 056.54 MeV, from the Form-B cubic plus one Sirlin step in `_qou_derived_scales_at_q`.
- N = 3, C_A, C_F, T_F (PR 15173).

## The selections

| # | What is selected | Alternatives on record | Status |
|---|---|---|---|
| S1 | The IR anchor is the Type-B gluon-reflection **dressed** scale Λ = (q²+2) m_p/[3]² = 327.342 MeV. | Bare μ_cell = m_p/[3] = 308.27 MeV (the producer computes both). | **Can be shown free.** The identity [3] + (1 − q⁻²) = q² + 2 is proved (StrongCouplingBetaCascade), but nothing proved makes the dressed scale *the* anchor. Wave-1 A4 found no scheme-free argument that picks an arm. |
| S2 | That scale is read as **Λ_MS‾^(3)**, i.e. a scheme is selected. | V-scheme, g₁ scheme, MOM; ln(Λ′/Λ) = 6k/β₀ (A10). | **Shown free.** Scheme changes move Λ by ×1.4–2.2. For algebraic q₀, Λ ∈ Q(q₀) holds in at most one of MS/V/g₁, so the model does not fix the scheme. |
| S3 | n_f = 3 active flavours at the anchor. | n_f = 2 or 4 at the anchor. | **Derivable in principle,** if the model's mass ordering puts u, d, s below the anchor and c above it. That needs derived quark masses (quark-mass conditionals thread). |
| S4 | Charm threshold at m_τ(q₀) and bottom threshold at [3]_{q₀}·m_τ(q₀) ≈ 5.41 GeV. | Measured m_c(m_c), m_b(m_b) (the producer's other arm); shift 2.07×10⁻³ at two loops. | **Free (an identification).** No theorem gives m_c = m_τ or m_b = [3] m_τ. Derivable only with derived m_c and m_b. |
| S5 | m_τ(q₀) from the **Koide** relation (exact positive root from m_e, m_μ(q₀)) = 1776.969 MeV. | The τ word σ₀⁶σ₁⁻¹ mass from the mass tower (not wired). | **A selected empirical relation.** Koide is not derived in the corpus. It could be **derived** by putting the τ word's ring mass in its place, but no such arm exists yet. |
| S6 | The shown value is the **2L/4L midpoint**. | The bracket itself: 2L 0.114996, 4L 0.116730 at the derived M_Z. | **A presentation choice; removable.** Report the bracket and no single value. |
| S7 | β₁, β₂, β₃ and the CKS decoupling coefficients (MS‾ literature); the 11 in β₀. | none | **Cited, not selected.** They are fixed by the MS‾ scheme (S2) plus a 4D spin-1 gluon. The 11 holds iff d = 4 (PR 19874); d = 4 is chosen (qou-8w53). |

Not selections: no top threshold below M_Z, and the decoupling order follows the loop order.

## At the derived M_Z (reported only; not used for or against any selection)
The row is **already** evaluated at the derived M_Z = 91 056.54 MeV: the producer passes `sc_p["M_Z_mev"]` to every arm. At the PDG value 91 187.6 MeV the same arm would give:

| | derived M_Z (on main) | measured M_Z |
|---|---|---|
| 2L | 0.1149962 | 0.1149719 |
| 4L | 0.1167295 | 0.1167044 |
| midpoint | 0.1158628 | 0.1158382 |

So the derived scale raises α_s by +2.47×10⁻⁵ (+0.021 %). This matches the one-loop estimate β₀α²/(4π)·Δln μ², with Δln μ² = −2.88×10⁻³. Row and footnote text need no change.

## For the Dirac follow-ups thread
- The running quark masses there should take α_s at the derived M_Z as the **bracket** (2L 0.1149962, 4L 0.1167295), labelled "Selected: S1–S6", not the midpoint.
- Running α_s to another scale should reuse the producer's `_evaluate_upward_flow_arms` with the same anchor and thresholds, so no measured quark mass enters.

### Update 2026-12-26T13:40Z
S5 is a no-go on main: there is no adopted τ-word mass. The W1–W4 candidates in lepton_trace_weight_rule give m_τ ≈ 50–211 MeV, all below Λ = 327 MeV, so the flow cannot run. S6 bracket card posted to Carl: /mnt/project-files/alpha-s-conditional-2026-12-18/alpha-s-row-s5-s6-card-2026-12-26.md. Keep this bean open.

### Update 2027-01-01T20:25Z
S1 and S2 are one choice: the coupling sees only log Λ minus the log of the scheme factor. That number (Λ_MSbar / m_p) is independent of q, m_p and the running law, and the coupling fixes it, so the row needs it. Lean: `QOU/StandardModel/StrongScaleOneNumber.lean` (`anchor_and_reading_one_free_number`), two-loop real instance in `QOU/Transcendental/StandardModel/StrongScale/`. Branch `claude/strong-coupling-anchor-one-number-2027-01-01`, note `docs/audits/2027-01-01-strong-scale-one-free-number.md`. No PR until the owner taps. S6 is closed by PR 19937. Keep this bean open for S3 and the thresholds.

### Update 2027-01-01T21:00Z
S1 and S2 as one free number: merged in PR 22625, opened on the owner's tap. Open here: S3 and the thresholds.
