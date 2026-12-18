# Colour SU(3), QCD and strong CP — gap map (2026-12-04)

Stability epic `qou-5vkl`, sibling S3 (fronts `8f-colour`, `8f-qcd`). Beans
re-read from `cat/cat-harness/beans` on 2026-12-04; Lean names checked against
`main` at `673c10b84`.

Tiers follow `qou-8lxd`: **standard** = true of any SU(3) / any ribbon category,
not evidence for the framework; **framework** = uses a QOU-specific object.

## 1. What moved today

**Strong CP, CP-even step (`tqcp` piece 1, `qou-tcpx` §1).** New file
`QOU/StandardModel/ColourSingletFramingPhase.lean` (0 `sorry`, no axioms).

* Hecke side, exact: the full twist `(σ₁σ₂)³` acts on the Specht modules of
  `H₃(q)` (corpus quadratic `σ² = (q − q⁻¹)σ + 1`) by `q⁶`, `1` and `q⁻⁶` on
  `(3)`, `(2,1)`, `(1³)`; the `(2,1)` case is an explicit seminormal `2 × 2`
  check (`fullTwist_21`).
* Ribbon side: `θ_{X⊗Y} = c² (θ_X ⊗ θ_Y)`, naturality of `θ`, `θ_𝟙 = id` and
  `Λ³W ≅ 𝟙` give one equation on the `(1³)` summand. It fixes the three-strand
  normalisation `ν = q⁶` (`normalisation_eq`), and then the framing phases are
  decuplet `q¹²`, octet `q⁶`, singlet `1` (`framing_phases`). These are
  `q^{C₂(λ)}` for SU(3), as they must be.
* Consequence: the singlet phase is the constant `1`, so it is CP-even at every
  `q` and `θ = 0`, never `π` (`singlet_theta_zero`). `ColorSectorCPEven` gets a
  constructed witness whose phase is the computed singlet twist
  (`colorSectorCPEvenOfSinglet`), not a mirror pair assumed to have zero writhe
  (the older `colorSectorCPEvenOfMirrorPair`). At a real `q > 0, q ≠ 1` the
  octet and decuplet channels are **not** CP-even (`octet_not_cpEven`,
  `decuplet_not_cpEven`).

Tier: **standard**. What it buys: the strong-CP CP-even step now rests on the
colour object `W` with `Λ³W ≅ 𝟙` (bean `qou-ni4b`), not on a separate
writhe-cancellation hypothesis. It complements `ColourSingletSelectionRule`
(colour singlet ⇒ symmetric spin ⊗ flavour), which takes the same singlet as input.

**Not addressed:** the smallness residual `|θ| < 10⁻¹⁰` (the framing phase is
exactly `1`, so any residual has to come from elsewhere); confinement
(`qou-1jqd`).

**Multi-baryon singlets (`qou-c3kt`).** A summand isomorphic to `𝟙` has twist
`1` by naturality, so `(A, A, A)` needs nothing new for `θ`. What the
two-baryon singlet `(2,2,2)` adds is a constraint: with the baryon equation
it forces `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`, the `SU(3)` normalisation `κ = q^{−1/3}`,
`t = q^{8/3}` up to roots of unity, not the `U(3)` one
(`singlet_pair_forces_su3_normalisation`; `su3_normalisation_solves` shows the
hypotheses are consistent). The `n = 6` full-twist eigenvalue
`q^{2c(2,2,2)} = q⁻⁶` is now **proved** (`fullTwist_222`): `S^{(2,2,2)}` is the
Temperley–Lieb module on the five non-crossing matchings of six points with
`σ'_i = e_i − q⁻¹`; the relations are checked (`sc*_quadratic`, `sc_braid*`,
`sc_comm*`), and `σ'_1 ⋯ σ'_5 = q⁻¹ · P` with `P` the hexagon rotation, `P⁶ = 1`.
`su3_normalisation_of_singlets` has no hypothesis left beyond the two singlet
equations.

**`θ = 0` on every singlet (§6).** `twist_eq_id_of_iso_unit`: in any monoidal
category, a natural automorphism `θ` of the identity with `θ_𝟙 = id` is the
identity on every object isomorphic to `𝟙`. So the framing phase is exactly `1`
on the whole colour-singlet sector, at every baryon number and every `q`. The
framing leaves no residual `θ` at any order in `h = ln q`.

## 2. Gap map

| Item | Bean | Status | Carrier / evidence |
|---|---|---|---|
| `H₃(q)` has no 3-dim irrep; commutant derived algebra `sl₂` | `qou-ni4b` | **proved (negative)** | `ThreeStrandColourTowerCP` content (PR #8139) |
| Colour on `(ℂ³)^{⊗n}` via `U_q(gl₃)` commutant | `qou-ni4b` | **standard**, needs a 3-dim `W` | full-tower probe, PR #9059 (T1) |
| Framework-native colour action on the 3-strand Hecke space | `qou-ni4b` | **open** | K0–K4 family: K4 excluded in class (Gröbner); K0 passes (a)–(e), fails (f) |
| Abstract colour action on octonions | `qou-1gix` (scrapped) | **proved, tautological** | `OctonionColourActionBaseModule` |
| Flavour vs colour triples separable by object data | — | **proved negative** | `FlavourColourDiscriminator.no_object_gate_separates` |
| Colour singlet ⇒ symmetric spin ⊗ flavour | — | **conditional** (Fermi + singlet inputs) | `ColourSingletSelectionRule` |
| `θ ∈ {0, π}` from CP-even pure phase | `tqcp` | **proved** | `ThetaQcdFramingCp.framingPhase_eq_pm_one` |
| CP-even colour framing phase | `tqcp`, `qou-tcpx` | **conditional on `Λ³W ≅ 𝟙`** (today) | `ColourSingletFramingPhase` |
| `θ = 0`, not `π` | `tqcp` | **conditional on `Λ³W ≅ 𝟙`** (today) | `singlet_theta_zero` |
| `θ` from framing, every singlet | `tqcp` | **proved exactly 0**, conditional on `W` | `twist_eq_id_of_iso_unit` |
| `θ̄ = θ + arg det M` | `tqcp` | **open**: needs the word × weight factorisation, which fails for the current definitions (§5); earlier note:: with the top row restored (owner tap 2026-12-05 09:29Z), `det M_u det M_d = (m₀m₁m₂)² ≥ 0` | PR #11730, `det_square_three_generations` |
| Three-dim Hecke-type object in `Rep U_q(sl₂)` | `qou-ni4b` | **excluded** (Lean, eigenvalue formula cited) | `HeckeTypeColourExclusion` |
| `W` = level-3 strand; `Λ³W ≅ 𝟙` by condensing a boson | `qou-ni4b`, `qou-lxh5` | **reduced** to two inputs (level 3, condensation); boson condition proved | `blockBraid_detSq`, `boson_iff` |
| `arg det(M_u M_d) = 0` with `J_CP ≠ 0` (Hermitian Yukawas) | `qou-tcpx` §2 | **standard**, proved | `Transcendental/StandardModel/StrongCPWritheCancellationAndStringTension.lean` |
| SU(3) Casimirs `4/3`, `3`, ratio `9/4` | `qou-tcpx` §3 | **standard**, proved | same file |
| String tension / area law from the crossing gap | `qou-tcpx` §3, `qou-1jqd` | **open** (`0/7` candidates in band; no selection) | same file, probe `sm8w_strong_cp_string_tension` |
| Level-3 channel `z₃ = q⁵/(q⁴+q²+1)` forced by `[3]_q` | `qou-lxh5` | **proved forcing**; test **failed to find a colour observable** | `level3_su3_channel_probe` (2026-10-10) |
| `α_s` | `qou-5iaz` | **open**, blocked on `qou-ni4b` | two unfixed expressions, neither wired |
| Meson flux-tube braid (J/ψ) | `qou-qpj9`, `qou-886m`, `qou-k4l2` | **open** | — |
| Colour-cubic discriminants | `qou-ozyt` | **proved — close** | see §3 |
| Colour-cubic saddle closed form | `qou-z03j` | **proved on main** (palindromic → trinomial chain) | `BraidKnotOctonion/ColourCubicDiscriminant.lean` |
| Lattice-QCD / O–S positivity from QOU | `qou-jsx5`, `qou-1puy`, `qou-3ffh` | **open** | — |
| SU(3) gauge theory vs 3-label index | `qou-pa2f` | **assessed: a 3-label index**; no Yang–Mills functional | bean body |

## 3. Beans closed or updated with evidence

* **`qou-ozyt` → completed.** All three assertions are Lean theorems on main:
  palindromic (`w_cubic_of_palindromic`), reciprocal (`disc_inv_mul`,
  `colourDiscriminant_reciprocal`), and the discriminants, with the value
  `−80000 = −2⁷·5⁴` correctly attributed to the reduced cubic
  (`QOU.Brings.reducedCubic_discr`), the sextic's `−2¹⁹·5¹⁰`
  (`colourSextic_discr_factored`) and the trinomial's `−8/25`
  (`saddleTrinomial_discr`), in `BraidKnotOctonion/ColourCubicDiscriminantValues.lean`.
  The mis-attributing docstring the bean flagged has been corrected on main.
* **`tqcp`, `qou-tcpx`:** progress note pointing to §1; both stay open
  (smallness, string tension).
* **`qou-z03j`:** left open for review (its own note asks for a read before
  closing); the chain it asks for is proved in `ColourCubicDiscriminant.lean`
  (`colourSextic_eq_trinomial_chain`). Recommend closing.

## 3b. Attack on deriving `W` (owner ruling: it stays a named hypothesis)

**Exclusion inside the single-fibre category (new, standard).** The strong-CP
argument needs `W` of *Hecke type*: the self-braiding `c_{W,W}` has exactly the
two eigenvalues `q, −q⁻¹`, so that `W^{⊗n}` carries `H_n(q)`. In
`Rep U_q(sl₂)` at `q ≠ ±1`, not a root of unity:

* `V_j ⊗ V_j = ⊕_{k=0}^{2j} V_k`, and `c` acts on `V_k` by
  `±q^{k(k+1) − 2j(j+1)}`: `2j + 1` distinct eigenvalues. Hecke type forces
  `j ≤ 1/2`.
* A three-dimensional object built from `j ∈ {0, 1/2}` is `𝟙³` (eigenvalues
  `±1`, Hecke only at `q = 1`) or `V ⊕ 𝟙` (eigenvalues `q, −q⁻¹, +1, −1`, four
  values).

So no three-dimensional Hecke-type object exists in the single-fibre category;
`W` must come from outside it. This is independent of the corpus's
Frobenius–Schur parity exclusion (cheat sheet §4-A), which tests the `Sym²`
gate rather than the braiding. Lean: `QOU/StandardModel/HeckeTypeColourExclusion.lean`
(`one_not_hecke_eigenvalue`, `braidExp_injective`, `hecke_type_spin_le_half`,
`hecke_type_dim_ne_three`; 0 sorry). The cited input is the eigenvalue formula
`±q^{k(k+1) − 2j(j+1)}` on `V_k ⊂ V_j ⊗ V_j` (Kirillov–Reshetikhin 1989; Kassel XVII).

**Where `W` can come from: the framework's own strand at Markov level 3.**
Two general facts narrow the search. (a) A Hecke-type object at `q² ≠ 1` is
*simple*: for `X = A ⊕ B` the braiding on `A ⊗ B ⊕ B ⊗ A` is a block swap whose
spectrum is symmetric under `λ ↦ −λ`, and `{q, −q⁻¹}` is symmetric only when
`q² = 1`. So two-fibre Deligne products `Rep U_q(sl₂)^{⊠k}` add nothing: a simple
3-dimensional object there is spin 1 in one factor, which is not Hecke type.
Tensor constructions on `V` stay in the single fibre and are excluded above.
(b) The Hecke tower `H_n(q)` itself, with the level-3 Markov trace
`z₃ = q⁵/(q⁴+q²+1)` (forced by `[3]_q`, `qou-lxh5`), semisimplifies to a
`gl₃`-type category whose generating object is **the same single strand**. That
strand is a Hecke-type object of quantum dimension `[3]_q` with `Λ³` of quantum
dimension `1` and `Λ⁴ = 0`. So a candidate `W` already exists in the framework:
the strand read at level 3 rather than level 2. What it gives is `Λ³W`
*invertible* (the determinant), not `Λ³W ≅ 𝟙`.

**From invertible to `≅ 𝟙`: condense a boson (§7 of the Lean file).**
Identifying `Λ³W` with `𝟙` is a condensation (de-equivariantisation by the
determinant), possible only if `Λ³W` is a boson: twist `1` and self-braiding `1`.
Proved: the nine-crossing block braid acts on the `Λ³W ⊗ Λ³W` line of
`S^{(2,2,2)}` by `q³` (`blockBraid_detSq`, with `detSq_antisym` identifying the
line), so `c_{Λ³W,Λ³W} = κ⁹q³`; `boson_iff` shows twist `1` plus braiding `1`
force the `SU(3)` normalisation and fix the sign `κ⁹ = +q⁻³` that `κ¹⁸ = q⁻⁶`
left open (the other sign makes `Λ³W` a fermion, which cannot be condensed);
`su3_is_boson` checks the `SU(3)` values. **Net:** the named hypothesis
`Λ³W ≅ 𝟙` reduces to two inputs: reading the strand at Markov level 3, and
condensing its bosonic determinant. Neither is derived yet; both are now
stated as operations on existing framework objects, not as a new object. The
corpus's three-row argument (`qou-lxh5`) supplies level 3 *given* colour
antisymmetry, so the first input is as strong as that chain.

**Uniqueness once `W` exists.** Kazhdan–Wenzl (1993): a semisimple monoidal
category with the fusion rules of `SL₃`, generated by `W` with `Λ³W ≅ 𝟙`, is
`Rep U_q(sl₃)` twisted by a 3-cocycle `ω ∈ H³(ℤ/3, ℂ^×) ≅ ℤ/3`. So "a Hecke-type
`W` with `Λ³W ≅ 𝟙`" pins the colour category down to `q` and one element of
`ℤ/3`. This bears on the surviving gerbe direction (`qou-y7vg`): a gerbe route
has to produce a `ℤ/3` class, not only the `ℤ/2` of `Out(SU(3))` already
flagged as a coincidence trap.

**`θ̄ = θ + arg det M` (update 2026-12-05, PR #11730).** Under the current
dictionary `u` and `d` share one `B₃` strand word per generation and differ
only by the weight `K = q^{2T₃}`. If masses factor as word part × weight part
(an assumption, not adopted), `det M_u · det M_d = (∏ m_k)² (w₊w₋)ⁿ` is a
perfect square (`w₊w₋ = 1`), so over an ordered ring `arg det M = 0` whenever
it is nonzero, with no Hermiticity assumption; with the framing result of §1,
`θ̄ = 0`. Update 09:31Z: the top row (`T₃ = +½`, descent `T(2,6)`) is restored from the
fibre's weight symmetry (owner tap 09:29Z), so `det M_u det M_d = (m₀m₁m₂)²`
and the sign gap is closed (`det_square_three_generations`). Open: only the
factorisation assumption.
Earlier lead: The framing part is exactly `0`
(§6). The rest is the phase of the quark mass determinant. In the corpus masses
are ring elements, e.g. `m_e = [4]_q / q³`, whose bar-phase `m / m̄ = q⁻⁶` is again
a framing factor. If every quark mass word is a bar-even quantity times a
framing factor, `arg det M` is a sum of framings, and the singlet argument may
apply to it too. Blocked on the quark words (`μ_u`, `μ_d` are open inputs).

**Confinement leads (handed to the confinement sibling).** (i) On three
strands only the singlet has trivial twist: octet `q⁶`, decuplet `q¹²`
(`octet_not_cpEven`, `decuplet_not_cpEven`); a colour-charged state always
carries a nontrivial framing phase. (ii) `ConfinementLayerTower.lean` crossing
gap `Δ_q > 0`, `markovZ3_confinement_bounds`, `creutz_ratio_cancels_perimeter`,
`markovAreaDecay_real` (in `Transcendental/StandardModel/StrongCPWritheCancellationAndStringTension.lean`);
area law is proved only for the Markov weight, not derived for a Wilson loop.
(iii) Full-tower probe (PR #9059, T4): convention D puts every colour singlet
of `(ℂ³)^{⊗3A}` in its radical, so D cannot see singlets.

## 4. Next cheapest steps

1. `θ̄`: write the quark mass words with their framing factors and test whether
   `arg det M` is a sum of framings (needs `μ_u`, `μ_d` words; sibling S2).
2. `qou-ni4b`: owner ruling 2026-12-04 15:21Z keeps `W` with `Λ³W ≅ 𝟙` a named
   hypothesis (no colour axiom datum, no reuse of flavour `W`, K0 not counted).
   The bean stays a derivation target.
3. `qou-lxh5`: the level-3 channel still has no colour observable with a corpus
   map from a Markov trace; the CP-even singlet phase above is a candidate
   structural check (it is 1 exactly on `(1³)`), not a measurement.

## Literature

Reshetikhin–Turaev, *Ribbon graphs and their invariants derived from quantum
groups*, CMP 127 (1990); Turaev, *Quantum invariants of knots and 3-manifolds*,
Ch. XI; Kassel, *Quantum Groups*, Ch. XIV (twist `q^{⟨λ,λ+2ρ⟩}`);
Dipper–James, *Representations of Hecke algebras of general linear groups*
(1986/87) and Mathas, *Iwahori–Hecke algebras and Schur algebras of the
symmetric group* (1999), Ch. 3 (Jucys–Murphy elements; full twist on `S^λ`
is `q^{2c(λ)}`). Kazhdan–Wenzl, *Reconstructing monoidal categories*, Adv. Soviet Math. 16 (1993). Kirillov–Reshetikhin (1989) for the `U_q(sl₂)` braiding eigenvalues. Jones (1987), Ocneanu (HOMFLY 1985) for Markov traces at `z_N`; Deligne, *La catégorie des représentations du groupe symétrique S_t* (2007) and Etingof–Gelaki–Nikshych–Ostrik, *Tensor Categories* (2015), §8.23 (de-equivariantisation by a boson). Strong CP background: 't Hooft (1976); Peccei–Quinn (1977);
Ellis–Gaillard (1979) for the CKM-induced radiative `θ̄`.

## 5. Follow-on, 2026-12-18 (branch `claude/colour-w-level3-condensation-2026-12-18`)

**Input (i), level 3, is now derived from two named requirements**
(`QOU/StandardModel/ColourCondensationInputs.lean`, 0 sorry, ring-first).
At Markov level `N`, `dim_q Λᵏ` is a Gaussian binomial `G(N, k)` (cited).
Colour antisymmetry needs `Λ³ ≠ 0`; condensing `Λ³W` needs it invertible,
which forces `Λ⁴ = 0` (since `Λ³W ⊗ W ⊇ S^{(2,1,1)} ⊕ Λ⁴`). `level_three_unique`:
at `q > 0` both hold iff `N = 3`, and `G(3,3) = 1` (`gauss_self`).

**Input (ii), condensation: its hypotheses are now pinned.** Condensing `Λ³W`
to `𝟙` as a *braided* category needs a transparent boson. The full twist on
`S^{(2,1,1)}` is `q⁻⁴` (`fullTwist_211`, Temperley–Lieb certificate, polynomial
form `(T₁T₂T₃)⁴ = q⁸`), so the monodromy of `Λ³W` around `W` is `κ⁶q²`.
`transparent_boson_pins`: monodromy `1`, braiding `1`, twist `1` give
`κ³q = 1`, `t³ = q⁸` (the `SU(3)` values, `su3_values`). The
de-equivariantisation itself is cited (Müger 2000; Bruguières 2000; EGNO §8.23).
What stays the named hypothesis: that the physical colour sector *is* the
condensed one.

**`θ̄`: the word × weight factorisation holds only on an alternative slot reading — NOT derived for the current definitions**
(`QOU/StandardModel/QuarkMassWeightFactorisation.lean`). If the `T₃` weight is
an invertible line `L_x` tensored onto the word strand (the strand-slot model of
§3b and `colour-on-strand-slots.md`), the mass trace factorises by the Kronecker
mixed-product rule (`mass_factorises`). The line's self-braiding is a function of
the quadratic form, so it is the same for `T₃ = ±½` (`line_scalar_even`); with
dual quantum dimensions `w₊w₋ = s²` (`weight_product_square`), so
`det M_u det M_d ≥ 0` without assuming `w₊w₋ = 1`
(`det_product_nonneg_of_slot`). The generation-3 up-type row is on main
(`QuarkTopRowFromWeightSymmetry.lean`, PR #11730). **Correction (2026-12-18):** the current definitions
(`def:quark`, `def:labelled-mass-trace`) make `T₃` a weight state of `V`, and
there the factorisation fails (negative up × down product on the Borromean word
at `q = 2`, branch `claude/t3-weight-state-reading-2026-12-18`). Adopting the slot
line is a core-definition change pending the owner's card. `θ̄ = 0` is therefore
**not derived**; `arg det M` stays open.
