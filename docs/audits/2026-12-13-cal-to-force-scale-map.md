# CAL-1/2/3 and the three gauge-force scales: literature first

Date: 2026-12-13. Bean: qou-jpyb (related qou-mr0u). Thread "Derive weak-mixing running period".
Owner, 13:58Z: *"CAL 123 should be pretty directly associated to alpha_i's..."*; 13:59Z *"go"*.
Status of the owner's idea here: an intuition seed, not a premise. Nothing is wired.

## 1. What the corpus does now

Source: `introduction/intro-sm-26-parameters.md`, rows 11, 16, 22.

| coupling | route today | calibration it leans on |
|---|---|---|
| alpha_EM (gives alpha_1, alpha_2 with sin^2) | Bring-Schwinger fixed point at q0 | CAL-2, through q0 |
| alpha_2 (via sin^2 theta_W) | 3/8 at M_U (identification, ruled 2026-12-13) then running | CAL-2 through q0; M_U not derived |
| alpha_3 = alpha_s | Lambda^(3) = (q0^2+2) m_p/[3]^2, then upward running | CAL-2 (m_p and q0), not CAL-3 |

All three ride on CAL-2. CAL-3 does not enter the strong coupling.

## 2. A dimensional obstacle and how the literature gets around it

The couplings are dimensionless and CAL-1 is a unit, so CAL_i <-> alpha_i cannot hold as a
direct equality. Dimensional transmutation turns each coupling into a scale Lambda_i, and
the map can be stated between the calibrations and those scales.

## 3. Literature

- **Lattice QCD sets the strong-coupling scale from the pion weak decay.** The ALPHA
  collaboration's three-flavour Lambda parameter, and from it alpha_s(M_Z), uses the
  pion and kaon decay constants f_pi, f_K as the physical scale (Bruno et al., Phys. Rev.
  Lett. 119 (2017) 102001, arXiv:1706.03821). f_pi is what the pion decay width
  (canonical CAL-3, D_pi) measures:
  Gamma(pi -> mu nu) = G_F^2 |V_ud|^2 f_pi^2 m_pi m_mu^2 (1 - m_mu^2/m_pi^2)^2 / (8 pi).
  So the owner's pairing CAL-3 <-> alpha_3 is the standard scale-setting in QCD, provided
  CAL-3 is read as the decay width (through f_pi) and not as the mass m_pi.
- **m_pi alone cannot set alpha_s.** The pion is a pseudo-Goldstone boson; by
  Gell-Mann-Oakes-Renner (1968) m_pi^2 is proportional to the light-quark masses and
  vanishes in the chiral limit while Lambda_QCD stays fixed. So Lambda_QCD/m_pi is not a
  QCD invariant. In the chiral limit f_pi stays finite and scales with Lambda_QCD. This
  is a structural exclusion (scope b, invariant: chiral symmetry) of the proxy m_pi as
  the scale, not of CAL-3.
- **CAL-2 (D_beta) carries G_F**, i.e. alpha_2/M_W^2: the weak scale. Textbook.
- **CAL-1 (m_e) with alpha_EM** sets the atomic (Rydberg) scale; no gauge-unification
  meaning is known to us. This leg is the weakest.

## 4. What is missing for a test

A test of "CAL-3 sets alpha_s" with no fitting needs:

1. f_pi extracted from D_pi; this needs G_F, |V_ud|, m_mu. The corpus has m_mu derived,
   while v_weak (so G_F) and V_ud are Conditional.
2. **A framework-derived Lambda^(3)/f_pi.** The corpus has none. Its f_pi values are a
   menu (`f_pi = hbar_q m_p`, `f_pi = m_p/[9]_q`) in
   `computations/nuclear/deuteron_triton_coupled_tensor_probe.py`; a ratio chosen from
   that menu would be selection. Importing the lattice ratio would be an external
   computation.

So no probe is run yet: the deciding input (item 2) does not exist, and a run now could
only select. Next honest step: derive Lambda/f_pi (or f_pi/m_p) in the framework, then
preregister the comparison against the current m_p route, reporting both arms.

## 5. Formal-group-law reading of f_pi and Lambda_QCD (owner 14:02Z, preregistered)

Preregistration: `computations/probes/PREREGISTRATION_fgl_fpi_lambda_qcd.md`. Probe:
`computations/probes/fgl_fpi_lambda_qcd_probe.py`. Reading R-fpi: f_pi = unit x c(q0),
c a formal-group coordinate of q0. Five coordinates x two units = 10 rows; comparison
f_pi ~ 92.2 MeV (physical), F ~ 86 MeV (chiral limit).

| c(q0) | value | unit m_p: f_pi (gap vs 92.2) | unit m_pi | Lambda3_corpus/f_pi |
|---|---|---|---|---|
| hbar_q = 1 - 1/q (multiplicative law) | 0.099080 | 92.97 MeV (+0.83 %) | 13.8 MeV (-85 %) | 3.521 |
| o = tanh ln q (hyperbolic law) | 0.103963 | 97.55 MeV (+5.8 %) | 14.5 MeV | 3.356 |
| ln q (common logarithm) | 0.104340 | 97.90 MeV (+6.2 %) | 14.6 MeV | 3.344 |
| s = 1 - 1/q^2 | 0.188345 | 176.7 MeV (+92 %) | 26.3 MeV | 1.852 |
| h = q - 1/q (not a group coordinate) | 0.209060 | 196.2 MeV (+113 %) | 29.2 MeV | 1.669 |

Lattice comparison: Lambda^(3) (ALPHA, about 341 MeV) / 92.2 = 3.70; corpus
Lambda^(3) = 327.34 MeV.

Reading, all scope (a):
- **f_pi / m_p = hbar_q** (the multiplicative formal-group coordinate of q0) lands
  within 0.83 % of the physical f_pi. It is the best of 10 rows, so a look-elsewhere
  factor of about 10 applies, and the corpus already used this value as a menu arm. It is
  a **near-match of a reading, not Derived**. One more caution: a parameter-free q0
  quantity has no reason to track the physical f_pi (with quark-mass effects) rather
  than the chiral-limit F, which it misses by 8 %.
- With the m_pi unit every coordinate misses by more than 60 %, consistent with GMOR
  (m_pi is not a QCD scale).
- **Lambda/f_pi:** corpus Lambda^(3) over the hbar_q m_p row is 3.52, against about 3.70
  from lattice: 5 % low, mostly because the corpus Lambda^(3) is 4 % below ALPHA.
- **What it would mean for the CAL map.** If f_pi = hbar_q m_p, f_pi is fixed by CAL-2
  (m_p and q0). The pion width D_pi = G_F^2 |V_ud|^2 f_pi^2 m_pi m_mu^2 (...)/8pi would
  then carry its strong scale from CAL-2, and CAL-3's independent content would sit in
  m_pi (the quark-mass / chiral-breaking scale) and G_F, not in f_pi. This cuts against a
  clean "CAL-3 <-> alpha_3" pairing; reported as found.
- Literature for the group-law view of running: Bogoliubov and Shirkov (1955-56), where
  the renormalization group is the functional equation of a one-parameter group on the
  invariant charge; its logarithm is integral dg/beta(g) = ln mu. One-loop running is the
  law 1/F = 1/x + 1/y on the coupling. No literature identifies f_pi with a formal-group
  coordinate of a deformation parameter that we found.

Nothing selected or wired.

## 6. Two-dimensional reading: strong x chiral (owner 14:07Z, card 14:09Z, preregistered)

Lean: `QOU/StandardModel/ChiralTwoDimFormalGroup.lean` (law multiplicative x additive;
associativity, commutativity, unit, chiral-limit subgroup; sorry-free, lean-direct exit 0).
Preregistration: `computations/probes/PREREGISTRATION_chiral_two_dim_fpi.md`. Probe:
`computations/probes/chiral_two_dim_fpi_probe.py`. Reading: F (chiral limit) = m_p c(q0);
y = m_pi^2/(4 pi F)^2 from CAL-3; F_pi = F(1 + y l4bar) (Gasser-Leutwyler, one loop).

| c | F (MeV) | y | l4bar needed for F_pi = 92.2 | F_pi at lattice l4bar 4.4 | verdict |
|---|---|---|---|---|---|
| hbar_q | 92.97 | 0.01427 | -0.58 | 98.80 (+7.2 %) | negative |
| o | 97.55 | 0.01296 | -4.23 | 103.11 (+11.8 %) | negative |
| ln q | 97.90 | 0.01287 | -4.52 | 103.44 (+12.2 %) | negative |
| s | 176.7 | 0.00395 | -121 | 179.8 | negative |
| h | 196.2 | 0.00321 | -165 | 198.9 | negative |

All five rows are scope-(a) negatives: with F read off a q-coordinate, the chiral log
(l4bar > 0) pushes F_pi further above data. The 1-dim near-match of section 5 therefore
does not survive as a chiral-limit reading.

**Not preregistered, recorded as an observation only:** the opposite assignment (q-coordinate
= the physical point, F_pi = m_p hbar_q, then F = F_pi/(1 + y l4bar) with lattice l4bar)
gives F about 86.7 MeV against FLAG's F about 86.2 MeV. That uses the lattice l4bar and was
seen after the run, so it is a hypothesis for a new preregistration, not a result.

## 7. Length scales under the force-scale reading (owner 14:09Z)

Owner: *"does this help break apart the length issues? needed three length scales"* (with
the diatomic-spectra work, where the H2 bond length needed lambda_C and alpha, and the
nuclear length lambda-bar_pi was 3.7e4 too small; /mnt/project-files/diatomic-spectra/
causal-distance-findings.md).

| force | length | value | calibration under the reading |
|---|---|---|---|
| electromagnetic | lambda_C = hbar/(m_e c); Bohr a0 = lambda_C/alpha | 386 fm; 52 918 fm | CAL-1 (with alpha) |
| strong (hadron core) | hbar c/F or hbar c/Lambda_QCD | about 2.1 fm; about 0.6 fm | CAL-2 (m_p, q0), if f_pi = hbar_q m_p |
| chiral (nuclear force range) | lambda-bar_pi = hbar/(m_pi c) | 1.41 fm | CAL-3 (m_pi) |
| weak | hbar c/M_W | 2.5e-3 fm | CAL-2 (G_F) |

What it does: it says which calibration owns which length, and the 2-dim group separates
the two nuclear lengths (core 1/F and range 1/m_pi) that a single q-direction mixes. It
explains the diatomic result: molecular lengths sit on the EM row, so a nuclear length can
only reach them through alpha. What it does not do: derive any new ratio. The molecular
factor g(period, bond order) stays open, and every cross-row ratio is a coupling (alpha,
m_pi/F, ...), so the open question becomes those couplings.

## 8. What Lean proves over CommRing R (owner 14:14Z)

`QOU/StandardModel/CouplingGroupLaws.lean` (sorry-free; axioms propext, Quot.sound,
Classical.choice only; lean-direct exit 0), division-free over any commutative ring:

- `oneLoop_compose`: one-loop running a -> a/(1 + b t a), in cleared form, composes by
  adding log-steps; it is the Möbius action of the unipotent [[1,0],[bt,1]], i.e. the
  additive group on 1/a.
- `boost_mul`, `boostMul_assoc`: the hyperbolic formal group law F = (x+y)/(1+xy) of the
  coordinate o is the product of boost matrices [[1,x],[x,1]]. Running and q-rapidity are
  two one-parameter subgroups of GL_2(R).
- `hecke_roots`, `o_is_trace_over_gap`, `o_cayley`: with q a unit, the crossing's Hecke
  eigenvalues q and -q^-1 satisfy x^2 = h x + 1, and o = h/[2] is their sum over their gap,
  with Cayley form (1+o)/(1-o) = q^2. So the formal-group coordinate is braid data.

Not provable, and not claimed: that alpha, m_pi/F or any other measured coupling equals one
of these expressions. That is an identification or a conditional premise. What Lean adds is
that the *structure* of running (a group law) and the *coordinates* (braid eigenvalues) are
ring-level facts, so a future identification "coupling = braid-coordinate expression" would
transport the running law with it.

## 9. Reverse assignment: hbar_q m_p as the physical f_pi (preregistered after contamination)

Preregistration: `computations/probes/PREREGISTRATION_fpi_physical_hbar_reading.md`; probe
`fpi_physical_hbar_reading_probe.py`. Chiral limit from CAL-3 m_pi with lattice l4bar.

| c | F_pi = m_p c | F at l4bar 4.1 / 4.4 / 4.7 | F vs FLAG 86.2 | F_pi/F | verdict |
|---|---|---|---|---|---|
| hbar_q | 92.97 (+0.83 %) | 87.16 / 86.71 / 86.24 | +0.59 % | 1.072 | near-match (reading) |
| o | 97.55 | 92.05 / 91.62 / 91.19 | +6.3 % | 1.065 | negative |
| ln q | 97.90 | 92.43 / 92.00 / 91.57 | +6.7 % | 1.064 | negative |
| s | 176.7 | 173.6 | +101 % | 1.018 | negative |
| h | 196.2 | 193.3 | +124 % | 1.015 | negative |

The hbar_q row passes both tests, best of five, and its F_pi/F = 1.072 sits inside the
lattice range 1.062-1.077. It was seen before preregistration and uses the external l4bar,
so it is a near-match of a reading, not Derived. To promote it would need: a proof or
identification of F_pi/m_p = hbar_q, and a framework l4bar.

## 10. Two-loop running and the Λ invariant (Lean, 2026-12-13)

Files: `QOU/StandardModel/TwoLoopRunningInvariant.lean` (`F_straightens`, over a commutative
ring) and `QOU/Transcendental/StandardModel/TwoLoopRunningInvariant/{HasDerivAtF,LambdaInvariant}.lean`
(one archimedean step each) and `QOU/StandardModel/TwoLoopRunningInvariant/FOneLoop.lean` (lean-direct exit 0, axioms
`propext, Classical.choice, Quot.sound`). With `u = α⁻¹`, `t = ln μ`, and running
`du/dt = b₀ + b₁/u`:

| theorem | content |
|---|---|
| `hasDerivAt_F` | `F(u) = u/b₀ − (b₁/b₀²)·log(b₀u + b₁)` has `F' = u/(b₀u + b₁)` |
| `F_straightens` | `F'·(b₀ + b₁/u) = 1`, so `F` turns the flow into a translation |
| `lambda_invariant` | along any solution, `F(u(t)) − t` is constant: the two-loop Λ |
| `F_one_loop` | at `b₁ = 0`, `F = u/b₀`, which is the one-loop additive law of `CouplingGroupLaws` |

What this establishes is structural: at two loops, Λ is exactly the conserved coordinate of a flow
that is additive in `u`, corrected by the `G_m` logarithm. That is the 2-dim (additive × multiplicative)
law asked about in §8.

What it does not give:
- the values of `b₀` and `b₁`, which are standard SM group theory and are not derived from the corpus here;
- a value of Λ, or of Λ/f_π, which is what the strong leg of the CAL reading still needs.

The `exp` in `Λ = μ·exp(−F)` is left in log form. Lifting it to a ring-first divided-power statement is
not attempted here.

## 11. The values of b₀ and b₁ from the corpus colour group (2026-12-13)

Owner request: work the two open items of §10. File:
`QOU/StandardModel/StrongBetaCoefficients.lean`, lean-direct exit 0, axioms `propext, Classical.choice,
Quot.sound`, no `sorry`.

**Literature first.** The coefficients are the Gross–Wilczek one-loop value [grosswilczek1973] and the
Caswell two-loop value [caswell1974]:
`b₀ = (11/3)C_A − (4/3)T_F n_f`, `b₁ = (34/3)C_A² − 4C_F T_F n_f − (20/3)C_A T_F n_f`.
These are standard results and are cited, not re-derived.

**What the corpus supplies.** `N = 3` is from `prop:color-su3-from-g2` (the colour triple is of complex
type). The SU(N) Casimirs `C_A = N`, `C_F = (N²−1)/(2N)`, `T_F = 1/2` are group theory. The flavour count
`n_f = 6` is three generations times two quarks; the generation count is from
`annulus-index-generation-count`, an identification conditional on H1–H4, so `n_f = 6` carries that tier.

| theorem | content |
|---|---|
| `b0x3_casimir`, `b1x3N_casimir` | over any `CommRing`, with the Casimir relations as hypotheses, the cleared forms `3b₀ = 11N − 2n_f` and `3N·b₁ = 34N³ − 3(N²−1)n_f − 10N²n_f` |
| `b0_corpus`, `b1_corpus` | at `N = 3, n_f = 6`: `b₀ = 7`, `b₁ = 26` |
| `af_iff` | at `N = 3`, asymptotic freedom (`b₀ > 0`) iff `n_f ≤ 16` |
| `b1_neg_iff` | at `N = 3`, `b₁ < 0` iff `n_f ≥ 9` |
| `corpus_below_conformal_window` | `n_f = 6` is asymptotically free and has `b₁ > 0`: no Banks–Zaks fixed point |

So b₀ and b₁ now follow from the corpus colour group and generation count, with the generation count
at identification tier. The six-flavour values are the full-flavour coefficients; below a quark
threshold the active `n_f` drops (the two-stage threshold question, gap S2), and that choice is not
made here.

**Λ/f_π.** Not attempted. In the chiral limit of QCD with `N = 3`, Λ/f_π is a pure number of the
theory with no free parameter, but it is fixed by nonperturbative dynamics (lattice QCD computes it).
The two-loop invariant of §10 fixes how Λ runs, not its ratio to f_π. Closing it needs new corpus
structure, such as a derivation of the chiral condensate scale. Any probe toward it will be
preregistered first.

## 12. Λ/f_π through a q-Bessel / q-Jacobi dispersion: literature mapping (owner card 2026-12-13 17:12Z)

The owner asked whether a q-Bessel / q-Jacobi dispersion route reaches Λ/f_π, and chose "literature
mapping first" on the card. This section is that mapping. It runs no probe and changes no number.

**The target.** In the chiral limit, f_π (written F) and Λ_MS‾ are both renormalisation-group
invariant scales of the same theory, so F/Λ is a pure number. It depends on the number of light
flavours, and the literature quotes it at n_f = 2 or 3, not at the n_f = 6 of §11. Which n_f applies
is the two-stage threshold question (gap S2). It has to be settled before any value can be compared.

**Two literature routes to F/Λ.**

1. *Pagels–Stokar dispersion* [Pagels–Stokar 1979; corrections in hep-ph/9703304]. f_π² is an
   integral over Euclidean momentum of the dynamical quark mass function Σ(k²):
   `f_π² = (N_c/4π²) ∫ dk² k² Σ (Σ − k²Σ′/2) / (k² + Σ²)²`.
   Here N_c = 3 comes from the corpus. Σ comes from the Schwinger–Dyson gap equation, and that is
   where the nonperturbative input sits. Λ enters through the ultraviolet tail of Σ, which runs with
   the coupling.
2. *RG-optimised perturbation* [Kneur–Neveu, arXiv:1108.3501]. F/Λ is computed to third order in a
   variationally optimised expansion at n_f = 2. With the measured F as input it gives
   Λ^{(2)} ≈ 255 (−15, +40) MeV. The route needs the three-loop coefficients and a scheme (MS‾).

**What the corpus q-families supply.** The source is
[pair-determines-dispersion-lit](../../folio/quantum-observable-universe/braids-and-knots/pair-determines-dispersion-lit.md),
with the dispersion table beside it.

| family | pair | what it fixes |
|---|---|---|
| little q-Jacobi | compact, (SU_q(2), T×T) | one length: the hard edge at the end of the Jackson lattice, x = 1 |
| Hahn–Exton q-Bessel | flat contraction E_q(2) | no length: a dilation by q leaves it invariant, so a scale is fixed only modulo q₀^ℤ |

So the q-families supply a *measure*: Jackson integrals on q-Hankel shells in place of ∫dk², an
infrared end from the hard edge, and a continuum from the contraction. They do not supply the
*dynamics*. Neither family is a gap equation, and Σ(k²) is what carries F.

**The steps a q-route would need, and their tier.**

| step | what it says | tier |
|---|---|---|
| D1 | the Pagels–Stokar integral becomes a Jackson integral on the q-Hankel lattice | a choice of discretisation (Reading) |
| I1 | the quark mass function Σ is a q-Bessel or q-Jacobi object (which one, and which order ν) | identification |
| I2 | Λ is the hard edge, or the point where little q-Jacobi passes to Hahn–Exton (a q-Mehler–Heine limit) | identification |
| H1 | the power of q₀ left free by the q-Bessel dilation symmetry | **selection hazard**: choosing it by the measured F/Λ is a fit |
| S | Λ_q of the q-scheme is matched to Λ_MS‾ by a one-loop constant (as in Celmaster–Gonsalves for momentum schemes) | standard matching, needs the q-scheme one-loop vertex |
| N | n_f = 2 or 3 light flavours | waits on gap S2 |

**What is not held.**
- No gap equation for a quark mass function exists in the corpus. A corpus-grep of `folio/`,
  `computations/`, `docs/audits/` and beans for "gap equation" and "Schwinger–Dyson" finds only the
  nuclear BCS pairing gap equation (bean qou-r6r0, `pairing_strand_scale/PREREGISTRATION_BCS.md`)
  and a planned U(1) self-energy for α_em (bean qou-l4t2). Neither is a chiral quark gap equation.
- The q-Mehler–Heine limit (little q-Jacobi → Hahn–Exton) is cited, not formalised. The dispersion
  table warns that connection formulas must be re-derived at q₀ > 1.
- Pagels–Stokar, Kneur–Neveu, Koelink 1994 and Koornwinder–Swarttouw 1992 are not ingested in
  `library/`. Only bibliography entries exist for the last two.
- The one earlier hard-edge test in the corpus (`qjacobi_hard_edge_sigma`, nuclear surface width)
  was a scope-(a) negative: J1 and J2 failed.

**Assessment.** Read this way the route needs two identifications (I1, I2) and carries one selection
hazard (H1). A derived F/Λ needs a dynamical equation for Σ in the q-variable. The families give the
lattice and the edges but not that equation. So the dispersion idea is consistent with the corpus,
but as it stands it would produce a reading, not a derivation.

**Proposed next steps, for the owner to choose. Nothing here runs yet.**
1. Ingest Koelink 1994 and Koornwinder–Swarttouw 1992, and state the q-Mehler–Heine limit at q₀ > 1
   (Lean over a CommRing where it is algebraic). This removes the "cited, not formalised" gap and
   decides whether I2 can be a theorem rather than an identification.
2. Look in the literature for a q-difference Schwinger–Dyson / gap equation, for example on a
   q-lattice or in quantum-group gauge theory. Only if one exists does I1 become derivable.
3. Only after 1 and 2: preregister a single Jackson–Pagels–Stokar evaluation with I1, I2, n_f and
   the q₀ power fixed in writing before the run. The measured F/Λ is used only to score.

### 12a. Step 1 done: the q-Mehler–Heine limit (owner "1 2 3", 2026-12-13 17:20Z)

**Sources.** Koornwinder–Swarttouw 1992 (arXiv:1208.2521) and Morita 2011 (arXiv:1105.1998) were
already in `library/` (`arxiv-1208.2521v1`, `arxiv-1105.1998v3`) but have no row in
`library/INDEX.md`. The tier-1 grep missed them because the index is stale, the trap the
corpus-grep checklist warns about. Koelink–Swarttouw 1994 on the q-Bessel zeros and q-Lommel
polynomials (arXiv:math/9703215) is newly ingested as `library/arxiv-math-9703215v1`. Koelink 1994
(Duke) is not on arXiv and is not held. The limit itself is in Koornwinder–Swarttouw, so the
Duke paper is not needed for this step.

**The limit.** Koornwinder–Swarttouw Proposition A.1, for `0 < q < 1`:
`lim_{n→∞} ₂φ₁(q⁻ⁿ, qⁿ⁺¹ab; qa; q, qⁿx) = ₁φ₁(0; qa; q, x)`, uniformly on compact sets. This takes the
little q-Jacobi polynomials to the Hahn–Exton q-Bessel function. At `q₀ > 1` it applies with
`p = q₀⁻¹ ∈ (0, 1)`.

**Lean.** [`QOU/SpecialFunctions/QMehlerHeineTerm.lean`](../../folio/quantum-observable-universe/lean/QOU/SpecialFunctions/QMehlerHeineTerm.lean)
proves, over any commutative ring with `q` a unit, the exact termwise identity on which the proof rests. For `k ≤ n`:
`(q⁻ⁿ;q)ₖ (qⁿ⁺¹ab;q)ₖ (qⁿx)ᵏ = (-1)ᵏ q^{k(k-1)/2} xᵏ ∏_{j<k}(1 − q^{n−j})(1 − q^{n+1+j}ab)`. It also
proves that the `₂φ₁` term vanishes for `k > n`. The theorems are `term_identity`, `qPoch_inv_pow_mul`
and `qPoch_inv_pow_eq_zero`. Lean-direct exits 0, with axioms `propext, Classical.choice, Quot.sound`
and no `sorry`. The analytic limit stays cited.

**What it does to the route.** The limit rescales `x ↦ qⁿx`, which shifts the lattice index
`k ↦ n + k`. The hard edge `x = 1` of the little q-Jacobi lattice sits at index `n`, so in q-Bessel
coordinates it is at `x = q⁻ⁿ`, and it goes to infinity as `n → ∞`. The limiting orthogonality is
Koornwinder–Swarttouw (2.11), a sum over all `k ∈ ℤ`, and it is invariant under the shift
`k ↦ k + 1`. So the limit object carries no length.

The consequence: a finite ratio between the hard-edge scale and the q-Bessel scale exists only at a
finite `n`, where it is `q^{±n}`. Identification I2 therefore cannot become a theorem that fixes a
number. It reduces to choosing the integer `n`, which is the same free power of `q₀` as hazard H1.
**I2 and H1 are one free integer, not two.** The scope is this construction. The statement says
nothing about other routes, for example a dynamical gap equation (step 2).

Choosing `n` by the measured F/Λ would be a fit. Any later test must fix `n` from corpus structure
in writing before it runs, or report F/Λ as a function of `n`.

### 12b. Steps 2 and 3 (owner "1 2 3")

**Step 2, a gap equation in a q-variable.** The literature has q-deformed NJL gap equations
(nucl-th/9902026, nucl-th/9905041, nucl-th/0012091, nucl-th/0509089). They deform the fermion
operator algebra and compute f_π and the dynamical mass in that model, but they keep NJL's cutoff
and coupling as fitted parameters, so they do not give F/Λ_QCD. A q-difference Schwinger–Dyson
equation for QCD, or a Jackson-integral gap equation, was not found. The searches are listed in the
preregistration. This is a negative about what was found, not a proof that none exists.

**Step 3, preregistration.**
[`computations/probes/lambda_fpi_jackson_pagels_stokar/PREREGISTRATION.md`](../../computations/probes/lambda_fpi_jackson_pagels_stokar/PREREGISTRATION.md)
is written and marked **not runnable**. Consecutive powers of q₀ differ by 11 %, so a scan over the
free integer n of §12a puts any target within about 5.5 % of some q₀ⁿ, and the test could not fail.
It becomes a test only when n, the mass function Σ, n_f and the scheme matching are fixed in writing
from corpus structure before any code. No code is written.

**Where the route stands.** The q-families supply the lattice and the edges. They do not supply F/Λ.
In this construction, the one number they could supply reduces to a free power of q₀. F/Λ stays open
in bean qou-jpyb.

### 12c. Options A and C (owner "A B C", 2026-12-13 17:35Z)

**C, the scale-free zero ratio: a scope-(a) negative.** Preregistered in
[`hahn_exton_zero_ratio/PREREGISTRATION.md`](../../computations/probes/hahn_exton_zero_ratio/PREREGISTRATION.md)
(commit 855e01d37) before any code, and scored once (183b9241c). At `Q = q₀⁻²`, `ν = 1/2`:
- j₂/j₁ = 1.99104, against ρ(1450)/ρ(770) = 1.890 ± 0.032. The miss is 3.2σ, so Z1 fails.
- It beats the Bessel null of 2 by only 0.009 (Z2 is nominal).
- The q-deformation at this base is a 0.5% correction to the bag ratio.

A ratio of zeros removes the free power of q₀, but what is left carries almost no q₀ content at the
first zeros.

**A, a derived integer for the hard edge: none found, so no test runs.** The corpus has three
integer-indexed objects near this route. None of them fixes the lattice index `n` of §12a.
- On the Cartan block of `O_q(SU(2))`, the little q-Jacobi polynomials are indexed by harmonic
  degree (`OqSU2LittleQJacobiBasis.lean`, `jacobiPoly n`). Every `n` is an eigenfunction, and
  nothing selects one for the strong sector.
- The colour tower's Hahn–Exton contiguity (`mtower-nucleon-colour-recurrence-and-jtp`, item 1)
  indexes the colour `k` by the Bessel **order** (`F_k(X) = Σ c_{k,m} X^{k+2m}`), not by the
  lattice position. So colour fixes `ν`, not `n`.
- `pair-determines-dispersion-lit` states that the compact pair has a hard edge and the flat
  contraction fixes no length. It assigns the edge no index.

Integers such as N_c = 3, b₀ = 7, b₁ = 26, or 9 strands have theorems of their own, but no theorem
ties any of them to `n`. Computing F/Λ at each of them would be a small `n`-scan: steps of 11%
over a handful of candidates, a selection hazard. So it is not run. This is an absence in the
corpus as searched (the six paths for "hard edge", "Mehler", "zonal" and "Cartan block"), not a
proof that no such integer exists.

### 12d. Option B scoped: a gap equation from the tower star formula

The nearest corpus object to a self-energy is
[`prop:vertex-operator-tower-graph`](../../folio/quantum-observable-universe/quantum-networks-and-entanglement/vertex-operator-tower-graph.md)
(Lean `VertexOperatorTowerStar.star_formula`). The traced inverse of the pivot on a μ-block is the
Kron reduction `Σ_{λ=μ+□} (y_λ/y_μ) Δ_{μλ}⁻¹` over the Bratteli star. Making it self-consistent,
with the outer pivot shifted by the inner traced inverse, gives a Stieltjes continued fraction along
the tower. That is the shape of a ladder Schwinger–Dyson equation.

Lean-first plan:
1. State the fixed-point map `Σ ↦ Σ_λ w_λ (Δ_λ − Σ)⁻¹` over a field.
2. Prove existence and uniqueness of the positive branch over an ordered field.
3. Only then ask whether the fixed point is a dimensionless number that could be compared with Λ/f_π.

**Hazard named now.** If the continued fraction must be truncated at a finite level `n`, that `n`
is the same free integer as in §12a. The route is worth running only if the fixed point exists for
the untruncated tower. Tracked as GAP bean `qou-377n`; this is multi-session.

### 12e. Option B, steps 1 and 2 in Lean (2026-12-14)

[`QOU/QuantumObservableUniverses/TowerGapEquation.lean`](../../folio/quantum-observable-universe/lean/QOU/QuantumObservableUniverses/TowerGapEquation.lean)
states the self-consistent star map and proves the fixed-point theorems on the **untruncated**
tower. The tower is taken as any locally finite graph: each vertex `μ` has a finite set of
children, conductances `p_{μλ} ≥ 0` and pivots `Δ_{μλ}`. The map is

`s_μ = ∑_{λ ∈ ch μ} p_{μλ} (Δ_{μλ} − s_λ)⁻¹`.

- `selfEnergy`: the map, defined over any commutative ring with `Ring.inverse` (step 1); the
  limit statement `iterate_tendsto` is in
  `QOU/Transcendental/QuantumObservableUniverses/TowerGapEquation/IterateTendsto.lean`.
- `exists_least_fixedPoint`: suppose the conductances out of each vertex sum to at most 1 and every pivot is at least 2. Then the map has a fixed point in `[0,1]^V`, and it is the least fixed point there. The proof is Knaster–Tarski on the complete lattice `V → [0,1]`. For the Markov weights `p = y_λ/y_μ`, the sum is exactly 1, because `y_μ = ∑_λ y_λ`.
- `fixedPoint_unique` and `iterate_tendsto`: suppose every pivot is at least some `D > 2`. Then the box contains exactly one fixed point. The map contracts sup-distances by `(D − 1)⁻²`, so the `k`-th iterate from any start in the box is within `((D − 1)⁻²)^k` of the fixed point. Cutting the tower at depth `k` with zero boundary is one such start. **So the cut depth disappears in the limit, and the free-integer hazard of §12d does not arise for this construction.**
- Lean-direct exits 0. The axioms are `propext, Classical.choice, Quot.sound`. There is no `sorry`. Existence uses the completeness of ℝ, while the map itself is algebraic.

Step 2 is done. The condition "pivot ≥ 2 against a conductance sum of 1" is the tower version of the discriminant condition `Δ² ≥ 4w` for the one-term equation `s(Δ − s) = w`. The least fixed point is the Stieltjes branch `(Δ − √(Δ² − 4w))/2`.

**Step 3 is blocked on one choice, recorded here before any number is computed.** The proposition's pivots are `Δ_{μλ} = a + b κ_{μλ}`. Here `κ` is the eigenvalue of the new-strand Jucys–Murphy element, `q^{2c}` for the content `c` of the added box. With `a ≥ 2`, `b ≥ 0`, the data are admissible with `D = a`. The fixed point at the root is then a function of `(a, b, q₀)`. It becomes a dimensionless number only once the corpus fixes the pivot `α = a + bJ` from structure. Choosing `(a, b)` to land on Λ/f_π would be a fit. No such choice has been found yet, and no number is computed. Bean `qou-377n` stays open on this point.

**Laplacian pivot: proved to have no fixed point (2026-12-14, scope (b) for this pivot).** One pivot candidate comes from structure rather than from the target: the vertex degree, which is the pivot Kron reduction of the graph Laplacian uses. In the star at `μ`, the leaf `λ` carries conductance 1 to its own children and `p_{μλ}` to `μ`, so its degree is `Δ_{μλ} = 1 + p_{μλ} ∈ (1, 2]`. `laplacian_no_fixedPoint` (same file, no `sorry`) proves the following. Suppose the conductances sum to 1. Suppose also that some vertex with a parent has two children of positive conductance; in the two-row Bratteli tower, the vertex `(1)` qualifies. Then the map `s_μ = Σ_λ p_{μλ}(1 + p_{μλ} − s_λ)⁻¹` has no fixed point that keeps every shifted pivot positive.

The proof runs in three steps:
1. Induction gives `s ≥ k/(k+1)` for every `k`, hence `s ≥ 1` everywhere.
2. Then each branch with positive conductance contributes at least 1, so `s_{(1)} ≥ 2`.
3. That makes the parent's shifted pivot `1 + p − s_{(1)}` non-positive, a contradiction.

So the bound `Δ ≥ 2` in `exists_least_fixedPoint` is not an artefact of the proof. The degree pivot is excluded, and step 3 still has no structural pivot. Nothing is computed.
