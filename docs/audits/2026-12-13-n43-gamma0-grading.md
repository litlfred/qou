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

## C1 backup: the photon's chiral vertex as a vector exchange (speculation tier)

Requested by the synthesis thread after "attack all". Preregistration pushed before the run (commit
76927e8a5): [`computations/probes/n43_chiral_vertex_vector/PREREGISTRATION.md`](../../computations/probes/n43_chiral_vertex_vector/PREREGISTRATION.md).
Exact sympy, symbolic `q`; probe and witness are in the same directory. No Lean: every claim is an
identity on explicit 2×2 matrices.

**Setting.** `V^{⊗3} = V_{3/2} ⊕ V_{1/2} ⊗ M` in `Rep U_q(su(2))`. By quantum Schur–Weyl (Jimbo, cited),
`H_3(q)` acts on the multiplicity space `M ≅ R²` by the `(2,1)` representation `ρ`. This has the same
shape as the spinor object above, so G3 applies: the vector part of `ρ(x)` is `½ tr ρ(x)`, whichever
involution on `M` is read as `Γ`. A radial two-nucleon exchange is not defined in the corpus (the braid
algebra has no position variable), so only the channel structure is tested.

| claim | outcome |
|---|---|
| V1: `½ tr ρ(σ₀σ₁⁻¹) = ½(χ(σ₀σ₁) − hχ(σ₀)) = −(1 + h²)/2`, nonzero for every `q` (`χ(σ₀σ₁) = −1`, `χ(σ₀) = h`) | holds |
| V2: that vector part is mirror-even (`σ₀⁻¹σ₁` gives the same value) and bar-even | holds |
| V3: `½ tr ρ(γ) = 1 + h(φ₀ + φ₁)/2 − φ₀₁(1 + h²)/2` | holds |
| V4: the vector part does not depend on the Γ reading. The scalar part does: `∓ h[3]/(2[2])` for the readings "sign of `σ₀`" and "sign of `σ₁`" | holds |

**Not preregistered, observed:** the scalar part is mirror-odd (`± → ∓` under `σ₀σ₁⁻¹ ↦ σ₀⁻¹σ₁`, in
both readings), and it vanishes at `q = 1`.

**Verdict (scope a, negative for C1 as a vector exchange).** The chiral vertex does carry an
identity-coupled part, `−(1 + h²)/2`. That part is C-even, while a vector (ω-type) exchange is C-odd
(Walecka sign template). The vertex's C-odd piece sits entirely in the Γ (scalar) channel and is order
`h`. So, read through the γ⁰ grading, the chiral vertex has the opposite channel/parity pairing from a
vector exchange. It does not supply the vector half of the well. Even a positive here would still have
needed a radial profile from outside the braid algebra. The next alternative named by the synthesis is a
radial writhe density (F3 of PR 14181).

## F3: a radial writhe density as the vector carrier

Requested by the synthesis thread ("attack all"); the N43 thread was told, so the work does not run
twice. Preregistration pushed before the run (commit 1facbefd0):
[`computations/probes/n43_writhe_density/PREREGISTRATION.md`](../../computations/probes/n43_writhe_density/PREREGISTRATION.md).
Exact sympy probe and witness are in that directory. Lean: `natural_commutes_operator` and
`natural_shift_sq` in the same Lean file.

| claim | outcome |
|---|---|
| W1: any function of the ribbon twist is `f(θ_{V_l})·1` on each spin block. It commutes with the equivariant `D` (Dąbrowski–Sitarz, `l = 1/2, 3/2`) and with `Γ`, so it adds no commutator and no spin-orbit source | holds (sympy; Lean `natural_commutes_operator`, `natural_shift_sq`) |
| W2: a phase `χ(t, x)` gives `V⁰ = ∂_t χ` and `A = −∇χ` with `E = −∇V⁰ − ∂_t A = 0`, both for general `χ` and for `χ = t·w(r)` | holds (sympy) |
| W3: no non-gauge `V⁰` with a gradient comes from the twist or from a writhe phase | holds |
| W4 (side record): the twist on block `l` is `q^{2l(l+1)}·1`, a vector-channel term of `l(l+1)` type, not `l·s` | recorded |

**Verdict (scope b, invariants: naturality and exactness).** The framing/writhe structure cannot carry
the vector half of the well, in any of its forms. The twist is natural, so it is constant on each spin
block and commutes with `D`. A radial writhe rate `w(r)` enters only together with the compensating
vector potential `A = −t∇w`, and the pair has zero field strength, so it is a gauge transformation, not
a well. This completes PR 14181's F1–F2 (static and constant framing) with the radial case. A vector
well needs a time component that is not the time derivative of any phase, i.e. an independent field.
The corpus defines none. N43 stays counted, and no corpus carrier for the vector half remains among
C1, C3 and F3.

## Try: the central U(1) (baryon-number) twist as the vector carrier

Owner, 2026-12-13 22:06Z: "try". Read as: build the missing vector field.
Preregistration (pushed before the run):
`computations/probes/n43_central_u1_vector/PREREGISTRATION.md`; probe and witness
beside it. Exact sympy over `Q(q^{1/2})`, no measured value.

**Literature and corpus first.** `coulomb-charge.md` ("What a Coulomb pair term
requires") already shows that a pair term needs the central `gl(1)` part of
`gl(2)`: the strand number `N`, with baryon number `B = N/3`. An ω-type vector
carrier is the same central generator coupled isoscalar. Serot–Walecka (ω couples
to the baryon current) is used only for the sign.

| claim | result |
|---|---|
| U1: `N` commutes with `U_q(sl2)` and `Γ`; on each `S_l` supertrace 0, trace ≠ 0 (vector channel, scalar part 0) | holds, `2l = 1, 2, 3` |
| U2: C-odd (`ev: V*⊗V → 𝟙` is equivariant only with `N_{V*} = -N_V`) | holds |
| U3: Hecke generator over the `sl2` R-matrix on `V_{1/2}⊗V_{1/2}` is the single scalar `q^{1/2}` (eigenvalues `q, -q^{-1}` against `q^{1/2}, -q^{-3/2}`) and equals the central twist `q^{N⊗N/2}` | holds |
| U4: on two 3-strand blocks the twist is `q^{9/2}` in every sector `(a, b)`: isoscalar, `κ = 0` | holds |
| U5: the twist on a braid word is `q^{w/2} = exp(t·w)`, `t = ½ ln q`, a writhe phase, covered by F3 (W2, `E = 0`) | holds |

Harness note: the first run reported U3 as failing because the probe paired the
R-matrix with the wrong coproduct (`Δ(E) = E⊗1 + K⊗E`). With the matching
coproduct `Δ(E) = E⊗K + 1⊗E`, `Δ(F) = F⊗1 + K⁻¹⊗F` the R-matrix commutes with the
action. The eigenvalues were the same in both runs.

**Result.** The corpus has a vector carrier of the right shape: central `gl(1)`,
C-odd, in the trace channel (`V·1`), and isoscalar, as the ω is. But the braid
and Hecke data realise it in only one way. The gap between the Hecke
normalisation and the `sl2` R-matrix is `q^{1/2}` per crossing, and that is the
writhe phase F3 already excludes. A real vector half therefore needs a new field
with its own coupling and radial profile. That is an added input, the same kind
as `g'` for the Coulomb term in `coulomb-charge.md`. Scope (a): this is about the
corpus as it stands. It does not say such a field cannot exist. N43 stays
counted.

**What would change this.** A corpus construction that gives `N` a spatially
varying time component without the matching spatial gradient (a non-exact `A_0`)
from something other than the braid word. Examples are a baryon-density source
on the Podleś sphere or a second gauge `gl(1)` in the brane data. Neither is
present in the blocks searched (`coulomb-charge`, `baryon-number-superselection`,
`photon`).

## Continue: the brane's own U(1)s

Owner, 22:16Z: "contue". The strand `gl(1)` has the right shape but is the
writhe phase. The other corpus sources of a `U(1)` are on the brane. This checks
which channel each one feeds. Preregistration:
`computations/probes/n43_brane_u1_channels/PREREGISTRATION.md` (pushed first);
probe and witness beside it.

H1–H3 are bookkeeping on weights the corpus already proves in Lean
(`PodlesSpinorModule.lean`: `torus_F`, `torus_spinor_plus/minus`,
`spinor_total_weight_zero`). The probe only reads off their channel parts. H4 is
new computation.

| claim | result |
|---|---|
| H1: the right (Hopf/Reeb) torus generator on `S = F1 ⊕ F(−1)` is `Γ`; vector part 0 | holds |
| H2: the total torus (orbital plus spin weight) acts trivially; vector and scalar parts both 0 | holds |
| H3: every character in the lattice spanned by those two weights has vector part 0. Only an added global phase `c` gives a vector part, and that part is `c` | holds |
| H4: the left `U_q(su2)` Casimir is a scalar on each `S_l` (trace channel, supertrace 0) and takes the same value on the dual `V_l*` (C-even), for `2l = 1, 2, 3` | holds |

**Result.** Every `U(1)` on the brane feeds either the scalar channel `Γ` or
nothing. The Hopf/monopole charge on the spinor bundles is `Γ` itself, which
fits the corpus fact that the Reeb derivation is the chirality grading. The
left Casimir does sit in the trace channel. But it is C-even, and it is a
function of the angular momentum `l` (a kinetic, centrifugal quantity), not the
time component of a field. It fails for the same reason C1 failed.

Together with the previous step, this covers every `U(1)` the corpus provides on
the spinor module:

| source | channel | C-odd | status |
|---|---|---|---|
| Hopf / Reeb torus | scalar (`Γ`) | — | not vector |
| total torus | none | — | trivial |
| left Casimir | vector | no | excluded (C-even) |
| strand `gl(1)` (baryon number) | vector | yes | only the writhe phase; F3 |

So the corpus as it stands has no identity-coupled, C-odd field with a non-exact
time component. The vector half of the N43 well needs a field the corpus does
not yet contain, with its own coupling. Scope (a), and N43 stays counted. Making
such a field, for example a gauge field for the strand `gl(1)` with a dynamical
time component, would be a new modelling choice and needs the owner's decision.
