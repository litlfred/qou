# Derived colour-fidelity mass tower: provisional production row

Owner, 2026-11-30 (~22:45Z, relayed by the M_tower lead): the derived mass tower is **adopted provisionally** for production and shown in the accuracy tables. *"keep researcing even though adopted... it is provisiional"*. Producer `computations/mtower_colour_fidelity.py`, witness `computations/mtower-colour-fidelity.witness.json`. Nothing is fitted.

## Formula

- M(W) = Σ_{k≥1} τ(P_k) (f(1/R̂_k(W)) − f(1)) ≤ 0, with τ(P_k) = [k+1]/[2]^k. This is the form S, with vacuum 0. The owner ruled it the scored form on 2026-12-01, consistent with the adopted stretch principle (binding grows with excess resistance). It supersedes D = −S (masses ≥ 0), which was scored from 2026-11-30. The f(1) terms cancel, so B_S = B_F = −B_D.
- f(x) = h Σ_{m≥0} ln(1 + x q^{−(2m+1)}) = −Li₂^q(−x).
- R̂_k(W) = [k+1]ⁿ J_k(W†W)/J_k(W)², the coloured trace in the normalised Markov state (F10h).
- B = M(free) − M(bound) = Σ_{i≥2}[M(Y_i) − M(bond.Y_i)]. The bound pieces use the γγ bond V(s)³, cells P (typed p/n words) and G (bare V³ nucleon, p = n).

**Backups.** The owner, 2026-11-30: *"Keep alternatives as backups in flagged in audit"*. The witness keeps D = −S (≥ 0) and the unsubtracted form F = Σ τ(P_k) f(1/R̂_k) as flagged, **unscored** backups (`rows[].backup_vacuum_forms`, `pieces.*.backup_M_*`). The f(1) terms cancel in B, so B_S = B_F = −B_D. The units E₀ (tower, posited) and m_e are kept the same way; Q_β(n) is the scored unit.

## Truncation and error bar

1/R̂_k ≤ 1 (Cauchy–Schwarz) and f is increasing, so each term lies in [0, τ(P_k) f(1)]. Each M is therefore under-estimated by at most f(1)·Σ_{k>K} τ(P_k) ≤ f(1)·T(K), with T(K) = ((q²+1)/(q²−1)) q² ρ^{K+1} and ρ = q²/(q²+1). The bound is Lean-proved for the subtracted form: `QOU/MassTheory/MTower/ColourTailBound.lean` (PR #10534). Each bond term is off by at most f(1)·T(K), and B by at most (A−1)·f(1)·T(K).

## Coloured traces

`computations/mtower_fusion_engine.py` computes J_k on the multiplicity spaces of V_kⁿ:
- q-6j recoupling;
- python-flint arb balls at 360 bits;
- no float64.

It agrees with the F6b engine to below 10⁻⁷⁰ at k ≤ 3 on all six pieces (W and W†W), and it reproduces F10h's R̂_k.

## Unit

The scorecard row uses Q_β(n) = m_n − m_p − m_e, as F10h/F11b do. The ruled trace-pipeline row uses the tower-summed E₀. Neither unit is derived; the choice goes to the owner. The chart-free ratios B₃/B₂ and B₄/B₂ do not depend on it.

## Structural finding

B is piece-local. In cell G every bond is the same piece, so B = (A−1)·b(G) exactly. Hence **B₃/B₂ = 2 and B₄/B₂ = 3 at every K**, against AME 3.81 and 12.72. The chart-free test fails by construction, not through truncation.

Cell P is likewise a sum of per-flavour bond terms. This is the obstruction proved in Lean (`QOU.MassTheory.AmeBindingNotPairwise`): a pairwise sum cannot reproduce light-nuclear binding.

## Status

Conditional on the bond premise P and on the provisional measure and vacuum choices (τ(P_k) weights, the S form, the normalised Markov state). Every ruled-but-underived principle used (stretch, vacuum form, measure, Markov state, bond premise, unit) is a relaxable assumption. Proved no-go (#10573): under cluster decomposition, no sign or unit reaches ⁴He at 28.3 MeV together with ²H. R̂_k is presentation-dependent, not a braid-class invariant: it is not conjugation-invariant at real q (F10l). The fixed words are recorded in the witness, and no stabilisation move occurs in them.
