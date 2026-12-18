# Form C, H-fact-1 under the Hodge reading: bi-quadratic two-loop weights factorise (2026-12-18)

Follows [`2026-12-04-formc-hfact.md`](2026-12-04-formc-hfact.md) (H-fact-1, per-loop channel
symmetry; negative result `diagonal_not_enough` in
[`FormCTwoLoopChannelShare.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/FormCTwoLoopChannelShare.lean)).
Source analysis: the two-loop Schur note of 2026-12-18 (`hfact1-two-loop-schur.md` §4b and §7,
with its exact-arithmetic script `hfact1_schur.py`), which is an agent working note, not yet in
the repo.

**Owner decision.** Carl tapped *"Read the two-loop channels as Hodge H¹⁰/H⁰¹ and open a Lean
PR for it"* on a decision card (2026-12-18 14:33Z). This PR is that Lean PR. It adds no content
block and changes no definition, class or master parameter. No instance of `GermPeriodShare` or
of any other conditional class is added; the Φ equation `channelCount · μ₁ = a₀` enters only as
an explicit hypothesis `hΦ`, as in `twoLoop_share_eq_mu1_sq`. No measured value enters.

Lean:
[`QOU/MassTheory/FormCTwoLoopHodgeChannels.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/FormCTwoLoopHodgeChannels.lean)
(namespace `QOU.MassTheory.FormCTwoLoopHodgeChannels`), imported from `QOU.lean` next to
`FormCTwoLoopChannelShare`. Over a generic `[CommRing A]`, no fractions, no sorry, no axiom; every
theorem depends only on `propext`, `Classical.choice`, `Quot.sound` (checked with
`#print axioms` in a scratch file, lean-direct).

## Question

H-fact-1 asks whether the two-loop channel measure factorises: whether the selected channel pair
carries exactly a quarter of the channel-summed two-loop weight, so that with the one-loop share
`2μ₁ = a₀` and total `a₀²` the selected weight is `μ₁²` (`κ₂ = 0`). The 2026-12-04 audit showed
that the corpus reality involution ρ applied diagonally does not force this
(`diagonal_not_enough`). Under the Hodge reading of Clause B the one-loop channel pair is
`H^{1,0} ⊕ H^{0,1}`, the `±i` eigenspaces of the complex structure `J`. Does that reading force
factorisation, and under which hypothesis?

## Answer

Yes, for every two-loop weight that is **bi-quadratic** (a finite sum of products of symmetric
one-loop forms, one factor per loop), with no symmetry assumption on the weight at all. The
reason is one fact about a single loop: a real symmetric form has the same trace on `H^{1,0}` as
on `H^{0,1}`. The bi-quadratic shape is the only modelling input, and it is needed: the
symplectic form taken once per loop (`ω ⊗ ω`) is a product of one-loop forms with antisymmetric
factors, and it does not factorise.

## Set-up and conventions (ring-first)

- One loop: `V = W ⊕ W` in coordinates `Fin 2 × n → A` (block `0` is `x`, block `1` is `y`),
  with `J(x, y) = (y, −x)`. The base ring `A` is any commutative ring with an element `ι`,
  `ι · ι = −1` (for example `ℤ[i]` or `ℂ`). The form `B` has values in `A`.
- Channel `s = true` is `H^{1,0}` (`J = +ι`), `s = false` is `H^{0,1}` (`J = −ι`). `sgn s` is
  `±1`.
- No `√2` and no `1/2` appear. The Lean vector `hodgeVec ι s k` is `√2` times the unit vector
  `(e_k, sgn s · ι · e_k)/√2` of the channel. So `hodgeTrace2` is **twice** a channel trace and
  `hodgeWeight4` is **four times** a two-loop channel weight. All statements are made for these
  scaled quantities, so the theorems need no division.

## Theorems and their human statements

Each line gives the Lean name and the statement in words. The Lean statement says exactly this,
with the scalings above.

1. **`complexStructure_hodgeVec`.** The vector `(e_k, sgn s · ι · e_k)` is an eigenvector of `J` with eigenvalue
   `sgn s · ι`. So `s = true` spans `H^{1,0}` and `s = false` spans `H^{0,1}`, and replacing `s`
   by `!s` is complex conjugation.
2. **`bil_hodgeVec`, `hodgeTrace2_eq`.** For any bilinear form `B` on `V`, twice the trace of its
   Hermitian extension over channel `s` is
   `tr B_xx + tr B_yy + sgn s · ι · (tr B_xy − tr B_yx)`.
   *Why:* `B(ū, u)` for `u = (e, sgn s · ι e)` is `B_xx + sgn s · ι B_xy − sgn s · ι B_yx +
   (sgn s)²(−ι²) B_yy`, and `(sgn s)² = 1`, `−ι² = 1`.
3. **`hodgeTrace2_of_symm`, `hodge_trace_eq`.** If `B` is symmetric, `B_xy(e_k, e_k) =
   B_yx(e_k, e_k)` for every `k`, so the imaginary part vanishes. Twice either Hodge trace is then
   `tr B_xx + tr B_yy`, and the `H^{1,0}` trace equals the `H^{0,1}` trace.
4. **`bil2_biq`, `hodgeWeight4_biq`.** For a bi-quadratic two-loop form
   `T = Σ_j B¹_j ⊗ B²_j` (slots `v₁, v₂, v₁', v₂'`; `B¹_j` pairs the loop-1 slots, `B²_j` the
   loop-2 slots), the multilinear extension splits as a sum of products, and the weight on the
   channel pair `(s₁, s₂)` is `Σ_j (Hodge trace of B¹_j on s₁) · (Hodge trace of B²_j on s₂)`.
   *Why:* the trace over `H^{s₁} ⊗ H^{s₂}` runs over product basis vectors `u_k ⊗ u'_l`, and a
   product form evaluates on product vectors as a product.
5. **`hodge_factorises_of_biquadratic`.** If every one-loop factor `B¹_j`, `B²_j` is symmetric,
   all four channel pairs `(++), (+−), (−+), (−−)` carry the same weight. *Why:* by (4) each
   weight is a sum of products of one-loop Hodge traces, and by (3) none of those traces depends
   on the channel. Nothing is assumed about `S₅`, about `J`-invariance or about ρ.
6. **`hodge_quarter_of_biquadratic`.** Under the same hypothesis, four times the
   `H^{1,0} ⊗ H^{1,0}` weight is the sum of the four channel weights: the selected channel is a
   quarter of the total. Stated as `4 · w = Σ w`, with no division.
7. **`hodge_connected_of_biquadratic`.** Under the same hypothesis, let `μ₂` be the selected
   channel weight (`4μ₂ = hodgeWeight4`, the `4` from the scaled vectors), let the four channel
   weights sum to `4a₀²` (total weight `a₀²`), and let `channelCount · μ₁ = a₀` hold
   (`channelCount = 2`, Clause B). Then `16 · κ₂ = 0`, where `κ₂ = μ₂ − μ₁²` is the connected
   two-loop part (`EmTwoLoopMeasureConnected.connected`). *Why:* `16 μ₂ = 4 · (selected) =
   Σ = 4a₀² = 16 μ₁²`.
8. **`hodge_factorizes_of_biquadratic`.** If moreover `2` is cancellable in `A` (true in `ℤ[i]`,
   in `ℂ`, in any domain of characteristic `≠ 2`), the loop measure `(μ₁, μ₂)` factorises:
   `μ₂ = μ₁²` (`Factorizes`, i.e. `κ₂ = 0`). Cancellability is a hypothesis
   (`IsLeftRegular 2`), never an inverse of `2`.
9. **`hodgeTrace2_omega`, `omega_sq_not_factorised`.** The symmetry hypothesis on the one-loop
   factors cannot be dropped. Let `ω((x, y), (x', y')) = ⟨x, y'⟩ − ⟨y, x'⟩` be the symplectic form
   of `J`. Twice its Hodge trace on channel `s` is `sgn s · ι · 2N` (`N = dim W`), so the product
   `ω ⊗ ω` has pure-channel weight `−4N²` and mixed-channel weight `+4N²` (both ×4); the Lean
   states `w(++) + 8N² = w(+−)`. Whenever `8N² ≠ 0`, the selected share is not a quarter.

The selected share comes out as exactly `1/4` without any per-loop or diagonal symmetry. This
contrasts with `diagonal_not_enough` (2026-12-04), where a channel weight given only as a function
on the four labels, with diagonal ρ-invariance, can have share `1/2`. The difference is that here
the weight is *computed* from a form, and the Hodge reading plus the bi-quadratic shape fix it.

## Literature

- **Hodge decomposition on `H¹` of a curve.** P. Griffiths, J. Harris, *Principles of Algebraic
  Geometry* (Wiley 1978), §0.6 (Hodge decomposition `H¹ = H^{1,0} ⊕ H^{0,1}`, with
  `H^{0,1} = conj H^{1,0}`) and §2.2 (Riemann bilinear relations; the polarisation `ω` on `H¹`).
  Standard; it is the source of the `J`-eigenspace description in (1) and of the sign pattern
  of `ω ⊗ ω` in (9).
- **Linear algebra of the trace.** That a real symmetric form has equal traces on a complex
  subspace and on its conjugate is the elementary fact `tr(B|_{conj U}) = conj tr(B|_U)` together
  with reality of the trace for a real symmetric form on the `±i` eigenspaces; it is standard
  (any text on complex structures on real vector spaces; e.g. Griffiths–Harris §0.6). No
  new mathematics is claimed for (2)–(3).
- **Tensor invariants of `S₅`.** W. Fulton, J. Harris, *Representation Theory*, GTM 129
  (Springer 1991), §3.1 and §4. Used by the Schur note for the invariant counts that show the
  free `ω ⊗ ω` direction in the non-bi-quadratic class. Not used in this Lean.
- **`H¹` of Bring's curve as an `S₅`-module.** G. Riera, R. Rodríguez, "The period matrix of
  Bring's curve", *Pacific J. Math.* 154 (1992). Background for the FSC-2 model
  `V = W ⊕ W`; not used in this Lean, which holds for any `W`.
- **The two-loop Schur note** (2026-12-18, `hfact1-two-loop-schur.md`, agent working note):
  §3 table of free parameters (Hodge reading, bi-quadratic class: `0` free in every case, by
  exact computation in 8 symmetry cases), §4b hand proof, §7 Lean sketch. This file formalises
  the §4b proof and the `ω ⊗ ω` obstruction; the dimension counts stay computational.

## What stays open

- **The bi-quadratic shape of the two-loop weight.** It is the single modelling input of (5)–(8):
  that the corpus's two-loop channel weight is a finite sum of products of one-loop symmetric
  forms ("quadratic in each loop"). The Schur note shows that a general symmetric form on `V ⊗ V`
  keeps exactly one free parameter (the `ω ⊗ ω` coefficient), which is invisible on product
  states (`ω(ξ, ξ) = 0`); (9) shows it would break factorisation. Whether the corpus weight is
  bi-quadratic, or only evaluated on product states `ξ₁ ⊗ ξ₂`, is not decided here.
- **H-rate** ([`2026-12-04-formc-c2-structure.md`](2026-12-04-formc-c2-structure.md)): that the
  two-loop slot carries the one-loop rate `[2]_q` exactly once. Untouched.
- **T1** (the order of the two-loop term): untouched.
- **The FSC-2 real-block reading** (channels `W ⊕ 0`, `0 ⊕ W`): there factorisation holds iff `J`
  acts per loop (Schur note §4b(A)). Not formalised in this PR; the owner chose the Hodge reading.
- **The Φ share** `channelCount · μ₁ = a₀` remains a hypothesis (`GermPeriodShare` has no
  instance).
