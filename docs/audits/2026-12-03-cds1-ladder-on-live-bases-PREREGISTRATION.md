# PREREGISTRATION — does the convention-D `c_k` ladder correct the live Q_β bases?

Bean `qou-cds1`. Written and committed **before** the probe
`computations/qbeta/qbeta_cds1_ladder_on_live_bases_probe.py` is run.

## Question

The 2026-09-14 and 2026-10-10 entries of `qou-cds1` settled the ladder on the
ruled `z_D` base: the rungs `c₂…c₅` are z-free, the only convention-D object is
the N=1 phase `α`, and `LadderFactorBound.lean` proves no real phase reaches a
required factor `F_req ≥ 1`. Since then a new conditional base has landed: the
9-strand KMS release `Q_β = 2Λ ln q₀` (PR #10848, conditional on C9-F, C9-H,
C9-Λ). This preregistration asks one thing: **can the convention-D ladder, as
the corpus defines it, act as the precision ladder of that base?**

## Bases (read from committed witnesses, not retyped)

- **B1** 9-strand, `Λ = 8G·m_e` arm (`qbeta-nine-strand-kms-amplitude.witness.json`
  `/scored/Q_beta_MeV`). Conditional on C9-F, C9-H, C9-Λ.
- **B2** 9-strand, one-temperature `E₀`-tower arm (same witness,
  `/arms/E0_tower/with_C9H/Q_beta/value_MeV`). Conditional on C9-F, C9-H.
- **B0** calibration: ruled `z_D` order-zero base, must reproduce
  `F_req = 1.75923699418` from the bean.

## Ladder arms (all derived or corpus-defined; nothing tuned)

`F = cos(α − u/2)·(1 − u²)·(1 + c₃u³)(1 + c₄u⁴)(1 + c₅u⁵)`, `u = b·ℏ_q²`,
`b² = (h²+3)/(h²+4)`, proton pin, 50 dps.

- phases: `α_C`, `α_D` (z-swap), `a_odd = α_D − h²/4` (forced by bar parity),
  and the cap `1 − u²` (supremum over real α).
- rungs: (i) `c₂ = −1` only (the one derived rung, as PR #8098); (ii) the
  corpus tail `c₃ = −2`, `c₄ = −2(q⁴+q²+1)²/(q²+1)⁴`, `c₅ = −(3q⁴+4q²+3)/(2(q²+1)²)`.

## Predictions (made before running)

1. **B1:** `F_req ≈ 1.0012 > 1`. Every arm gives `F < 1`, so the ladder moves
   B1 **away** from CODATA. Structural: `LadderFactorBound.ladder_lt_of_rungs`
   (all recorded rungs negative). Scope (b) for the form, invariant = `cos ≤ 1`
   and negative rungs.
2. **B2:** `F_req ≈ 0.887 < 1`, so the sign is right, but the arms lower the
   value by at most about 0.2 %, missing by about 11 %. Scope (a).
3. **B0:** reproduces 1.75923699418 to 1e-10.

## Requirement reported, not proposed

For B1 the probe reports the imaginary phase `β` with
`cosh(β)·(1 − u²)·tail = F_req`. That is a **requirement**, not a candidate:
no imaginary eigenphase is derived anywhere in the corpus (bean 2026-11-16,
"cosh route, still underived"). Any comparison of `β` with `|α_C|`, `|α_D|`,
`|a_odd|` or `u` is a **post-hoc** check and will be labelled so; a coincidence
would not be adopted, because choosing the imaginary continuation by its value
is selection against the target.

## What would change the verdict

A derived positive rung, or a derived imaginary eigenphase. The parallel
"Derive the c2 coefficient" thread could supply the first; if it derives
`c₂ > 0`, prediction 1 is re-run.

Nothing is wired. No witness other than this probe's own is written.
