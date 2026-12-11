# Units analysis of the tetrahedron folding and the Gröbner basis computations (2026-12-07)

Scope (a), diagnostic. Nothing wired, nothing Derived, no fit. qou main at 01742ce3d. mpmath 50 to 85 dps.
Probe: `computations/probes/units_analysis/` (`ledger.py`, `lengths.py`, outputs `*.out`; run from `computations/`). Masses on the model side are the predicted m_p, m_n from `mass-table-comprehensive.witness.json`.
Measured values appear only on the comparison side, never in a statement below that is called proved.

## 1. Which quantities carry a dimension

| Quantity | Dimension | Where it comes from |
|---|---|---|
| q0, ħ_q = 1 − 1/q0, [n]_q, ρ_q1, η_TV, F_Bor, Vol, α | none | q0 is solved from the mass ratio m_p/m_e, so it is a pure number; α is derived from q0 |
| every Gröbner / Gröbner–Shirshov normal form (hecke_gs_*, gb_filtration_jet_tracker, theta_jet_gb_grading_probe) | none | coefficients live in Q(q); no MeV, m_e, ħc or λ_π appears in any of these scripts (grep) |
| FCC site coordinates, contact counts E, F, T, H, port caps min(1, 3/deg) | none | integer lattice and radicals; the strong part has **no length at all** |
| m_e | energy | CAL-1 |
| λ̄_π = ħc/m_π | length | CAL-3, the only nuclear length in the corpus |
| ħc | energy × length | unit conversion only |

So the whole nuclear pipeline has exactly two independent dimensionful inputs, m_e and m_π (ħc only converts).
Their ratio m_π/m_e = 273.13 is a free datum: no q-identity in the corpus relates it to q0 (CAL-3).

## 2. Every energy term, graded by its power k of m_π

Write every term as m_e^(1−k) m_π^k × (pure number). Then a change of the length convention R = c·λ̄_π·A^(1/3)
acts exactly like m_π → m_π/c in that term, and a mis-set m_π would move a term by k·δ.

| Term (production unless marked) | k | Scale | Length convention c |
|---|---|---|---|
| strong bonds, faces, tetrahedra, hinges (b_pair = m_e(1+q0)/ħ_q³·b1 = 2.278 MeV) | 0 | m_e | none (contact count) |
| E0 = m_e/(q0(q0−1)) = 4.186 MeV, U1 = m_e/f = 4.500 MeV, mass tower (m_p = m_e(2Vol F/ħ_q² − 12)) | 0 | m_e | none |
| equatorial belt bonuses (w_hinge) | 0 | m_e | none |
| corpus Coulomb, E_C ∝ α m_π/c | 1 | m_π | c = q0² = 1.232 |
| folded-Yukawa shell term (well radius, Fermi depth, ħ²/m) | 2 | m_π²/m_N | c = 1, range λ̄_π/2 |
| Pauli ladder (Conditional row), a_kin = ε_F/3 | 2 | m_π²/m_N | c = c_fcc = 0.82900 |
| old lattice Coulomb inside the evaluator (kept as B_3d_cas / B_3d_beta columns only) | 0 | α·m_p/rad, rad ∝ √(m_p/m_e) | implied bond 21.5 fm (Casimir) / 9.28 fm (β) |

## 3. Findings

**F1. One binding value uses three nuclear densities.** In one B_pred row the Coulomb term uses c = q0², the shell term c = 1
and the ladder c = c_fcc. Read as effective pion masses: 113.28, 139.57 and 168.36 MeV. Read as densities:
0.0452, 0.0845 and 0.1483 fm⁻³, a factor 3.28 between the extremes. This is a pure convention mismatch, not physics: one
nucleus cannot have three volumes. Size at one shared c: the Coulomb term at c_fcc instead of q0² is larger by
q0²/c_fcc = 1.486 (²⁰⁸Pb: 556 → 826 MeV; ⁵⁶Fe: 84 → 125 MeV), and a_kin at c = 1 instead of c_fcc is smaller by c_fcc² (11.673 → 8.022 MeV).
Which c is shared is the open radius-convention question (Coulomb thread's card; density derivation in the symmetry-energy thread).

**F2. The ratio 11.67/8.02 is c_fcc², and it is not 11/16.** c_fcc² = (9/4)(3/(4π√2))^(2/3) = 0.687247939925, against 11/16 = 0.6875
(relative gap 3.7e-4). Proof that they differ: if c_fcc² = 11/16 then π = 3/(4√2·(11/36)^(3/2)) would be algebraic,
contradicting Lindemann. So no trace-ring or Hecke reading can produce this ratio as 11/16; it is a packing factor with π in it.

**F3. Where an isospin asymmetry can hide: it is split across two unit sectors.** The asymmetry energy has a k = 0 part
(cells and edges, pn versus like weights, in units of m_e) and a k = 2 part (the ladder, in units of m_π²/m_N). Their
relative size is fixed by m_π²/(m_N m_e) = 40.60, a CAL-3 number. No q0 identity can move weight between the two parts, so
a shortfall in one cannot be cured by a q-identity in the other. This is the units form of the layer-spacing audit's result
(E0[3]_q / ε_F = 0.3638, "different data, not one datum read twice"). The asymmetry audits already show the k = 0 part is a
cusp, not a T(T+1) Casimir, and falls with A; the k = 2 part carries the ladder. Any derivation that ties the asymmetry to
one scale must either derive m_π from (m_e, q0) or keep the two sectors separate.

**F4. The evaluator's own Coulomb has the wrong unit family.** Its lattice unit is ħc·rad/(f_s m_p) with rad ∝ √(m_p/m_e), so the
length is the geometric-mean Compton length ħ/(c√(m_p m_e)) = 9.01 fm times a q0 factor (k = 0, no m_π). That is why it implies
a 21.5 fm (Casimir) or 9.28 fm (β) bond against the ladder's 2.12 fm bond. Production already replaced it (owner card
2026-12-04, option C); the units view says the replacement was forced, not just better scoring: the old term had no m_π in it.

**F5. Gröbner bases are dimension-free; the only scale-like quantity there is ħ_q per level.** All GB/GS computations are over Q(q).
The one place a scale enters is the framing [k]_q = (q^k − 1)/(q − 1) against q^(k−1), which adds log_q(1/(q−1)) ≈ 21 per filtration
level (already noted in theta_jet_gb_grading_probe). That is an ħ_q-weight, not a physical unit, and it is consistent: every
relation is homogeneous once ħ_q is given weight 1. No physical scale mismatch was found in the GB layer.

**F6. Small code finding.** `coulomb_isospin_channel.r_rms_cal3_conditional` says "coefficient 1 on ħc/m_π" but calls
`nuclear_radius_fm(A)`, whose default is now c = q0². The docstring is stale (the number follows production). One-line fix.

**Not found.** G·m_e does not enter the binding or folding pipeline (gravity sector only). E0, U1, b_pair, the mass tower and the
belt are all k = 0 and mutually consistent in units.

## 4. What this suggests (not done; needs the owner)
1. One shared c for Coulomb, shell term and ladder, chosen by the radius-convention card; the three-density mismatch (F1) is
   the largest units inconsistency found (a factor 1.486 on Coulomb, 2.2 on the k = 2 terms).
2. Report the asymmetry as two named parts (k = 0 cells, k = 2 ladder) so their scales are never compared in one unit (cf. the
   withdrawn dim_q(27) match, which mixed ε and b_pair units).
3. Fix the stale docstring (F6).

## Literature
Weizsäcker 1935, Bethe–Bacher 1936 (two-term mass formula, kinetic symmetry energy ħ²k_F²/6m); Lindemann 1882 (π transcendental, used in F2).
Context only.
