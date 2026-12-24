# The three beta decay inputs: what is forced, what is a choice, what is refuted

Date: 2026-12-23. Beans qou-78fk, qou-tr27, qou-nkm8. Follows
"What closed, what is a choice" in the Coulomb derivation-gap audit (PR 18304).
Lean is sorry-free with standard axioms only, over commutative rings; an order is used only where a
statement says `q > 1`. Measured values appear only in the sections marked *comparison*.

## Summary

| Input | Result | Lean (`QOU/…`) |
|---|---|---|
| Equal split into three in `3c = ħ_q m_e` | **Derived** from additivity and the braid relation. The three are the letters of the electron word `σ₀σ₁σ₀`, not the three quarks | `Nuclear/BetaStepScale`: `step_eq`, `electron_eq` |
| Factor `ħ_q` | **A choice.** It says the electron word has energy `ħ_q m_e`. With energy `m_e` the same argument gives `3c = m_e` | `scale_iff`, `not_both_scales` |
| Unit `m_e` | **A choice of normalisation.** An additive energy can be normalised on one word only | `pion_electron`, `muon_eq_electron` |
| Matrix element as a volume ratio | **Refuted** for `³H → ³He`, for every `q > 1` | `Nuclear/VolumeRatioReciprocity`: `triton_grouped_ne`, `triton_chain_ne` |
| Lattice step `a = ƛ_π` | **Contradicts N47.** N47 gives `8a² = 9ƛ_π²` | `Nuclear/LatticeStepLength`: `step_of_spacing`, `step_ne_pion_length` |

## 1. The scale `3c = ħ_q m_e`

Let `E` be an energy that adds along composition of braids. The relation `σ₀σ₁σ₀ = σ₁σ₀σ₁` forces
`E(σ₀) = E(σ₁) = c`, so `E(σ₀σ₁σ₀) = 3c`. Every `c` occurs (`exists_additive`).

**Where the 3 comes from.** `cor:spectral-decomposition-qvalue` (ii) already calls `m_e/3` the mass per
crossing of the electron word. The conjecture block calls the same 3 a partition over valence quarks.
The first reading has a proof. The second does not: symmetry of all three quarks would give equal shares
(`quark_split_of_symm`), but one quark converts, and the symmetry of the other two leaves a one-parameter
family (`quark_split_not_forced`).

**Why additivity does not explain the unit.** The same `E` gives the muon word `σ₀⁴σ₁⁻¹` the energy
of the electron word, the Borromean core energy 0, and `3E(π) = 2E(e)`. So it counts crossings and is not a
mass; setting it to `m_e` on the electron word is a normalisation.

**Electron and pion relations** (`MassTheory/ElectronPionRelations`). With `δ = q + q⁻¹`, `h = q - q⁻¹`:
`P = σ₀²` satisfies `P² - (δ² - 2)P + 1 = 0`, and `Δ = σ₀σ₁σ₀` satisfies
`(Δ² - 1)(Δ² - h(δ² - 1)Δ - 1) = 0`. On the two-dimensional block the electron relation `x² - 1` splits
over the integers and the pion relation needs the quadratic extension. On the whole algebra the pion's
quadratic relation has vacuum-ring coefficients, while the electron's second factor does not:
`h(δ² - 1)` changes sign under `q ↔ q⁻¹`. These relations tell the words apart. They contain no mass, so
they do not select `m_e`.

## 2. What the calibrations fix

* `Cal_e` gives the unit `m_e` and the length `ƛ_e`. `Cal_π` gives `ƛ_π`. `Cal_q` gives the number `q` and
  no new unit (`prop:calibration-lengths`). So the beta scale needs no further length.
* `Cal_q` is named after neutron decay, but on main `q₀` is **not** solved from the decay energy. The
  definition uses `m_μ/m_e`, and active evaluations use `m_p/m_e` (`def:three-calibration-discipline`).
  So the free-neutron energy is a forward value and is not circular.
* If `q` were solved from the free-neutron energy, that energy, `m_n = m_p + m_e + Q_β` and the base term
  of every composite `Q = Q_β(n) + ΔB` would carry the input. `ΔB` would remain a prediction.
* **The decay energy cannot fix `c`.** `P` is a product over pairs of nucleons. For a single nucleon it is
  empty, so the bare shift of the free neutron is `c · 0` for every `c` (`no_scale_for_free_neutron`).
* The absolute value gives a decay and its reverse the same positive energy (`no_common_sign`). The bare
  shift is therefore not a difference of masses.

*Comparison.* The formula in `prop:calibration-lengths`, `Q_β/m_e = (q+1)S₁₆(q)/(4q⁶(q²+1)²)`, equals the
CODATA ratio at `q ≈ 1.0606`. The muon ratio gives `q ≈ 1.1100`, where the formula reads about 0.929 MeV
against 0.782 MeV. The two ways of fixing `q` do not agree under that formula.

## 3. The matrix element

The postulate is `|M|² ∝ (P_par/P_dau)²`. A transition operator and its adjoint have the same matrix
element, so `|M|²` is the same for a decay and its reverse (`reciprocity`), while the ratio inverts. Hence
`κP_i⁴ = κ'P_f⁴`. The free neutron has `P = 1` on both sides, so `κ = κ'`, and every decay would
need `P_i⁴ = P_f⁴`. For the triton, in the grouped reading and up to the common factor `4q³(q²+1)²`,

    P(³H) = (q²+1)³,    P(³He) = q²(q⁴+1)(q⁴+q²+2),

and the difference is `(q²-1)(q⁸+2q⁶+4q⁴+2q²+1) > 0` for `q > 1`.

A second route avoids the reverse decay. The paper proves `|M_F|² = 1` and `|M_GT|² = 3` for the triton
(`mirrorHalf_su4_casimir_three`), which are also the values for one nucleon. The postulate makes the two
decays differ by `(P(³H)/P(³He))² ≠ 1` (`same_strength_ne`).

**What survives.** The cancellation of the generators `i > p` is correct. A ratio of weights is the natural
form of a quotient of forward and backward rates (`ratio_of_rates`). It is also the number inside the
logarithm of the bare shift, so the same ratio was used once as an energy and once as a probability.

**Two readings of the volume.** `thm:markov-trace-factorization` traces `cσ + d`. The corollary and
its producer use the first column of the matrix, which traces `(cσ + d)σ`, one crossing more per generator.
The refutation holds in both (`triton_chain_ne`). Which one is meant should be settled.

## 4. The lattice step

The lattice facts fix only the product `e · a` (`energy_mul_step`); every invertible step occurs
(`every_step_occurs`). In the conjecture the scale is `(2π/3)αħc/a`. The random-walk Green function
behaves as `3/(2π|x|)` for large `|x|`, so this scale gives Coulomb's law exactly when `a` is the
**coordinate unit**. The neighbour `(1,1,0)` then lies at `√2·a`.

N47 sets the nearest-neighbour distance to `d = (3/2)ƛ_π`. So `a = 3ƛ_π/(2√2)`, and the step is not a
separate choice once N47 is granted. The conjecture takes `a = ƛ_π`, which puts the neighbour at `√2·ƛ_π`.
Both cannot hold. The sibling conjecture `conj:watson-fcc-thomson-blob-coulomb` uses `2√2π/d`, the correct
form for a neighbour distance `d`.

*Comparison.* The step of N47 multiplies the split by `2√2/3`: 0.7352 MeV becomes 0.6932 MeV, against
0.7638 MeV. The miss grows from −3.7 % to −9.2 %. The change follows from N47 and was not chosen for its value.

## Still open

* A reason for the factor `ħ_q`, or its removal. No value is proposed here.
* The matrix element from the vertex. For the triton the spin and isospin values are already proved.
* The cell radius `r₀ = (3/(2π))^{1/3} ƛ_π` and the kinetic coefficient 13.14 MeV also appear in other rows, which were not
  changed. Under N47 the coefficient is 11.68 MeV.
* N47 itself, held by the N-table thread.
* That the ³He–³H Coulomb energy is one rigid pair.

## Can the accuracy of the ³H/³He split be recovered?

The owner asked (2026-12-23 13:56Z): *"See if we can recover the accuracy"*. No derived correction does it.
All values below use the spacing of N47, `d = (3/2)ƛ_π = 2.121 fm`, and are compared with the AME2020 split 763.75 keV.

| reading | keV | against AME2020 |
|---|---|---|
| lattice pair at the N47 spacing (the conjecture) | 693.2 | −9.2 % |
| lattice pair, coordinate unit ƛ_π (departs from N47) | 735.2 | −3.7 % |
| two point charges at distance `d` | 679.0 | −11.1 % |
| pair density `e^{-r/a}`, `a = ƛ_π/2`, whose mean separation is `3a = d` | 1018.5 | +33 % |
| Gaussian pair with r.m.s. separation `d` | 938.4 | +23 % |

* **The comparison mixes two quantities.** The model value is a Coulomb energy; the measured number is the whole
  binding difference. Nogga et al. (2003, AV18 + UIX) compute 677 keV for the point-charge Coulomb part, 648 keV with
  proton size, 17 keV from magnetic moments, 14 keV from the neutron–proton mass difference and 65 keV from
  charge-symmetry breaking: 744 keV in all. Friar, Payne and van Kolck (nucl-th/0408033) reach 760(22) keV with
  648 + 28 + 14 + 65 + 5. Against the point-charge Coulomb part, 693.2 keV is 2.4 % high.
* **Vacuum polarization** (Uehling potential at `d`) is the one extra term that needs no new choice. It adds 4.1 keV.
* **The other terms are not derived.** The model's strong part is exactly charge symmetric at A = 3, and the magnetic
  and kinetic terms need a three-nucleon wave function that the model does not have.
* Adding the published terms (−29, +28, +14, +65, +5 keV) to 693.2 keV gives 776 keV, 1.6 % high and within
  the published ±22 keV. That imports nuclear-force calculations, so it is a comparison and not a model value.
* The two density rows show that the spread of the pair changes the answer by far more than the gap. Picking a spread
  to hit the target would be a fit.

## Paper changes applied

Owner card 2026-12-23 13:56:32Z, *"Proofs and paper changes"*. The previous wording is in git at `734f22a83e`.

1. `conj:beta-transfer-matrix-per-quark-scale`: the 3 counts the crossings of the electron word; `ħ_q` is the
   conjectural part.
2. `prop:trace-ratio-observable`: the cancellation is the proposition. `|M_q|²` is an input of `def:hadron-half-life`,
   and the blocks that read the ratio as the matrix element now say so.
3. `conj:fcc-discrete-poisson-coulomb`: the coordinate unit is `a = 3ƛ_π/(2√2)`.

4. `rank_two_fermi_hop_qbeta` (1,009 beta energies) uses the same grid in its Coulomb energy and its kinetic symmetry term.
   At the N47 spacing its median error is 20.9 % instead of 17.4 %, its mean 87.6 % instead of 80.2 %, and 887 instead of
   906 transitions are exothermic. Two pass conditions of its probe tested the old accuracy (³He–³H within 4 %, median
   below 20 %). They now test the lattice identities and that the row beats the baseline. Owner card 2026-12-23 14:27:33Z,
   *"Keep score, explain the gap"*.

## Are strands or braid operators missing from the split?

The owner asked (2026-12-23 14:28Z): *"Are we missing terms and operators here? We working on all strands? Are you sure
braid relations are accounted for"*. A floating-point scratch check (script in the project files, not committed) put the
charge insertion on nine quark strands, `V^{⊗9}` with Jimbo matrices at `q₀`.

* The matrices satisfy the braid, far-commutation and Hecke relations to rounding error.
* The all-pairs charge `Σ Q_i Q_j` is constant: `+2/3` for ³He and `−2/3` for ³H. The part between different nucleons
  is not braid invariant: it fails to commute with the generators that cross a nucleon boundary.
* The part between nucleons, ³He minus ³H, is `1` in the flat state, which is the one proton pair of the conjecture. Over
  five trial words (Borromean nucleons; `σ²`, `σ⁻²`, `σ⁴` bonds; a `σ₁σ₂` nucleon word) it lies in
  `0.99992 … 1.00006`. The reason is that `Q = T³ + 1/6`, so the linear part of the difference is the total `T³`
  difference in every state. At equal distances this moves the split by less than 0.1 keV.
* The words are trial words. The ruled photon-pair bond letters were not tested.
* What the reading lacks is a magnetic (spin) operator, a kinetic term with a spread of the charge, and any
  charge-symmetry breaking in the strong part, which is the assumption `χ_pp = χ_nn`.

## Literature

Reciprocity and detailed balance are standard: Blatt and Weisskopf, *Theoretical Nuclear Physics* (1952);
the neutron decay and inverse decay share one matrix element, as used in arXiv:1207.4306. FCC lattice
Green function: Watson 1939; Joyce 1998. The decay `3/(2π|x|)` is the standard random-walk asymptotic; it
was checked here numerically at `(2,2,0)` and `(4,4,0)`. The books and the 1939 and 1998 papers are cited from
memory and were not re-read; of the arXiv paper only the search entry was seen.

For the ³H/³He split: Nogga et al., Phys. Rev. C 67, 034004 (nucl-th/0202037), table of contributions, and Friar, Payne
and van Kolck (nucl-th/0408033). Both were read online on 2026-12-23 through a text extraction.
