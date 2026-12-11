# Preregistration: the bond-letter exchange sign in a spatial p-shell

**Date:** 2026-12-04 · **Issue:** #11181 · **Bean:** `qou-1n5o` (option B of the spin-reading card, 2026-12-03).
Committed before the probe. A **reading**: the p-shell is not a ruled object; nothing is wired.
AME/literature spins, isospins and the ¹⁴N T = 1 excitation (2.313 MeV) are comparison columns only.

## Literature check (done first)

- **Wigner supermultiplets** (Wigner 1937, Phys. Rev. 51, 106): with a spin-isospin-independent attractive
  force the ground state maximises spatial symmetry; the spin-isospin (SU(4)) pattern is then fixed by
  antisymmetry. In the 0p shell this gives spatial [2] for A = 6 and [4] for A = 8, so ⁸Be cannot align spins.
- **LS-limit p-shell** (Inglis 1953; Cohen & Kurath 1965, Nucl. Phys. 73, 1): with central forces only,
  ⁶Li is ³S₁ (L = 0, S = 1, T = 0) because the triplet-even force is stronger than the singlet-even one;
  ¹⁴N (two holes) is likewise ³S₁ T = 0 in that limit, ¹⁴C ¹S₀ T = 1.
- **¹⁴C decay** (Jancovici & Talmi 1954; Holt et al., PRL 100, 062501 (2008); arXiv nucl-th/9908009):
  the near-vanishing ¹⁴C → ¹⁴N Gamow–Teller element needs the ¹⁴N ground state to mix ³S₁ with ³D₁, which
  needs tensor/spin-orbit (or three-body) forces. A central contact force cannot give it.
- **Light nuclei pair counting** (Forest, Pandharipande et al., arXiv nucl-th/0601064): the T = 0 (S = 1)
  pair channel dominates binding in p-shell N = Z nuclei.
- Corpus: no prior spatial-shell computation of the V(2)³ channel weights (grep of docs/audits,
  computations/probes, library/INDEX.md). The SU(4) supermultiplet work (2026-08-02) concerns the
  α-cluster volume term, not this sign.

So the literature predicts the outcome of arm S below; the probe checks that the corpus letter's two
weights, placed in that standard frame, reproduce it, and measures the size.

## Model

Inert 0s core (4 nucleons; with a contact force a closed SU(4)-scalar, L = 0 core gives each valence
nucleon the same shift, so it is dropped). Valence space: 0p, 12 orbitals (m_l = −1, 0, 1; spin; isospin).
Two-body force, for every pair:

V_ij = −δ̂_ij [ w₁₀ Π(S=1,T=0) + w₀₁ Π(S=0,T=1) ],

with δ̂ the contact (zero-range) spatial operator in the p-shell, normalised so the p² L = 0 pair has
spatial element 1 (then L = 2 has 2/5, L = 1 has 0). No spin-orbit, so J is not fixed; (L, S, T) are reported.
Energies in units of E₀ = 4.22748 MeV (ruled 2026-09-05), as the site model used.

- **Arm S (spin reading):** w₁₀ = w_flav(T=1) = 0.0079585, w₀₁ = w_flav(T=0) = 0.0034676.
- **Arm F (flavour reading, control):** the weights swapped, w₁₀ = 0.0034676, w₀₁ = 0.0079585.
- **Arm X (robustness):** arm S weights with δ̂ replaced by the spatial-exchange projector (1 + P_r)/2
  (all spatially symmetric pairs weight 1).

Exact diagonalisation (mpmath, 40 dps) in (M_L, M_S, M_T) sectors; L, S, T from Casimir expectations.

## Predictions

- **Q1.** Arm S, A = 6 (T_z = 0): ground (L, S, T) = (0, 1, 0). [⁶Li 1⁺ T = 0 comparison]
- **Q2.** Arm S, A = 8 (T_z = 0): ground (0, 0, 0). [⁸Be 0⁺ comparison]
- **Q3.** Arm S, A = 14: T_z = 0 ground (0, 1, 0); T_z = 1 ground (0, 0, 1). [¹⁴N 1⁺ T = 0, ¹⁴C 0⁺ T = 1]
- **Q4.** Arm S, ¹⁴N gap E(T=1) − E(T=0) = E₀ (w₁₀ − w₀₁) × 1 = 0.0190 MeV to 3 digits, i.e. more
  than 100 times below the observed 2.313 MeV (size gap unchanged, order h³).
- **Q5.** Arm S, every A = 5..16 and every T_z sector: ground T = |T_z| and ground S ≤ 1.
- **Q6.** Arm F: A = 6 ground (0, 0, 1) and A = 14 T_z = 0 ground has T = 1 (wrong sign, control).
- **Q7.** Arm X: same ground (S, T) as arm S at A = 6, 8, 14 (L may be degenerate and is not predicted).
