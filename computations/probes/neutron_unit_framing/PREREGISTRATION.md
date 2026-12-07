# Preregistration: can a framing placement give the β unit one extra unit of writhe? (pass 3)

Issue #12625. The owner chose "Try to derive the writhe-1 framing" on a card, 2026-12-07 01:24Z. Written and pushed before `probe.py` exists. Scope (a), exact sympy, nothing wired.

## Literature and corpus (read first)
- Corpus: `E0BraidClassUnit` (T12). The two-variable trace I(β) = a^w c^(n−1) tr(β), with c = 1/(az) and a²z = z − h, convention D: a = q⁻², h = q − q⁻¹, z = q³/(q²+1). The Hopf class mass is independent of the representative (`hopf_class_mass_indep`, 2-braid σ₁² against 3-braid σ₁²σ₂). The electron split is rewrite [2]·a·h plus free [2]·a/z, and U-1 is m_e/f with f the rewrite share. `def:mass-identity` reads mass on braid classes. `def:beta-decay-skein`: β⁻ is a skein crossing change that inserts T₃,₅. Pass 2: the needed handed shift is q⁻² (writhe +1 under framing a^w).
- Literature: framed HOMFLY skein (Morton, Aiston–Morton). The crossing terms carry the framing variable and the smoothing term does not. So the framing of each skein term follows its own writhe ("term-by-term"), while the corpus applies a^w(β) to the whole braid ("global"). These are the two standard placements.

## Placements tested (fixed before the run)
For the Hopf class through σ₁² = h σ₁ + 1 and σ₁²σ₂ = h σ₁σ₂ + σ₂:
- P0 global: a^w(β) c^(n−1) on every term (corpus).
- P1 term-by-term: each skein term carries a^w(term) c^(n−1).
- P2 rewrite term unframed (a⁰), free term global.
- P3 free term unframed, rewrite term global.
- P4 no framing (a = 1 everywhere).
For each placement: (i) is the rewrite share f the same from the 2-braid and the 3-braid (braid-class invariance, required by `def:mass-identity`)? (ii) the unit multiplier f_P0/f_P relative to the canonical unit; (iii) its bar ratio; (iv) its value at q₀ against F_req (comparison only).

## Predictions
Disclosed: hand algebra while writing this file gave f_P1 = o/(1+o), so P1's unit multiplier is 2q⁴/(q⁴+1) > 1.
- P0 and P1 are class-invariant (each stabilisation adds one crossing and one c to every term). P2, P3 and P4 are not, so `def:mass-identity` excludes them.
- No class-invariant placement gives a multiplier of q⁻² times a bar-invariant factor. P1 moves Q the wrong way (+20.6 %).
- So no admissible framing placement supplies the writhe +1 shift. That would be a scope-(a) negative for the static route.
Failure of any prediction is reported as found.
