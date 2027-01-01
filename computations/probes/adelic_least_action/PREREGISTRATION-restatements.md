# Preregistration: two restatements of adelic least action (issue #21641, bean qou-0fgy)

Written 2026-12-29, before the producer `adelic_restatements_probe.py` first runs.
Owner card 2026-12-29: "Try both restatements". The mirrored version comes first. The restricted
version is the backup. Each is reported.

Background (`results.md`): as stated, the conjecture fails at q = 0 for the two `atom2 = ep` bond
sets. There, σ₅² has a₀ = 0, while four three-crossing bonds have a₀ = −3.

## Feasible sets

- S1: the 84 gluon words. Selection: fewest crossings.
- S2: the positive cut-crossing bonds, four configurations. Selection: σ₅². Both are as in
  `PREREGISTRATION.md`. S1 and S2 were seen in the first run.
- S3 (new, not seen): all positive words of length 1–3 over the H₄ alphabet
  {σ₁, σ₂, σ₃, σ₁σ₂, σ₂σ₁, σ₂σ₃, σ₃σ₂}. Selection: fewest crossings (the three length-1 words). This
  is the gluon alphabet extended by one strand. It is the only set in this run whose traces no earlier
  run has computed.

Traces are computed as in `adelic_least_action_probe.py`: tr(1) = 1, z = q³/(q²+1), exact integers.

## R1: mirrored words at q = 0 (primary)

The bar involution q ↦ q⁻¹ swaps the places ∞ and 0, and on the braid side it sends σ to σ⁻¹. Write w̄
for the mirror word (every letter inverted). R1 says:

> At P = 0, with a₀^mir(w) = −v₀(tr_M(T_{w̄})), the mirror of the selected word minimises a₀^mir over the
> mirrors of the feasible set, whenever q = 0 is non-cancelling for the mirrored traces.

Non-cancelling means all initial coefficients at q = 0 have one sign (up to the unit −1, as before).
Verdict per set: holds, fails, or cancelling.

Also reported, with no hypothesis: whether tr_M(T_{w̄})(q) = tr_M(T_w)(q⁻¹) holds word by word. If it
did, R1 would just be the ∞ statement in disguise. Because z(q⁻¹) ≠ z(q), it is not expected to hold.

## R2: least action at ∞ and q² + 1 only (backup)

> w* minimises a_P over F for P = ∞ (under the cone condition) and for P = Φ₄ = q² + 1 (no cone
> condition, since the residue field Q(i) has no order to decide one).

R2 on S1 and S2 is NOT a test: the first run already showed it holds there. It is recorded only for
completeness. The test of R2 is S3, and its verdict there is what will be reported as evidence.

## What counts

A failure on any non-cancelling cell is a counterexample to that restatement and will be reported as
one (scope a: this feasible set). No restatement is adjusted after the run.
