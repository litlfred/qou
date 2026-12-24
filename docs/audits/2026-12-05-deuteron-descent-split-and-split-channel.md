# Deuteron: the descent split puts all binding in the central part, and the master sum's split channel does not factor

**Date:** 2026-12-05 · **Requested by:** Carl (project thread "Close the deuteron deficit and descent split") ·
**Beans:** `qou-5m4f`, `qou-3q7t`, `qou-e5jf` ·
**Lean:** `QOU/MassTheory/DeuteronDescentSplit.lean` (sorry-free, generic `CommRing`/`Field`, no `ℝ`) ·
**Probe:** `computations/probes/deuteron_descent_split/deuteron_descent_split_probe.py` (+ witness) ·
**Tier:** structural (Lean) plus a zero-fit diagnostic probe. Nothing wired. No measured value enters any Lean statement.

## 0. What was open

* `qou-5m4f`: the descent conjecture (`conj:mass-categorical-descent`) splits binding into a central part
  `B^desc` and a commutator part `B^trans`. The full level-1/2 Borel–Laplace transseries for the deuteron
  undershoots by about 37× (0.060 MeV at the substrate coupling, `2026-07-13-deuteron-wall-full-transseries-negative.md`).
  Which component was that route resumming?
* `qou-3q7t`: derive `C_knot(D) = B_AME/(m_e |S(D)|)` for the master block sum `S = Σ_λ y_λ (−1)^{n(λ)} f^λ χ^λ(W)`.
* `qou-e5jf`: which knot is the deuteron (trefoil, Hopf, or 6₂)?

## 1. Literature

* Centre–cocentre splitting of a split semisimple algebra, `A = Z(A) ⊕ [A,A]`: Geck–Pfeiffer,
  *Characters of finite Coxeter groups and Iwahori–Hecke algebras* (2000), §7–8.
* Ocneanu trace and the Jones polynomial from `H_n(q)`: Jones, *Hecke algebra representations of braid groups
  and link polynomials*, Ann. Math. 126 (1987). The Markov property `tr(x g_n) = z tr(x)` and
  multiplicativity on split (disjoint) words, which gives multiplicativity on connected sums.
* Wenzl, *Hecke algebras of type Aₙ and subfactors*, Invent. Math. 92 (1988): weights `s_λ(1, Q, …, Q^{r−1})`;
  at `r = 2` only two-row partitions survive (the SU(2), Temperley–Lieb quotient).
* Resurgence: a convergent series has an entire Borel transform, so it has no singularities in the Borel plane
  and every alien derivative vanishes (Écalle; Sauzin, *Introduction to 1-summability and resurgence*, 2014, §5–6).
  Used only as a cited remark in §2, not in Lean.
* Connected cumulant `κ₂(x,y) = ε(xy) − ε(x)ε(y)` as the defect of local discard: PR #11646
  (`QOU/Core/BraidCounit.lean`, `mixedBraid_defect`).

## 2. The descent split for the deuteron (`qou-5m4f`)

**Proved** (`H2.mul_comm`, `H2.mul_assoc`, `H2.commutator_eq_zero`). `H₂(q)`, written as `a + bσ` with
`σ² = hσ + 1`, is commutative. So `[H₂, H₂] = 0`, and the central projection of the centre–cocentre split is
the identity on `H₂(q)`. For any deuteron mass element `𝔐 ∈ H₂(q)` the commutator part is zero:
**`B^trans(D) = 0`, and all of the deuteron binding is `B^desc`.**

This is the first case where `conj:mass-categorical-descent` has content. That conjecture says the split has
content only once `𝔐` and `Φ` are defined. For the deuteron both are now defined by the wired Conditional row
`deuteron_counit_skein` (PR #11448): `𝔐 = E_rot · σ³`, and `Φ` takes the `σ`-coefficient, which is the
connected part of the convention-D trace (`connected_part_cube`). `H2.sigma_cube` restates
`σ³ = h + (1 + h²)σ`: the coefficient of `σ` is `∇₃(h)` and the constant `h` is the split channel.

**What the 37× miss was resumming.** The transseries route resummed the Gevrey-1/2 series `a_D^(n) = I(n)/n`
(involution numbers) and read its median sum plus alien jump as the binding. Alien and Stokes data are the
commutator-side (`B^trans`) content in the descent reading. For the deuteron that component is zero by the
theorem above. The central part is the skein row, and it has no tail. `E⁺ ∇₃(h) = m_e [3]_q[4]_q (q² − 1 + q⁻²)/3`
is a Laurent polynomial in `q` times `m_e/3`, so as a series in `ħ = log q` it converges, its Borel transform is
entire, and all of its alien derivatives vanish (cited remark, §1).

| component | object | value at the proton pin |
|---|---|---|
| `B^desc` (central) | `E⁺ ∇₃(h)`, skein row of #11448 | 2.223761 MeV (−0.036 % vs AME) |
| `B^trans` (commutator) | zero in `H₂(q)` (Lean) | 0 |
| transseries route | median sum of `I(n)/n` at `x = ln q₀` | 0.060 MeV |

So the transseries route was aimed at the empty component. The 37× is not a coupling problem and not a
resummation failure. The series it resummed is not the expansion of the deuteron's mass element. This
reconciles `qou-5m4f`.

Scope: the statement is about two nucleon strands. At `A ≥ 3` the nucleon-level algebra `H_A(q)` is not
commutative and `B^trans` can be non-zero. Nothing here says the transseries route is wrong there.

## 3. The master block sum does not factor on the split channel (`qou-3q7t`)

`C_knot(K) = B_AME(K)/(m_e |S(K)|)` uses the master functional

`Φₙ(x) = Σ_λ y_λ (−1)^{n(λ)} f^λ χ^λ(x)`, `y_λ = s_λ(1, Q, …)/Σ_μ s_μ f^μ`,

on the 3A-strand quark word. Two facts about this functional.

**(a) Convention D is the SU(2) Jones trace.** `wenzl_parameter_conventionD`: with `z = q³/(q²+1)` and
`z_w = q z`, the Wenzl parameter is `Q^r = q⁴ = Q²`, so `r = 2`. Every partition with three or more rows has
weight zero. The probe confirms this to 40 digits at `q₀`: of the 11 partitions of 6 only `(6), (5,1), (4,2), (3,3)` carry weight.

**(b) `Φ` is not multiplicative on split words.** Six free strands are the split product of two free
three-strand blocks. `masterPhi_not_split_multiplicative`: at `q = 2`,
`Φ₆(1) = −3023/15625` and `Φ₃(1)² = 1/625`. So `Φ₆(1) ≠ Φ₃(1)²` as rational functions of `Q`. The Markov
trace of the same weights is multiplicative (`markov_identity_split_multiplicative`). Note also that `Φ₆(1) ≠ 0`:
six strands with no crossings already get a non-zero master value.

**At the proton pin** (probe, zero fit, `W_p`, `W_n` the canonical three-strand nucleon blocks, `W_free` the
deuteron word without the interface letter):

| quantity | Markov trace `tr` | master functional `Φ` |
|---|---|---|
| `F(W_free) / (F(W_p) F(W_n))` | 1 (to 1e−44) | 0.17653 |
| `F(W_atom) / F(W_free)` | 0.508230 = `z_D + d_pn` | 4.78709 |
| `F(1₆) / F(1₃)²` | 1 | 6.37484 |

For the Markov trace, two non-interacting nucleons give exactly the product, and the interface letter
`σ + d_pn` contributes the scalar `z_D + d_pn`. `connected_part_interface` proves that removing the split term
`d_pn · tr x · tr y` leaves `z_D · tr x · tr y`. This is the same connected-channel split as `connected_part_cube`
in #11448, one level up.

For `Φ`, two non-interacting nucleons do not give the product: the split channel carries a factor 0.1765
with no interaction at all. So `m_e |S(D)|` mixes the unbound pair with the bond, and
`C_knot = B/(m_e|S|)` divides a binding energy by a quantity that does not reduce to the free nucleons when the
bond is removed. **`C_knot` is not a well-posed binding target.** The order-one per-block correction measured by
`δ_min` (2026-08-21 entry of `qou-3q7t`) is consistent with this: the missing piece is not a refinement of block
weights but the split channel that `Φ` fails to remove.

The connected cumulant of `Φ` is not a fix either: `Φ(W_atom) − Φ(W_p)Φ(W_n) = −0.0975`, that is −0.050 MeV.
It is recorded as a negative and not proposed.

**Cross-isotope** (same probe, `--all`; the master values reproduce the committed caches
`S(T) = −0.627911826`, `S(³He) = −0.787079585`, `S(⁴He) = −1.922795143`):

| isotope | `tr` free / product | `Φ` free / product | `tr` atom / free | `Φ` atom / free |
|---|---|---|---|---|
| D | 1 | 0.17653 | 0.508230 | 4.78709 |
| T | 1 | −2.11280 | 0.205136 | 0.629039 |
| ³He | 1 | −2.21830 | 0.311386 | 0.673505 |
| ⁴He | 1 | −2.08899 | 0.125684 | 2.32621 |

For `Φ` the free-nucleon factor changes sign from A = 3 on. The Markov trace stays exactly multiplicative.

**Production is not affected.** The scorecard binding comes from the tetrahedral simplicial producer
(`mass_table_comprehensive.py` → `tetrahedral_3d_simplicial_binding`), which does not use `Φ`. `Φ` feeds
research probes (`binding_K_direct.py`, the `deltalambda/` C_knot and three-row probes) and the note
`delta-lambda-value-vs-magnitude`, which calls the sum "intensive". Given §3(b) that word is wrong; a restatement
needs the owner's card.

**A corroboration that does not transfer.** The 2026-08-21 conditioning probe cites
`threerow_4he_completion_probe.py` (a ⁴He sign change in the `ℓ(λ) ≥ 3` stratum) as corroboration. The recorded value
(`F(q₀) = −5.9468`) was computed with convention-C weights. In convention D (`r = 2`, §3(a)) every `ℓ(λ) ≥ 3` block has weight zero, so the
stratum is empty and the cited sign change says nothing about the convention-D sum.

**Consequence for the bean.** The deuteron target that `qou-3q7t` chased has a derived answer in the
connected channel (#11448, −0.036 %), and §3 gives the structural reason the master sum could not reach it:
`Φ` is not split-multiplicative, so it cannot separate the bound pair from the free pair. Recommendation
(owner's call, a card is posted): re-scope `qou-3q7t` to "derive A ≥ 3 binding in the connected channel of a
split-multiplicative trace", and retire `C_knot` as a target. Nothing is changed in content until then.

## 4. Which knot is the deuteron (`qou-e5jf`)

Already ruled (owner, 2026-08-29, Option A: the canonical braid closure, Vol = 0, binding not a volume term).
The skein resolution sharpens Option A's "trefoil / Hopf": the channel word is `σ³`, whose closure is the
trefoil. Under the skein, `σ² = 1 + hσ` (`H2.sigma_sq`) is the Hopf link, one skein step below, and the
constant term is the split unlink. So all three Vol = 0 objects appear, each in its own role: trefoil = the
deuteron, Hopf = the intermediate skein state, unlink = the unbound pair. The 6₂ census lookup has no role.
The bean can be closed against the 2026-08-29 ruling.

## 5. Honest scope

* Lean is algebra only. The resurgence remark in §2 (convergent series ⇒ no alien data) is cited, not formalised.
* `B^trans(D) = 0` is a theorem about `H₂(q)`. It reconciles the transseries miss but does not by itself say
  which central functional is the binding; that is the wired conditional row of #11448.
* §3's numbers are a diagnostic of the existing producer. Nothing is fitted and nothing is wired. AME enters
  only as the comparison column already in #11448.
