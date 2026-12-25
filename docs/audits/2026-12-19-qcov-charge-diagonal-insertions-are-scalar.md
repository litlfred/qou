# Charge-only insertions cannot give the nucleon M-term (bean qou-qcov)

Date: 2026-12-19. Bean: `qou-qcov`. Lean: `QOU/BraidsAndKnots/ChargeDiagonalCovariantScalar.lean` (sorry-free, ring-level, library sweep green).

## Question

Bean `qou-qcov` asks for a braid-covariant electromagnetic insertion on the nucleon weight spaces whose
`M`-coefficient `b` is nonzero and derived. The commutant of the crossing action is `span{1, M}`
(`NucleonQEDCovariance.commutant_A_iff`). The all-pairs Coulomb insertion gives `b = 0`
(`E_QPair_Mcoeff_zero`), and the strand-labelled first-order class gives only the coloured writhe
(`CrossingCovariantQED`). The bean suggested trying non-pairwise operators, for example `μ̄(123)·Q₁Q₂Q₃`.

## Literature

In the constituent quark model the electromagnetic mass splitting has two parts (De Rújula, Georgi,
Glashow, Phys. Rev. D 12 (1975) 147): a Coulomb term `Σ QᵢQⱼ⟨1/rᵢⱼ⟩` and a magnetic term
`Σ QᵢQⱼ σᵢ·σⱼ / (mᵢmⱼ)`. Only the magnetic term separates the symmetric and mixed-symmetry spin-flavour
states; the Coulomb term is a symmetric function of the charges. The paper is not held in `library/`.

## Result (scope b)

1. For a covariant insertion `O = a • 1 + b • M`, the coefficient `b` equals the entry `O 1 2`,
   because the `(1,2)` entry of `M` is `1` and that of `1` is `0`. That entry is the amplitude that
   moves the odd flavour from position 3 to position 2. The Lean states this in an arbitrary ring,
   with scalars entering through a ring hom and the entry as an additive coordinate map
   (`Mcoeff_eq_offdiag`). The ring form keeps the file free of `Matrix`, which the strangler
   ratchets require of a new module.
2. Any insertion built only from the position charges `Q₁, Q₂, Q₃` (any polynomial in them: pairwise,
   `Q₁Q₂Q₃`, or any higher order) is diagonal in the position basis, so its `(1,2)` entry is `0`.
   With `commutant_A_iff` / `commutant_B_iff` it is the scalar `a • 1` on both weight spaces
   (`scalar_of_offdiag_zero`), and it contributes only `a · tr X` to every trace.

The invariant is that `M` has a nonzero off-diagonal entry. So the non-pairwise charge route is
closed for every body order, not only for the candidates tried so far. The `μ̄(123)·Q₁Q₂Q₃`
candidate is diagonal, so on its own it gives `b = 0`. The `μ̄` factor is a scalar attached to the
word. It does not change this.

## What remains open (scope a)

A nonzero `b` needs an insertion that moves flavour between positions. The magnetic term in the
literature does this through the spin operators `σᵢ·σⱼ`. The weight spaces here carry flavour only, so
the spin version is not in this model as stated. Two routes remain, and neither is derived:

- Put a spin factor on the strands, so that the weight space becomes a spin-flavour space, and use
  the magnetic term.
- Use a flavour-exchange operator from the `U_q(gl₂)` side of Schur–Weyl duality. Its Casimir commutes
  with the Hecke action and separates the `(3)` line from the `(2,1)` plane, so it has `b ≠ 0`. It is
  not an electromagnetic insertion, though, and the scale `c_em` is still underived.

The bean stays open.

## Spin route: preregistration (written 2026-12-19, before computing)

Owner card 15:17:57Z: "Open PR, then try spin route".

**Model.** Each strand carries flavour ⊗ spin, `V ⊗ S` with `V = S = C²`. The braiding is the
Deligne-product braiding `c_{V⊗S} = c_V ⊗ c_S`, so on the proton weight space (flavour `uud`, spin
`J_z = +1/2`, dimension 3 × 3 = 9) the crossings act as `A_i ⊗ A_i` (same 3 × 3 matrices on both
factors). The neutron uses the `B_i` matrices on flavour.

**Nucleon state.** At `q = 1` the totally symmetric part of this weight space is 2-dimensional
(Δ⁺ and p). At generic `q`: the common eigenvector of `A₁ ⊗ A₁`, `A₂ ⊗ A₂` with eigenvalue `q²`,
inside the sector where the spin Casimir picks `J = 1/2` (the spin projector `1 − P_(3)`).
Its spectral projector `P_ψ` lies in the commutant, so for any insertion `H` the covariant value is
`tr(P_ψ H)`, with no choice of expectation map.

**Insertions.** `H = Σ_{i<j} Q_iQ_j (2X_ij − 1)`, with `X_ij` the spin exchange taken two ways:
(i) the classical swap; (ii) the Hecke exchange, rescaled to `(q⁻¹ σ)` on adjacent pairs and
conjugated for the pair (1,3).

**What is tested, nothing tuned.**
(1) Does `P_ψ` exist and have rank 1 at generic `q`?
(2) At `q = 1`, does `tr(P_ψ H)` reproduce the classical De Rújula–Georgi–Glashow magnetic values for
p and n?
(3) At generic `q`, is the p − n magnetic splitting nonzero, and is it a rational function of `q`?

**What it cannot do.** The overall magnetic scale (`⟨1/(m_im_j r³)⟩` in DGG) is not supplied by this
model, so `c_em` stays open whatever the outcome.

## Spin route: result, stage 1 (negative for the product model; a model choice is needed)

Probe: `computations/qcov/qcov_spin_route_symmetric_dims_probe.py` (exact, sympy).

**Test (1) fails for the product braiding.** On the 9-dimensional proton weight space, the common
eigenspace of `A₁ ⊗ A₁`, `A₂ ⊗ A₂` at the symmetric eigenvalue has dimension **2 at `q = 1`** (Δ⁺ and
p, as in SU(6)) and **1 at generic `q`** (checked symbolically and at `q = 2`). The surviving vector is
Δ⁺ = trivial ⊗ trivial. So under the Deligne-product braiding there is **no spin-flavour symmetric
proton for `q ≠ 1`**: the proton is not a state of that model, and tests (2) and (3) cannot be run
there. A first draft of the probe gave values for p and n. Those came from a non-idempotent
projector (index offset in `N`) applied to Δ⁺, so they are discarded and not reported.

**The gl₄ Hecke model keeps both states.** If `V ⊗ S = C⁴` carries its own Hecke R-matrix
(U_q(gl₄)), the q-symmetric part of the same weight space has dimension 2 at generic `q`. But then
spin is not a quantum-group symmetry of the braiding. `C² ⊗ C²` sits in `gl₄` through the tensor
embedding `gl₂ ⊕ gl₂ → gl₄`, which has no Hopf counterpart for U_q. So there is no covariant
`J = 1/2` projector to separate p from Δ⁺. Any choice of one is a modelling input, not a
derivation.

**Status.** In this model the spin route needs a decision about how spin and flavour are braided
together. It goes back to the owner. Scope (a): this is the outcome of these two models only, and
it does not exclude a spin–flavour magnetic term.

## Spin route, stage 2: the gl₄ model, states picked by the insertion

Owner card 15:59Z: "gl4, insertion picks states". Probe:
`computations/qcov/qcov_spin_route_gl4_magnetic_probe.py` (exact, sympy). Preregistered tests (2) and
(3) above, now run in the gl₄ model.

**Method.** `H = Σ_{i<j} Q_iQ_j (2X_ij − 1)`, where `X_ij` is the spin swap, on the proton and neutron
weight spaces (spin two up, one down). The covariant part on the q-symmetric isotype is `e H e`, with
`e` the central idempotent of the trivial Hecke character (rank 2 on each weight space). The two
states are the eigenvectors of that 2 × 2 block. No input is added.

**Result.**

| | state 1 | state 2 |
|---|---|---|
| proton weight | `2(q² + 4q + 1 − √D)/(9(q² + 1))` | `2(q² + 4q + 1 + √D)/(9(q² + 1))` |
| neutron weight | `−1/3` | `(7q² + 4q + 7)/(9(q² + 1))` |

Here `D = 13q⁴ − 16q³ + 42q² − 16q + 13`.

- **Test (2) passes.** At `q = 1` the eigenvalues are `0, 4/3` (proton side) and `−1/3, 1` (neutron
  side). Those are exactly the classical De Rújula–Georgi–Glashow values `Σ QᵢQⱼ⟨σᵢ·σⱼ⟩` for Δ⁺, p,
  Δ⁰ and n. At `q = 1` the insertion does pick the spin states.
- **Test (3).** At generic `q` the p − n magnetic splitting is nonzero:
  `(7q² + 4q + 7)/(9(q² + 1)) − 2(q² + 4q + 1 + √D)/(9(q² + 1))`. It is algebraic in `q`, not
  rational, because the proton block has a square root. At the proton pin `q₀` it is ≈ −0.33213,
  against −1/3 at `q = 1`. The neutron Δ⁰ eigenvalue stays exactly `−1/3`.

**What this does and does not settle.**
- Derived, with no input: the shape of the covariant magnetic n − p term, and its `q`-dependence
  relative to the classical value.
- Not derived: the overall magnetic scale (`⟨1/(mᵢmⱼ r³)⟩` in DGG), so `c_em` stays open.
- The insertion uses the classical spin swap `X_ij`. A q-deformed exchange is another choice, and
  it was not tested here.
- The bean's `b` lives on the flavour-only weight space. Here the `M`-type term is realised through
  spin, so the flavour `b` is not computed in this model.
- No Lean yet. This is a probe result, labelled as one. The bean stays open.

## Spin route, stage 3: preregistration of the q-deformed spin exchange (written before computing)

Coordinator request at 16:07Z: next the q-deformed spin exchange, then Lean for the q = 1 values,
then the scale.

**Change from stage 2.** Same gl₄ model, same compression by `e`. The classical spin swap `X_ij` is
replaced by the spin-only Hecke exchange: the U_q(gl₂) R-matrix `σ^S` acting on the spin factors of
strands `i, j` (flavour untouched), rescaled to `q⁻¹σ^S` so that it tends to the swap at `q = 1`.
For the pair (1,3) it is `σ^S₂ σ^S₁ (σ^S₂)⁻¹`, which equals `(σ^S₁)⁻¹ σ^S₂ σ^S₁` by the braid relation,
so the choice is unique.

**Tests.** (a) At `q = 1` the values must reduce to the stage-2 values (0, 4/3; −1/3, 1).
(b) Is the 2 × 2 covariant block still diagonalisable with real eigenvalues at `q₀`? (c) Does n − p
move away from the stage-2 value, and by how much? Nothing is tuned. The scale stays open.

## Spin route, stage 3: result

Probe: `computations/qcov/qcov_spin_route_gl4_qexchange_probe.py`. It uses exact fractions at rational `q`
and mpmath at `q₀`. The same code with the classical swap reproduces stage 2 (n − p ≈ −0.332133 at
`q₀`), which is the cross-check.

| `q` | proton block: trace, det | neutron block: trace, det |
|---|---|---|
| 1 | 4/3, 0 | 2/3, −1/3 |
| 3/2 | 139640/140049, 4669568/167638653 | 44978/140049, −14125/75411 |
| 2 | 862/945, 376/11907 | 44/189, −1357/8505 |

- **(a) passes.** At `q = 1` the eigenvalues are 0 and 4/3 (proton side) and −1/3 and 1 (neutron
  side), the same as stage 2 and DGG.
- **(b) passes.** Both blocks have real eigenvalues at `q₀`: proton ≈ 0.0035472 and 1.2071399,
  neutron ≈ −0.3290912 and 0.8720423.
- **(c)** n − p on the branch that tends to the `J = 1/2` states is ≈ **−0.335098** at `q₀`, against
  −0.332133 with the classical swap and −1/3 at `q = 1`. So the deformation of the exchange moves
  it by about 0.9 %, in the opposite direction from the deformation of the braiding. Unlike in
  stage 2, the Δ⁰ value is no longer exactly −1/3 at generic `q`.

The two exchange choices (classical swap, Hecke exchange) give different numbers at `q₀`. Nothing in
the model picks one of them. Both stay recorded, and choosing between them by comparison with data
would be a fit. The scale is still open.

## Lean for the q = 1 values: ring-level route (card option 2, started while the card is open)

**Target, stated before writing.** Show in a bare ring that, on states fixed by the full exchange,
a spin-exchange insertion equals the same insertion with the flavour exchange in its place. This is
the mechanism that reduces the q = 1 magnetic values to charge arithmetic.

**Result.** `QOU/BraidsAndKnots/SymmetricExchangeTransfer.lean` (sorry-free, library sweep green, no
`Matrix`):
- `exchange_transfer`: `PS = PF * σ`, `σ e = e` ⟹ `e D PS e = e D PF e`.
- `magnetic_transfer`: the same for `2·PS − 1`.
- `exchange_transfer_scaled`: if `σ e = c e` for a central `c`, the scalar is carried through.

At generic `q` the hypothesis `PS = PF * σ` fails in the gl₄ model, which is why stages 2 and 3
move away from the classical values. The four numbers themselves stay probe-checked unless the
coordinate file is admitted.

## Scale preregistration (written before the scale probe exists)

Coordinator order 2026-12-19 16:07Z, third item: the scale `c_em`.

**Prior art in the corpus (literature and corpus first).**

- `computations/probes/np_em_unit_magnetic/` (2026-12-03, issue #11053) uses the standard QED contact
  term `H_M = −(2πα/3) Σ Q_aQ_b (σ_a·σ_b) δ³(r_ab)/(m_a m_b)`. Its operator is a premise, not derived.
  It proves the sign: the magnetic term raises `m_n − m_p`, opposite to Coulomb
  (`QOU/Nuclear/NucleonEMMagneticSign.lean`, `magnetic_opposes_coulomb`). Its magnitude arm is a
  labelled reading (Gaussian 0s density at the H-cell radius, strand mass `m_N/3`), and it gives
  `ΔE_M(n−p) ≈ +0.010112 MeV` at the classical factor `−1/3`.
- `docs/audits/2026-12-17-sm-wall4-cottingham-jm-hyperfine.md` keeps the intra-nucleon EM scale premise
  un-instantiated (`selected = "none"`), with owner default Option 1. The contact density waits on the
  string tension (bean `qou-1jqd`).

**Fixed before computing.**

- **S1 (structural, scope b).** `c_em = (2πα/3)·⟨δ⟩/m²` needs a contact density `⟨δ⟩` and a strand
  mass `m`. Neither is derived from CAL-1/2/3 in the corpus. So `c_em` is not derived here, and this
  stage does not claim to derive it. The bean stays open.
- **S2 (comparison column only, not wired).** Under the 2026-12-03 labelled reading, the magnetic
  energy is linear in the n − p charge-spin factor `f`: `ΔE_M = 0.010112·(f / (−1/3))` MeV. At `q₀` the
  classical-swap factor (stage 2) and the q-exchange factor (stage 3) give two values.
- **Prediction.** Both values lie within 1·10⁻⁴ MeV of the reading's 0.010112 MeV. The q-deformation
  is therefore about 1% of an arm that is itself about 1% of the 0.58–1.30 MeV literature band.
- **No choice is made against data.** Neither exchange is selected, no unit, shape or mass is changed,
  and no row is wired.

## Scale result

Probe: `computations/qcov/qcov_magnetic_scale_comparison_probe.py`. It uses exact Fractions and passes
4 of 4 checks.

- **S1 holds.** `c_em` is not derived. The contact density and the strand mass come from no CAL-1/2/3
  route in the corpus, so the scale half of bean `qou-qcov` stays open, behind `qou-1jqd`.
- **S2, comparison column only.** At `q₀` the n − p charge-spin factor is −0.332133481672 (classical
  swap) and −0.335097589155 (q-exchange). Under the 2026-12-03 labelled reading, these give
  `ΔE_M = +0.010075826606` MeV and `+0.010165747781` MeV. The reading's classical value is
  +0.01011222612 MeV.
- **The prediction holds.** Both values are within 1·10⁻⁴ MeV of the reading (−3.6·10⁻⁵ and
  +5.4·10⁻⁵ MeV). The sign is kept, so the magnetic term still opposes Coulomb.
- **What this means.** The q-deformation does not change the EM n − p picture. The magnetic arm stays
  about 0.01 MeV against a 0.58–1.30 MeV band, and the gap is in the Coulomb scale and the missing
  Cottingham pieces, not in the spin algebra. Nothing is wired, and neither exchange is selected.
