# Hypercharge bit follow-on: one orientation bit for sign Y and sign J_CKM; Check A premises (qou-n24q)

Date 2026-12-18. Bean `qou-n24q` (hypercharge bit), chirality bit `qou-h0zz`. Inputs: gap map
`docs/audits/2026-12-04-electroweak-gap-map.md` §2, §5; sibling S7's PR #15589 (CKM CP row of
`docs/audits/2026-12-04-one-ordering-sign-bits.md`); PR #15461 (R9, `conj:ckm-hodge-dual-coupling`,
bean `qou-jyhx`). Branch `claude/hypercharge-bit-followon-2026-12-18`, no PR.

Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/HyperchargeCkmOneOrientationBit.lean`
(new file, Mathlib + corpus imports, no `sorry`, no axiom, no instance). No content block, register
row, number or `q₀` is changed. **No sign is adopted.**

## Short answer

1. **One bit, yes; one *relative sign*, no.** On the Hodge-dual route, sign(Y) and sign(J_CKM)
   are both rows of character C, so they flip together: sign(J) = κ · sign(Y) with κ independent
   of (χ, C) (`signJ_eq_kappa_mul_signY`, `pair_takes_two_values`). So the SM has one orientation
   bit (C) for both, conditional on `conj:ckm-hodge-dual-coupling`. But **κ is not a universal
   constant**. It is the sign of the Jarlskog plaquette at the reference orientation, a polynomial
   in the coupling magnitudes of indefinite sign on the positive orthant (preregistered probe
   P-n24q-1, `hodge_shape_plaquette_signs`). So "relative sign derived" in PR #15589 should read
   "κ is C-invariant (not a bit)". Its value is fixed only once the magnitudes (`r`, the Clebsch
   ratio) are, and no measured value may supply it.
2. **Check A.** (N) the untwisted neutrino **is derived** from `def:neutrino-knot`'s data by
   Călugăreanu's formula, under the twist reading of charge. (H) hydrogen neutrality is **not**
   derivable from `def:antiparticle`. It is the choice of one common matter orientation for quarks
   and leptons, and the CP image preserves both choices. On the `5̄ ⊕ Λ²5` pattern (H) follows
   from (N) and the 2026-12-05 isospin dictionary, which gives both fields of the carrier
   conditionally. No instance is written.
3. **Bits left:** χ (time), C (common to Y, J_CKM, γ, Stokes ±i and the Bring orientation), and
   κ (not an orientation bit; a sign of coupling data). The Witt row χ·C follows from χ and C.

## Literature first

- **CP as orientation reversal of the internal space (closest prior art for "one bit").**
  Dine, Leigh, MacIntire, *Of CP and other gauge symmetries in string theory*, PRL 69 (1992) 2030,
  hep-th/9205011; Choi, Kaplan, Nelson, *Is CP a gauge symmetry?*, Nucl. Phys. B 391 (1993) 515.
  In both, CP is a discrete gauge symmetry combining spacetime parity with an orientation-reversing
  (antiholomorphic) map of the compact space. Physical CP violation is spontaneous, a modulus off
  the fixed locus. Candelas, Horowitz, Strominger, Witten, Nucl. Phys. B 258 (1985) 46: the sign
  of the Calabi–Yau index decides whether 27s or 27̄s are the chiral generations. So **chirality
  (hence the sign of Y) and the CP phase are both read from the orientation of one complex
  manifold**. That is exactly the "one bit C for Y and J" structure here. The new part is only
  the Bring/Hodge-J realisation.
- **Modular / finite-group generalised CP.** Novichkov, Penedo, Petcov, Titov, *Generalised CP
  symmetry in modular-invariant models of flavour*, JHEP 07 (2019) 165, arXiv:1905.11970. CP acts
  as `τ ↦ −τ̄` (orientation reversal of the modular curve), and CP violation needs `τ` off the
  CP-fixed locus. Baur, Nilles, Trautner, Vaudrevange, PLB 795 (2019) 7, arXiv:1901.03251: CP as
  an orientation-reversing outer automorphism of the modular group. Holthausen, Lindner, Schmidt,
  JHEP 04 (2013) 122, arXiv:1211.6953 and Chen et al. 2014 (already cited in #15461): consistency
  conditions for generalised CP with a flavour group. These say that **the sign of J at a fixed
  orientation is set by where the moduli or couplings sit, not by the orientation**, which is
  the literature form of result §3 (κ depends on magnitudes).
- **Jarlskog invariant and its rephasing-invariant sign.** Jarlskog, PRL 55 (1985) 1039;
  Bernabéu, Branco, Gronau, PLB 169 (1986) 243 (CP violation ⟺ `det[H_u, H_d] ≠ 0`). Branco,
  Lavoura, Silva, *CP Violation* (OUP 1999), Ch. 13: J is odd under CP, i.e. under the exchange
  of what is called matter and antimatter.
- **Charge quantisation and hydrogen neutrality.** Geng–Marshak 1989; Babu–Mohapatra 1989;
  Foot–Joshi–Lew–Volkas 1990 (already cited in `TwistChargeAnomalyReduction`); review: Foot, Lew,
  Volkas, *Electric charge quantization*, J. Phys. G 19 (1993) 361, hep-ph/9209259. This review
  treats hydrogen neutrality as the content of the `SU(2)²U(1)` condition once `Q_ν = 0`, the
  same as `anomalyFree_of_neutrino_iff_hydrogen`.
- **Twist charge.** Bilson-Thompson, hep-ph/0503213; Bilson-Thompson, Markopoulou, Smolin,
  CQG 24 (2007) 3975, hep-th/0603022 (in corpus as `bilsonthompson2007`): the neutrino is the
  untwisted state. C negates twists, and P mirrors crossings.
- **Self-linking.** Călugăreanu, Czech. Math. J. 11 (1961) 588; White, Amer. J. Math. 91 (1969)
  693; Fuller, PNAS 68 (1971) 815: `Lk = Tw + Wr`.

Prior art to add to `references.bib` / `folio/references/` (none of them is in the corpus yet,
checked by grep): Dine–Leigh–MacIntire 1992; Choi–Kaplan–Nelson 1993; Candelas–Horowitz–
Strominger–Witten 1985; Novichkov–Penedo–Petcov–Titov 2019 (generalised CP, 1905.11970; the corpus
has only their modular-A5 paper 1812.02158); Baur–Nilles–Trautner–Vaudrevange 2019;
Holthausen–Lindner–Schmidt 2013; Bernabéu–Branco–Gronau 1986; Foot–Lew–Volkas 1993; White 1969;
Fuller 1971. Metadata of 1905.11970, hep-th/9205011, 1901.03251 and hep-ph/9209259 was checked by
web search today. The others are from memory and need a check before ingest.

## 1. One orientation bit for Y and J_CKM (Lean §1–§2)

| Theorem | Content |
|---|---|
| `product_invariant` | two C-rows: sJ·sY is the same at all four (χ, C) |
| `signJ_eq_kappa_mul_signY`, `signY_eq_kappa_mul_signJ` | sJ = κ·sY and sY = κ·sJ, κ = sJ(1,1)·sY(1,1) |
| `same_fibres` | sY p = sY p′ ⟺ sJ p = sJ p′ |
| `pair_takes_two_values` | (sY, sJ) takes 2 values, not 4 |
| `two_bits_remain` | with a χ-row (GMO ε) the readout (sε, sY) is injective: two bits overall |
| `jarlskog_conj_odd` | unconditional: conjugating all four Cayley steps negates `jarlskogPlaquette1122` (any commutative ring) |
| `jarlskog_hodge_shape_orientation_odd` | on the Hodge-dual shape (up steps `i a_u`, `i c_u`, down real) `rJ ↦ −rJ` negates the plaquette |

So C acts on J_CKM as an odd map with no hypothesis (`jarlskog_conj_odd`). The conjecture
`conj:ckm-hodge-dual-coupling` is needed only for the statement that **all** of J comes from the
J-part of the coupling, so that the C-character of the CP sign is not mixed with a χ-dependent
source. With it, the Y row (C, `minus_copy_c_flips`) and the J row (C) are one bit.

## 2. κ is not fixed by the orientation (preregistered probe P-n24q-1)

Preregistration, written before the evaluation: on the Hodge-dual shape, evaluate the plaquette
exactly over ℚ at `P1 = (a_u, c_u, a_d, c_d) = (1/10, 1/5, 3/10, 1/10)` and
`P2 = (1/10, 1/2, 1/5, 1/10)`. Hypothesis: opposite signs. Kill: same sign or a zero. The points
were chosen from the leading-term factorisation below. No measured value is used.

Result (sympy, exact; Lean `hodge_shape_plaquette_signs` by `norm_num` on the corpus definitions):
`J(P1) = −193817547/62500000000 < 0`, `J(P2) = 4463684253/312500000000 > 0`. **Hypothesis
survives.** In closed form, `J = −8 (1+a_d²+c_d²)(1+a_u²+c_u²) · B(a_u, c_u, a_d, c_d)`, and the
lowest-order part of `B` is

  `(a_d c_u − a_u c_d)(a_d c_d − a_u c_u)`.

With `a_u = r c^u₁₂ φ_d`, `c_u = r c^u₂₃ φ_d`, `a_d = y^d₁₂ φ_d`, `c_d = y^d₂₃ φ_d`, the leading
sign of J is `−sign(r) · sign(y₁₂c₂₃ − c₁₂y₂₃) · sign(y₁₂y₂₃ − r²c₁₂c₂₃)`. It changes at
`r² = y₁₂y₂₃/(c₁₂c₂₃)`. The conjecture's convention "first up step positive" fixes sign(r)
relative to the Clebsch `c₁₂`. It does not fix |r|, so it does not fix κ.

**Consequence for PR #15589's row.** The product sign(J_CKM)·sign(Y) is C-invariant (correct).
Its value κ is a sign of the coupling data, still open even after the conjecture. Fixing it from
the observed CP sign would put a measured value into the chain. So the SM has **one orientation
bit for both signs, plus one data sign κ** that is not a bit of (χ, C).

## 3. Which bits remain

| Bit / sign | Rows | Status |
|---|---|---|
| χ (time, σ ↦ σ⁻¹, q ↦ q⁻¹) | GMO ε, Λ vs Σ⁰, Gm orientation, crossing | value unadopted (owner, 2026-12-04) |
| C (complex conjugation) | γ, Stokes ±i, Clifford order, Bring orientation, sign Y (rel. T₃), **sign J_CKM** (conditional on `conj:ckm-hodge-dual-coupling`) | value unadopted |
| χ·C | common Witt orientation | determined by χ and C |
| s₀ of the Y row | yQ = +1/6 ⟺ upper lepton neutral | fixed **given (N) and the 2026-12-05 dictionary** `K = q^{−2T³}` (ν on `K = q⁻¹`, so T₃(ν) = +½): `hypercharge_sign_is_neutrino_isospin` |
| κ = s₀ of the J row relative to Y | sign of J at the reference orientation | **open**: depends on \|r\| and the Clebsch ratio (§2) |

## 4. Check A premises

### (N) untwisted neutrino: derived, under the twist reading

`def:neutrino-knot` (owner, 2026-12-07) gives the word `σ₁ ∈ B₂` (writhe +1) and framing +1.
Călugăreanu–White gives `Tw = Lk − Wr = 0` (`neutrino_tw_zero`; antineutrino
`antineutrino_tw_zero`). With the twist reading `Q = Tw/3` (`FramedBraidRibbonTwistHypercharge`),
`Q_ν = 0` (`neutrino_charge_zero`). So (N) is no longer a separate premise: it is the statement
"charge reads `Tw`, not `Lk`". Reading `Lk` instead gives `Q_ν = 1/3` and a gravitational anomaly
(`selfLinking_reading_anomalous`).

Two caveats, both for the owner:

- `def:neutrino-knot`'s own bullet says "the charge lives on the module, not on the word". Under
  that **module reading**, `Q(ν) = 0` is asserted, not derived. Its stated supports are the
  anomaly, which is circular for Check A, and the massless photon (`neutral_higgs_iff_neutral_lepton`),
  which needs the Higgs in `5`. The twist reading and the module reading have to be reconciled
  before (N) counts as derived in the paper.
- The CP image alone cannot give (N). `ν = σ₁` and `ν̄ = σ₁⁻¹` differ (framing ±1), so ν is not
  self-conjugate and a CP-odd word quantity (`Lk`) is non-zero on it. Side effect: the gap map
  §3b no-go ("ν̄ = ν as words, so any CP-odd word function gives L(ν) = 0") was stated for the
  empty-word neutrino. It no longer applies as written after the 2026-12-07 ruling. Framing is a
  CP-odd word invariant with `Lk(ν) = +1`, which bears on `qou-kl39`.

### (H) hydrogen neutrality: not derivable from def:antiparticle

The CP image with isospin reversal acts on a doublet's top twist by `ι T = 3 − T`
(`iota_is_cp_image`). It swaps the allowed quark doublets `T_u = 1 ↔ 2` and the allowed lepton
doublets `T_ν = 0 ↔ 3` (`iota_swaps_allowed`). The four allowed pairs form two orbits under the
joint image: {(2,0), (1,3)} (one common matter orientation) and {(1,0), (2,3)} (mixed).
`iota_orbits`: both orbits are closed under the CP image. `hydrogen_iff_common_orientation`: with
`T_ν = 0`, (H) ⟺ `T_u = 2` ⟺ common orientation. `anomalyFree_iff_N_and_common`: anomaly freedom
⟺ (N) ∧ common orientation.

So (H) is a **relative orientation bit between the quark doublet and the lepton doublet**, and
`def:antiparticle` maps each choice to itself. It cannot make the choice.

**Where (H) does follow: the `5̄ ⊕ Λ²5` pattern.** When quarks and leptons sit in one `5 = W ⊕ V`
(N34; `W` adopted as axiom datum, owner-rulings row 79), one orientation of `5` orients both.
`hydrogen_of_su5Pattern`: on the pattern, a neutral upper (T₃ = +½) lepton gives
`Q(uud) + Q(e) = 0`. With (N) and the 2026-12-05 dictionary (ν on `K = q⁻¹`, T₃ = +½), (H)
follows.

### Check A's fields from the premises (Lean §5)

`checkA_fields_of_premises c hp hν : AnomalyFree c ∧ HasNeutralLepton c` derives the two fields of
`CategoricalRibbonHyperchargeDerivationHypothesis` from the `5̄ ⊕ Λ²5` pattern and a neutral
upper lepton. **No term or instance of the class is built** (Rule 13a). Wrapping the result in
the class would be `⟨c, h.1, h.2⟩`, but it is left out until the premises are corpus statements.
`checkA_premises_consistent` shows the premises can be met (yQ = 1/6). Check A is therefore
reduced to three named inputs:

1. the matter content is the `5̄ ⊕ Λ²5` pattern of `5 = W ⊕ V`;
2. the twist and module readings agree on ν, so that (N) is derived by Călugăreanu's formula;
3. the 2026-12-05 dictionary, an owner ruling already in force.

An instance needs (1) and (2) as corpus statements. Both touch definitions, so they are owner
territory.

## Verification

- Compiled single-file with `lean` v4.24.0 and the restored Mathlib cache (`LEAN_PATH` from
  `/tmp/claude-0/lp.txt`), no `lake build`. The main checkout's QOU oleans were stale, so
  `AnomalyFreeHyperchargeUniqueness`, `TwistChargeAnomalyReduction` and `ComplexSkewCayleyJarlskog`
  were rebuilt into a scratch olean mirror first.
- **Result: exit 0, no errors, no warnings.**
- `#print axioms` on `signJ_eq_kappa_mul_signY`, `two_bits_remain`, `jarlskog_conj_odd`,
  `hodge_shape_plaquette_signs`, `iota_orbits`, `hydrogen_of_su5Pattern`,
  `checkA_fields_of_premises` and `checkA_premises_consistent` gives
  `[propext, Classical.choice, Quot.sound]`; `neutrino_tw_zero` gives `[propext, Quot.sound]`.
- No `sorry`, no `axiom`, no `instance`, no `native_decide`.
- The probe values were cross-checked: sympy, exact over ℚ(a_u, c_u, a_d, c_d), with both the
  true Cayley numerator `D(I+K)(I−K)⁻¹` and the corpus `cayleySectorNumer`, gives the same
  polynomial.
- `HopfFramingAndHirzebruchDefect.lean` did not compile against the stale cache (errors at
  lines 334 and 364–370, probably stale upstream oleans). It was not investigated further, and
  the new file does not import it.
