# Asymmetry and odd-even terms from Pauli filling (beans `qou-o16c`, `qou-r6r0`)

Diagnostic and derivation record. Nothing is wired; production numbers are unchanged. Probes in
`computations/probes/asymmetry_pairing_residual/` (preregistration `PREREGISTRATION.md`, committed
before `pauli_ladder_probe.py` ran; see its note on P1). Lean:
`QOU/Nuclear/PauliLadderSymmetry.lean` (generic commutative ring).

## 1. What is missing (residual split, `residual_split_probe.py`)

2540 AME2020 nuclides, A ≥ 4, production `B_pred` (strong − corpus Coulomb).

* **Mean signed error by |N−Z|:** −22.7 % (0), −23.8 % (1), −24.2 % (2–4), −22.7 % (5–10),
  −29.5 % (11–20), −32.2 % (> 20). **By parity:** even-even −29.4 %, odd-A −29.2 %, odd-odd
  −28.9 %. The parity classes look alike in the mean because the bulk strong deficit
  (`qou-h1e0`) dominates; the two terms show up only in filters that remove A-only parts.
* **Isobar curvature** (least squares of the residual on (N−Z)²/A inside each isobar; removes
  every A-only term, including the strong deficit; 254 isobars). Needed (B_AME + C):
  19.26 MeV. Model strong part: 10.96. **Missing: 8.30 MeV** (by band 9.42, 12.13, 7.95, 7.41 for
  A ≤ 16, 17–56, 57–150, > 150).
* **Three-point odd-even filter** Δ3 (Satuła–Dobaczewski–Nazarewicz 1998) on the residual:
  √A·Δ3 medians 9.6 (odd N), 12.8 (even N), 10.2 (odd Z), 14.2 (even Z) MeV. The same filter on
  AME itself gives 9.8, 12.6, 9.2, 16.4. **The model carries essentially no odd-even staggering.**

## 2. Literature (checked 2026-12-04; comparison only)

* Satuła, Dobaczewski, Nazarewicz, PRL 81 (1998) 3599, arXiv:nucl-th/9804060: Δ3 at odd centres
  measures pairing; without pairing Δ3 measures the gap in the single-particle spectrum, and the
  even–odd difference carries single-particle information. (Verified.)
* Neergård, arXiv:nucl-th/0304060 and PRC 80 (2009) 044313: the kinetic part of the symmetry
  energy is about ηT²/2 with η the single-nucleon level spacing at the Fermi surface; total
  symmetry energy nearly ∝ T(T+1). With T = |N−Z|/2 this is the ladder result below.
  (Verified on arXiv.)
* Wigner, Phys. Rev. 51 (1937) 106 (SU(4) supermultiplets; citation verified, the T(T+4) form
  not seen in an accessible text). Van Isacker–Warner–Brenner, PRL 74 (1995) 4607 (Wigner
  symmetry from double binding-energy differences; verified). Bohr–Mottelson–Pines, Phys. Rev.
  110 (1958) 936 (nuclear pairing gap; verified). Racah, Phys. Rev. 63 (1943) 367 (seniority);
  single-j pairing E = −(G/4)(n−v)(2Ω−n−v+2) (verified in secondary sources).
* Not verified, not cited for a formula: Bohr–Mottelson Vol. I equation numbers, Myers–Swiatecki
  1966, Cook–Dallacasa FCC shell claims.

## 3. Mechanism and what is proved

The production network has bonds (a potential energy) and no kinetic energy. Pauli filling of
each species on a ladder of spin-paired levels with spacing d gives, exactly
(`PauliLadderSymmetry.lean`, sorry-free over any commutative ring):

| lemma | statement |
|---|---|
| `sym_energy_even` | 8·(E(2a) + E(2b) − 2E(2c)) = d·(2a − 2b)² when a + b = 2c: asymmetry cost d·(N−Z)²/8 |
| `delta3_even_centre` | E(2m−1) − 2E(2m) + E(2m+1) = d: Δ3 = d/2 at even centres |
| `delta3_odd_centre` | E(2m) − 2E(2m+1) + E(2m+2) = 0: no gap at odd centres |

**The spacing (Reading, not proved).** Fermi gas at the corpus radius-law density
ρ = 3/(4π λ̄_π³): ε_F = (9π/8)^{2/3} m_π²/(2 m_N) = 24.075 MeV (ħc cancels), d = 8ε_F/(3A).
Inputs: m_π (CAL-3 proxy), model m_N = 938.690 MeV. The radius law R = λ̄_π A^{1/3} is the
corpus's own **underived step** (`coulomb_energy.py`), shared with the corpus Coulomb. The
Fermi-gas spacing is a continuum reading of the level density; Neergård notes it overestimates
η for real nuclei.

## 4. Results against the preregistration

| | prediction | measured | verdict |
|---|---|---|---|
| P1 | a_kin = ε_F/3 = **8.025 MeV**, A-independent; within 10 % of the two heavy bands, short at 17–56 | missing 8.30 overall; after subtracting, remaining curvature **0.28** overall, −0.07 (57–150), −0.62 (> 150), 1.39 (≤ 16), 4.11 (17–56) | held (not blind in the commit sense: the 8.03 was worked out before D2 ran but committed after) |
| P2 | A·(Δ3_even − Δ3_odd) ≈ 4ε_F/3 = **32.1 MeV**, within a factor 2 | 31.6 (neutrons), 35.5 (protons) | held, much closer than the factor 2 allowed |
| P3 | no gap at odd centres (negative) | residual √A·Δ3 ≈ 9.6–10.2 MeV at odd centres, untouched | held: the pairing gap is **not derived** |

**Campaign-lead output (Q_β⁻, 1009 transitions, frame of `composite_beta_error_split`;
requested after the preregistration, formula fixed before the run):** median relative error
176 % (production) → **70.5 %** with the kinetic term → **68.2 %** with the full ladder
(asymmetry + mean-field odd-even). By A band, ladder: 29 %, 42 %, 56 %, 183 % (A ≥ 150).

**Total binding gets worse, as expected.** Mean |error| 29.7 % → 32.6 %. Adding a correct
asymmetry cost removes binding, and the bulk strong part is already short by ~1.29 (`qou-h1e0`).
The improvement shows only in filters where A-only parts cancel (isobar curvature, Δ3, Q_β).

## 5. Status labels

* Ladder identities: **Derived** (Lean, generic ring).
* a_kin = (9π/8)^{2/3} m_π²/(6 m_N) and d = 8ε_F/(3A): **Reading** — rests on the radius law
  (underived) and on the Fermi-gas level density (a continuum reading of the single-particle
  spectrum). A natural discrete alternative is the corpus's braid-derived oscillator shells
  (capacities (N+1)(N+2), `ClosedShellOscillatorIdentity.lean`), which would need a derived ħω.
* Pairing gap: **open**, scope-(a) negative for the ladder. A gap needs a pairing strength G
  (seniority: Δ = GΩ/2 in a degenerate shell); nothing in the corpus fixes G.

The agreement in P1 and P2 is good enough to be suspicious of. Two checks against numerology:
the inputs were fixed by the corpus before this work (CAL-3 m_π, the radius law already used by
the Coulomb), and no alternative was tried and discarded. But the textbook r₀ ≈ 1.2 fm would give
a_kin ≈ 11 MeV, so the match depends on the corpus's low-density radius law, which is itself open.

## 6. What wiring would take (owner call, not proposed in this PR)

A Conditional row would need a compiled Lean conjecture class carrying (i) the radius law and
(ii) the Fermi-gas level spacing as hypotheses, then an owner decision, since it changes the
production numbers and makes total binding worse until `qou-h1e0` is closed.
