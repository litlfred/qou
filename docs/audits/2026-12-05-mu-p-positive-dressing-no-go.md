# μ–p residual: positive bar-even dressings go the wrong way (2026-12-05)

Beans `qou-6gf9`, `qou-2002`. Owner, 2026-12-04 23:26Z: *"Have siblings pursue all leads and keep trying to derive"*.
Lean: `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MuPPositiveDressingNoGo.lean` (sorry-free, any ordered field).
Probe: `computations/probes/mu_p_positive_dressing_probe.py` → `computations/probes/mu-p-positive-dressing-probe.witness.json` (60 dps).

q₀ is the proton pin and is used as given. Nothing is fitted or wired. Measured ratios appear only in the probe, never in a proof.

## The question

The two identities

- `m_μ/m_e = M(q) = Vol(4₁)/ℏ_q²`, with `ℏ_q = 1 − q⁻¹`, and
- `m_p/m_e = 2·(M(q)·F_Bor(q) − S)`, with `S = 6 = |S₃|`,

pin `q` 11.614 ppb apart. The 2026-11-29 audit (`2026-11-29-closing-the-muon-carrier-gap.md`) left open a q-lift of the `6` (Route 3) and dressings of the carrier. This note asks one thing about every such lift: **which way must the slot move, and can a lift with non-negative coefficients move it that way?**

## Literature

- AM–GM, `x + x⁻¹ ≥ 2` for `x > 0`, is the only analytic input.
- Bar-even Laurent polynomials with non-negative coefficients are the shape of the natural q-lifts. Examples are Poincaré polynomials of Coxeter groups (centred), quantum integers and factorials in the symmetric normalisation, quantum dimensions, and Kazhdan–Lusztig polynomials. Positivity of the KL coefficients is Elias–Williamson, *The Hodge theory of Soergel bimodules*, Ann. Math. 180 (2014). Positivity of Lusztig's canonical basis structure constants (Lusztig, *Introduction to Quantum Groups*, 1993, ch. 22) is a further example.
- Corpus precedent: `QOU/MassTheory/SWPeriodSuperExponential.lean` (`barSymmetric_ge_at_one`) proves the minimum-at-`q = 1` fact for exponents `i : Fin m`. The new file generalises it to arbitrary exponents and adds the excess bound.

## Which way each slot must move (probe, diagnostic only)

| Slot | Needed change | Direction |
|---|---|---|
| `M` in the muon identity, at the proton pin | relative −2.112e-7 | down |
| `M` dressed in **both** identities (pins then meet at `q* = 1.1099784951…`) | relative −1.647e-6 | down |
| `S = 6` at the muon pin | `6 → 5.99977612`, i.e. −2.239e-4 = −1.885·w² | down |
| `F_Bor` at the muon pin | relative +2.423e-7 | up |

Here `w = q + q⁻¹ − 2 = 0.0108969` at the pin.

## What is proved (Lean, sorry-free)

1. `positiveDressing_ge_classical`: `c₀ + Σ cᵢ(q^{eᵢ} + q^{−eᵢ}) ≥ c₀ + 2Σcᵢ` for `cᵢ ≥ 0`, any exponents, any `q > 0`. A positive lift can only push its slot **up**. That is the wrong way for `M` (either reading) and for `S`.
2. `positiveDressing_excess_ge`: for `q ≥ 1` and exponents `≥ 1`, the excess is at least `(Σcᵢ)·w`.
3. `offConstant_weight_le`: a normalised positive dressing that moves its slot by at most `t` has off-constant weight fraction `ρ ≤ 2t/w`. For `F_Bor`, `t = 2.42e-7` gives `ρ ≤ 4.45e-5` with integer exponents and `ρ ≤ 1.78e-4` with half-integer exponents. The dressing would have to be the constant 1 to within 1 part in 22,500.

## Scope

**(b)** for the stated class: bar-even Laurent dressings with non-negative coefficients of one slot (`M`, `S` or `F_Bor`). The invariant is positivity plus AM–GM.

**Not excluded, and still open:**

- **Signed lifts** of `6`, for example sign-character or antisymmetriser terms. Note that `c_sign` already appears in `F_Bor`. A signed lift would need a zero linear `w` coefficient and a `w²` coefficient near −1.885. That is a prediction a derivation can be checked against, not a target to fit.
- Non-Laurent functions of `q`.
- Corrections that are not a dressing of a single slot.

## Consequence for Route 3

The 2026-11-29 lifts `[3]_q!`, `[3]_q!/q³` and `F_Bor(q)` were measured negatives. Of those, `[3]_q!` and `[3]_q!/q³` are not bar-even and fall outside this class. Item 1 settles every bar-even positive lift at once, including the centred versions such as `[3]_q!/q^{3/2} = [2][3]` (symmetric quantum integers). The surviving class is signed lifts with no linear `w` term, which is the next lead in this thread.

## Addendum: Schur-element lifts of 6 (written down before evaluation)

The candidates come from the Schur elements of `H(S₃)` (trace `τ(T_w) = δ_{w,1}`, relation `(T − q)(T + 1) = 0`): `s_triv = P(q) = (1+q)(1+q+q²)`, `s_sign = P(q)/q³` and `s_(2,1) = (q²+q+1)/q = [3]_v` (`v = q^{1/2}`), checked against `Σ_λ d_λ/s_λ = 1`. Every candidate equals 6 at `q = 1`. The criterion was fixed before evaluation: the linear `w` coefficient must vanish and the departure must be `−2.239e-4`. The table gives the departure `f − 6` at the muon pin.

| Lift | Bar-even | Sign of coefficients | `f − 6` | `(f − 6)/w` |
|---|---|---|---|---|
| A: `s_triv` | no | + | +1.052 | +96.5 |
| A′: `s_sign` | no | + | −0.844 | −77.4 |
| B: `2/(1/s_triv + 1/s_sign) = 2(w+3)/(w+1)` | yes | rational | −0.0431 | −3.96 (exactly −4 at w → 0) |
| C: `[2]_v[3]_v` (balanced) | yes | + | +0.0300 | +2.75 |
| D: `Σ d_λ D_λ = P(q)` | no | + | +1.052 | +96.5 |
| E: `2 s_(2,1) = 2[3]_v` | yes | + | +0.0218 | +2.0 |

All six fail the linear-term test, missing by a factor of 100 to 5,000. C and E are covered by the Lean no-go. B is the one rational, signed-direction candidate: it goes the right way, but its linear term is −4 where 0 is needed.

**Scope (a).** These Schur-element objects alone do not close the gap. A rational combination built to cancel the linear term would be chosen by its miss, so none is proposed here. The route stays open only for a lift with an independent structural reason for a zero linear `w` term.

## Addendum 2: the centre-averaged 6 (E_Z / Hecke class-sum route)

The averaging operation adopted 2026-12-04 projects onto the centre. Its canonical q-lift of `|S₃| = Σ_w w·w⁻¹` is the Hecke Casimir `c = Σ_w T_w T_w^∨` with dual basis `T_w^∨ = q^{−ℓ(w)} T_{w⁻¹}`. This element is central and acts on the irreducible block `λ` by the scalar `d_λ·s_λ`, which equals `|W|` at `q = 1`. Reference: Geck–Pfeiffer, *Characters of Finite Coxeter Groups and Iwahori–Hecke Algebras*, OUP 2000, §7.2. On the trivial block this gives `P(q)`. On the `(2,1)` block that carries `dim V_(2,1) = 2` in the proton identity, it gives

  `d_(2,1)·s_(2,1) = 2(q + 1 + q⁻¹) = 6 + 2w`,

which is candidate E above. It is bar-even with non-negative coefficients, so `positiveDressing_ge_classical` excludes it: it moves the 6 up by `2w ≈ 0.0218` where `−2.24e-4` is needed. **Scope (a):** the centre-averaged lift of 6 is a negative. The E_Z route gives no zero-linear-term reason, and the route stays open only for another averaging.

## Addendum 3: Garoufalidis–Zagier descendants and rational-point series (conditional)

Lean: `folio/quantum-observable-universe/lean/QOU/BraidsAndKnots/MuPGZDescendantConditional.lean` (sorry-free).

**Literature.** Garoufalidis–Zagier, *Knots, perturbative series and quantum modularity*, arXiv:2111.06645 (held as `library/arxiv-2111.06645v3`). §2.2 covers the four constructions of `Φ^K_{α,σ}` and their arithmetic. §7.1 covers the descendant Habiro-like functions, the rows of the matrix `Φ̂` for 4₁. For every `α ∈ ℚ/ℤ`, `σ ∈ 𝒫_K` and descendant row, the normalised coefficients lie in `F_σ(ζ_c)`, with `F = ℚ(√−3)` for 4₁. They are algebraic.

**Result.** `vol_algebraic_of_match`: an algebraic `r` with `c·r = V` (the match `r = V/c` cleared of its denominator, `c` natural, over any commutative ℚ-algebra) forces `V` algebraic. So the Route-2 test `A₁ = Vol(4₁)/12` fails for every GZ series, every `α`, every `σ` and every descendant, **conditional on Vol(4₁) = 2·Cl₂(π/3) being transcendental (open)** and on the GZ arithmetic (literature, not formalised). This makes precise the family-wide remark in the 2026-11-29 audit. No numbers were evaluated, so nothing was chosen by its miss.

**Open.** Non-algebraic objects built from these series: Borel sums, optimal truncations, ratios that carry `Vol` explicitly.
