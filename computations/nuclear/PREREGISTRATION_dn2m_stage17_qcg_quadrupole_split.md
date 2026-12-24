# Preregistration: dn2m stage 17, quadrupole splitting through U_q(su2) Clebsch–Gordan coefficients (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~21:05Z, committed before any scored run.
- **Requested by:** Carl's tap "Also q-CG quadrupole split" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMHSka71WJGU16WaU19d9tgi).
- **Production is not changed.** Stage-11 probe copy of main's producer, new modes; centroids stay production's (classical, the chamber order holds).

## Construction

Production splits each spherical subshell j (Ω = j + ½) into Kramers doublets |m| = r + ½ with `q_split = (N + 3/2)·√(5/4π)·F_cl(j, m)`, F_cl = (3(2r+1)² − 4Ω²)/(4Ω² − 1).

- **CG(j m; 2 0 | j m)_q** from `dn2m_qcg_rank2.py`: spin-j ⊗ spin-2 under U_q(su2) with the symmetric coproduct Δ(E) = E⊗K^½ + K^−½⊗E, real q (a *-coproduct, so lowering keeps orthogonality); highest weight of the spin-j component by SVD kernel, Condon–Shortley sign, lowered with Δ(F). At q = 1 it equals the classical CG (checked).
- **Kramers symmetrisation:** the q-CG is not even in m at q ≠ 1. The producer has one level per doublet, so the doublet takes the mean over ±m: G_q(j, |m|) = ½(CG_q(m) + CG_q(−m)).
- **Normalisation (q-independent):** A_j = Σ_m F_cl·CG₁ / Σ_m CG₁², the rank-2 projection of production's factor at q = 1. F_q = A_j·G_q.

## Arms (both reported, neither chosen by its miss)

- **cg1:** F = A_j·G₁ (q = 1). This drops production's m-independent rank-0 piece of F_cl, so it is the control that isolates the q-effect.
- **qcg:** F = A_j·G_{q₀}.
- **ref:** main.

Shell table = production (k_skew = 4). Reported: the stage-11 table, F_q/F₁ for j = 3/2, 13/2, 15/2.

## Readings stated before the run

- **(a)** qcg better than cg1 on Q_α and WKB with binding on scale: the q-sphere tensor structure helps.
- **(b)** Otherwise record. Nothing wired.
