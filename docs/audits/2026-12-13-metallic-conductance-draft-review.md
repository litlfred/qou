# Review and salvage: outside draft on Landauer, Sharvin and Drude conductance in QOU

Date: 2026-12-13. Thread "Review and salvage metallic conductance draft".
Input: an outside draft pasted by the owner, claiming to derive atomic-to-mesoscopic metallic
conductance (G₀ = 2e²/h, multi-channel Landauer sum, single-atom plateaus, Sharvin, the
quasi-ballistic crossover, Drude) from QOU.

Verdict in one line: the draft is a correct textbook derivation of Landauer–Sharvin–Drude with
QOU vocabulary attached. Almost none of the physics comes from QOU results. Three of its premises
contradict the corpus. One piece of algebra is real and is now proved in Lean
(`MathlibExt/Electrical/IncoherentTransmission.lean`, sorry-free).

## 1. Literature first

None of the primary sources is in `library/` or `folio/references/` (grep of `library/INDEX.md`
and the references directory for Landauer, Büttiker, Sharvin, Datta, Agraït: no hits). The
statements below are the standard ones, recorded from the literature and not yet ingested:

| Source | What it supplies |
|---|---|
| Landauer, IBM J. Res. Dev. 1 (1957) 223; Phil. Mag. 21 (1970) 863 | conductance as transmission; the factor (1 − T)/T for one scatterer |
| Büttiker, Phys. Rev. Lett. 57 (1986) 1761 | multi-terminal formula; contact resistance h/(2e²N) counted once |
| Sharvin, Sov. Phys. JETP 21 (1965) 655 | ballistic point-contact conductance ∝ k_F² A |
| Datta, *Electronic Transport in Mesoscopic Systems* (CUP 1995), ch. 2 | T(L) = λ/(λ + L) from additive reflection ratios; λ defined by it |
| Jeong, Kim, Datta, Lundstrom, J. Appl. Phys. 107 (2010) 023707 | λ = (π/2) v_F τ in 2D, (4/3) v_F τ in 3D |
| Agraït, Levy Yeyati, van Ruitenbeek, Phys. Rep. 377 (2003) 81; Scheer et al., Nature 394 (1998) 154 | single-atom contacts: Au about 1 G₀ (one channel), Al and Pb with three channels, channel count set by valence orbitals |

Ingesting these is a follow-up (bean below); arxiv.org is still blocked under the network policy.

## 2. Claim-by-claim check against the corpus

| # | Draft claim | Corpus | Verdict |
|---|---|---|---|
| 1 | Spin degeneracy 2 from the rank-2 fibre τ(V₀) ≅ R², "Derived (given N46)" | Rank two is `prop:transcription-fibre-rank-two`, given N46 (`intro-named-choices`); the rank-naturality route is Conditional (issue #12554, `conj:fibre-rank-naturality`) | **Wrong object.** The two weights of V are the **weak-isospin** doublet (ν_L, e_L), with T₃ = ±½ on the Cartan line Q = T₃ + Y/2 (`prop:qem-cartan-line-projection`). They carry different charges (0 and −1). Landauer's factor 2 is rotational **spin** of the one charged carrier. tr_R(id_{τ(V₀)}) = 2 counts e and ν, and only one of them conducts. "Given N46" is the correct label for rank two, but rank two does not supply the spin factor. |
| 2 | Unit conductance per spin-resolved strand, then G₀ = 2e²/h across T5 | ℏ_q = 1 − q⁻¹ and t_P = 1/ℏ_q = q/(q − 1) are definitions (`def:quantum-planck-constant`, `information-theory/discrete-planck-step`) | **Asserted, not derived.** No corpus result says an open strand carries conductance e²/h; that is the Landauer formula itself. The corpus period t_P drops the 2π on purpose, so whether the "full Reeb period" maps to h or to ħ is a choice the draft does not state (a factor 2π in G₀). |
| 3 | Multi-channel sum G = G₀ Σ T_n "proved via Kron reduction" | `prop:kron-reduction` (Schur complement, Rayleigh monotonicity over an ordered field), `prop:kron-groebner-elimination` | **Overstated.** Kron reduction onto two terminals gives one effective conductance, not N channels. Eigenchannels are the eigenvalues of t†t of a scattering matrix, which the corpus does not define. "Normalised to the unobstructed single-strand port ceiling" names no defined quantity. What is real: a sum of numbers in [0, 1] lies in [0, N] (proved, §3). |
| 4 | Kirchhoff and series laws "proved over CommRing R" | `prop:kron-groebner-elimination` (1) is division-free over a commutative ring; (2)–(3), giving c₁c₂/(c₁ + c₂), are over a field | **Mostly right.** The cleared identity is over CommRing; the series formula needs a field. |
| 5 | Noble metals: 2n² shells leave one s electron, so one channel | `ex:orbital-fourier-decomposition` (2n²) and `orbital-space-normal-bundle` (n²) were **retired as FALSE** in the conjecture audit of 2026-11-28 (`docs/audits/2026-11-28-conjecture-audit-P0.md`) | **Premise retired.** Also wrong on its own terms: pure 2n² filling gives Cu = 2+8+18+1 (fits) but Ag = 2+8+18+19 and Au = 2+8+18+32+19. One s valence electron needs the Madelung (n + ℓ) order, which no corpus result supplies. The table's "Conditional on the normal-bundle shell conjecture" cites a conjecture the corpus holds false. |
| 6 | Multivalent metals: oblique turn angles and Hoefsmit b² give 0 < T_n < 1 | No corpus result computes a transmission from turnSq or b² | **Reading only.** "1.5–3 G₀" is the measured range, not an output. |
| 7 | Sharvin mode count N = k_F² A/(4π) from Thm "7.4.2" | `thm:reeb-hodge-continuum-maxwell-limit` (4) is an exact O(a²) truncation identity on quartic fields | **Not in the corpus.** That theorem is not a mode count (Weyl law). Its Reeb Laplacian is anisotropic, ∂ₓ² + ∂ᵧ² + q²∂_z², so the isotropic Fermi disc and sphere used next hold only at q = 1. |
| 8 | k_F = (3π² n_e)^{1/3} from Pauli | Pauli is a cited premise (`prop:fermi-pair-wedge`) | **Imported.** The draft says "cited" itself. It also needs a free isotropic band and a measured n_e. |
| 9 | Back-scattering as Hecke folds (Thm "6.2.11") and kite-head holonomy shifting the q-Heun accessory parameter (Thm "7.5.2") | The Hecke rule σᵢT_w = T_{sᵢw} + hT_w (folded walks) and the Δβ₁ = −δ(c₁ + c₂) bijection (`thm:spacetime-aw3-unimodular-td-pachner` (2)) are real | **Reading only.** No result connects either one to a transmission or a scattering rate. |
| 10 | Series Kron reduction gives T(L) = λ/(λ + L) | `prop:kron-groebner-elimination` (3): 1/c₁₂ = 1/c₁ + 1/c₂ | **Wrong mechanism.** Adding whole resistances, M segments of 1/T(λ) = 2 contact units give 2M, not 1 + M. The Landauer chain adds the reflection ratios (1 − T)/T, which subtract the contact once per segment. Proved below: 1/T₁₂ = 1/T₁ + 1/T₂ − 1 (cleared form `IsIncoh`), so whole resistances do not add (`whole_resistances_not_additive`). Additivity of (1 − T)/T is the incoherence premise (no interference between scatterers). It is physics, not a Kron corollary. |
| 11 | T(λ) = ½ "reflects half the flux" | — | **A definition, not a result.** It defines λ (Datta). Identifying that λ with v_F τ then needs the Boltzmann angular average. |
| 12 | The factor 4/3 | — | **The number is right; the stated reason is garbled.** λ = 2⟨cos θ⟩_flux v_F τ, where ⟨cos θ⟩_flux = ∫cos²θ dΩ / ∫cos θ dΩ over a hemisphere = (2π/3)/π = 2/3, so λ = (4/3) v_F τ (in 2D, π/2). It is imported Boltzmann kinetics chosen so that the result equals Drude. Recovering n e² τ/m* is a consistency check between two imported theories, not a QOU prediction. |
| 13 | m* = m_kin = ∂_v²E at rest (Prop "12.3.5") | `QOU/Core/KinematicInertiaDispersion.lean` defines the kinematic inertia of a dispersion jet | **Wrong identification.** m* in a metal is a band curvature of the crystal, a material property. m_kin is the inertia of one free carrier. Owner ruling 2026-12-12: kinematic inertia versus holonomy mass is recorded as a negative at U-1. |
| 14 | Fuchs–Sondheimer surface suppression from the FCC port deficit 12A − 2E = O(R²) and the hinge bound ¼‖I − K_Lᵀ K_R‖²_F | Both are real (`prop:tetrahedral-simplicial-network-saturation` (2), `thm:tetrahedron-plaquette-hinge-spectral-bridge`) | **Reading only.** They concern nuclear clusters and cheek matrices (the hinge bound assumes K_L orthogonal). Neither gives a resistance per unit length. |
| 15 | Material inputs (n_e, τ, m*, a_lat) "Open" | — | **Correct, and understated.** They are measured inputs. They stay out of every formal statement. |

## 3. What is salvaged, and proved

`folio/quantum-observable-universe/lean/MathlibExt/Electrical/IncoherentTransmission.lean`,
namespace `MathlibExt.Electrical.Transmission`. Stated ring-first and division-free over a
linearly ordered commutative ring R: every quotient is carried by its cleared equation (a first
version over a field was flagged by the base-ring strangler and was restated). Lean-direct
`-DautoImplicit=false` exit 0; `#print axioms` gives only `propext`, `Classical.choice`,
`Quot.sound` for all twelve theorems; `strangler-ratchet-diff.py` clean on 13 ratchets. No physical
constant and no measured value appears.

| Lean | Statement |
|---|---|
| `IsIncoh T₁ T₂ T₁₂ :≡ T₁₂ (T₁ + T₂ − T₁T₂) = T₁T₂` | cleared incoherent series composition |
| `incoh_pos`, `incoh_le_left`, `incoh_le_right` | for 0 < Tᵢ ≤ 1: 0 < T₁₂ ≤ min(T₁, T₂) (Rayleigh-type monotonicity) |
| `refl_add` | reflection ratios (ρT = 1 − T) add |
| `whole_resistances_not_additive` | T₁₂ (T₁ + T₂) ≠ T₁T₂: whole resistances 1/T do not add; the composite is 1/T₁ + 1/T₂ − 1 |
| `chain_succ_incoh` | (1 + Mρ)T_M = 1 chains are the iterated composite |
| `chain_tail` | exact Ohmic tail (Mρ)·T_M = 1 − T_M |
| `chain_pos`, `chain_le_one`, `chain_antitone` | 0 < T_M ≤ 1, decreasing in M |
| `channel_sum_bounds` | transmissions in [0, 1] on N channels sum into [0, N] |
| `series_le_left` | cleared two-link Kron series conductance lies in (0, c₁] |

With ρ = 1 and L = Mλ, `chain_tail` reads T·(L/λ) = 1 − T, the exact form of
T(L) = λ/(λ + L). The draft writes this as a consequence of series Kron reduction. It actually
follows from the incoherence premise (additive (1 − T)/T, an input) plus the choice ρ = 1, which
defines λ.

Three layers are kept apart:

1. **Algebra (proved, above).** Ordered-field statements about numbers in (0, 1].
2. **Physics premises (not QOU results).** Landauer's transmission formula, incoherent
   composition, spin degeneracy 2, Pauli, isotropic free-electron band, Boltzmann angular average.
3. **T5 comparison and material inputs.** e, h (or ħ), n_e, τ, m*, a_lat; measured, never in a
   proof.

## 4. Open items

- Whether a QOU object supplies the Landauer premise that one open strand carries one quantum
  (layer 2 to layer 1). Nothing in the corpus does today.
- Where the **spin** doubling comes from, now that the 2n² route is retired and the rank-two
  fibre is weak isospin.
- Ingest Landauer 1957, Büttiker 1986, Sharvin 1965, Datta 1995 ch. 2, Agraït et al. 2003.

None of these is a statement change to an existing block. Whether to add the salvaged algebra
as a paper block is an owner question (thread card).

## 5. "Try derive all": what QOU gives for each imported item (owner, 2026-12-13 15:40Z)

Owner asked, verbatim: *"try derive all"* and *"can we salvage and get the textbook physics
from QOU?"*. Each item below was attacked from the corpus first (corpus grep over `folio/`,
`docs/audits/`), then by a derivation attempt. Scope labels follow the (a)/(b) rule.

| # | Textbook item | Result | Status |
|---|---|---|---|
| D1 | `e²/h` per open channel | The exact SI identity `e²/h = 2α/Z₀` (so `R_K = h/e² = Z₀/(2α)`) turns the conductance quantum into the fine-structure constant, which QOU does compute: `α⁻¹(q₀)/2 = 68.51796755` against `R_K/Z₀ = 68.51799959` (CODATA), **−0.468 ppm**, i.e. `R_K = 25812.7954 Ω` vs `25812.80745 Ω`. | **Reduction, not a derivation.** The identity is textbook; the ppm figure is the existing α comparison (`observations/fine-structure-observation`, conditional on three unproved classes) restated in ohms. That **one strand carries one `e²/h`** is still the Landauer premise. A comparison-layer remark only, never a proof input. |
| D2 | elementary charge `e` on a strand | Corpus already says the half-writhe is **not** electric charge (`knots-particles-confinement/half-writhe-not-electric-charge`, `coulomb-charge`). | Not derivable on the current charge definition; scope (a). |
| D3 | spin factor 2 | Under convention D the strands carry the two-row (U_q(sl₂) fundamental) truncation, so a strand's state space has **dimension 2**. That 2 is the same rank-two space N46 reads as **weak isospin**; `thm:ew-triplet-charge-spin-from-involution` says its "spin" label is a sector label, not Lorentz spin. If the channel weight were the quantum dimension `[2]_q = 2.010897` instead, plateaux would sit **+0.545 %** high, which the ν = 2 quantum-Hall plateau (both spin levels of the lowest Landau level filled, `R_K/2` reproduced to parts in 10⁹) excludes. | The count 2 is available as a **dimension**; its identification with **spin** is not derived. Scope (a). Landauer counts dimensions, not quantum dimensions. |
| D4 | Sharvin mode count `N ≈ k_F²A/4π` | Pure mathematics: Weyl's law for the cross-section's Dirichlet Laplacian. `k_F` needs `n_e`, a material input. QOU's Reeb Laplacian is anisotropic (`∂x²+∂y²+q²∂z²`), so if it governed the carriers the count would carry a `q` factor; nothing places a metal's Fermi sea on that operator. | Counting step is math (cite Weyl); `n_e` stays measured. Not a QOU derivation. |
| D5 | incoherent series composition | Corpus has decoherence only as the archimedean projection collapsing `q`-phases (`stochastic-mechanics/classical-limit-adelic-assembly`) and a fringe-visibility reading (`observations/q-deformed-double-slit`). Neither yields phase-randomised composition between scatterers. | Premise stays cited physics (Büttiker 1986). The algebra once assumed is proved (§3). |
| D6 | `4/3` in `λ = (4/3)v_Fτ` | **Proved**: `QOU.Transcendental.Electrical.FluxAverage.drude_landauer_factor` (`QOU/Transcendental/Electrical/FluxAverage.lean`, behind the transcendental boundary because it integrates over ℝ), `2·(∫₀¹μ²)/(∫₀¹μ) = 4/3`, lean-direct exit 0, axioms `propext, Classical.choice, Quot.sound`. | The number is now a theorem; the **isotropic-hemisphere premise** is the physics and is not derived. |
| D7 | `m*` | 2026-12-12 negative at U-1 (kinematic inertia ≠ band mass) stands. | Not derived; scope (a). |
| D8 | single channel for noble metals | Rested on the 2n² shell route, retired FALSE 2026-11-28. | Not derived. |

**Net answer to the owner's question.** QOU supplies, today: the transmission algebra (§3, proved),
the 4/3 as a theorem under a stated isotropy premise (D6), the dimension 2 of a strand's state
space (D3), and `e²/h` reduced to its `α`, which QOU computes to −0.468 ppm conditionally (D1).
It does **not** supply: electric charge on a strand, that the dimension-2 space is spin,
incoherence, Fermi-sea isotropy, `n_e`, `τ` or `m*`. Those are where textbook physics enters.

Open questions recorded for the owner (not acted on): whether the rank-two strand space is spin
or weak isospin (D3), and whether to add D1 as a comparison remark beside the fine-structure
observation.

## 6. Item D3 attacked: where can the spin factor 2 come from? (2026-12-13, after the owner's "how resolve... need other lit?")

Literature check: none of Kähler 1962, Becher–Joos 1982, Rabin 1982, Fröhlich–Gabbiani 1990
or Wen 1992 is in `library/INDEX.md`. arxiv.org is still blocked, so the statements below lean
on standard results and are marked where they do.

**6a. No internal invariant of the strand category separates spin from isospin (scope b,
given the category).** The ribbon twist and the Frobenius–Schur indicator are the invariants
that encode statistics. For the self-dual U_q(sl₂) fundamental (the rank-two strand space
under convention D, see the 2026-12-06 weak-doublet audit) the indicator is −1, so the
fundamental is pseudoreal, and this holds for *every* SU(2) doublet. Spin-½ and weak isospin
are both SU(2) doublets, so no computation inside this category can tell them apart.
Which SU(2) rotates space is information external to the category. This is the same
separation the Coleman–Mandula theorem enforces between internal and spacetime symmetry.
So the twist test proposed in the thread cannot settle D3, and it was not run.

**6b. The weak doublet cannot supply the conductance factor 2 (scope b, conditional on the
Standard Model charge assignment).** Landauer's factor 2 needs two degenerate states that
*both carry charge e*. The weak doublet's states are (ν_L, e_L), with charges Q = T₃ + Y/2 =
(0, −1) for Y = −1. Only one of them conducts, so the weak doublet gives a factor 1 to the
charge conductance, never 2. If the rank-two strand space is the weak doublet (the N46
reading), then spin degeneracy needs a **second**, independent doublet. The charges
themselves are imported, since QOU has no derived electric charge (row D2).

**6c. A candidate second doublet already sits in the corpus, untested.** The odd Dirac
operator of `thm:cellular-dirac-bridge` is the Kähler–Dirac operator d + δ on cochains. On a
d-dimensional complex the 2^d cochain components of a cell decompose as
2^⌊d/2⌋ spinor × 2^⌈d/2⌉ "tastes" (Kähler 1962; Becher–Joos 1982; Rabin 1982). For d = 3
this is 8 = **2 spin** × 4 tastes. The 2 would then be a spin-½ doublet acted on by lattice
rotations, independent of the weak doublet. The cost is the 4 tastes. This is
Nielsen–Ninomiya doubling, and it is the same obstruction the N-table premise **P-chiral**
(owner ruling 2026-12-13, PR #14091) already names. A spin route through Kähler–Dirac
therefore inherits P-chiral rather than adding a new premise. Not yet done: the
corpus's complex is 2-dimensional in that theorem, and the d = 3 decomposition has not been
written or checked in Lean.

**Net.** D3 now splits cleanly. The rank-two strand space cannot be the conductance spin
(6b), and nothing internal can make it spin (6a). The live candidate is the Kähler–Dirac
spinor (6c), at the price of P-chiral. Literature to ingest for 6c: Kähler 1962, Becher and
Joos 1982, Rabin 1982. For item D1 (charge quantum per strand): Wen 1992, Fröhlich and Zee 1991.

## 7. The 3D Kähler–Dirac split, proved (owner card tap 2026-12-13 16:21Z, "Prove the 3D split in Lean")

Lean: `MathlibExt/Electrical/KahlerDiracSpin.lean`, lean-direct exit 0, axioms `propext,
Classical.choice, Quot.sound`. It contains no matrices (the matrix-use ratchet). Each operator
is a signed bit-flip on cochains `c : Fin 8 → A`, over any commutative ring `A`.

| Statement | Lean | Meaning |
|---|---|---|
| `Lᵢ Lⱼ + Lⱼ Lᵢ = 2δᵢⱼ` | `Lop_clifford` | left Kähler product by `e_i` (the spin action) is a Clifford action |
| `Rᵢ Rⱼ + Rⱼ Rᵢ = 2δᵢⱼ` | `Rop_clifford` | right product (the taste action) is too |
| `Lᵢ Rⱼ = Rⱼ Lᵢ` | `Lop_Rop_comm` | spin and taste commute |
| `(Lᵢ Lⱼ)² = −1`, `i ≠ j` | `σL_pair_sq` (sign form) | rotation Casimir `S² = −¼ Σ (LᵢLⱼ)² = 3/4` on every component |

So all eight cochain components of a 3-cube are spin one-half under the left action. The count
8 = 2 × 4 (four copies of the 2-dimensional irreducible) follows from the dimension of the
spin-½ irreducible. That last step is standard and is not formalised.

**What this does and does not establish.**
- It establishes a spin-½ doublet built from cochains alone, **independent of the weak
  doublet**. This is the second doublet that §6b says conductance needs.
- It does **not** show that the corpus's odd Dirac operator on a 3-dimensional complex
  factors as `Σᵢ Lᵢ ∂ᵢ`. `thm:cellular-dirac-bridge` is stated for 2-dimensional complexes,
  and on a lattice the identification holds only up to the taste-mixing terms of Becher–Joos.
- The four tastes are the doubling the premise P-chiral names, and they are not removed here.
- Whether the left action is the **spatial** rotation group is still a reading. It is the
  rotation group of the cube's own coordinate axes, which is the natural candidate.

Next steps, not started: extend `thm:cellular-dirac-bridge` to 3-dimensional complexes; ingest
Kähler 1962, Becher–Joos 1982 and Rabin 1982 (needs arxiv.org or journal access).

## 8. The Kähler–Dirac operator on the cubical lattice ℤ³ (owner, 2026-12-13 16:41Z, "do so")

`MathlibExt/Electrical/KahlerDiracLattice.lean`, sorry-free, axioms `propext`,
`Classical.choice`, `Quot.sound`, strangler clean on 13 ratchets. Stated over any commutative
ring `A` acting on a module `M`, with the forward and backward differences `a i = s_i − 1`,
`b i = 1 − s_i⁻¹` left as arbitrary elements of `A` (commutativity of `A` is the commutativity
of lattice translations; nothing else about them is used). No matrices.

| Theorem | Statement |
|---|---|
| `dOp_dOp`, `δOp_δOp` | `d ∘ d = 0`, `δ ∘ δ = 0` |
| `dOp_transpose` | `δ` is the transpose of `d` with `a ↦ −a`; with the `ℓ²` adjoint `(s−1)† = −(1−s⁻¹)` this is `δ = d†` (summation by parts not formalised) |
| `kd_sq` | `D² = −Σᵢ aᵢbᵢ` on all eight components, i.e. `D² = −Δ` (lattice Laplacian) |
| `kd_split` | `2D = Σᵢ Gᵢ(aᵢ+bᵢ) + Σᵢ Lᵢ(aᵢ−bᵢ)`: central-difference spin Dirac term plus a second-difference taste-breaking term (Becher–Joos 1982) |
| `Gop_clifford`, `Top_clifford`, `Gop_Top_comm` | spin `Gᵢ` and taste `Tᵢ` actions each satisfy `γᵢγⱼ+γⱼγᵢ = −2δᵢⱼ` and commute |

Correction found while proving: the plain right action `R` does **not** commute with `G`;
the taste action that does is `R` twisted by the grade sign in its own direction (`σT`).
Nothing here identifies the four tastes with generations; that stays the N-table premise
P-chiral.

## 9. Two pasted reviews (owner, 2026-12-13 16:53Z), assessed

- **A (ribbon twist cannot separate spin from weak isospin): agreed**, already §6a. The
  factor 2 is taken from the spatial Kähler–Dirac spinor (§7, §8).
- **B (no Chern–Simons edge in a non-chiral wire): agreed.** `e²/h` per mode follows from
  the 1D identity velocity × density of states = 1/h for any dispersion. The `h` there is
  Planck's constant, not QOU's `ℏ_q`; the identity is imported kinematics.
- **C (Büttiker zero-current probe = Kron elimination): the strong form is false.** A fully
  coupled probe gives `1/T = 1/T₁ + 1/T₂` (one extra contact resistance). Proved instead,
  `Transmission.probe_eq_incoh_half`: the probe composite equals the incoherent composite of
  `T₁`, an extra scatterer of transmission `1/2`, and `T₂`. Checked exactly at
  `(1,1)`, `(1/3,3/4)`, `(2/5,1/7)`.
- **D (many channels): agreed.** The composition law is per channel or for the ensemble
  mean; individual transmission eigenvalues are bimodal (DMPK; Beenakker 1997). Scope note
  for the remark.
- **Sodium critique: agreed on all points** ((1+λ) cancels in DC resistivity, so the band
  mass; Umklapp dominates; point-ion Ziman fails by about 10×; the pseudopotential node at
  `2k_F`; Bohm–Staver gives longitudinal sound only). Owner chose "Remark only" (16:56Z): the
  stage-1 probe is withdrawn before it ran (preregistration kept as the record).

## 10. Uploaded papers as hints for sodium (owner, 2026-12-13 16:57Z)

Trachenko et al. (Sci. Adv., abc8662): `v_u/c = α √(m_e/2m_p)`, the one material bound set by
QOU's two dimensionless constants alone. Willand et al. 1212.6011: pseudopotentials from
all-electron atomic theory, no solid-state fit. Savrasov & Savrasov 1996: about 10 %
resistivities, but not for Na. Poncé et al. 2016 (EPW) and Giustino 2017: the full chain;
Giustino §II notes Bloch's model drops Umklapp. Two uploads (cond-mat/9512004, astro-ph
1601.03542) are off-topic. Verdict: no route gives QOU a role beyond `α, m_e, m_p/m_e`; the
cheapest honest chain is pseudopotential → DFT → DFPT → EPW, which tests DFT, not QOU.

## 11. Gaps B and C from the owner's review (2026-12-13 18:27Z) — preregistration

Written before any Lean was compiled for these items. The predictions below are fixed;
the results section (§12) reports against them.

**Literature, read first.**
- Büttiker, *Role of quantum coherence in series resistors*, PRB 33 (1986) 3020, and
  Bandopadhyay–Chaudhuri–Jayannavar, arXiv:0712.3922, §II: full dephasing of two barriers by
  absorbing and reinjecting electrons gives Ohm's law in the form `1/G = 1/T₁ + 1/T₂`
  (each barrier keeps its own contact). Random-phase averaging gives instead
  `1/G = 1/T₁ + 1/T₂ − 1`, which is the `IsIncoh` law of PR #14135. The two are different
  limits and the paper says so.
- Büttiker, *Four-terminal phase-coherent conductance*, PRL 57 (1986) 1761 (held as
  `buttiker1986`): a single scatterer's four-terminal resistance is `(h/e²)·R/T`, the
  two-terminal one `(h/e²)·1/T`; the difference is one Sharvin contact `h/e²`.
- Beliakova–Blanchet–Contreras, *Spin modular categories*, arXiv:1411.4232: a spin
  refinement needs an **invertible** object `t` with twist `θ_t = −1` (their Lemma 5.2). It
  is a dimension ±1 object, not a doublet.
- Snyder–Tingley, *The half-twist for U_q(g) representations*, arXiv:0810.0084 (held as
  `snyder-tingley-2009-half-twist`): for `U_q(sl₂)` only the non-standard ribbon element is
  the square of a half-twist; under it the fundamental has twist `−q^{3/2}` and dimension
  `−[2]_q`, so `−1` and `−2` at `q = 1` (the fermionic sign).

**Gap C, predictions.**
- C1. Eliminating a fully coupled zero-current probe (Kron / Schur complement of the probe
  node in the three-terminal conductance Laplacian) gives `T_p(T₁+T₂) = T₁T₂`, and this is
  strictly below the `IsIncoh` value whenever `0 < T₁, T₂`. So the review's target,
  "recover reflection-ratio addition from probe elimination", is predicted to **fail** for a
  single fully coupled probe: the probe adds one contact.
- C2. Reflection-ratio addition **is** Kron elimination of the internal zero-current nodes of
  a series network built from one Sharvin contact (resistance 1 in units `h/e²`) and each
  scatterer's four-terminal resistance `(1−Tᵢ)/Tᵢ`. Predicted to prove in Lean with no
  hypothesis beyond `Tᵢ ≠ 0`, current `≠ 0`.
- C3. A general three-node Kron lemma (direct edge `c` plus edges `a`, `b` through the
  eliminated node) gives effective conductance `c + ab/(a+b)`; C1 is its `c = 0` case.

**Gap B, predictions.**
- B1. Landauer's factor is the charge-weighted channel count `tr(Q²)` over the internal
  doublet. For a doublet carrying an `sl₂` action, `Q` commutes with `E` and `F` iff `Q` is a
  scalar `c`, and then `tr(Q²) = 2c²`: the factor 2. Predicted to prove over any commutative
  ring.
- B2. For the weak-isospin doublet `Q = T₃ + Y`, `Q` does not commute with `E`, and
  `tr(Q²) = ½ + 2Y²`; at the lepton value `Y = −½` this is `1`, not `2`. So the weak doublet
  cannot supply the factor 2 (its second component, the neutrino, carries no charge).
- B3. The twist `−1` (Snyder–Tingley non-standard ribbon; BBC spin object) fixes Fermi–Dirac
  statistics, which Landauer's `f_L − f_R` needs, but not the count 2: BBC's spin object is
  invertible. Predicted verdict: the factor 2 is the spin doublet, a charge-commuting
  multiplicity, with `θ = −1` as its statistics; not weak isospin. Charge on a strand stays
  imported.

## 12. Gaps B and C — results against the §11 preregistration

All Lean below: lean-direct exit 0 (`-DautoImplicit=false -s 65536`), axioms only `propext`,
`Classical.choice`, `Quot.sound`, no `sorry`, no measured value.

| Prediction | Result | Lean |
|---|---|---|
| C3 three-node Kron gives `c + ab/(a+b)` | holds (cleared: `I(a+b) = (c(a+b)+ab)(V₀−V₂)`) | `Transmission.kron_three` |
| C1 probe gives `T_p(T₁+T₂) = T₁T₂`, strictly below `IsIncoh` | holds; the review's target fails as predicted | `probe_kron`, `probe_lt_incoh` |
| C2 reflection-ratio addition = Kron of internal nodes of contact + four-terminal resistances | holds, hypotheses only `I ≠ 0` | `incoh_of_series_network` |
| B1 `Q` commuting with `sl₂` is scalar, `tr(Q²) = 2c²` | holds over any commutative ring | `DoubletCharge.charge_scalar_of_commute` |
| B2 weak doublet: `4 tr(Q²) = 2 + 2y²`, `= 4` at `y = −1`; `Q` does not commute | holds (commuting would force `2 = 0`) | `weak_charge_trace`, `weak_charge_trace_lepton`, `weak_not_commute` |
| B3 twist `−1` fixes statistics, not the count | literature (BBC spin object is invertible) | — |

**Gap C verdict.** The incoherent law is derived as Kron elimination, but of the right
network: one Sharvin contact in series with each scatterer's four-terminal resistance
`(1−Tᵢ)/Tᵢ`. A single fully coupled Büttiker probe gives `1/T₁ + 1/T₂` instead, one contact
too many, which is the "Ohm's law" limit of Büttiker 1986 and Bandopadhyay et al. 2007. What is
still imported: the four-terminal resistance `R/T` of a scatterer (Büttiker 1986 PRL) and the
claim that dephasing produces this network rather than the probe one.

**Gap B verdict.** The factor 2 is a charge-commuting doublet, i.e. spin, not weak isospin:
the weak doublet gives `tr(Q²) = 1`. The `θ = −1` twist (Snyder–Tingley non-standard ribbon,
dimension `−[2]_q`) supplies the fermionic sign that Landauer's `f_L − f_R` needs; BBC's spin
refinement uses an invertible `θ = −1` object, so it does not by itself give a doublet. Still
imported: that `tr(Q²)` is the Landauer weight (Kubo/Landauer), and charge on a strand.
