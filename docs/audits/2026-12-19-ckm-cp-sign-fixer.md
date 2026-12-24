# What fixes the sign of the CKM CP phase on Bring's surface? (2026-12-19)

**Result (negative, scope (b) for the listed candidates).** Nothing inside the vacuum algebra, the
`S₅` action, the deck `q ↦ q⁻¹` or the deformation parameter fixes the sign of the CKM phase. Under
`VacuumMirrorCouplingPremise` (`conj:ckm-hodge-dual-coupling`) the sign enters through exactly one
field, `oriented_nonzero : 0 < r·c^u₁₂`: the orientation-reversed coupling satisfies every other
field and has the opposite Jarlskog plaquette. That field is a convention of the same kind as the
orientation bit `C` of Bring's surface. The only sign that is not a convention is the relative sign
`κ = sign(J_CKM)·sign(Y)` already named in the block; its value stays open.

Preregistration: [`computations/probes/ckm_cp_sign_fixer/PREREGISTRATION.md`](../../computations/probes/ckm_cp_sign_fixer/PREREGISTRATION.md)
(committed before the Lean). Lean: `QOU/StandardModel/CkmPhaseSignOrientationField.lean`,
lean-direct exit 0 with `-DautoImplicit=false -s 65536`, axioms `propext`, `Classical.choice`,
`Quot.sound`; no `sorry`, no `native_decide`.

## Literature first

- Dine, Leigh, MacIntire 1992 (`dine-leigh-macintire1992`) and Choi, Kaplan, Nelson 1993
  (`choi-kaplan-nelson1993`): when CP is a symmetry of the compactification geometry it cannot be
  broken explicitly; CP violation is spontaneous, the two CP-conjugate vacua are degenerate, and the
  sign of the phase is which vacuum is chosen.
- Novichkov, Penedo, Petcov, Titov 2019 (`novichkov-penedo-petcov-titov2019-gcp`): generalised CP
  acts on the modulus as `τ ↦ −τ̄`; a CP-fixed modulus conserves CP, and conjugate moduli give
  opposite phases.
- Chen et al. 2014 (`chen-fallbacher-mahanthappa-ratz-trautner2014`): `A₅` has a CP with real
  Clebsch–Gordan coefficients, so the finite group alone does not violate CP.

Bring's curve is defined over `ℚ`, so its complex conjugation `σ` is an antiholomorphic automorphism
commuting with `S₅`: the curve sits on the CP-fixed locus. The literature predicts the outcome below.

## Candidates (as preregistered)

| id | candidate | outcome | Lean |
|---|---|---|---|
| F1 | deck `q ↦ q⁻¹` (bit `χ`, N5) | blind: sees `r` only through `r²` | `pullback_multJ_eq`, `pullback_multJ_neg`; PR #15733 `deck_blind_to_orientation` |
| F2 | `S₅` (scalars on the multiplicity plane) | blind | `scalar_comm_multJ` |
| F3 | `0 < s ≠ 1` | blind (`-r² E_sᵀ`) | `pullback_multJ_eq` |
| F4 | Hodge star `J` | blind | `hodgeJ_comm_multJ` |
| F5 | real structure `σ` (bit `C`) | sends `rJ` to `−rJ`: it is the swap | `reflection_conj_multJ` |
| F6 | hypercharge orientation | flips with `σ`; fixes only `κ` | `hodge_image_coefficient_is_orientation` |
| F7 | field `oriented_nonzero` | fixes it, by convention | `reversed_coupling_data` |

`reversed_coupling_data`: if the premise holds for `X = rJ`, then `X' = σXσ = −rJ` with conjugated
up hops is holomorphic, carries `E_s` to a multiple of `E_sᵀ`, reproduces the up hops from the same
Clebsches, has `X'.e21·c^u₁₂ < 0`, and has the negated plaquette. The remaining fields do not mention
`X`. So `oriented_nonzero` is independent of the rest of the premise.

F6 in words: if `J v = λ w` then `λ·det(v, w) = |v|²`. Reading the coupling against an eigenbasis
`(v₊, v₋)` of `σ` (the copies `[2,1,1,1]^±`) gives the sign of `r` relative to the orientation of
that basis, which is the orientation of the surface. So the hypercharge sign and the CKM sign move
together, and only their product `κ` is orientation-independent.

Integer check (`plaquette_witness_int`): at the consistency point of
`vacuumMirrorCouplingPremise_consistent_int` (`w = (i, i)`, `z = (2, 3)`) the plaquette is `−96768`;
for the reversed data it is `+96768`. Note the sign at this point is negative although `a_u > 0`:
outside the hierarchical regime of `jarlskog_strict_max_at_orthogonal_complex_structure`
(`a_u² < 1`, `c_u = 0`) the sign also depends on the magnitudes, as the block says.

## What this changes and what it does not

- No block, number or row changes. `conj:ckm-hodge-dual-coupling` already states that the sign of
  CP violation is the orientation bit and that `κ` is open; this PR proves that the bit is not
  supplied by any of F1–F4 and that the premise's orientation field is where it enters.
- The ruling of 2026-12-18 (sign-bit ledger, one bit) records `C` as a convention (N37) and `χ` as
  the deck bit. This result puts the CKM sign on `C`, not on `χ`.
- Open, unchanged: the value of `κ`, which needs a map from isometries of Bring to maps of `τ(V)`
  (open step 1 of the block), and the magnitudes.

## Addendum: narrowing κ (preregistered in `PREREGISTRATION.md`, commit 308c7f6ca)

At the premise's hops (`X = rJ`, `w = (i r c^u₁₂ φ, i r c^u₂₃ φ)`, `z = (y^d₁₂ φ, y^d₂₃ φ)`) the
plaquette factors exactly, over any commutative ring (`plaquette_at_premise_hops`):

`J ∝ 8 D_u D_d · φ⁴ · r · G`, with `D_u = 1 + |w|²`, `D_d = 1 + |z|²` (both positive) and
`G = A·B − φ²·S`, `A = c^u₁₂ y^d₂₃ − c^u₂₃ y^d₁₂`, `B = y^d₁₂ y^d₂₃ − r² c^u₁₂ c^u₂₃`,
`S` an explicit polynomial in `r²`, the Clebsches and `φ²`.

- `G` is even in `r` (`kappaEvenFactor_even`). So `sign J_CKM = sign r · sign G`, and `sign G` does
  not move under the orientation reversal σ.
- At leading order `G = A·B` (`kappaEvenFactor_leading`): a sign of the Clebsch data alone.
- Integer check: at `r = 1, c^u = (1, 1), y^d = (2, 3), φ = 1`, `G = −288` and the plaquette is
  `8·3·14·(−288) = −96768`, matching `plaquette_witness_int`.

So the prediction holds: `κ = sign(r)·sign(Y) × sign(G)`. The first factor is orientation-free but
still needs the map from isometries of Bring to maps of `τ(V)`; the second is orientation-even
Clebsch data (at small `φ`, the signs of `A` and `B`). Fixing `κ` reduces to these two pieces.
What is not established here: the sign of `A` and `B` on Bring's Clebsches, and how large `φ` may be
before `φ²S` changes `sign G`.

The electroweak thread's pivotal twist `ζ = −1` (branch `claude/vev-pivotal-twist-2026-12-19`) is
orientation-even and deck-even, so the vev sign is independent of `κ`; the two are separate
invariants.

## Addendum 2: the signs of A and B on Bring's Clebsches (preregistered, commit 496fce2e1)

Reading (a choice): a hop is `⟨e_i, C(e_d) e_j⟩` for an `A₅`-equivariant `C : W → End W`, in a
unitary `C₅` eigenbasis, the same `C` in both sectors. The corpus fixes the lines, not the numbers.

1. `C` is unique up to a scalar: the multiplicity of `4` in `4 ⊗ 4` is 1 for `A₅`
   (`a5_four_in_four_tensor_four`, class sums from the standard table; the decomposition
   `4 ⊗ 4 = 1 + 3 + 3' + 4 + 5` is standard, e.g. \cite{ding-king-liu2019-a5-modular}). For `S₅`
   the multiplicity of `W = [2,1,1,1]` in `W ⊗ W` is 0 (`s5_W_not_in_W_tensor_W`): only the
   sign-twisted map exists, so `C` is `A₅`-equivariant and odd under odd permutations.
2. `C` is Bring's own cubic `Σ x_k³` (canonical model `Σx = Σx² = Σx³ = 0`). In the Fourier basis
   `e_q(k) = ω^{qk}/√5` the componentwise product is `e_a ∘ e_b = e_{a+b}/√5` (`fourier_mul`), so
   every allowed hop has the same size `1/√5`. With the positivity gauge, `y^d₁₂ = y^d₂₃`, and the
   up Clebsches are proportional to the down ones, `c^u = λ y^d`.
3. Then `A = 0` (`kappa_A_zero_of_proportional`) and `B = y²(1 − (λr)²)`, whose sign is that of
   `1 − (λr)²`. (The preregistration wrote `B > 0`; that holds only for `|λr| < 1`. It does not
   matter, because the whole plaquette vanishes.) At proportional Clebsches the plaquette is
   exactly `−16 λ φ⁶ r y₁₂² y₂₃² (y₁₂² − y₂₃²) D_d D_u F` (`plaquette_at_proportional_clebsches`),
   so on Bring's Clebsches `J_CKM = 0` for every `r` and `φ` (`plaquette_zero_on_bring_clebsches`).

Verdict, as preregistered: negative. The two premises (`ckm-three-plus-one-lines`,
`ckm-hodge-dual-coupling`) together with Bring's unique `A₅` Clebsch give no CP violation, so `κ`
is not defined on them. The Zariski-open non-vanishing that `ckm-hodge-dual-coupling` cites does
not contain Bring's point. A non-zero CKM phase needs a second ingredient: different Clebsches in
the two sectors (for example a different coupling line, or a second coupling beyond the cubic), or
hops that are not single Clebsch entries. Which one, if any, is open. No block or number changes in
this PR; whether to amend the block's "Zariski-open" sentence is an owner call.

## Addendum 3: what could break the equal hops (preregistered, commit 3d0b481db)

Literature first. In modular flavour models the Yukawas are modular forms, multiplets of a finite
modular group \cite{feruglio2017-modular-neutrinos}. For level 5 (`Γ₅ ≅ A₅`) the 11 weight-2 forms
are two triplets and a quintet, `3 + 3' + 5` \cite{novichkov-penedo-petcov-titov2019-modular-a5}:
no `4` at the lowest weight, so Bring's cubic is not a weight-2 Yukawa. The representation a
coupling carries depends on the weights of the fields, which can differ between the two sectors.

What the corpus already tells up from down:

| | difference | breaks equal hops? |
|---|---|---|
| U1 | hypercharge `s_u = 4`, `s_d = −2` (`heavy-quark-pendleton-ross-georgi-jarlskog`) | no: one scalar per sector |
| U2 | weak-doublet weight `q^{±1}` (`quark-word-mass-determinant`; up and down share the word) | no: one scalar per sector |
| U3 | Higgs versus conjugate Higgs (spurion charge `d` versus `−d`) | no: the `4` hops stay equal |
| U4 | the coupling's `A₅` representation (`4`, `5`, `3` or `3'`) | yes, when the `5`-content differs |

U1–U3 multiply a sector's hops by one number, so `c^u ∝ y^d` and `J = 0` by
`plaquette_zero_on_bring_clebsches`. For U4, the charge-`d` part of `W ⊗ W` is three-dimensional.
The hop pairs are `4 : (1, 1)`, `5 : (2, −1)` (orthogonal to the `4` in `Sym² W`,
`five_orthogonal_to_four`) and `3, 3' : (0, 1)` (antisymmetric, no `1 → 2` hop). These were checked
in exact arithmetic (in `Q(ζ₅)`) with character projectors in
`computations/probes/ckm_cp_sign_fixer/a5_charge_d_hops.py`. A coupling `4 + t·5` has hops
`(1 + 2t, 1 − t)`, and `A = 3 λ μ (t_u − t_d)` (`kappa_A_of_five_content`). The plaquette is
non-zero for up in `5` and down in `4`: `172368` and `−15458688` at two integer points
(`plaquette_five_vs_four_int`). Its sign depends on the magnitudes away from small hops.

Narrowing: the second ingredient must be a difference in `5`-content between the two sectors'
couplings (equivalently, in the modular reading, different representations from different
weights). Nothing in the corpus supplies it yet. At small hops the sign of `J` is then
`sign(r λ)·sign(t_u − t_d)·sign(B)`; `κ` follows once `t_u − t_d` is fixed.

## Addendum 4: modular weights on Bring (preregistered, commit 896ffe703; scope a)

**What the corpus has.**
- No block assigns a modular weight or level to any quark field.
- The only modular structure is the uniformisation: Bring is the compactification of
  `H / H₄(5)`, the level-5 congruence subgroup of the Hecke group `H₄ = (2, 4, ∞)`, with 24
  cusps at the face centres (`brings-realisations`, \cite{kattan2024}).
- Feruglio's `Γ₅ ≅ A₅` acts on `X(5)`, a different curve (genus 0, 12 cusps).

**What the modular structure on Bring offers.** The holomorphic Lefschetz formula (the
Chevalley–Weil method for modular forms, \cite{candelori2018-chevalley-weil}) was run exactly in
`computations/probes/ckm_cp_sign_fixer/bring_modular_forms_a5_content.py`, using the fixed-point
data of the `{5,4}` map. The class sums are in Lean (`s2_five_content` … `s4_three_content`).

| space | dimension | `A₅`-content |
|---|---|---|
| `S₂ = H^{1,0}` (weight-2 cusp forms) | 4 | `4` |
| `M₂` (weight-2 forms) | 27 | `1 + 2·3 + 2·3' + 4 + 2·5` |
| `S₄` (weight-4 cusp forms) | 33 | `3 + 3' + 3·4 + 3·5` |

The `S₂` row reproduces `H^{1,0} = W`, which calibrates the method.

**Narrowing.**
- The coupling the corpus uses, the cubic on `H^{1,0}`, is the weight-2 cusp part. It is pure `4`,
  so `t = 0`.
- A `5` is available from weight-2 Eisenstein series and from weight-4 cusp forms. So
  different modular weights in the two sectors are permitted by Bring's modular structure, and
  would give `t_u ≠ t_d`.
- Two things are not supplied:
  1. No weight is assigned to any field. Assigning one would be a new premise, which is out of
     scope here.
  2. The size of `t` is a ratio of form values at the modulus, which no symmetry fixes.

**Verdict:** permitted, not fixed.

## Owner questions

1. **Amend the "Zariski-open" sentence of `ckm-hodge-dual-coupling`?** The block says the
   non-vanishing of the Jarlskog invariant holds on a Zariski-open set. Addendum 2 shows Bring's
   own Clebsch lies outside it: with the premises as written, `J_CKM = 0` exactly.
   - Means: the sentence would add that on Bring's unique `A₅` Clebsch (the cubic) the invariant
     vanishes, and that a non-zero phase needs couplings with different `5`-content in the two
     sectors.
   - Costs: one sentence in one block, plus its `.ts` `uses`/`cites`.
   - Risks: none to numbers; it states a negative the Lean already proves.
   - Commits to: reading hops as single-Clebsch entries of the unique `A₅` coupling (the choice
     stated in addendum 2).
   - Default if unanswered: the block stays as it is, and this audit carries the result.
   - Recommendation (judgement): amend, so the block does not imply CP violation on Bring's point.

2. **Assign modular weights to the quark fields?** Addendum 4 shows that Bring's own modular
   structure (`H/H₄(5)`) allows the two sectors to carry different `5` content. Weight-2
   Eisenstein forms carry two `5`s, and weight-4 cusp forms carry three. That would make `A`, and
   so `J_CKM`, non-zero. No block gives the quarks modular weights, so this cannot happen without
   a new premise.
   - Means: a new premise (a definition or conjecture block) that gives the up and down Yukawas
     different modular weights on `H/H₄(5)`, in the Feruglio style. With equal weights, `A = 0`
     stays.
   - Costs: one new premise block plus a Lean carrier class. The sign of `t_u − t_d` then becomes
     a ratio of form values at the modulus, which is a new computation.
   - Risks: it adds a structure the corpus does not yet use. If the weights are picked to get a
     non-zero phase, that is selection against the target, so the weights would need a derived
     reason.
   - Commits to: reading the quark couplings as modular forms at a point of Bring's
     uniformisation, and to finding the modulus.
   - Default if unanswered: no weights. The CKM sign stays "permitted, not fixed", and the PR adds
     no premise.
   - Recommendation (judgement): leave it unassigned until the corpus gives a derived reason for
     the weights (for example, from the hypercharge or weak weight). Without one, the assignment
     would be a fit.
