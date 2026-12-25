# Open ± signs: how many bits does one ordering fix? (epic qou-pm7s)

Owner (Carl), 2026-12-04: "but nothing fixes the sign of ε yet. --> dlex/time?",
"dlex -> also chiral ? and general ±", "or dlex + dirac ---> chiral order/complexity/tower",
"make signs/chiral choices conditional on one choice, not many".

Lean: `QOU/StandardModel/OneOrderingSignBits.lean` (sorry-free, no axioms, no empirical values).

## Literature first

- Volume element and chirality of a Clifford algebra: Lawson–Michelsohn, *Spin Geometry*, Ch. I §5
  (ω_ℂ = i^{⌊(n+1)/2⌋} e₁⋯eₙ; reordering the basis multiplies ω by the sign of the permutation).
- Gröbner–Shirshov bases / diamond lemma for deg-lex normal forms: Bergman, *The diamond lemma
  for ring theory* (1978); Bokut–Chen, *Gröbner–Shirshov bases and their calculation* (2014).
- Exterior algebra as associated graded of the Clifford filtration: Bourbaki, *Algèbre* IX §9.

## What deg-lex can and cannot do

| Part of deg-lex | What it gives | Lean |
|---|---|---|
| degree | filtration = complexity = tower level; invariant under every relabelling, so sign-blind | (structural) |
| lex tie-break | exactly one bit: the parity class of the letter order (top monomial changes by sgn π) | `topMonomial_perm`, `topMonomial_even`, `topMonomial_swap` |
| lex on two Clifford letters (a surface) | a complex structure J = e₁e₂, J² = −1; reversed order gives −J | `J_sq`, `reorder_J` |
| + Dirac | γ = ι e₁e₂ is a chirality grading of every D = e₁a + e₂b; but −γ is too, so Dirac alone fixes nothing | `gamma_sq`, `gamma_anticomm_dirac`, `neg_gamma_*` |
| order + phase | reversing the order flips γ; ι ↦ −ι flips γ; both together fix γ | `gamma_reorder`, `gamma_conj`, `gamma_reorder_conj` |

So "deg-lex + Dirac" fixes chirality **relative to** the Stokes phase ι: the Clifford order,
Bring's complex structure, the Stokes phase ±i and the chirality bit are **one bit** (C),
up to relative signs that must be derived.

## Inventory of open signs and which involution flips each

| Sign | Bean / PR | Flipped by | Corpus evidence |
|---|---|---|---|
| ε in GMO, locked to Λ vs Σ⁰ order | qou-4065, #11307 | time χ (σ vs σ⁻¹) | `signs_of_orientation` (#11307) |
| Gm orientation, Aut(Gm) = {±1} | #9944 | mirror M (q ↦ q⁻¹) = χ | `GmAutomorphisms.eq_one_or_neg_one_of_surjective` |
| crossing = antiparticle | #11028 | M | `HelicityCommonSource.flip_hecke` |
| chirality bit (eigenline q vs −q⁻¹) | #9944 | C (not M) | `flip_ne_swap`, `ChiralityIndependentOfCrossing` |
| Bring orientation | qou-h0zz | C | `HyperchargeSignIsBringOrientation` |
| Stokes phase ±i | qou-5hcf | C | `StokesPhaseSignChirality`, `gamma_conj` |
| hypercharge sign Y | qou-h0zz, #11308 | C, and the isospin order (T₃) | `minus_copy_c_flips`, `minus_copy_odd_flips`; S4 `hypercharge_sign_is_neutrino_isospin` |

Y behaves exactly like γ: the isospin swap (34) flips Y, c flips Y, and ((34), c) fixes it
(`minus_copy_restores_colour_isospin`). So the T₃ orientation (which isospin member is the
neutrino) is the lex order on the isospin pair, and it is tied to C by the same rule as
`gamma_reorder_conj`.

## Count

- Signs flipped by the same involution are one bit times a constant (`equivariant_sign_eq`).
- Two involutions need two bits (`two_bits_bijective`).
- At the real anchor q₀ > 1, conjugation fixes q₀ and inversion moves it
  (`BringConjGm.conj_not_inversion_at_real`; `BraidChiralityBlindToHyperchargeSign`). So C and
  M are independent: **two bits, χ and C**, not one.
- On the unit circle conjugation is inversion (`BringConjGm.conj_eq_inv_of_normSq_one`), so
  C = M and everything is **one bit** (`one_bit_on_diagonal`). Reading chirality on the unit
  circle is a core-definition choice (owner's tap).

**Owner ruling 2026-12-04 (16:27Z): "Two bits, record both, adopt none".** Not fixed by any ordering: the value of each bit. Adopting χ or C, or the unit-circle reading,
is the owner's choice. Still to derive: the relative signs (the constants in
`equivariant_sign_eq`) for each row.

## The product bit χ·C and the pion (owner, 16:28Z: "chiral / second bit -> pion?")

The time flip sends a letter s to s⁻¹ and the eigenline swap sends it to −s⁻¹, so their
product is s ↦ −s. That is again a Hecke letter, at parameter −q (`neg_letter`). On a braid
word it acts by (−1)^length (`word_neg`). So:

- even words are blind to it (`even_word_blind`): the meson σ₁², the pion's Hopf word σ₀^{±2},
  and the lepton ladder T(2,2k);
- odd words change sign (`odd_word_flips`): the electron σ₀σ₁σ₀;
- `meson_electron_separated`: at **fixed words** the product bit tells σ₁² from σ₀σ₁σ₀.
  **Qualification (S4, PR #11308 §6b):** (−1)^length = sgn(perm) = (−1)^(n − c), which a Markov
  stabilisation changes. The stabilised meson σ₀²σ₁ is conjugate to the electron
  (`LeptonNumberBraidLevel.electron_conj_eq_meson_stab`) and flips the same way
  (`stabilised_meson_flips`). The Markov-invariant form (−1)^c is +1 for both. So χ·C is **not**
  a closure invariant and does not separate the meson from the electron as links (qou-wp3y
  stays open).

So the second bit sees the pion only through its product with χ, as a word-level
**grading** (strand count fixed), not a link invariant and not an energy. A chiral energy term built on this grading (as GMOR does with the
condensate) would be a new definition, so it needs the owner's tap. Its size is not derived here.

## Relative signs, row by row (2026-12-11)

Lean: `QOU/StandardModel/SignBitsRelativeSigns.lean` (sorry-free). Every open sign is one of
s₀, s₀·χ, s₀·C, s₀·χ·C (`two_bit_sign_eq`, `two_bit_sign_eq_C`, `two_bit_sign_eq_prod`). The
relative signs s₀ below are derived; the values of χ and C stay unadopted (owner ruling 2026-12-04).

| Row | Character | Relative sign (derived) | Source |
|---|---|---|---|
| sign of GMO ε | χ | GMO > 0 ⇔ χ = σ (forward) | `MurphyOctetQDeformedGmo.signs_of_orientation` |
| Λ vs Σ⁰ order | χ | locked to ε: Λ > Σ⁰ ⇔ GMO > 0 | same theorem |
| Gm orientation, crossing | χ | by definition (q ↦ q⁻¹, σ ↦ σ⁻¹) | `GmAutomorphisms`, `HelicityCommonSource.flip_hecke` |
| chirality γ, Stokes ±i, Clifford order | C | γ fixed by (reverse order, ι ↦ −ι) together | `OneOrderingSignBits.gamma_reorder_conj` |
| Bring orientation | C | by definition (c = complex conjugation) | `HyperchargeSignIsBringOrientation` |
| sign of Y | C, relative to the T₃ order | yQ = +1/6 ⇔ upper (T₃ = +½) lepton is the neutrino; c flips Y | `hypercharge_sign_is_neutrino_isospin`, `minus_copy_c_flips` |
| Witt factor orientations (Y vs colour, colour vs isospin) | none | **+1, forced** by the glue | `witt_relative_bits_derived` (`glue_orientations_iff`, PR #11752) |
| common Witt orientation of the glue | χ·C | flipped by each bit, fixed by the product | `witt_common_orientation_sign`, `conj_zpow_eq_inv` |
| sign of Y as seen by the glue | none | invisible in both orientations | `witt_blind_to_Y_sign` |
| `m_n − m_p` on the γγ base (qou-q6pp) | label of the `K = q` line = β⁻ crossing sign | `sign(m_n − m_p) = −(label)` for `1 < q ≤ 23/20`; with the owner's label (d, e⁻ on `K = q`, 2026-12-05) it is `+` | `NPSplittingSign.np_sign_gammaGamma`, `np_pos_of_positive_betaMinus` (#11677, #11686) |
| CKM CP phase (sign of the Jarlskog invariant) | C (not χ, not χ·C), conditional on `conj:ckm-hodge-dual-coupling` | flips with C (no premise: `jarlskog_conj_odd`); κ = sign(J_CKM)·sign(Y) is C-invariant but its **value is open**: it depends on the coupling magnitudes | PR #15461 R9 `holomorphic_definite_cp_parity`, `real_spurions_no_cp`; PR #15493 `signJ_eq_kappa_mul_signY`, `hodge_shape_plaquette_signs` |

**Answer to the Witt-class lead (PR #11752):** the two relative orientation bits of the
hypercharge glue are **not** χ and C. They are not free at all: the glue forces them to +1. The one
orientation left (the common one) lives on twists, which sit on the unit circle, where
conjugation is inversion, so χ and C act on it the same way: it reads the product χ·C. The sign
of Y is not seen by the glue; its bit is C relative to the T₃ order.

## CKM CP phase (2026-12-18, hub request from the CKM front, PR #15461)

On the Hodge-dual route (#15461 R9) the down→up coupling map is `S₅`-equivariant and
holomorphic, so it is a scalar or a multiple of the Hodge `J` on the multiplicity plane of
`H¹(Bring; ℝ)`. The scalar case gives real couplings and a zero plaquette
(`cp_even_map_gives_no_cp`, `real_spurions_no_cp`), so all CP violation comes from the `J` part.
The real structure `σ` (complex conjugation, the bit **C**) anticommutes with `J`, so reversing
C sends the coupling `a·J ↦ −a·J` and the Jarlskog plaquette to its negative: the CKM CP phase
is the row **s₀·C**.

The time bit χ (`σ ↦ σ⁻¹`, `q ↦ q⁻¹`) does not act on it: the texture lives in `H¹(Bring)` and
carries no `q`, and at real `q₀` conjugation and inversion are independent
(`BringConjGm.conj_not_inversion_at_real`). So it is neither `χ` nor `χ·C`.

Consequence: the CKM CP phase and the hypercharge sign carry the same character C. Their
product κ = sign(J_CKM)·sign(Y) is C-invariant, so tying the two adds no second bit. The
**value of κ is not derived** (correction from the electroweak thread, PR #15493,
`HyperchargeCkmOneOrientationBit.lean`): on the Hodge-dual shape the plaquette's leading term is
proportional to −(a_d c_u − a_u c_d)(a_d c_d − a_u c_u), which changes sign at
r² = y₁₂y₂₃/(c₁₂c₂₃); `hodge_shape_plaquette_signs` exhibits both signs at two positive
rational points. The convention "first up step positive" fixes the sign of r, not |r|. So κ
depends on the coupling magnitudes and stays open. The value of C stays unadopted (owner ruling
2026-12-04). Conditional on the named conjecture `conj:ckm-hodge-dual-coupling` (bean
`qou-jyhx`); if CP violation came from a `q`-dependent source instead, this row would need
re-checking against χ.

## The n–p row, and what the `K = q` dictionary does to the T₃ order (2026-12-18)

Row moved in from `docs/audits/2026-12-05-np-splitting-sign-is-one-label-bit.md` (M6). The
sign of `m_n − m_p` is the label of the pivotal `K = q` line, and that label is the β⁻ vertex
crossing sign. The owner fixed the label on 2026-12-05 (*"Switch label to d, e− on K = q"*,
card `cmsg_01CLiYvjTLE97k3bqmy2GDQMQPb4t4Nn6xfPSXzLAiCUWc`): the dictionary is
`K = q^{−2T³}`.

**The T₃ order is χ-even (checked, standard).** The time bit χ is the bar involution of
`U_q`: `q ↦ q⁻¹`, `K ↦ K⁻¹` together (Lusztig, *Introduction to Quantum Groups*, §1.2.12). It
maps the relation `K v = q^{−2T³} v` to `K⁻¹ v = (q⁻¹)^{−2T³} v`, which is the same relation, so
it preserves every weight space and the label of the `K = q` line. (A first draft of this
section said χ swaps the lines; that only happens if `q` is inverted on scalars while `K` is
kept, which is not χ.) So the T₃ order is not moved by χ, Y stays the row **s₀·C** relative to
the T₃ order, and sign(J_CKM)·sign(Y) is C-invariant (its value κ open), as in the CKM row above. The n–p sign,
read through the fixed dictionary, is χ-even as well.

## The ε row (qou-4065)

Complete as a sign row: GMO > 0 ⇔ χ = σ (forward), and the Λ–Σ⁰ order is locked to it
(`MurphyOctetQDeformedGmo.signs_of_orientation`). What qou-4065 still has open is the size
(about 4× and 2× short in S1's scoring), not the sign.

## One bit, not two (2026-12-18)

Owner, 21:11Z, *"do it"* on the card "Rewrite the sign-bit ledger as one bit (N5) instead of two?" (option *"One bit, plus Lean PR"*). This supersedes the count in the 2026-12-04 ruling "Two bits, record both, adopt none". No sign is adopted. Lean: `QOU/StandardModel/SignBitsAreConventions.lean` (sorry-free; axioms propext, Classical.choice, Quot.sound).

**C is the N37 convention.** On a state label (T₃, Y, γ): C = (t, −y, −g), register row N37 (complementation) = (−t, −y, −g), and the weak Weyl reflection w = (−t, y, g). Then C = N37 ∘ w (`cBit_eq_n37_comp_weyl`). The reflection w is the SU(2)_L gauge element [[0, −1], [1, 0]], determinant 1, sending 2T₃ to −2T₃ (`weyl_is_inner`). It moves the vev to the other slot, and with it the charge formula (2Q = −2T₃ + Y) and the H/H̃ assignment, so it changes no physical quantity. At a frozen formula 2Q = 2T₃ + Y it would instead be the u ↔ d relabelling (V ↦ V†, J ↦ −J), which is not a convention. N37 negates 2Q = 2T₃ + Y (`charge_n37`) and is a convention that is not counted. A quantity that ignores the Cartan orientation is C-odd exactly when it is N37-odd (`c_odd_iff_n37_odd`). So every C row above (chirality, Bring orientation, Stokes ±i, sign of Y) has its value fixed relative to N37 by the relative sign already derived. The CKM row passes: J is a weak-basis invariant (w-even) and CP-odd (N37-odd), so it is C-odd, and sign J · sign Y is invariant under C, N37 and w (Lean check: `/mnt/project-files/sign-bits-deuteron-2026-12-18/followups/CkmRowWeyl.lean`, Jarlskog, PRL 55 (1985) 1039).

**χ is the deck bit, and it is one bit.** With 𝔪(β̄)(q) = 𝔪(β)(q⁻¹), reading the words at q⁻¹ in the mirror orientation is the same reading as at q unmirrored (`read_bar`, `read_flip_eq_root_flip`). For 0 < u ≠ 1 exactly one of u, u⁻¹ exceeds 1 (`unique_root_gt_one`). So "q₀ > 1" names one representative, and what is left is the orientation of the words relative to that root: N5's positive-versus-mirror bit. This is the q ↦ q⁻¹ deck bit that N32 states once for N5, N32 and N66 (PR 15634, `MathlibExt/DeckInvolution.lean`). The owner tied it to β⁻ decay on 2026-12-11. That tie runs through the slot-cost sign N24 (vacuum passivity: lower fidelity means higher mass), which is a premise, not derived: the premises of the lock are unchanged by E ↦ −E. So β⁻ decay fixes the product of N24's sign and this bit, not the bit alone. The χ rows above (GMO ε, Λ–Σ⁰ order, Gm orientation, crossing) are stated at fixed real q₀ > 1, so they are rows of this one bit.

**Count.** One open bit (the deck bit, tied to an observation) and the N37 convention. The unit-circle reading of 2026-12-04 (where χ = C) is no longer needed.

## Where the bit is chosen (2026-12-19)

Owner card tap 2026-12-19 01:46:58Z, option *"Reword N5 and ledger"* on "Say the N5 bit is chosen by N26 plus the 'root q > 1' clause?". The one bit above is not open in the register: it is already chosen by N26 (positive words: the electron σ₀σ₁σ₀ and the positive ladder) together with `def:three-calibration-discipline`, which defines q₀ as the root q > 1. No definition or axiom forces it (positivity depends only on q + q⁻¹; the KL basis and Garside normal form do not prefer positive words; the contact orientation only fixes which crossing is σ). Its tie to neutron β⁻ decay is conditional on N24 (vacuum passivity; ruling 2026-12-18, card cmsg_01CLiYvjTLE97k3bqmy2GDQM3zb8NCT5kRK4xfJsaRxXoz). Notes: `/mnt/project-files/sign-bits-deuteron-2026-12-18/followups/n5-bit-routes.md`, `n24-consistency.md`. Count unchanged.

## What landed by 2026-12-25

Review after the swarm restart. Count unchanged: one deck bit (chosen by N26 and the calibration) and the N37 convention.

- **The vev loop sign σ is not a row of this ledger.** The owner promoted σ = −1 on 2026-12-24 (ruling row of that date, PR #18946, closure through the volume form ε of the custodial bidoublet, PR #18917). Its two candidate values are the loop values −[2] (ε-closure) and +[2] (ev-closure). Both are fixed by the deck map, since [2] = q + q⁻¹, and by complex conjugation at real q. The volume form is fixed by the weak Weyl element w because det w = 1. So σ is even under χ, C and w. It is a choice of closure, settled by that ruling, and it adds no bit here.
- **The mass direction is now one named premise.** `N26MassDirectionPremise` (`QOU/StandardModel/N5N26KoideEquipartitionAndMassDirectionBridge.lean`) states c·(R_n − R_p) = Δ_np with `hc_pos : 0 < c`, and `n26_n18_passivity_mass_direction_sign_lock` reads the masses through a signed, strictly antitone excitation energy (`N18PassiveExcitation`). In that signed reading the sign of c is exactly the N24 sign that this ledger leaves tied to the deck bit. In the |φ| reading of `def:mass-identity` (the 2026-12-05 route, `NPSplittingSignOrientation.lean`), c ≠ 0 suffices there, and the direction comes only from which side of 1 the root lies (note `/mnt/project-files/sign-bits-deuteron-2026-12-18/followups/mass-direction.md`). So the open reading is "signed energy or modulus", and on the signed side its content is the single inequality `0 < c`.
- **β decay as a binary observation (PR #13521)** proves sign Δtr_M = sign(1 − q) and states the direction ε of the trace-to-mass map as a field of `NeutronBetaDecays`. That ε is the same N24 sign. Its addendum status line now points here.
- **Deuteron (PR #18409).** `DeuteronConnectedChannel.free_iff`: the row factor 1 + h² holds exactly when the unbound pair reads zero, and that stays a premise. The skein reading itself was wired on 2026-12-04 and is unchanged.

