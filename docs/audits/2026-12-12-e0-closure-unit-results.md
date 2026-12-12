# E₀ closure-unit route: results C1–C4 (2026-12-12)

Preregistration: `2026-12-12-e0-closure-unit-preregistration.md` (committed first). Probe: `computations/qbeta/e0_closure_unit_probe.py` (sympy exact limits; mpmath 70 dps for the information-only column). Issue #13728.

| Unit | Q_β/m_e at q = 1 (C1) | Q_β at q₀ (C4, information only, CODATA 0.78233 MeV) |
|---|---|---|
| K0 m_e/(q(q−1)) | −3/4 | 0.3222 MeV |
| K1 m_e/(h z²) | −3/2 | 0.5012 MeV |
| K2 m_e/(h z) | −3/4 | 0.3071 MeV |
| K3 m_e/h | −3/8 | 0.1882 MeV |
| K4 m_e/τ_e | 0 | 0.0569 MeV |

- **C1 held:** K0–K3 have a finite nonzero limit; K4 (free electron) vanishes, so it cannot cancel ε's zero.
- **C3 held:** the K1/K2 and K2/K3 limits differ by exactly 1/z(1) = 2.
- **C2 (forcedness):** the counts (1 rewrite, 2 peels) are forced by the word; using their product as the energy unit is a choice. K1 is a Conditional Reading, not Derived.
- **Note:** K0 and K2 share the limit −3/4, so the limit at q = 1 cannot tell the ruled unit from the one-peel unit. They differ at q₀ (0.3222 vs 0.3071 MeV).
- **No selection by residual.** K1 is closest to CODATA only as a side fact; picking it for that reason would be selection against the target. Nothing is wired and no number changes. A compiled Lean conjecture class is still required before any Conditional row.
