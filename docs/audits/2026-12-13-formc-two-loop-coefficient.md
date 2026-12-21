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

## Addendum 2: the dispersion is derived from the Dirac operator (owner ruling and lead, 2026-12-13)

The owner ruled on the massless Bose line (card 12:48Z), then asked (12:50Z) why a dispersion
needs to be assumed at all, given that the corpus is a pilot-wave theory: *"photon is the tangent of
the wave"*. It does not. Lean `QOU/Transcendental/MassTheory/FormCMasslessBoseLine.lean`, namespace
`QOU.Archimedean.FormCMasslessBoseLine`, compiled with lean-direct `-DautoImplicit=false`, exit 0,
standard axioms only.

- **First order because `D` is first order.** The corpus Dirac operator is
  `D_∇ = q⁻¹∇_H + 1·∇_V` (`QOU.Core.DiracHorizontalVerticalWeights`). A plane mode `e^{ik·x}e^{−Eτ}`
  in Reeb (thermal) time is in the kernel of `D²` iff `E² = w²|k|²`. A mode that decays in thermal
  time has `E ≥ 0`, so `E = w|k|` (`energy_eq_of_zero_mode`). This is the "tangent of the wave": the
  massless line runs along the characteristic direction of `D`. Literature: the characteristics of a
  first-order hyperbolic system, and the eikonal limit of the relativistic de Broglie–Bohm guidance
  equation `(∂_τS)² − w²|∇S|² = Q`. For a single plane-wave mode the amplitude is constant, so the
  quantum pressure `Q = □√ρ/√ρ` vanishes and the eikonal relation is exact mode by mode.
- **The weight drops out.** If the plane is integrated with its own invariant measure `w² d²k`, the
  KMS-shifted Bose sum is `2π·Δ_B₃(q)` for every `w > 0` (`bosePlane_weighted_term`,
  `deltaB3_eq_diracLine`). So no normalisation is chosen. Mixing `E = w|k|` with the unweighted
  measure `d²k` would give `q²Δ_B₃` instead. The invariant measure is the coordinate-free choice.
- **What is derived and what is still a premise.** `delta_eq_deltaB3` derives
  `δ = ζ(3) − Li₃(q⁻²)` from the class `DiracZeroModeLine`. That class says the slot is the thermal
  Bose sum of a zero-mode line of `D`. `diracZeroModeLine_corpus` shows the class is inhabited at the
  corpus weight `w = q⁻¹`. So the dispersion, the Mellin order (H-mellin) and the value of `δ` are now
  derived from corpus objects. **Three things are still premises:**
  1. that Form C's two-loop slot **is** this line's sum (the H-rate / H-fact identification);
  2. that the line carries Bose statistics (a Fermi line gives `−Li₃(−z)`);
  3. that the plane is the continuum plane.
  So `c₂` stays Conditional, but on a narrower premise.
- **Where the lead fails or is untested.**
  - Lattice: on the discrete aether, the zero mode of a lattice first-order operator has a periodic
    symbol (`E = w|sin k|`-type), which is not linear at large `k` and doubles the zero modes. The
    Bose sum is then not `Li₃` beyond the continuum limit. The corpus row-34 statement (`|Q|` as the
    lattice Laplacian at imaginary momentum, PR 14091) is a statement of this lattice kind, so the
    exact `Li₃` needs the continuum plane. This is untested numerically here.
  - ~~Backscatter / frame coaction: no corpus statement was found that fixes the line's statistics or
    its plane. Not used.~~ **Corrected in addendum 3: this was a search failure.** The frame coaction
    is a quantum-universe axiom, and the corpus already derives the connection from it.

## Addendum 3 (2026-12-13, owner correction): the frame coaction is where the jet order comes from

The owner (13:07Z, verbatim): *"frame coaction is where Dirac jet order comes from. it is part of
QU axioms. if you didn't find that's a problem."* It was a search failure. Addendum 2 searched for
"backscatter" and for statements fixing the line's statistics, and did not search the axioms
chapter for the coaction itself. The statement is in the corpus:

- **Axiom.** Every object `X` of a quantum universe carries a frame coaction
  `δ_X : X → A ⊗ X` with counit `(ε ⊗ id) ∘ δ_X = id`
  ([`def:quantum-universe`](../../folio/quantum-observable-universe/quantum-universes/quantum-universe.md)).
- **The connection is its first-order jet**
  ([`dirac-operator-origin-remark`](../../folio/quantum-observable-universe/quantum-observable-universes/dirac-operator-origin-remark.md)).
  By the counit axiom, `δ_X − η ⊗ id` lands in `A⁺ ⊗ X`, `A⁺ = ker ε`. Composing with a
  left-invariant first-order calculus `Λ¹ = A⁺/I` (Woronowicz 1989) gives `X → Λ¹ ⊗ X`, the
  first-order jet of the coaction. On `A` itself it is the Maurer–Cartan form (Beggs–Majid). The
  Dirac operator `D_∇ = q⁻¹N + (1 − q⁻¹)P` contracts this connection back to degree 0.

**The dispersion, redone through the coaction.** Truncating the coaction at jet order 1 is what
makes `D` first order. The plane-mode condition of `D²` is then quadratic in `E` and in `k` with
no other terms, `E² = w²|k|²`, so `E = w|k|` for a decaying mode. A truncation at jet order 2 would
add a second-order term to the symbol (the Schrödinger shape, `E ∝ |k|²`), which gives the
`Li₂`-order sum that addendum 1 showed cannot reach `Δ_B₃`. So the jet order of the coaction is
what sets the Mellin order `k = 2` of Form C. The `zero_mode` field of `DiracZeroModeLine` is the
first-jet symbol. The Lean still takes it as a field; the step from the coaction's jet to the
plane-wave symbol is not formalised.

**Effect on the three remaining premises.**

1. **Slot identification: not removed.** The coaction fixes the operator, not which loop sum
   Form C's slot is.
2. **Bose statistics: not removed.** The coaction is a comodule structure and says nothing about
   symmetrisation. A candidate route, not done: the photon line's Fock space as the
   `q`-symmetric algebra of the braiding's `q`-eigenspace. Its graded dimension equals the classical
   one (PBW), and that would give the Bose sum `Σ 1/n · e^{−nE}`.
3. **Continuum plane: sharpened to a named choice.** The calculus is `Λ¹ = A⁺/I`. For a continuous
   aether with the classical cotangent ideal `I = (A⁺)²`, the first-jet symbol is linear in `k`.
   For the group algebra of a lattice, the left-invariant calculus is a finite difference, so the
   symbol is periodic (`2 cos k` for the path adjacency) and doubles. So premise 3 is the choice of
   the aether algebra `A` and the ideal `I`. Row 34 / PR 14091 (`|Q|` as the lattice Laplacian at
   imaginary momentum) is the lattice choice.

**A Kesten reading of premise 3** (owner: *"write kesten in braided monoidal"*; new block
[`prop:kesten-fusion-gap`](../../folio/quantum-observable-universe/fluid-dynamics/kesten-fusion-gap.md),
Lean `QOU/FluidDynamics/KestenFusionGap.lean`, sorry-free). On the fusion half-line of `V₁`, every
`ℓ²` (propagating, real-momentum) vector has Rayleigh quotient at most `2`, and `2` is attained in
the limit. The categorical dimension `[2]_q` is the eigenvalue at imaginary momentum `−i ln q`. The
gap `[2]_q − 2` is exactly the bulk quantum pressure `−Q`. So the lattice choice sees two
different "dimensions" of the photon's carrier: `2` (the fibre-functor dimension, amenable, Banica
Cor. 6.2) along propagating modes and `[2]_q` along Reeb amplitudes. The continuum plane is what
makes the linear symbol exact; the Kesten gap measures how far the lattice is from it at `k = 0`.

Status: `c₂` stays Conditional. Premises 1 and 2 are unchanged; premise 3 is now the named choice
of `(A, I)`.

**Literature for addendum 3 (owner uploads, 13:35Z).** The corpus splits the differential as
`d_q = q⁻¹π_H∘d + π_V∘d`. This is the horizontal/vertical splitting of the variational bicomplex.
On the infinite jet bundle `J^∞(E)`, `d = d_H + d_V`. Here `d_H` is total differentiation and `d_V`
is the "infinitesimal field variation" (Anderson, *Introduction to the Variational Bicomplex*,
Contemp. Math. 132, 1992, §2, around eq. (2.3)). Giachetta–Mangiarotti–Sardanashvily
(arXiv:math/0006074) compute the cohomology of `d_V`, `d_H` and `δ` on `J^∞Y`, in the class of
forms of finite jet order. One caution from Anderson, quoted: *"this decomposition is not possible
on any finite dimensional jet bundle"*. So the coaction truncated at jet order 1 gives the
connection, but the `H/V` weights of `d_q` live on the whole jet tower. That is consistent with the
owner ruling of 2026-09-03: derivations are carried on the full tower, and only the observable is
order zero. Barnich–Brandt–Henneaux (hep-th/0002245, Phys. Rep. 338, 2000) use the same local-jet
framework for local BRST cohomology. It is held as background for the slot question (premise 1)
and is not used above. None of the three papers addresses premise 2 (statistics) or premise 3
(continuum).

## Addendum 4 (2026-12-13, 14:45Z): where Δ_B₃ comes from, if not from a finite graph

Owner, relayed: *"work tractable"*. Question: Result 1 proves that `Δ_B₃ = ζ(3) − Li₃(q⁻²)` has no
second-order germ at `q = 1`, so no finite set of graph values can produce it. What is the
non-graph source?

**Literature first.**

- The non-analytic term is classical. It is the logarithmic term of the Bose–Einstein integral
  `g₃(e^{−x}) = Li₃(e^{−x})` at small `x`: `Li₃(e^{−x}) = ζ(3) − ζ(2)x + (x²/2)(3/2 − log x) + O(x³)`.
  J. E. Robinson, "Note on the Bose-Einstein integral functions", Phys. Rev. 83 (1951) 678;
  NIST DLMF §25.12 (polylogarithm near `z = 1`). So `Δ_B₃ = ζ(2)x − (x²/2)(3/2 − log x) + O(x³)`,
  which is the `x² log x` term in Result 1.
- Where the logarithm comes from: in the Mellin form `Li₃(e^{−x}) = (2πi)⁻¹ ∫ Γ(s) ζ(s+3) x^{−s} ds`,
  the pole of `Γ` at `s = −2` meets the pole of `ζ(s+3)` at the same point. A double pole gives
  `x² log x`. Flajolet, Gourdon, Dumas, "Mellin transforms and asymptotics: harmonic sums",
  Theoret. Comput. Sci. 144 (1995) 3–58, [hal inria-00074307](https://hal.archives-ouvertes.fr/inria-00074307).
  The pole of `ζ(s+3)` exists only because the sum over `n` is infinite. Any truncation
  `Σ_{n≤N} (1 − e^{−nx})/n³` is entire in `x` and has a germ of every order.
  This matches the Lean proof of Result 1, where the obstruction is the unbounded harmonic sum `H_N`,
  which is the tail of that series.
- Physically, this is the infrared tail of a massless Bose gas. A massless boson in a plane has a
  grand potential `∝ Li₃(z)`. The polylog order is dimension over dispersion order, `2/1 + 1`
  (arXiv:1502.01360; Kapusta–Gale ch. 2–3). These were already cited in
  `docs/audits/2026-12-04-formc-mellin-order.md`.

**Corpus.** The corpus already holds this source and does not need a new premise.
`QOU/Transcendental/MassTheory/FormCMasslessBoseLine.lean` derives `Δ_B₃` as the sum over all Bose
indices of a massless plane with `E = w|k|`, conditional on the class `DiracZeroModeLine`
(`deltaB3_eq_diracLine`, `delta_eq_deltaB3`). Two things come from earlier addenda:
- the dispersion `E = w|k|` comes from the frame coaction (jet order 1, Addendum 2);
- `Core/ZeroModeFirstOrder.lean` proves the step from `E² = w²k²` to `E = w k`.

**Status of the item (F7 in the N-table re-sweep).**

| | Status |
|---|---|
| No finite graph gives `Δ_B₃` | **Proved** (Result 1, Lean, unconditional) |
| Source: an infinite sum over Bose indices (the `ζ(s+3)` pole, the infrared tail of a massless plane) | **Identified**, literature above |
| `Δ_B₃` from the massless Bose line | **Conditional** on `DiracZeroModeLine`. Two premises remain: (1) the per-loop plane is the slot the two-loop term reads, (2) Bose statistics on it. Premise (3) (continuum plane, linear dispersion) is the choice of first-order calculus (A, I) from the frame coaction. |
| `c₂ = habiroNorm q · Δ_B₃ / (π b₁)` | **Conditional** (unchanged) |

So the route is not open in the sense "no candidate". It has one candidate, and that candidate is
forced by Result 1: whatever produces `Δ_B₃` must sum infinitely many modes, and the massless
Bose line does. What stays open is the two premises above. No measured value enters.

## Addendum 5 — the slot as a KMS trace, and its modular eigenvalue (2026-12-13)

Owner, 2026-12-13 (card "How should we attack δ = ω_KMS(log Z(0) − log Z(2 log q))?", option A; then
"try all options. write the slot as a KMS trace in Lean, and then check whether it is a modular
eigenvalue").

**Lean (sorry-free, axioms propext / Classical.choice / Quot.sound only):**

- `QOU/Core/ModularSlotWeight.lean` (generic commutative ring, `q * qi = 1`; weights `a` on `e₁`, `b` on `e₂`):
  - `markov_forces_modular_eigen`: if the partial trace `Tr₂[(1⊗D)Ř]` is scalar, then `b = qi² a`.
  - `winding_pow`: `n` windings carry `(qi²)ⁿ`.
  - `quantumK_modular` (option B): `K = diag(q, qi)` has the same ratio. A and B agree.
- `QOU/Transcendental/Realisation/ModularSlotRealisation.lean`:
  - Over a generic ring, on `Module.End R (R × R)` (no `Matrix`, per the matrix-use ratchet), with the
    winding `W: e₁ ↦ e₂` and `ω(x) = tr(D x)`:
    `markov_modular_eigen_end` (`D W = qi² (W D)`: `W` is a modular eigenvector with eigenvalue `q⁻²`),
    `markov_kms_winding` (`ω(W W*) = qi² ω(W* W)`, the KMS condition), `quantumK_modular_end`
    (`K F = q⁻² F K`).
  - Over ℝ, under `DiracZeroModeLine`: `kms_shift_eq_modular` (`exp(−N(E + 2 log q)) = λᴺ exp(−N E)`,
    `λ = q⁻²`); `slot_kms_trace` (`δ = (2π)⁻¹ Σₙ n⁻¹ (1 − λⁿ) · w² ∫ exp(−n E)`, the Gibbs weight of each
    winding sector times `1 − λⁿ`); `slot_modular_spectral` (`δ = Σₙ (1 − λⁿ)/n³ = Li₃(1) − Li₃(λ)`, with
    `λ` the modular eigenvalue of `K` on `F`).

**Answer.** The per-winding weight `q⁻²` is a modular eigenvalue; the `n`-winding weight is its `n`-th
power. `δ` itself is not an eigenvalue: it is a spectral sum over the winding eigenvalues, `Li₃` at the
diagonal eigenvalue 1 minus `Li₃` at `λ`.

**What this closes and what it does not.** Premise question 2 of the slot ("why `q⁻²` per winding") is
now answered algebraically: it is forced by the Markov condition (`markov_weight_ratio`) and equals the
`U_q` relation `K F K⁻¹ = q⁻² F`. Question 4 ("why `w² d²k`") is already answered by
`deltaB3_eq_diracLine`: `w²` is the Jacobian of `k ↦ w k`, and `δ` does not depend on `w`. Still open:
question 1 (which object is the slot, i.e. why a thermal Bose sum at all) and question 3 (why `1/n` and
`(2π)⁻¹`). The `1/n` is the Bose `log Z = Σ e^{−nE}/n` once a Bose line is granted.

**Option C (two-loop reduction to one plane), tried as a backup.** Not formalised. The reduction would
have to show that the two-loop integrand of Form C localises on one zero-mode plane of the Dirac
operator. No held source states this for the q-deformed case, and no Lean statement short of the
premise class itself was found. It stays inside `DiracZeroModeLine`.

**Status.** `DiracZeroModeLine` and `c₂` stay **Conditional**. The premise is now down to the Bose
statistics of one zero-mode line; its weight is derived.

## Addendum 6 — the `1/n` and the `(2π)⁻¹` (2026-12-13)

Owner, 2026-12-13: "keep working".

**Lean** (`ModularSlotRealisation.lean`, sorry-free):
- `fock_trace_modular`: `Σₖ (λ e^{−E})ᵏ = (1 − λ e^{−E})⁻¹`, the Fock trace of `Δᴺ e^{−EN}` for one
  Bose mode (`λ = 1`: the plain partition function).
- `bose_logZ_modular`: `Σₙ n⁻¹ (e^{−nE} − λⁿ e^{−nE}) = log(1 − λ e^{−E}) − log(1 − e^{−E})
  = log Z₁(E) − log Z_λ(E)`.

So, once the slot is a Bose line, the `1/n` is not a choice: it is the expansion of the log of the
Fock trace, and each mode's slot integrand is `log Tr(e^{−EN}) − log Tr(Δᴺ e^{−EN})`. The `(2π)⁻¹`
divides out the angle of the plane: `∫ e^{−n w|p|} w² d²p = 2π/n²` (`bosePlane_weighted_term`), so
`(2π)⁻¹ w² ∫` is the radial measure and the result is `w`-independent.

**Not done:** exchanging the sum over `n` with the plane integral, which would state the slot as
`(2π)⁻¹ w² ∫ (log Z₁ − log Z_λ)(E(p)) d²p` directly.

**Updated premise status.** Of the four slot questions: (2) `q⁻²` per winding is derived (Markov =
modular eigenvalue); (3) `1/n` is the Bose log-trace and `(2π)⁻¹` the angular measure, given a Bose
line; (4) `w²` is a Jacobian. Open: (1) why the slot is a thermal Bose line at all. `DiracZeroModeLine`
and `c₂` stay Conditional on that one premise.

## Addendum 7 — q-exact version: the q-oscillator Fock trace and the q-polylogs (2026-12-13)

Owner, 2026-12-13: "can we do q-exact version? relation to dilogs/polylogs?", then card "Which q-exact
version of the slot should we build?" → **A, q-oscillator Fock trace**.

**Lean (sorry-free):**
- Core `ModularSlotWeight`: `one_sub_modular_pow` (`1 − q⁻²ⁿ = (q − q⁻¹) q⁻ⁿ [n]_q`, so
  `δ = (q − q⁻¹) Σₙ q⁻ⁿ [n]_q / n³`); `modular_pow_eq_qInt` (`qⁿ (1 − λⁿ) = (q − q⁻¹) [n]_q`).
- Realisation `ModularSlotRealisation`:
  - `qOscillator_logTrace`: for `0 ≤ x, p < 1`, `Σₙ xⁿ/(n(1 − pⁿ)) = Σₖ −log(1 − x pᵏ) = log 1/(x;p)_∞`.
    This is the log Fock trace of a q-oscillator (Euler / Faddeev–Kashaev compact q-dilogarithm).
    At `p = λ = q⁻²` the coefficients are `qⁿ/((q − q⁻¹) n [n]_q)`, the corpus Li₂^q coefficients
    (`li2qCoeff = 1/(n[n]_q)`) up to the factor `qⁿ/(q − q⁻¹)`.
  - `deltaB3_eq_second_difference`: `δ = Λ(1) − 2Λ(λ) + Λ(λ²)` with the q-trilogarithm
    `Λ(t) = Σₙ tⁿ/(n³(1 − λⁿ))`. Termwise `(1 − 2λⁿ + λ²ⁿ)/(1 − λⁿ) = 1 − λⁿ`.

**Relations.**
- Classical: `δ = Li₃(1) − Li₃(λ)` (first difference of Li₃); its germ's linear term is `ζ(2) = Li₂(1)`.
- q-exact: `δ` is the **second** modular difference of the q-oscillator trilog `Λ`. The extra `1/n²` over
  the q-dilog is the plane integral `∫ e^{−nw|p|} w² d²p/(2π) = 1/n²`. Per mode, the q-oscillator log
  trace `L(x) = log 1/(x;λ)_∞` satisfies `L(x) − L(λx) = −log(1 − x) = log Z₁` (shift `k ↦ k+1`), so
  the classical per-mode slot `log Z₁(x) − log Z₁(λx)` is `L(x) − 2L(λx) + L(λ²x)`. (This per-mode
  shift is stated, not yet in Lean.)
- Nothing new is fitted: `λ` is the modular eigenvalue already derived.

**Backups.** B (q-integer plane measure `1/[n]_q²`): under A the coefficient is
`qⁿ/((q − q⁻¹) n² [n]_q)`, not `1/[n]_q³`; B would be a separate Reading and is not adopted.
C (Faddeev `Φ_b`): not attempted; it lives at `|q| = 1`.

**Status.** This rewrites `δ` exactly in q-polylog form. It does not derive the premise (why a Bose
line); `DiracZeroModeLine` and `c₂` stay **Conditional**.
