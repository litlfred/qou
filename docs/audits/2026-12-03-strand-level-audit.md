# Strand-level audit of the accuracy scorecard (2026-12-03)

Owner, in the magnetic-moment thread: *"I think there may also be some calculations that are one strand and not full strand. Those might also be hiding errors."*

Preregistration: [`computations/probes/strand_level_audit/PREREGISTRATION.md`](../../computations/probes/strand_level_audit/PREREGISTRATION.md) (commit `5a971c972`, before any run).
Probe and output: `computations/probes/strand_level_audit/` (`strand_level_audit_probe.py`, `result.txt`, `result.json`). mpmath 60 dps, proton pin, 30 s. Its K₂ value reproduces the production table's `b1_k2_markov` to all 20 printed digits, and its like/pn ratio reproduces the table's `0.788097438897` exactly.

## Levels used in the table

- **(a) single strand:** one strand stands for a nucleon or a quark.
- **(b) full word:** the whole multi-strand word (3 strands per nucleon, 9 for the 9-strand Q_β, 3A for a nucleus) is evaluated.
- **(c) one level:** a q-integer or H₃ formula fixed at n = 3 or 4, not the whole tower. "Tower" also covers colour slots k ≥ 2.

## 1. Classification of every scorecard row

| Row (ACCURACY.md) | Code | Level | Shortcut justified by | Risk |
|---|---|---|---|---|
| m_e, m_p/m_e, m_π, q₀ | calibration inputs | n/a | pins | none |
| m_μ = m_e·Vol(4₁)/ℏ_q² | `master_atlas_jacobian_80dps.py` | knot invariant | not a strand computation | low |
| m_τ/m_e | `gap2b_mtau_s3_circulant_koide_probe.py` | (c) S₃ circulant on 3 generations | selection of operator, not strand count | medium (selection, not strands) |
| m_K/m_π = √([3][4] + EM) | `_mk_over_mpi_at` | (c) q-integers at n = 3, 4 | none; formula, not a trace of a word | medium |
| m_n, Δm_np, free-neutron Q_β (T³ split) | `_qbeta_base_mev_at` | (b) for one nucleon: trace of V³ on 3 strands | Markov trace is level independent (Markov property) | owned by 9-strand thread; the ×2.404 gap is in C1 |
| Q_β 9-strand (0.7814) | `qbeta_nine_strand_kms_amplitude_probe.py` | (b) 9 strands | conditional on C9-F, C9-H, C9-Λ | owned by 9-strand thread (#10901, #10933, #10944) |
| τ_n (1 + 3g_A²) | `weak_kms_passivity_couplings_and_tau_n_probe.py` | (c) classical 3 for GT completeness | post-τ premise; the [3]_q = 3.0437 arm gives 948.3 s vs 959.71 s (#10944) | known, reported in #10944 |
| g_A⁽⁰⁾ = (5/3)[3]/[2]² = 1.2545 | same | (c) H₃ only, classical 5/3 times q-ratio | conditional class; mixes a classical and a q multiplicity | medium: same q-vs-classical class as 3 vs [3]_q |
| μ_p/μ_n = (1+3G)/(1−3G), G = 3 − 4/[3] | `magnetic_moment_definition` (#10951) | (b) on 3 nucleon strands, one-body | **proved** level independent for one-body operators (#10977: 192/192 at n = 4, 5) | spectator-safe; G mixes classical 3 and [3]_q |
| α⁻¹ Forms B, C, Seifert | `_alpha_em_inv_*` | (c) q[9][10] etc. | not a strand computation | not in scope |
| v_weak | `_n_v_ew_at` | (c) q-integers | not a strand computation | not in scope |
| Nuclear rest mass, 2542 rows | binding table below + m_p, m_n | inherits binding | | **high**, see §2 |
| **Binding, 2542 rows (3D q-tetrahedral)** | `tetrahedral_3d_electrical_stokes_binding_table_probe.py` | pair: (b) 6 strands; A ≥ 3: graph sum of pair energies plus face, tetrahedron and hinge weights from (c) q-integers (ρ_Q1 = √([2][3]/[4]), η_TV); tower: slot 1 only, times a closed-form multiplier | none for the A ≥ 3 weights; the multiplier is chosen from two candidates (+0.78 % vs −9.21 %, `spectral_deuteron_scale_enclosures`) | **high**, tested in §2 |
| 1D Hecke chain (diagnostic) | `mass_table_comprehensive.py` | (b) 3A strands, one interface letter per bond | | diagnostic only |
| Ruled trace pipeline, colour-fidelity tower | mtower witnesses | (b) | | not scored as accurate |
| Coulomb rows (³H–³He, mirrors) | `charge_coulomb_tn3he_derived.py`, Watson–FCC probe | (a) one point charge per nucleon on FCC sites | none | owned by Coulomb thread (#10975) |
| ³H→³He, 15-strand K₃ mirror | witness | (b) 15 strands | | low |
| **Nuclear β⁻ rows (¹⁴C, ⁶⁰Co, ⁹⁰Sr, ¹³⁷Cs, ²¹⁰Bi)** | `_tm_qbare_mev_at` | **(a) one strand per nucleon** in a 2×2 transfer matrix, result divided by **3** | none: the /3 is inserted | **high**; not recomputed (needs a choice of quark letters, which would be a selection) |
| Composite Q_β (1009), Q_α (1051), fusion (12) | binding table | inherit the binding row | | high, inherited |
| VSEPR, L_vap | molecule geometry | not strand | | not in scope |
| BBN gaps, n_Tait counts | combinatorics | not strand | | not in scope |
| sin²θ_W = 3/8 | trace on module | (c) classical | | not in scope |

## 2. Tests on the binding row

### T1 (preregistered): zero point of the binding functional

The row defines `B = A·m₁(nucleon, n = 3) − m₁(whole word, n = 3A)`. With **no bond letters** this should be zero. It is not.

| A | Markov arm: B_split / B₁(K_A) | weight arm: B_split / B₁(K_A) | P1: R_split = R(3)^A |
|---|---|---|---|
| 2 | −0.240 % | **−45.0 %** | holds (1e−60) |
| 3 | −0.228 % | **−30.5 %** | holds |
| 4 | −0.217 % | **−19.7 %** | holds |

P1 held, P2 held (negative, inside 0.1–5 %), P3 held (nonzero), P4 held (Markov shift on the ²H row −0.24 %, below 1 %). So the **Markov arm** (the arm of `b_pair`) carries a small artefact, but the **weight arm** carries a large one: up to 45 % of the reported binding is the difference between evaluating one nucleon on 3 strands and the same nucleon among 3A strands.

### T3 (post-registration, not preregistered): the table's isospin ratio

The table suppresses like pairs by `w_like/w_pn = 0.788` from the weight arm. With the zero point removed (bonded word minus the same word without its bond, both on 6 strands) the ratio is **1.152**: like pairs bind *more* than p–n pairs. The 0.788 suppression is the artefact, not a property of the bond. This agrees with the edge-braid result (#10965) that the edge is charge independent, and with the record that the live model over-binds like pairs.

Post hoc, from the existing K₃/K₄ witness: removing the same zero point moves the weight-arm full-word ratios from 3.685 to **3.318** (K₃) and from 8.313 to **6.867** (K₄). The Markov ratios stay 3.157 and 6.634. The weight arm's agreement with the AME mirror mean (3.641, +1.2 %), recorded in `k4_plaquette_and_hinge_enclosures`, is mostly this artefact.

### T2 (preregistered arithmetic): A = 3, 4 on the full word

Same `b_pair` (2.2783 MeV), same Coulomb term; only the strong A ≥ 3 part changes from the graph to the full 9- and 12-strand word.

| Nuclide | Table (graph + one-level weights) | Full word, Markov | Full word, weight (with zero-point artefact) | AME (comparison only) |
|---|---|---|---|---|
| ³H | 9.132 MeV (+7.7 %) | 7.193 (−15.2 %) | 8.397 (−1.0 %) | 8.482 |
| ⁴He | 27.06 MeV (−4.4 %) | 14.96 (−47.1 %) | 18.79 (−33.6 %) | 28.30 |

In units of `b_pair`, the table's strong binding is 4.008 (³H) and 11.95 (⁴He). The pair edges alone give 2.788 and 5.576; the face and tetrahedron weights add 1.22 and 6.37. The full word adds only 0.37 and 1.06 on top of the edges in the Markov arm. **The scorecard's A = 3, 4 agreement comes from the one-level face and tetrahedron weights, which are 3× (³H) and 6× (⁴He) larger than the three- and four-body part of the multi-strand trace.** The number changes by −21 % (³H) and −45 % (⁴He) in the arm the table uses. A ≥ 5 cannot be recomputed here (no full-word engine at 3A ≥ 15 strands; #10969).

### Colour slots (post hoc, from the K₂ witness)

The MeV scale multiplies slot 1 by the closed form `q·M₁(q⁻¹) = Σ_k k² q^{−(k−1)}·q ≈ 2169`. The computed slots on K₂ do not follow k² q^{−(k−1)}: B₂/B₁ = 18.1 and B₃/B₁ = −41.9 (Markov), against 3.6 and 7.3. So the tower is represented by a multiplier, not by its slots; whether the multiplier equals the slot sum is a premise, not a result.

## 3. Where the number does not change

- Markov-arm pair energy: −0.24 % (T1).
- One-body nucleon operators (μ ratio, g_A operator form): proved level independent (#10977). Mirror conjugation terms vanish on T-fixed states (#10977).
- Markov traces of a single nucleon word (free-neutron T³ split): level independent by the Markov property.

## 4. What the owner decided (2026-12-03)

First card: option B (zero point against the bond-free word on 3A strands, and
the full 9/12-strand word for A = 3, 4). B was pushed and broke Q_α (table
below). Second card: **zero point only, full word as a note**. The scored table
now uses the level-consistent zero point with graph weights at every A. The
full-word ³H, ³He and ⁴He values are recorded under `fullword_a34_diagnostic`
in the table witness and are not scored (`--fullword-a34` reproduces option B
as a comparison arm). The /3 in the nuclear β⁻ rows is not touched.

## 5. What the zero point and option B change in the binding table

Baseline = the unmodified producer re-run on the same tree (merged main), not
the committed witness, which was older than the current mass-table witness and
already failed its own "3D beats the 1D column" assertion when re-run. AME2020
is the comparison only; nothing was tuned. The middle column is what is now
scored.

| quantity | baseline | zero point only (scored) | option B (diagnostic) |
|---|---|---|---|
| b_pair (MeV) | 2.2783 | 2.2838 | 2.2838 |
| like/pn edge weight | 0.7881 | 1.1523 | 1.1523 |
| ²H | +2.41 % | +2.66 % | +2.66 % |
| ³H | +7.67 % | +17.7 % | −15.0 % |
| ⁴He | −4.35 % | +1.76 % | −47.0 % |
| ¹²C | −10.6 % | −5.45 % | −5.45 % |
| ²⁰⁸Pb | −3.73 % | +3.05 % | +3.05 % |
| 2542 rows, β-gap mean / median | 6.12 % / 5.88 % | 4.48 % / 3.61 % | 4.48 % / 3.61 % |
| 2542 rows, Casimir mean / median | 5.51 % / 4.79 % | 7.60 % / 5.74 % | 7.60 % / 5.74 % |
| Q_β⁻ 1009, exothermic / median error | 1002 / 59.9 % | 1002 / 60.5 % | 1002 / 60.5 % |
| Q_α 1051, exothermic (smooth) | 251 | 233 | **0** |
| Q_α median predicted Q | −4.56 MeV | −4.25 MeV | −18.05 MeV |
| fusion, exothermic of 12 | 11 | 11 | 8 |

The bulk changes come from the zero point (the like/pn weight moves from 0.79 to
1.15). Option B's extra step only changes A = 3, 4, but ⁴He enters every Q_α and
most fusion Q-values. Every Q_α then subtracts a full-word ⁴He (15.0 MeV) from
heavy nuclei scored with graph weights. That is the one-level/full-word mixing
this audit is about, now across the A = 4/5 seam, and it removes all 251
exothermic α signs. The full-word A = 3, 4 values are not the cause of the bulk
improvement, and they are 15 % and 47 % low on their own.

Full-word diagnostic (zero point applied, table Coulomb): ³H 7.21 MeV
(−15.0 %), ³He 7.05 MeV (−8.6 %), ⁴He 15.00 MeV (−47.0 %). The scored graph values
are ³H 9.99 (+17.7 %), ³He 9.83 (+27.4 %), ⁴He 28.79 (+1.8 %).

Full-word spread (bond-only Markov ratio over K₂): K₃ over 3.1570, under 3.1609;
K₄ D+D over 6.6340, under 6.6356, ³H+p route 6.6278. The routes agree to 0.1 %,
so the low values are not a route artefact.

Nothing in any content block or Lean file is changed. ACCURACY.md is regenerated
from the witness.

`strand_level_audit_probe.py`'s T2 reads b_pair from the live table witness. The
committed `result.json` is the preregistered run on the old witness. A rerun
after this change gives ³H 7.21 MeV and ⁴He 15.00 MeV (b_pair 2.2838 instead
of 2.2783). Only the output encoding of that script changed here.
