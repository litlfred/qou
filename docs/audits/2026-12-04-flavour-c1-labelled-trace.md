# Flavour C1 from the labelled (colour ⊠ weak) trace: research note (front G)

Dec 4 2026, thread "Research flavour C1 from the labelled trace". Gap source: red team
`docs/audits/2026-12-04-gg-derivation-chain-red-team.md` gap 2 (main c9dff2a8e). Builds on
`docs/audits/2026-12-04-gg-gap-flavour-c1.md` (C1 ⟺ ε = epsIso, the `[E,F]` insertion).
**Nothing wired. No content block changed. No measured value used.** Lean: §6.
Probe: `computations/probes/flavour/c1_labelled_trace_probe.py` (exact sympy, independent R-matrix; it reproduces
`tr_{W_p}(V³) = tr_{W_n}(V³) = −P(q)/q⁶` and `ε_n − ε_p = fV3` from the corpus).

## Answer in one paragraph

The labelled trace as it stands (N30, `LabelledMassTrace.lean`) **cannot** give C1: the proton
and the neutron carry the same labels `[quark, quark, quark]` and the same word `V³`, and the
weak factor is a categorical trace, so every labelled-trace value is equal on p and n. C1 does
come out of a labelled trace after **one refinement**: label the weak slot of each strand by its
Cartan weight line (`u` or `d`) instead of by the doublet `V`, i.e. restrict the weak factor along
`U_q(𝔥) ⊂ U_q(sl₂)`, keeping the pivotal element `K`. Then the pivotal trace of the `uud` sector
is `q·tr_{W_p}`, that of `udd` is `q⁻¹·tr_{W_n}`, the four sectors sum back to the N30 weak
factor (so `[2]³` is forced), and `ε_n − ε_p` is exactly the C1 functional. The colour factor
drops out of the difference (it is `1` on `V³` under N30, and equal for p and n under any
channel rule). The cost: two named inputs, and one of them touches `def:mass-identity`.

## 1. Negative: N30 as written is flavour-blind (provable, one line)

`labelledMass (F labels w) m_weak`, with `F` from `ColourSingletChannelRule` and `m_weak` the
weak quantum trace of the word. For p and n: same labels, same word `V³` (C2), so same value.
More generally, for **any** insertion `Z` in the image of `U_q(sl₂)` (central or not), the map
`M ↦ Tr_{V^⊗3}(K^{⊗3} Z M)` is a trace on `H₃` (because `M` commutes with `K^{⊗3}Z`, Jimbo
duality). Traces on `H₃` acting on `V^⊗3` are combinations `c₃·χ_(3) + c₂₁·χ_(2,1)`; they see
isotypic blocks, never weight vectors, so they cannot tell `uud` from `udd`. This is the
categorical form of the corpus's `photonPair_trace_n_eq_p`. **Front G's "proof that it cannot
come from it" holds for the unrefined labelled trace.**

## 2. What C1 actually is, intrinsically on the Hecke side (new)

`W_p` and `W_n` are both the q-permutation module `M^{(2,1)} ≅ M^{(1,2)}` (induced from the
parabolic `H₂ ⊗ H₁`), whose character is `χ_(3) + χ_(2,1)` (Kostka numbers 1, 1). So

  `ε_n(M) − ε_p(M) = (q⁻¹ − q)·χ_{M^{(2,1)}}(M) / [2]³ = −h·(χ_(3) + χ_(2,1))(M) / [2]³`.

As a trace on `H₃` it has block weights `(−h, −h)/[2]³`; the Markov trace (mass channel) has
`([4], [2])/[2]³`. Checked on `V³`: `χ_(3)(V³) = 1`,
`χ_(2,1)(V³) = −(q⁴ − q² + 1)(q⁸ − 2q⁶ − 2q² + 1)/q⁶`. All flavour content is the single
scalar `q⁻¹ − q`, the difference of the `K`-weights of the compositions `(1,2)` and `(2,1)`.

## 3. Positive: C1 from the Cartan-refined labelled trace

Refine the weak label `V = L_u ⊕ L_d` (weight lines, `K = q` on `u`, `q⁻¹` on `d`). `V³`
commutes with `K^{⊗3}`, so it restricts to each refined sector. Define
`m^lab(N) := F_colour · Tr_{sector N}(K^{⊗3} M_N) / [2]³`. Then:

* sectors `uuu, uud, udd, ddd` sum to the N30 weak factor (Markov trace at `z_D`), so the
  normalisation `[2]³` is the unrefined label's quantum dimension, not a new choice;
* `m^lab(p) = F·ε_p(V³)`, `m^lab(n) = F·ε_n(V³)`, with `F = 1` (proved,
  `proton_colour_factor_one`; same word for n);
* `m^lab(n) − m^lab(p) = fV3(q)`: **C1 holds for ε := m^lab(n) − m^lab(p)**, exactly.

The same functional is `−Tr(K^{⊗3}·2T₃·P_N·M)/[2]³` with `P_N` the projector on the nucleon
charge sector `|T₃| = ½` (checked), so this reading and the `[E,F]` reading of the earlier
audit are one functional.

**Named inputs this needs (none adopted):**
1. **Cartan refinement of weak labels** (flavour = weight line). This is the "assumed u/d
   doublet" of red-team report D-9, now stated as a functor (restriction to `U_q(𝔥)`), not
   as a doublet postulate. Braiding does not restrict to the torus category; only the
   endomorphism `M` does, which is all the trace needs.
2. **Decay functional = difference of labelled masses**, `ε = m^lab(n) − m^lab(p)`. This
   extends `def:mass-identity` to refined sectors. **Core definition: needs Carl's own tap.**

## 4. Two scope-(b) negatives found on the way

* **The full derivative trace is not C1.** Inserting `2T₃` (the `q∂_q` of the weak pivotal
  weight, the natural partner of `U = −q∂_q log m`) on the whole of `V^⊗3` includes the
  `uuu`/`ddd` (Δ⁺⁺/Δ⁻) sectors and differs from C1 on `V³` by
  `3(q² − 1)(q⁴ + q² + 1)/(q² + 1)³ ≠ 0` for `q ≠ ±1`. Invariant: the `χ_(3)` block weight
  (`3q³ + q − q⁻¹ − 3q⁻³` versus `h`). The nucleon-sector projection is genuinely an input.
* **Colour cannot rescale C1 differentially.** Any colour factor multiplies p and n by the
  same scalar (same word, same colour labels). So colour cannot be where a p/n asymmetry
  lives. Under N30 it is `1`; a full-channel colour rule would rescale `Q_β` as a whole,
  which would be a new choice and is not proposed here.

## 5. The sign, made visible (relevant to the n–p sign thread)

Under input 2, the sign of `m_n − m_p` is the sign of `fV3(q)`, which is negative on
`1 < q ≤ 23/20` with the corpus orientation (`u` carries `K = q`, the highest-weight
convention). `fV3` is bar-odd (`fV3_bar_odd`) and the orientation swap `u ↔ d` is the same
flip. So in this reading the orientation of the weak doublet (equivalently the chart
`q > 1` versus `q < 1`) **is** the sign of the n–p splitting. The scored `|ε|` hides this.
It is a sign bit to record, not adopt (compare the χ/C bits of qou-pm7s); I did not pick it
against data.

## 6. Lean (owner card "Lean the 3 results, adopt nothing", Dec 4 2026)

`folio/quantum-observable-universe/lean/QOU/Nuclear/FlavourC1LabelledTrace.lean`, over a
**commutative ring** with `q` a unit (`qi = q⁻¹`, `q * qi = 1`; `d` for `[2]⁻³`), so it adds no
base-ring crossing (`scripts/strangler-ratchet-diff.py` clean). The matrices are the corpus
weight-space matrices entry for entry with `q⁻¹` written `qi`. No `instance`, no `sorry`, no
axiom, no `ℝ`, no `field_simp`, no measured value. Polynomial identities use
`linear_combination c * hq` with sympy Gröbner certificates.

| § | Declaration | Statement |
|---|---|---|
| 1 | `intertwine_V3`, `isUnit_det_Pint` | `P·V³|_{W_p} = V³|_{W_n}·P`; `det P = −qi²(1 + qi²)` |
| 1 | `similarityInvariant_V3_p_eq_n`, `similarityInvariant_word_p_eq_n` | Every conjugation-invariant functional is equal on `W_p`, `W_n`, on `V³` and on every word in `σ₁, σ₂⁻¹` |
| 1 | `colourFactor_p_eq_n`, `labelledMass_p_eq_n` | Any labelled mass `F·Φ` is equal on p and n |
| 2 | `V3A_trivVec`, `chi21_V3_eq`, `trace_V3B_eq_V3A`, `epsFlavourV3_eq_blocks` | `(1, q, q²)` is fixed by `V`; `q⁶χ₂₁ = −(q⁴−q²+1)(q⁸−2q⁶−2q²+1)`; `ε_n − ε_p = −h(1 + χ₂₁)d` |
| 3 | `refined_sectors_identity_sum` | `(q³ + 3q + 3qi + qi³)d = 1` when `d[2]³ = 1` |
| 3 | `refinedDecay_eq_C1`, `refinedDecay_V3_with_colour` | Refined labelled `n − p` satisfies the C1 equation for every pair; with colour factor `1` on the Borromean word it is the C1 value on `V³` |
| 4 | `full_derivative_minus_C1`, `full_derivative_ne_C1` | Full `2T₃` insertion minus C1 is `−3(q³ − qi³)d`, non-zero when that is |
| 5 | `CartanRefinedLabelledDecay` (class, no instance) | Named choice: decay functional = refined labelled mass(n) − mass(p) |
| 5 | `cartanRefined_eq_colour_C1`, `cartanRefined_C1` | Under the class, `ε = F·C1`; with `F = 1` exactly C1 |
| 5 | `refined_equal_blocks` | Any Cartan-refined functional on `V³` is `(c_n·qi − c_p·q)(χ₍₃₎ + χ₍₂,₁₎)`: equal block weights |
| 6 | `VA_cubic`, `VB_cubic` | On both weight spaces `V` satisfies `(V − 1)(V² − tV + 1) = 0`, `t = −1 − h²` |
| 6 | `trace_VA_pow`, `trace_VB_pow`, `V3A_eq_pow` | `tr_{W_p}(V^k) = tr_{W_n}(V^k) = 1 + C_k(t)` for every `k` (`C₀ = 2`, `C₁ = t`, Chebyshev recursion) |

Verification: `lean -DautoImplicit=false -s 65536` exits 0 on the restored cache (cone built
with `scripts/lean-direct-cone.sh`); `#print axioms` on thirteen main declarations gives
`[propext, Classical.choice, Quot.sound]`.

### Why the vertex is `[E,F]` (§5)

The earlier audit left open why C1 puts equal coefficients on the two isotypic blocks of `H₃`
(an `FE` insertion gives `[3]` and `0`). Answer: every functional built from Cartan-refined
sector traces has equal block weights on `V³`, whatever its sector coefficients, because both
nucleon sectors are the q-permutation module `M^{(2,1)}`. The coefficients come from labels,
which are p/n-blind, so the functional is `F·C1`. Within span`{EF, FE}`, the only Cartan
element (up to scale) is `EF − FE = [E,F]`. So the `[E,F]` shape is forced by "the insertion is
Cartan". What stays underived is input (ii): that the decay functional is a difference of masses.

### C2 transport (§6)

The reading-3 selection (`frobeniusSelected_all_eq_borromean`, all `k`) reads only the sign of
`χ_std(V^k)`, the trace of `V^k` in a 2-dimensional block where `V` has trace `t = −1 − h²` and
determinant `1`. On both weight spaces `tr V^k = 1 + C_k(t)` for every `k`, with `C_k` that
character. So the feasibility predicate transports to `1 ≤ tr_{W_p}(V^k)` (equivalently
`tr_{W_n}`) with no bound on `k`, and the selected element on each weight space is `V³ = VA³`,
`VB³`. This removes the `k ≤ 10` transport step named in `NucleonElementsAreGammaGammaBase`'s
docstring. What C2 still asserts is the reading itself, that the nucleon element is the selected
word (reading 3, ruled). C3 (`E₀`) is untouched here.

### C3 (`E₀`): what the refined reading says

Input (ii) reads the decay functional as a difference of refined sector masses. With one mass
unit `S` for both channels, the proton's refined mass would be `S·ε_p(V³)`, the `uud` piece of
the Markov trace, while `def:mass-identity` and the `q₀` proton pin use the whole trace
`S·tr_M(V³)` (the four sectors sum to it, §3). So (ii) cannot share the mass channel's unit
without moving the proton pin. The n−p difference needs its own unit, and that is exactly C3.
The refined reading therefore does not remove C3. It sharpens it: `E₀` is the unit of the
sector-resolved channel, distinct from the whole-trace mass unit (the corpus records the
latter as 945.76 MeV per unit trace, `DecayConjectures` docstring). No value is compared to
data here.

## 7. Status for front G

* Closed in the negative for the unrefined labelled trace (§1, Lean).
* Reduced to two named inputs for the refined one (§3, Lean). Input (ii) extends
  `def:mass-identity` and needs the owner's own card before anything is wired.
* The content block `neutron-qvalue-symbolic.md` is not edited (restatements need the
  owner's card). Proposed wording if wanted: "C1 holds for the Cartan-refined labelled trace;
  the unrefined labelled trace is flavour-blind."

## 8. Four, six or eight observables (owner questions, Dec 4 2026, 23:43–23:44Z)

Lean: `QOU/Nuclear/NucleonPositionSplit.lean` (CommRing, no sorry or axiom).

* **4 weight sectors** (uuu, uud, udd, ddd) are traces, so they see only the two `H₃` blocks:
  two independent numbers per word, and p, n are equal.
* **6 position-resolved nucleon states** (uud, udu, duu | udd, dud, ddu: the flavour of the odd
  quark × its position) are the diagonal entries of `V³` in the tensor basis. They are torus-invariant,
  not `H₃`-invariant, and they **do** separate p from n position by position:
  `q⁶(n − p) = (q² − 1)⁴·(1, −(q⁴ + 1), q⁴)` for the odd quark at positions 1, 2, 3, summing to
  zero (`posDiff₁..₃`, `posDiff_sum_zero`). The sum-to-zero is exactly why the sector traces are
  flavour-blind. They add 2 new independent numbers on `V³`.
* **8 basis states** add uuu and ddd (Δ⁺⁺, Δ⁻), on which every γγ word acts by `1`
  (`deltaSector_V_pow`): nothing new on γγ words.
* The bar involution `q ↔ q⁻¹` reverses positions (uud ↔ duu, udd ↔ ddu; udu and dud fixed).

Diagonal entries at the proton pin are basis-dependent observables. Whether a physical observable
reads them (for example a position-dependent charge insertion such as the corpus `Q12`/`Q23`
matter term) is a modelling choice. It is not adopted here.

## 9. Applied: sector mass beside the mass identity (owner card, 2026-12-04 23:43:03Z)

Owner tap *"Add sector mass beside it"* (card cmsg_01CLiYvjTLE97k3bqmy2GDQMVVqLJfTQDbT1k9gQL59oUk).

* New block `def:sector-labelled-mass` (mass-endomorphism chapter, beside `def:mass-identity` and
  `def:labelled-mass-trace`). `def:mass-identity` is unchanged; the four sectors sum to it.
* Named choice **N33** (N31 and N32 are taken by open PR #11489): decay functional =
  `udd` sector mass − `uud` sector mass. Admitted to the named-choices ratchet on this card.
* Lean: `DecayConjectures.sectorDecayFunctional`, `sectorDecay_isWeightTrace` (C1 derived),
  `isWeightTrace_of_cartanRefined`. No new Field crossing (existing section binder); the
  dependents rebuild (`BetaDecayConjectureAudit` cone: 44 modules ok).
* Labels: Q_β row role "conditional on C2–C3; C1 = N33 sector-mass difference (theorem)";
  conditional-cell status and the m_n / Δ_pn inherit notes updated. **No number moves**
  (witness rows compared before/after: values identical). Q_β keeps `|·|`.
* Wording: `def:decay-functional-weight-trace` (mass-difference reading), `conj:decay-energy-scale`
  and `neutron-qvalue-symbolic` no longer call C1 open.
* Not "derived" outright: Q_β, m_n and Δ_pn remain conditional on C2 (reading 3) and C3 (E₀).

## 10. The Q_β gap at q = 1 under the sector reading (Dec 5, E₀ lead from PR #11668)

Question: now that sector mass (N33) is in place, does the sector-difference readout change the
q = 1 value Q_β/m_e = 3/4?

* **No.** On V³ the sector difference is the same rational function of q as ε_flavour(V³)
  (`sectorDecay_isWeightTrace` + `FlavourWeightSplit.epsFlavour_V3_eq`), so under U-1 the value
  at q = 1 is 2·P(1)/8 in modulus, which is 3/4, at every jet order.
* **What it adds** (`QOU/Nuclear/SectorMassClassicalLimit.lean`, sorry-free, any comm ring):
  at q = 1 both nucleon weight spaces give tr V³ = 3 (`trace_V3A_one`, `trace_V3B_one`); the four
  sector masses are the binomial row (1, 3, 3, 1)·d, summing to 1 with d = 1/8
  (`sectorMass_at_one_sum`). Per-sector units with simple poles are regular in the difference only
  if their residues are equal (`residues_equal`, needs 3d a unit); a shared unit is consistent
  (`residue_zero_of_equal`).
* **What it does not fix:** the shared residue g(1) itself. C2 (reading 3) and C3 (E₀ is the unit of
  the sector channel, not the whole-trace pin) put no further constraint on it. The ratio of the
  whole trace to the proton sector at q = 1 is 8/3; it is recorded and used for nothing. The ×2.04 of
  PR #11668 therefore stays in the reading D1 / C2–C3 or in g(1) (a U-1 change, owner's tap). No
  factor was chosen by its miss.

## 11. The weak-current-inserted trace (Dec 5, a reading, not adopted)

`QOU/Nuclear/WeakCurrentInsertedTrace.lean` (any comm ring, sorry-free) and the exact probe
`computations/probes/flavour/weak_current_inserted_trace_probe.py`.

* The weak-current loops are Δ(E)Δ(F) on W_p (p → n → p) and Δ(F)Δ(E) on W_n (n → p → n). Here Δ is the
  coproduct iterated to three strands, and the probe checks that it commutes with both braid generators.
  In the V3A / V3B basis both loops are the same matrix J = 1 + w wᵀ with w = (q⁻¹, 1, q). Its block
  weights are [2]² on the χ₍₃₎ line (`J_w`) and 1 on the complement (`J_perp`).
* Inserting J into the trace gives tr(J V³) = tr V³ + [3] on both weight spaces. So the
  current-inserted functional is C1 + (q⁻¹ − q)[3]/[2]³, which equals −h([2]² + χ₍₂,₁₎(V³))/[2]³
  (`currentDecay_blocks`). These are not C1's equal weights (1, 1). The functional lies outside
  `classicalNum_le_C1` (PR 11677), because [2]² > 1 is not a projector weight.
* At q = 1 the block sum is 6 against C1's 3 (`classical_ratio`). So in any common unit the classical
  value is exactly twice C1's: Q_β/m_e = 3/2 under U-1, instead of 3/4.
* For comparison only: at q₀ the ratio to C1 is 2.0165. Q_β would then be 0.7055 MeV, against the
  canonical 0.3499 MeV and the measured 0.78233 MeV. This number did not choose anything.
* Caveat: Q_β is an energy, and the sector-mass difference (N33) is the energy reading. A current loop
  is shaped like a squared matrix element, which in the standard theory governs the rate (τ_n, g_A),
  not the Q-value. So this reading needs its own structural justification before it could replace C1.
  Replacing C1 is a core-definition change and needs the owner's own tap.
* The other loop order (FE on W_p, EF on W_n) runs through the Δ sectors uuu and ddd rather than the
  n↔p channel. It is recorded in the probe (classical ratio 1) and not used.
* **Rate test (structural, no numbers).** The loop's excess over C1 on the χ₍₃₎ line is w·w = [3], and its
  eigenvalue there is [2]² = 1 + [3]. So the loop's depletion ratio on that line is (J − 1)/J = [3]/[2]². The
  corpus already derives this same q-factor for the axial coupling:
  g_A⁽⁰⁾(q) = (5/3)·[3]/[2]² (`WeakDecayKMSPassivityAndCouplings.gAZero_eq_five_thirds_qThree_div_qTwo_sq`,
  classical value 5/4). The current loop therefore carries the g_A structure. That is a structural reason to
  read it on the rate side (g_A, τ_n) rather than as Q_β, which agrees with the caveat above. Lean
  `axial_depletion_from_loop` proves the cleared identity 3⟨p↑|A|p↑⟩(λ − 1) = 5⟨p↑|p↑⟩(w·w), where λ is
  the loop eigenvalue on χ₍₃₎ and w·w its excess. That is g_A⁽⁰⁾ = (5/3)(1 − λ⁻¹) read off the loop's own data.
  The q-structure of g_A⁽⁰⁾ is the current loop. The 5/3 still comes from the spin-flavour charge, not from
  the loop. Card outcome (coordinator, standing rule): "Record it, test it on the rate"; C1 is not replaced
  and nothing is wired.

## 12. Everything in Lean, and 5/3 as a (2,1)-block eigenweight (Dec 5, Carl: "lean prove all of your assertions… find that 5/3… an eigen weight… one of the blocks")

`QOU/Nuclear/AxialBlockEigenweight.lean` (CommRing; the q = 1 values over ℚ; sorry-free, standard axioms).

* **The probe facts of §11 are now in Lean.** The coproducts Δ²E and Δ²F are defined on (C²)^⊗3.
  - Their weight-space blocks are one matrix N = !![q⁻¹,1,0;1,0,1;0,1,q] (`E_block`, `F_block`).
  - N intertwines both braid generators between W_p and W_n (`N_intertwines_*`), and J = N² (`J_eq_N_sq`).
  - The other loop order runs through uuu and ddd and gives J − 1 on both spaces (`FE_on_Wp`, `E_dn_block`,
    `F_dn_block`). Its functional is exactly the extra term (q⁻¹ − q)[3]/[2]³, and its classical ratio
    to C1 is 1 (`otherOrder_eq`, `otherOrder_classical`).
* **5/3.** The χ₍₃₎ line of W_p is w, and P' = [3]·1 − wwᵀ is [3] times the (2,1)-block projector
  (`Pp_sq`, `Pp_w`). Compress the one-strand spin σ_z^(i) to the (2,1) block.
  - It satisfies M'_i² = [3]([3]+a_i)M'_i − a_i[3]²P' (`Mquad1..3`), so its eigenweights on the block
    are 1 and μ_i = a_i/[3], with Σμ_i = −1 (`a_sum`).
  - At q = 1 every μ_i is −1/3 (`eigenweights_one`).
  - ½Σ_i tr(M_i²) = 3 − 4/[3] (`sum_trace_Msq`), which at q = 1 is ½·3·(1 + 1/9) = **5/3**
    (`axial_eigenweight_one`). This equals the corpus SU(6) value (`eq_spinFlavour_value`).
* **Why that block sum is g_A** (stated, not in Lean): the SU(6) proton is the S₃-invariant
  pairing of the spin and isospin (2,1) multiplicity spaces, and σ_z^(i) and τ₃^(i) compress to the
  same M_i on each. So ⟨Σσ_zτ₃⟩ = ½Σ tr(M_i²).
* The q-deformation 3 − 4/[3] is not the corpus g_A⁽⁰⁾ = (5/3)(1 − [2]⁻²). It is recorded and not adopted.

## 13. The Q-value functional must not carry the current insertion (Dec 5, request from the Q_β ladder thread, PR 11731)

`QOU/Nuclear/QValueNoCurrentInsertion.lean` (CommRing, sorry-free, standard axioms). **Status: derived,
conditional on the adopted N33 and def:mass-identity.**

* The loop J commutes with both braid generators on both weight spaces (`J_comm_Ap1`, `J_comm_Ap2Inv`,
  `J_comm_Bn1`, `J_comm_Bn2Inv`). So inserting it only re-weights the H₃ blocks, by ([2]², 1).
* A Q-value is a mass difference, and under N33 a mass is a sector of the Markov trace. The sectors of
  the identity sum to 1 (`refined_sectors_identity_sum`). On the identity, the inserted proton-sector
  functional gives q(3 + [3])d, against the sector mass 3qd (`inserted_identity`, `sector_identity`).
  So it is not a sector mass whenever q[3]d is a unit (`inserted_not_sector_mass`,
  `inserted_ne_sector_mass`).
* Hence the Q-value functional is `refinedDecay` = C1, and it differs from the inserted one by exactly
  (q⁻¹ − q)[3]d (`qvalue_functional_is_C1`). The loop is bilinear in the transition block N (J = N²) and
  carries g_A's depletion [3]/[2]², which puts it on the rate side.
* Consequence for the Q_β gap: the element (C1 against current insertion) is not where the classical
  factor lives. g(1) and U-1 are untouched, nothing is wired, and nothing was chosen by fit.
