# How special is the electroweak vev fixed point? (bean qou-wk5c)

Owner: "work vev conjecture" (2026-12-13). Preregistered in
`computations/probes/vev_genericity/PREREGISTRATION.md` before the run. The
measured G_F and m_p enter only the comparison column. N_v is compared with
v_exp/m_p^exp, which keeps the fitted 12 of the proton chain out of the test.

## Prior work: most of this was already in the corpus

I missed this in the first corpus search. The Scope note of
`conj:electroweak-higgs-torus-link-triplet` (knots-particles-confinement,
item on the fixed point) already records the sensitivity:
- changing any one choice moves N_v by 4.4σ to 4×10⁴σ;
- the electromagnetic loop sign misses by +2294 ppb;
- h² in place of ℏ_q² moves the result by 0.15 ppb.

It also names a fourth choice: the loop coupling α_v = m_p/v is not an
electroweak gauge coupling. This probe confirms those numbers independently.
What it adds is the look-elsewhere estimate below, and the observation that
the ℏ² cubic term is invisible at 0.04 ppb.

## Result

| | ppb | σ (257 ppb) |
|---|---|---|
| corpus choice (e=1, z=1, s=+1, c=1) | −29.37 | −0.11 |
| same but without the ℏ² cubic term (c=0) | −29.41 | −0.11 |
| no loop term (s=0) | +1132 | +4.4 |
| loop sign flipped (s=−1) | +2294 | +8.9 |
| any other dressing exponent or zero-mode coefficient | ≥ 4×10⁵ in size | ≥ 1500 |

By the preregistered rule, two variants land within 1σ. But they differ only in
the ℏ²α correction inside the loop term, which moves N_v by 0.04 ppb. So:

- **Dressing exponent e = 1 and zero mode z/π with z = 1 are sharply isolated.**
  The 18 distinct tree choices spread over ±6.6×10⁶ ppb, so the chance that
  one lands within ±1σ by luck is about 18 × 514 / 1.3×10⁷ ≈ 7×10⁻⁴. That
  figure is for this family only. It cannot account for forms tried
  historically and not recorded, so read it as an upper bound on the evidence.
- **The loop sign s = +1 is chosen by the data at 4.4σ against no loop and 8.9σ
  against the opposite sign.** Until it is derived, picking s = +1 is
  selection against the target, i.e. a fit of one sign.
- **The ℏ² cubic term is invisible at this precision** (0.04 ppb against σ =
  257 ppb). Whatever fixes it cannot be tested by v_weak, so the "cubic" form
  of the conjecture is not evidence for anything beyond its quadratic part.

## What this means for the conjecture

The three open choices are not equally open:
1. The **dressing exponent** e = 1 is effectively forced within this family. It
   still has to be reconciled with the exponent 2 used in m_Z/m_W.
2. The **zero-mode coefficient** z = 1 is effectively forced (1/π = 2·G_EW/Area).
3. The **loop sign** is the real gap: the data picks it, but nothing derives it.

So the next derivation target is the sign of the Bring harmonic-form loop term.
The ℏ² term should be recorded as unconstrained rather than claimed.

Status: the conjecture stays **Conditional**; this probe is a Reading.

## A candidate rule for the loop sign (Reading, weak evidence)

The corpus has exactly two Bring–Schwinger fixed points:
- EM (`prop:em-coupling-fixed-point`): 1/α = T + αH − h²Hα², so the loop term
  enters with **+**.
- Electroweak vev: 1/α_v = T − α_vH(1 − ℏ²α_v), so the loop term enters
  with **−**.

That is the sign pattern of the one-loop β coefficient: U(1) screens
(b > 0) and SU(2)_L antiscreens (b < 0, the gauge self-interaction wins).
The candidate rule is **loop sign = sign of b₀ of the sector's gauge group**.
Literature: Gross–Wilczek and Politzer (1973) for non-abelian asymptotic
freedom; the SM coefficients b = (41/10, −19/6, −7) are standard.

Why this is weak:
- Two data points give one bit, so a coincidence has probability 1/2.
- The triplet block notes that α_v is not the SU(2) gauge coupling, so "the
  SU(2) β function" may not be the right object.
- No derivation in the model yet connects the Bring harmonic-form loop term to
  the Casimir C_A that drives the non-abelian sign. The IBP result in this
  same PR gives one candidate link: the non-abelian Stokes defect is the
  exponential of a Casimir.

## Can the Casimir fix the loop sign? (owner card 2026-12-13, "Derive the sign from Casimir")

**Answer first: no, not on its own.** This is a scope (a) negative: no
corpus-fixed Casimir channel gives both observed signs, so the β-sign rule
above stays a Reading.

The full twist acts on a channel by `q^(2k)`, with `k` the Casimir exponent
(the content sum for a Hecke channel, `e1*e2` for a U(1) pair). Lean already
proves this scalar on the symmetric and antisymmetric channels for every `n`
(`FullTwistScalar.full_twist_sym`, `full_twist_antisym`). Its departure from
classical is `q^(2k) - 1 = k*h + O(h^2)`, so its sign is the sign of `k`.
Three rules were fixed in a preregistration before the probe ran
(`computations/probes/vev_loop_sign_casimir/PREREGISTRATION.md`, commit
`209c34782`). A wording fix to the h-expansion line was made after that commit
and before the run; the rules and the pass criterion did not change.

| rule | EM (observed +) | vev (observed −) | both? |
|---|---|---|---|
| C1: channel of the two lines that close the loop | − (fermion loop: `e·(−e)`) | − (`Λ²V`, content sum −1) | no |
| C2: adjoint Casimir only, sign `−C_A` | none (`C_A = 0`) | − | no |
| C3: sign of `−b₀` with Standard Model matter | + | − | yes, but excluded |

- **C1** gets the vev right and the EM sign wrong. The corpus one-loop EM term
  is a fermion loop (`em-coupling-form-b-additive`), a particle and an
  antiparticle, whose twist exponent is negative. Choosing a same-sign pair
  would flip it, but nothing in the corpus selects that pair, so it would be a
  selection.
- **C2** cannot decide the EM sign, because the U(1) adjoint Casimir is zero.
- **C3** matches, but only because it imports the matter content (`n_f`,
  `n_H`), which a Casimir alone does not supply. It is the β-sign Reading
  restated.

**What this tells us.** The sign difference between the two fixed points is
not a property of one twist channel. If the β-sign rule is right, the sign
comes from the balance between the gauge self-interaction (`C_A`) and the
matter loops, and that balance needs the matter content as an input. Exact
probe: `loop_sign_probe.py`, results in `loop_sign_results.json` (sympy,
no floats).
