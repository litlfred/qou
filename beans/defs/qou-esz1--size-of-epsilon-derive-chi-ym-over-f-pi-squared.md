---
# qou-esz1
$schema: bean/1.0.0
title: 'Size of epsilon: derive chi_YM / f_pi^2 and the rung step'
status: todo
type: task
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-26T22:20:00Z
updated_at: 2026-12-26T22:30:00Z
parent: qou-0uga
---
Follow-on from qou-4065, which is closed: the sign is on main. On main the size of the GMO deviation is fixed by three numbers:
1. the rung curvature Δ²/δ₁ of the strange-content law (S1: it depends on the step a, which no content block adopts);
2. the singlet ratio u = A/δ₁, which equals 6·(χ_YM/f_π²)/((2+x²)δ) by the named premise WittenVenezianoSingletPremise (#20037);
3. x, which is derived as x² = 2q⁻²/(q²+1) (#19845).
Combined identity (both mechanisms at once): branch claude/gmo-nonet-rung-curvature-2026-12-26 (GmoNonetRungCurvature.lean, from the hub).
**Owner threads:** "Define a lattice topological charge" for χ_YM/f_π² (needs a contact-fixed charge). The step a is open and unowned; fixing it is a convention and needs Carl's tap.
Rules: no empirical values in formal proofs; no fitting; the η and η′ masses are for scoring only (Vol III).
- 2026-12-26 22:30Z (hub): the combined identity is PR #20201 (Carl's tap). Why the ratios stay free: Δ²/δ₁ = (qᵃ+q⁻ᵃ−2)[a+r]_q/([a+r]_q−[r]_q) depends on (a, r), and the rung law itself is an underived model term, so choosing a or r would be fitting. It stays free until the strange-content mass law is derived (one route: the N30 labelled trace on the s-content words). A/δ₁ needs χ_YM/f_π², owned by "Define a lattice topological charge". Notes: project file stability-sm-8fold-2026-12-04/epsilon-size/epsilon-size-2026-12-26.md §10.
- 2026-12-26 22:45Z (hub): no-go for the N30/N34 labelled-trace route. π⁺ and K⁺ are the same word σ₀², and s carries the same colour⊠weak label as d (no generation slot), so m_lab(K) = m_lab(π) and there is no strange splitting. η₈ has no braid word on main. A rung law needs a generation-reading term (jet levels #9945 or the S5 ladder); neither is evaluated on meson quark strands. Notes §11.
