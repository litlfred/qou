# C9-Λ round 11: derive the anchor factor D (preregistration)

Date 2026-12-04. Owner answer *"Both"* (relayed; typed "Borh") to the offer to derive
either target. Readings only; nothing wired without a compiled Lean class. Issue #10846.
Pushed before computing.

## 0. Targets (corrected)

Λ = m_e/ln D. Round 10 had an arithmetic slip on the R1 target; it is corrected in the
round-10 findings.

| rule | needed Λ/m_e | needed ln D | needed D |
|---|---|---|---|
| R2 | 0.97199 | 1.02881 | 2.7977 |
| R1 | 7.33650 | 0.13631 | 1.1460 |

## 1. Literature first

- **Round 10 used only the free energy.** Longo (gr-qc/9605073) ties a sector's
  dimension to its free energy, −β⁻¹ ln d. Round 10 took the anchor energy to be that free
  energy (m_e = Λ ln d). A Gibbs state carries two other canonical quantities at the same
  β: the mean energy ⟨H⟩ and the entropy S = ln Z + β⟨H⟩ (Gibbs; Bratteli–Robinson II
  §5.3, and Araki's relative entropy for the KMS case). Reading the anchor mass as ⟨H⟩ or
  as S is not a new free parameter. It picks a different, standard thermodynamic quantity
  of the same state.
- **The state.** On `V^{⊗3}` the K-weighted (non-tracial) functional is the only one with
  a non-trivial modular flow (corpus: `2026-12-03-energy-bridge-log-uniqueness-and-eigenphase-wraps.md`).
  Its density is `K^{2ρ}`, weight `q^{2u−n}` on a weight-u vector, at β = 1 in modular
  units. So Z = Σ_u C(n,u) q^{2u−n} = [2]_q^n, the round-10 cell A3. The irreducible
  restrictions give Z = [2]_q (spin ½) and Z = [4]_q (spin 3/2).
- **Modular energy** of a weight-u vector: h_u = −(2u−n) ln q (minus the log weight).

## 2. Cells (fixed now)

For each state X ∈ {spin ½, full 3-strand space, spin 3/2}:

- **E** = |⟨h⟩| (mean modular energy, magnitude);
- **S** = −Σ p ln p (Gibbs entropy).

The anchor is m_e = Λ·E or m_e = Λ·S, i.e. ln D := E or S. That gives 6 values, scored
under R1 and R2: **12 cells**. The round-10 free-energy cells are not re-counted.

## 3. Predictions

- **S** is close to ln of the number of states for q near 1: about ln 2 = 0.69, ln 8 = 2.08,
  ln 4 = 1.39. None is obviously near 1.029 or 0.136. Under R2, spin-3/2 entropy (≈ 1.38)
  gives Λ/m_e ≈ 0.72 (≈ −26 %), and the spin-½ entropy (≈ 0.69) gives ≈ +48 %.
- **E** is of order ln q · tanh-like factors ≈ 0.01–0.3. It may land near the R1 target
  0.136. That is the cell to watch, and it would be a reading only.
- **P0:** no cell within 10 %. The chance rate is computed as in round 10.
