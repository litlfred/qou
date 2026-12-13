# N43: the corpus spinor object has a γ⁰ grading, and it is Γ; the vector half is still missing (2026-12-13)

Thread "Find a γ0 grading for the N43 vector well", attack C3 of the structural-gaps synthesis (PR 14200).
Scope (a). Nothing is wired, no model number changes, and no measured value enters any statement.
Serot–Walecka (nucl-th/9701058) is used as a sign template only.

* Preregistration (pushed before the run, commit 502c17c47):
  [`computations/probes/n43_gamma0_grading/PREREGISTRATION.md`](../../computations/probes/n43_gamma0_grading/PREREGISTRATION.md)
* Probe and witness (exact sympy, symbolic `q`): same directory.
* Lean: [`QOU/MassTheory/SpinOrbitGammaZeroGrading.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/SpinOrbitGammaZeroGrading.lean),
  over a generic commutative ring.

## The question
PR 14181 reduced N43's factor 1/2 to the Lorentz split of the nuclear well. Ginocchio
(nucl-th/9710019) shows the well enters the spin-orbit term only through `V_V − V_S`, and the factor 2
holds exactly when the well is balanced (`s = −k`). The corpus Dirac operator has a scalar-type term and
no vector-type term. The framing phase and the braid monodromy were both ruled out as the vector carrier.
Attack C3 asks a structural question first: does the corpus spinor object even carry a grading that tells
a vector potential from a scalar one? Concretely, is there an element that commutes with the spin
rotations but is not in their span?

## Literature first
* **Dąbrowski–Sitarz, math/0209048** (read §4–5). The spinor space of the Podleś sphere is two copies of
  `H_{1/2} = V_{1/2} ⊕ V_{3/2} ⊕ …`, with grading `γ = diag(1, −1)`. Every algebra element commutes with
  `γ`, and an equivariant `D` with `Dγ = −γD` must have the form `D|l,m⟩± = d_l |l,m⟩∓`.
* **Corpus** (audit 2026-12-07-spinor-module-categorical-dirac). On `S = F1 ⊕ F(−1)` the Reeb derivation
  acts as `Γ` (S2, derived), and `𝒟 = q⁻¹D + ℏ_q mΓ` (S4).
* **Ginocchio, nucl-th/9710019** (via PR 14181). The upper component's spin-orbit depends only on
  `V − S`, which is the potential felt by the lower component.
* **Super-linear algebra.** In the super (Koszul-signed) braided category, the categorical trace of an
  endomorphism of a graded object is its supertrace `str W = tr(ΓW)`. The ordinary trace is the trace
  taken after the grading is forgotten.

## Braided-monoidal setting
Work in `C = Rep U_q(su(2))` at generic `q`. The spinor object of spin `l` is `S_l = V_l ⊗ (𝟙 ⊕ 𝟙)`.
The chirality `Γ` acts on the multiplicity factor and the spin rotations act on `V_l`. Since `V_l` is
simple, Schur's lemma gives `End(V_l) = R`, so the commutant of the spin rotations on `S_l` is
`M₂(R)`. Every statement below lives in that algebra.

## Results (all five preregistered claims hold)

| claim | statement | how checked | outcome |
|---|---|---|---|
| G1 | `Γ` commutes with the `U_q(su(2))` action on `S_l`, is not in the span of its image, and the commutant has dimension 4 | exact sympy, `l = 1/2, 1, 3/2` | holds |
| G2 | an even involution that anticommutes with an odd `D` (unit off-diagonal entry) is `±Γ` | Lean `grading_unique`; sympy | holds |
| G3 | each even `W` is uniquely `V·1 + S·Γ`, with `V = ½ tr W` (vector channel) and `S = ½ str W` (scalar channel); its value on the `Γ = −1` summand is `wellLS S V = V − S` | Lean `channel_split`, `channel_split_unique`, `lower_eq_wellLS` | holds |
| G4 | the corpus Reeb lift `mΓ`, and any radial profile `M ⊗ Γ`, has zero vector part: the corpus potential is scalar channel only | Lean `corpus_vector_part_zero`, `corpus_is_scalar_channel`; sympy on `S_l` with the equivariant `D` | holds |
| G5 | `S = −V` iff `W` vanishes on the `Γ = +1` summand, and then `W = 2V·P₋`. At equal trace the balanced lower value is twice the vector-only one; the 2 is the rank ratio of two summands of equal quantum dimension `[2l+1]`, not `[2]_q` | Lean `balanced_iff`, `balanced_eq_two_proj`, `balanced_trace`, `balanced_lower` | holds |

## Verdict
* **Positive on the grading.** The γ⁰ grading exists, and up to sign it is unique: it is the corpus
  chirality `Γ`. In Hamiltonian form `γ⁰ = β`, and `Γ` already plays `β` (PR 14181). So C3's question,
  "is there a grading?", has the answer yes.
* **Negative on closing N43.** The grading splits a spin-scalar potential into a vector channel (trace)
  and a scalar channel (supertrace). The corpus builds its potential only through `Γ`, so its vector
  channel is exactly zero (G4). The vector half of the well is missing because no identity-coupled
  radial potential is constructed, not because a grading is missing. This sharpens F3 of PR 14181: the
  missing object is a radial function coupled to `1` rather than to `Γ`.
* **Reformulation of the balance.** `s = −k` means the well lives on one chirality summand only
  (`W = 2V·P₋`). The factor 2 relative to a vector-only well of the same trace is the rank ratio
  `rk S_l / rk S_l⁻ = 2`. That ratio is exact and not `q`-deformed, which agrees with the monodromy result
  that rules out `1/[2]`.
* **Direction check.** In this picture the corpus is in the single-channel, scalar-only case (`k = 0`).
  Under the Walecka sign template, a balanced physical well gives twice the single-channel well value,
  not half. So the well channel alone points the opposite way from N43's premise `(q₀ − 1)/2 = κ/2`.
  This is consistent with PR 14181 P4: `κ` comes from the channel-blind tensor (Reeb) term, not from the
  well. N43 stays counted.

## What would move N43
A corpus construction that produces a radial function coupled to the identity on `S`. Candidates are
C1 (the photon's chiral vertex `σ₀σ₁⁻¹` as a vector exchange, speculation) or a radial writhe density
(F3 of PR 14181). Either would enter as the trace part in G3, and the balance would then be computable.
Neither exists in the corpus today.

## Caveats
* Identifying the corpus `Γ` (chirality on `S²_q`) with the Dirac `β` is a Reading (as in PR 14181).
  G1–G5 hold for `Γ` regardless.
* G1 was checked for `l ≤ 3/2`. The general-`l` statement is Schur's lemma, which is cited, not
  formalised.
* `grading_unique` assumes a domain and a unit off-diagonal entry of `D`. The equivariant `D` has entry
  `[l + 1/2]`, a unit for generic `q`.
