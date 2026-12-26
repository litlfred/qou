# Can the proton word itself correct the 6? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26: *"What are other options for resolving the Mupn Gap"*, then the card option
"Derive it, and work the proton side".
[Preregistration](../../computations/probes/mu_p_proton_word_shift/PREREGISTRATION.md) (committed before the probe was written),
[probe](../../computations/probes/mu_p_proton_word_shift/probe.py), [output](../../computations/probes/mu_p_proton_word_shift/probe.out.txt).
Diagnostic only: nothing is wired, q₀ is not moved, no scored row changes.

## Result

**A principle does exist that forces the missing linear term, and it comes from the proton's own word. It gives the right sign and the
wrong size, too large by a factor of 38. It cannot close the gap.**

If the muon relation is exact, the 6 in `m_p/m_e = 2(M·F_Bor − 6)` must become `6 − 2.24·10⁻⁴`, with no linear term in `w = q + q⁻¹ − 2`
([2026-12-05](2026-12-05-mu-p-positive-dressing-no-go.md)). Write `h = q − q⁻¹` and `x = h² = w(w + 4)`; at the pin `x = 0.0437`.
The needed shift is `−0.117 x²`, known to 10.5 %.

## The principle

The proton word `V³ = (σ₀σ₁⁻¹)³` closes to the Borromean rings: three unknotted components with zero linking numbers. Let `τ` be its quantum
trace, in any gauge group and any colours, divided by the trace of three unlinked strands.

**Claim.** `τ = 1 − c x² + (higher order in h)`, with no `x` term, where for a simple Lie algebra with adjoint Casimir `C_A` and strand Casimirs `C₁, C₂, C₃`

  `c = 8 · C_A C₁ C₂ C₃ / (dim g)²  ≥ 0`   (normalised so that the fundamental of sl_N has Casimir `(N² − 1)/2N`).

*Why.* The word is a pure braid with zero linking numbers and zero framing, so it acts as `exp(L)`, where `L` is a sum of commutators of the
two-strand operators `t₁₂, t₁₃, t₂₃`. It starts at `L = ± κ h² [t₁₂, t₂₃] + …`. The weight `K` that turns the trace into the quantum trace commutes with
every `t_ij`, so `Tr(K L) = 0`. The first contribution is `½ Tr(L²)`, of order `h⁴`. Here `[t₁₂, t₂₃]` is the structure tensor `f_abc T^a ⊗ T^b ⊗ T^c`,
whose square traces to `C_A C₁ C₂ C₃/(dim g)²` up to a constant. The constant 8 and the sign follow from the exact sl_N result below. This argument is
a proof sketch from the literature, not formalised; the cases used in the verdict are exact.

*Exact form.* In the braid group `(σ₀σ₁⁻¹)³ = σ₀²σ₁²σ₀⁻²σ₁⁻²`, a commutator of two full twists (found in the proton-formula thread; Lean in PR 19739, `ProtonStrandRigidity.lean`;
checked here in the Burau representation, which is faithful on three strands). In the Hecke algebra it gives `ψ(V³) = ψ(1) + h⁴ ψ(z)` for every trace ψ, which proves the missing `x` term for the fundamental of sl_N
without the sketch.

*Exact cases.* For the fundamental of sl_N, `1 − τ = x² (1 − 1/[N]²)` for every N (Lean, `h3Bor_universal_homfly_markov_trace`), so `c = 1 − 1/N²`. For
sl₂ with strands of dimension `n₁, n₂, n₃` the formula reads `c = ∏(nᵢ² − 1)/36`. The probe computes seven colourings from the exact R-matrix, and all agree.
If one strand is trivial the shift vanishes, as it must for a Brunnian link.

So if `m` of the six units are read on the proton word, `S = 6 − m + mτ` has no linear term for a structural reason, and moves the 6 **down**, as needed.

## The sizes

| class | why no linear term | smallest shift against the needed one | verdict |
|---|---|---|---|
| A. all six units on the word (`m = 6`), i.e. `m_p/m_e = 2τ(M[3]!/q³ − 6)` | zero linking numbers | 38.5 times (weak colour), 45.7 (SU(3) colour) | excluded |
| A. one unit (`m = 1`) | same | 6.4 times | excluded |
| B. any integral lift in `x`, coefficients up to 12, starting at `x` or `x²` | imposed | 88 times, 3.9 times | excluded |
| C. the 6 as a sum of quantum dimensions | zero Dynkin index | every strand trivial, so the 6 stays exactly 6 | no correction |
| D. invariance under a rescaling `x → ζx` | symmetry | forces `ζ = −1`, the Wick pairing of [2026-12-11](2026-12-11-mu-p-wick-paired-lift.md) | nothing new |

For A, `4(6 − S) ≥ 3 m x²` for every rank N ≥ 2, so no choice of N helps. A sum of such terms with positive multiplicities only grows. For sl₂, raising
a colour raises the leading coefficient `∏(nᵢ² − 1)/36`. For other gauge groups the general formula applies, but I did not minimise it over all of them.

B says more than A. An integral correction of the needed size would have to vanish at order `x²` as well. A trace of the proton word cannot do that
with all three strands coloured: its `x²` coefficient `c` is then strictly positive, because the triple linking number is ±1.

C matters in the other direction. If the 6 counts six states with no charge under the quantum group, it has no q-dependence at all, and 6 is exact.

## The proton side also breaks the agreement with α

Moving the proton pin by the 11.614 ppb needed would put it 518σ from the fine-structure pin, where it now agrees to 0.16σ
([2026-12-23](2026-12-23-mu-p-pin-premises.md) part D; conditional on Form C). A proton-side correction would therefore need an equal and
independent correction of Form C.

## Scope

- **(b), structural:** class A for the fundamental of sl_N, every N; class B with the stated height bound; C for genuine representations; D.
- **(a), computed:** class A for the seven sl₂ colourings listed.
- **Not covered:** corrections with a fractional coefficient (averages, Schur-element ratios) and functions odd under `q → −q`. For these the data cannot
  help: 16 rationals with denominator at most 12 fit the `w²` coefficient within 1σ (including 2), and 28 fit an `x³` coefficient. A numerical match there
  is worth nothing without a derivation. Signed combinations of class A terms can hit any value and are excluded as a method, not as a theorem.
- Also not covered: a different pole term. That is the subject of the proton-formula thread.

All the preregistered predictions held. Leading-order sizes had been worked out by hand before the preregistration, as it says.

## Literature

- Corpus: `2026-12-05`, `2026-12-11` and `2026-12-23` above; `2026-11-27-mu-p-projector-insertion-w-order` and `-open-worldline-w-order` (4₁ insertions, `w²` not
  forced); `QOU/BraidsAndKnots/N26BorromeanMilnorTrialityBridge.lean` (the sl_N trace and `∇ = h⁴`); `2026-12-26-proton-twelve-and-muon-gap-topdown-audit`
  (one `O(h⁴)` deformation, 52 times too large). New here: the reason for the missing linear term, all ranks and the sl₂ colours, and the bounds.
- Outside, held in `library/`: Habiro, *A unified Witten–Reshetikhin–Turaev invariant for integral homology spheres*, Invent. Math. 171 (2008),
  `arxiv-math-0605314v1` (coloured Jones polynomial of the Borromean rings); Bar-Natan, *On the Vassiliev knot invariants*, Topology 34 (1995),
  `bar-natan-1995-vassiliev` (weight systems). Cited from memory: Milnor, *Isotopy of links* (1957). None was re-read for the proof sketch.
