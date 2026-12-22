# Two-loop c₂: which all-orders resummation could produce Δ_B₃ (scoping audit, 2026-12-22)

Bean `qou-l4t2`. **Owner authority:** card R4, option B (decision record DR-1169): "a literature-first
scoping audit of the two-loop c₂: which all-orders resummation could replace the finite route the Lean
proof rules out. No probe or Lean until you see it." This audit runs no probe and adds no Lean. No
measured value enters, and none is compared.

## Summary

1. **The question is mostly answered already on main.** The Lean obstruction (no second-order germ of
   `Δ_B₃ = ζ(3) − Li₃(q⁻²)` at `q = 1`, PR #14088, merged) forces an infinite sum. Addenda 2–7 of
   [`2026-12-13-formc-two-loop-coefficient.md`](2026-12-13-formc-two-loop-coefficient.md) then derive
   `Δ_B₃` exactly from one such sum: the KMS winding sum of a massless Bose line whose dispersion comes
   from the frame coaction's first jet. What is left is **not "which resummation"** but **one
   identification premise**: that Form C's two-loop slot *is* that line's thermal sum, with Bose
   statistics, on a continuum plane.
2. **A sharp filter for any other candidate (§2).** The whole non-analytic content of `Δ_B₃` near
   `q = 1` is one log monomial, `½x² log x` with `x = 2 log q`; everything else is a convergent power
   series. By the Mellin theory of harmonic sums, a resummation produces that monomial with that
   coefficient only if its Mellin amplitude has a double pole at `s = −2` with the matching residue.
   Each candidate below is screened by this criterion, on paper.
3. **Resurgence is the wrong tool for c₂.** `Δ_B₃` is a convergent series plus one logarithm, so every
   alien derivative of its analytic part is zero (Sauzin, Remark 27.2), and there is no Borel
   singularity to resum. The question is an infrared (Mellin) one, not a large-order (Borel) one. This
   matches the resurgence lane's convention-D finding for the Q_β ladder.
4. **Six candidates, one live.** The thermal Bose line is live and already derived up to the premise.
   Planar Chern–Simons (Gopakumar–Vafa) is a live alternative that brings a polynomial part (backup B1).
   Three others are rewrites or lack a mechanism, and the lattice is excluded unless taken to the
   continuum (§3).
5. **Next steps proposed to the owner (§4):** (a) Bose statistics from the q-symmetric algebra (finite,
   ring-first Lean); (b) Zagier's q-averaging route for "why Li₃" (research-scale); (c) stop here.

Status: `c₂` stays **Conditional**. Nothing here is Derived.

## 1. Where the question stands (corpus grep, main at 11ee557d6c)

| item | where | status |
|---|---|---|
| No finite graph gives `Δ_B₃` (no second-order germ) | `QOU/Transcendental/MassTheory/FormCDefectNoSecondOrderGerm.lean`, PR #14088 (merged) | proved, unconditional |
| `Δ_B₃` = KMS winding sum of a massless Bose line, `E = w|k|` from the coaction's first jet | `FormCMasslessBoseLine.lean`, `ModularSlotRealisation.lean`; audit addenda 2–6 | derived given `DiracZeroModeLine` |
| per-winding weight `q⁻²` = modular eigenvalue (Markov condition) | `QOU/Core/ModularSlotWeight.lean` | derived |
| `1/n` = Bose log-trace, `(2π)⁻¹` = angular measure | `ModularSlotRealisation.lean` (`bose_logZ_modular`) | derived, given a Bose line |
| q-exact form: `δ` = second modular difference of the q-oscillator trilog | addendum 7 | exact rewrite |
| two-loop slot = KMS-subtracted sunset (T2) | `HaarModularSunsetIdentificationPremise`, `QOU/StandardModel/AlphaEmHaarModularSunsetBlochDefect.lean` | **open premise** |
| flat-torus sunset gives only the constant ζ(3) (`C₁,₁,₁ − E₃ = ζ(3)` for every τ) | [`2026-12-18-alpha-em-prior-art-intake.md`](2026-12-18-alpha-em-prior-art-intake.md) §2.1 | literature |
| lattice: naive line counts 4 species; Wilson gives 1 but needs jet order 2 | bean `qou-l4t2` notes of 2026-12-19 (patches not yet in a PR) | measured on a grid, not a proof |
| per-loop channel factorisation (bi-quadratic weights) | `FormCTwoLoopHodgeChannels.lean`, [`2026-12-18-formc-hfact1-hodge-channels.md`](2026-12-18-formc-hfact1-hodge-channels.md) | derived for bi-quadratic weights |

Open PR touching the same chain: #15836 (integrated two-loop Φ identity). It does not address the slot
identification.

## 2. The filter: what any resummation must reproduce

**The expansion (literature).** For `|x| < 2π`,

`Li₃(e^{−x}) = ζ(3) − ζ(2)x + (x²/2)(3/2 − log x) + Σ_{k≥3} ζ(3−k)(−x)^k/k!`

(NIST DLMF §25.12, integer-order case; Robinson, Phys. Rev. 83 (1951) 678). The `ζ(3−k)`, `k ≥ 3`, are
rational (Bernoulli numbers). So

`Δ_B₃(x) = ζ(2)x − (3/4)x² + ½x² log x − Σ_{k≥3} ζ(3−k)(−x)^k/k!`, `x = 2 log q`.

Apart from one monomial, `½x² log x`, this is a power series with radius `2π`. (A double-precision
evaluation at `x = 0.3` agrees with the direct sum to 13 digits; that check was for the text only.)

**The criterion (literature).** Flajolet, Gourdon, Dumas, *Mellin transforms and asymptotics: harmonic
sums*, Theoret. Comput. Sci. 144 (1995) 3–58, Thm 1 and §3: a harmonic sum `G(x) = Σ_n λ_n g(μ_n x)`
has Mellin transform `Λ(s) g*(s)` with `Λ(s) = Σ_n λ_n μ_n^{−s}`, and each pole of `Λ g*` at `s = −m` of
order `r` gives a term `x^m (log x)^{r−1}`. So:

> A candidate resummation yields `Δ_B₃` near `q = 1` only if `Λ(s) g*(s)` has a **double pole at
> `s = −2`**, with leading coefficient matching `½x² log x`, and is otherwise regular at `s = −2`.

For the Bose line, `g*(s) = Γ(s)` and `Λ(s) = ζ(s+3)`: `Γ` has a simple pole at `−2` and `ζ(s+3)` has
its only pole there. A finite sum has an entire `Λ`, so it fails, which is Result 1 again. The filter is
cheap: it needs only the candidate's Dirichlet series and kernel, not its value.

**Why resurgence does not help here (this lane's own finding).** The analytic part is convergent, so its
Borel transform is entire of exponential type (Sauzin, arXiv:1405.0356, Lemma 4.2), and every alien
operator kills it (Remark 27.2). The single log monomial is a transseries element of log type. Écalle
resummation acts on nothing. The same conclusion held for the convention-D `Q_β` ladder
([`2026-12-15-resurgence-arc-convention-d-recheck.md`](2026-12-15-resurgence-arc-convention-d-recheck.md)).
A transseries library that represents monomials `x^a (log x)^b` (bean `qou-tr5s`) can state this object
exactly, but it does not derive it.

## 3. Candidates

| # | resummation | what it sums | passes the §2 filter? | what it would discharge | verdict |
|---|---|---|---|---|---|
| R-a | **thermal Bose line** (KMS winding sum) | all Bose indices `n` of a massless plane mode | yes, exactly (`Γ(s)ζ(s+3)`) | nothing new: already derived given `DiracZeroModeLine` | **live**; the premise is the slot identification and Bose statistics |
| R-b | **planar Chern–Simons / genus-0 conifold** | all loop orders at genus 0 | yes, but adds `(π²/6)t − t³/12` | would identify the slot with a planar free energy | **live alternative** = backup B1; the polynomial part is a free choice already on the N table |
| R-c | q-oscillator Fock trace (Faddeev–Kashaev) | all occupation numbers of a q-oscillator | yes (rewrite of R-a) | none | rewrite, not a new source |
| R-d | Zagier q-averaging → Kronecker–Eisenstein | `Σ_l D₃(q^l x)` over a q-lattice | not checked: needs the printed prefactor | "why Li₃, not Li₂" (L3) | research-scale lead |
| R-e | resurgent knot invariants (state integrals, Stokes constants) | exponentially small sectors | no: loop invariants `S_n` are algebraic, no `Li₃` | none | not recommended |
| R-f | lattice winding sum | Bose indices on a lattice symbol | only in the continuum limit, with one species | none at fixed spacing | excluded unless continuum |

**Notes.**
- *R-a.* Kapusta–Gale ch. 2; arXiv:1502.01360. Fredenhagen–Lindner (CMP 332 (2014) 895, arXiv:1306.6519)
  give the rigorous order-by-order connected expansion of interacting KMS states, which is the frame in
  which "the slot is a KMS object" can be stated. They prove no per-order factorisation, so they support
  the identification without proving it.
- *R-b.* Gopakumar–Vafa, hep-th/9811131 §3.1: `F₀ = g_s⁻²[−ζ(3) + (π²/6)t + … − t³/12 + Σ_n e^{−nt}/n³]`.
  Its `Σ e^{−nt}/n³` is the same Bose-type sum as R-a, so R-a and R-b differ only by the polynomial part.
  Higher-genus resummation (Pasquetti–Schiappa, arXiv:0907.4082; Hatsuda–Okuyama, arXiv:1505.07460)
  concerns `g_s` corrections, not the genus-0 term, and is outside this question.
- *R-d.* Zagier, Math. Ann. 286 (1990), Thm 1 (held as `library/zagier1990-bwr-polylog`; the OCR of the
  Kronecker formula is garbled, so the prefactor must be checked against the printed page first).
  D'Hoker–Green–Vanhove (arXiv:1502.06698, eq. 3.11) show that the flat-torus sunset supplies only the
  constant `ζ(3)`, so any `q`-dependence would come from the averaging side.
- *R-e.* Dimofte–Garoufalidis, arXiv:1202.6268 (`S_n`, `n ≥ 2`, in the trace field); Garoufalidis–Gu–Mariño,
  arXiv:2007.10190 (resurgent structure of quantum knot invariants: Stokes constants and `Li₂`-type
  actions). Neither has a `Li₃` at the classical point.
- *R-f.* The bean's 2026-12-19 notes: the naive symbol has four zeros (Nielsen–Ninomiya), and Wilson's fix
  uses a second-order term, which conflicts with jet order 1.

## 4. What is left, and three next steps (for the owner's card)

The resummation is chosen by the filter. What remains open is the identification premise, which has two
parts: (P1) the two-loop slot is the KMS winding sum of one zero-mode line, and (P2) that line is Bose.

- **(a) Bose statistics from the q-symmetric algebra (P2).** Addendum 3 named the route and did not take
  it: the photon line's Fock space as the q-symmetric algebra of the braiding's q-eigenspace. Its graded
  dimension equals the classical one (PBW), which gives `Σ e^{−nE}/n`. This is finite, ring-first Lean.
  It would remove P2 and leave P1 alone.
- **(b) Zagier's q-averaging for "why Li₃" (R-d).** First check the printed prefactor, then decide whether
  a `q`-average of `D₃` reproduces `Δ_B₃`'s log monomial by the §2 filter. Research-scale, and it may end
  in "no".
- **(c) Stop.** Record `c₂` as Conditional on P1 and P2, and park the bean.

## Literature

DLMF §25.12; Robinson 1951; Flajolet–Gourdon–Dumas 1995; Sauzin arXiv:1405.0356 (Lemma 4.2,
Remark 27.2); Gopakumar–Vafa hep-th/9811131; Pasquetti–Schiappa arXiv:0907.4082; Hatsuda–Okuyama
arXiv:1505.07460; Dimofte–Garoufalidis arXiv:1202.6268; Garoufalidis–Gu–Mariño arXiv:2007.10190;
Zagier 1990; D'Hoker–Green–Vanhove arXiv:1502.06698; Fredenhagen–Lindner arXiv:1306.6519;
Kapusta–Gale, *Finite-Temperature Field Theory*, ch. 2.
