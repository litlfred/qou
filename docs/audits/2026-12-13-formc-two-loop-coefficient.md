# The Form C two-loop coefficient: what can and cannot produce it (2026-12-13)

Beans `qou-aemx`, `qou-l4t2`. Preregistration:
[`2026-12-13-formc-two-loop-coefficient-preregistration.md`](2026-12-13-formc-two-loop-coefficient-preregistration.md),
committed before any computation here ran.

## Summary

Form C reads `1/α = q[9][10] + 2/(3π) + αH(1 − h²α) + c₂α²` with
`c₂ = H·δ/(8π)`, `H = [2]_q/(8π)`, and `δ = Δ_B₃(q) = ζ(3) − Li₃(q⁻²)`.
The `8` is `firstBetti 4 = 8`, the first Betti number of Bring's genus-4 curve. It is not `b₁(4₁)`.
`FormCPinned q α` (module `QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent`) is the single
equation that pins δ. No derivation of `c₂` exists, and this audit does not supply one.

What it does supply:

1. **A proved obstruction (Lean, unconditional).** `Δ_B₃` has no second-order germ at the classical point
   `q = 1`. There are no `a, b, C, ε` with `|Δ_B₃(q) − a − b log q| ≤ C log² q` on `(1, 1 + ε)`.
   So `Δ_B₃` agrees on no interval with any function real-analytic at `q = 1`. That class includes
   polynomials and Laurent polynomials in `q`, convergent power series in `ħ = log q`, and evaluations of
   Habiro-ring elements where they converge. A coefficient built from finitely many graph values in that
   class cannot equal `δ`.
2. **The premise it forces.** Any derivation must contain an all-orders resummation: a sum over infinitely
   many windings or loop orders whose total is not analytic at `q = 1`. We name this premise **H-resum**.
   The three open hypotheses already on record (`H-fact`, `H-rate`, `H-mellin`;
   [`2026-12-04-formc-c2-structure.md`](2026-12-04-formc-c2-structure.md)) are compatible with it. `H-mellin`
   at Mellin order `k = 2` and the thermal winding sum of `H-rate` are both resummations of this kind. A
   route through a single finite Feynman-type graph is now excluded.
3. **Two literature-forced backups, reported, not selected.**
4. **The ACCURACY.md module reference is fixed.**

Status: `c₂` stays **Conditional** on `AlphaEmTwoLoopBlochSchwingerClass`. Nothing here is Derived.

## Literature (read first)

- **Gopakumar–Vafa**, hep-th/9811131 §3.1. The genus-0 free energy of the resolved conifold, which is planar
  `U(N)` Chern–Simons on `S³`, is
  `F₀ = g_s⁻²[−ζ(3) + (π²/6)t + i(m+¼)πt² − t³/12 + Σ_n e^{−nt}/n³]`, with `t = i g_s N`.
  At real `t = 2 log q` its non-polynomial part is exactly `−δ`. So `ζ(3) − Li₃(e^{−t})` is the
  **all-genus-0 (planar, all loop orders)** sum. It is not a two-loop term. This is the literature form of
  result 1.
- **Dimofte–Garoufalidis**, arXiv:1202.6268. The `n`-loop invariants `S_n`, `n ≥ 2`, of a hyperbolic knot
  are conjectured to lie in the invariant trace field. They are algebraic, of weight 0, and contain no `Li₃`.
  So the perturbative loop expansion of the Kashaev/volume-conjecture side does not produce `ζ(3) − Li₃` at
  two loops either.
- **Goncharov / Zagier, Bloch group `B₃`.** The weight-3 cocycle condition is `δ₃{x}₃ = {x}₂ ⊗ x`. The
  element `[1] − [u]` that the name "Bloch-`B₃`" suggests is not a cocycle for generic `u`, because
  `((1 − u) ∧ u) ⊗ u ≠ 0`. So the label "Bloch-`B₃(ℂ)` defect" used in the scorecard is not literally right.
  The single-valued Zagier function `L₃(u) = Li₃ − log u·Li₂ + ⅓ log² u·Li₁` is the natural weight-3 object
  (backup B2). This is recorded for the owner; the label is not changed here.
- **Habiro.** Elements of the Habiro ring have convergent evaluations near roots of unity that are analytic
  in `ħ`. Result 1 shows `δ` is not one of them near `q = 1`.

## Result 1: no second-order germ (Lean)

File `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/FormCDefectNoSecondOrderGerm.lean`,
namespace `QOU.Archimedean.FormCDefectGerm`. Theorems `no_second_order_germ` (variable `x = 2 log q`) and
`no_second_order_germ_log` (variable `log q`).

- Verification: `lean -DautoImplicit=false -s 65536` exit 0. `#print axioms` gives
  `[propext, Classical.choice, Quot.sound]`. No `sorry`, no hypothesis class, no cited expansion.
  The exact-jet expansion `BlochDefectJetExpansion` is a cited hypothesis elsewhere; this proof does not use it.
- Proof idea. With `w = e^{−(n+1)x}`, the second difference `3Δ(2x) − 2Δ(x) − Δ(4x)` kills any `a + bx`.
  Its terms are `w(1 − w)²(2 + w)/(n+1)³ ≥ 0`. When `(n+1)x ≤ ½` each term is at least `x²/(4(n+1))`.
  So at `x = 1/(2N)` the sum is at least `x²·H_N/4`, where `H_N` is the harmonic sum. A second-order germ
  would bound it by `30Cx²`. Since `H_N` is unbounded, no germ exists.
- Numerical companion (probe below, 80 dps): `(ζ(2)x − δ)/x²` runs 1.910, 3.053, 4.204, …, 9.960 for
  `x = 10⁻¹ … 10⁻⁸`. That equals `½ log(1/x) + ¾` to the shown digits, matching the `(x²/2)(log x − 3/2)` term
  of the exact jet. The Lean result does not depend on this table.

Scope (AGENTS.md §refuted): this is a structural exclusion (b), and the invariant is the unbounded harmonic
lower bound. It excludes only **finite sums of terms analytic at `q = 1`**. It does not exclude Form C, and it
does not exclude a resummed derivation.

## Backups (reported only; no row and no conjecture changes)

Probe `computations/probes/formc_two_loop_coefficient_backups_probe.py`, witness
`computations/probes/formc-two-loop-coefficient-backups.witness.json`, proton pin, 80 dps. Comparison against
CODATA 2022 is the comparison boundary, not an input.

| slot | δ at q₀ | 1/α | comparison |
|---|---:|---:|---:|
| C (Form C, `ζ(3) − Li₃(q⁻²)`) | 0.275736886 | 137.0359991737 | −0.024 ppb (−0.16σ) |
| B1 planar CS, `δ − (π²/6)t + t³/12` | −0.066773021 | 137.0359991156 | −0.448 ppb (−2.92σ) |
| B2 Zagier, `ζ(3) − L₃(q⁻²)` | 0.022266448 | 137.0359991307 | −0.338 ppb (−2.20σ) |

Per the anti-fit rule, Form C's smaller miss is **not** evidence for it over B1 or B2. B1 is the object the
literature actually derives, the full planar sum. Form C keeps only its non-polynomial part, and no derivation
on record says why the polynomial part `(π²/6)t − t³/12` drops out. That question goes on the N table as a free
choice.

## Free choices for the N table

- **N-new (H-resum):** which infinite sum produces `δ`. Candidates: the thermal winding sum (`H-rate`), Mellin
  order 2 (`H-mellin`), or the planar CS genus-0 sum (Gopakumar–Vafa).
- **N-new (polynomial part):** whether the `(π²/6)t − t³/12` polynomial part of the planar free energy is
  kept (B1) or dropped (Form C).
- The divisor `8 = b₁(Bring)` and the prefactor `H` stay as recorded in `2026-12-04-formc-c2-structure.md`.

## ACCURACY.md fix

The EM assessment named `QOU.Archimedean.AlphaEmTwoLoopBlochSchwinger` and
`QOU.Archimedean.EmFermionLoopFourTopology` as modules. Those are namespaces. The modules are
`QOU.Transcendental.MassTheory.AlphaEmTwoLoopBlochSchwinger` and `QOU.MassTheory.EmFermionLoopFourTopology`.
The fix is in the template `scripts/templates/accuracy-scorecard.md.tmpl`, on the one line of `ACCURACY.md`,
and in the `lean_module` field of `computations/alpha_em_schwinger_ladder_probe.py`. The witness was re-run;
only strings changed. `computations/per_observable_100x_status.py` carries the same wording in prose. It was
left alone because a re-run of the dashboard is the scorecard owner's call.

A full `generate-accuracy-scorecard.py --write` on current main also moves unrelated binding-energy rows, for
example `¹⁶O` predicted 14904.8628 → 14904.8767. That drift predates this audit and is not included.

## Addendum: can H-resum be derived? (owner ask 2026-12-13, "close conditional → derived")

No. The search below reduces H-resum to a single named choice. No new Lean was needed.

- **The fugacity half is corpus.** `def:reeb-thermal-circle` defines `σ_q = φ_{q⁻²}`, which multiplies the
  Reeb weight-`n` part by `q^{−2n}` (`FormCThermalCharge`). That is a multiplicative KMS weight, so the
  Reeb gap `x = 2 log q` enters the energy additively. So assumptions (a2) and (b2) of
  [`2026-12-04-formc-mellin-order.md`](2026-12-04-formc-mellin-order.md) are corpus facts, not choices.
- **What remains is one choice, about how the summed line sees its plane.** Exactly one of these is needed:
  - (b1) the line's plane energy is **first order** in the momentum (a massless line, `E = |p|`). The corpus
    has the first-order operator (`D_∇`, `DiracHorizontalVerticalWeights`) but uses only its square on the plane.
  - (a1) the thermal circle is **transverse** to the plane (D = 3).
  - (c1)+(c2) one Bose index covers both loops, and there is none at one loop.
  Given (b1), `deltaB3_eq_plane_linear` gives `δ = Δ_B₃` exactly, with **no** polynomial part. So the
  "polynomial part" choice in the N-table section above is not independent: routes (a) and (b) force Form C,
  and only the planar-CS reading gives B1.
- **Literature for (b1).** A massless Bose gas in two spatial dimensions has grand potential ∝ `Li₃(z)`
  (Kapusta–Gale ch. 2; arXiv:1502.01360, order `d/σ + 1`). A Fermi gas with the same dispersion gives
  `−Li₃(−z)`, so (b1) also needs Bose statistics on the line. The QED two-loop vacuum polarization has a
  massless internal photon line, which is the physical reading of (b1). Corpus fact: the photon
  `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹` is algebraic and carries no dispersion, so "the line is the photon, with
  `E = |p|`" is an identification.

Status unchanged: `c₂` stays Conditional, and the choice goes to the owner.
