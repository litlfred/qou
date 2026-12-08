---
# qou-h8wz
$schema: bean/1.0.0
title: SU_q(2) spin-network electrodynamics from QOU axioms (Kirchhoff current law, 3D q-cross product & Right-Hand Rule, Tellegen gyrator / Faraday-Lenz & Hopf-Ampere law)
status: completed
type: task
priority: high
created_at: 2026-12-01T21:05:12Z
updated_at: 2026-12-01T21:58:10Z
parent: qou-ijm3
---

Assigned: **S04** (`ws2-bridge-hecke`)
Parent Epic: `qou-ijm3` (under Milestone `qou-0uga`).

## Scope (`0 sorry`, algebraic `[CommRing K]` / `[Field K]` outside `QOU/Transcendental/`)
1. **Kirchhoff current law from $U_q(\mathfrak{sl}_2)$ Cartan weight conservation:** Prove that every $U_q(\mathfrak{sl}_2)$-equivariant intertwiner at a directed spin-network vertex preserves total $K$-weight ($\sum_{e \in \mathrm{in}(v)} m_e = \sum_{e \in \mathrm{out}(v)} m_e$), giving exact Kirchhoff current conservation from representation-theoretic equivariance.
2. **3D $q$-cross product & Right-Hand Rule from QOU axioms:** From $\dim\tau(V_0)=2$, $\Lambda^2_q V_0 \cong \mathbf{1}$ ($q$-determinant / $q$-epsilon pairing), and the adjoint $3$-dimensional representation $V_1 \cong \mathrm{Sym}^2_q V_0$, construct the canonical $U_q(\mathfrak{sl}_2)$-equivariant bilinear $q$-cross product $V_1 \otimes V_1 \to V_1$ and prove that braiding chirality $q \neq q^{-1}$ ($R_{V_1,V_1} - R_{V_1,V_1}^{-1}$) selects a canonical orientation (Right-Hand Rule) whose reversal sends $q \mapsto q^{-1}$.
3. **Tellegen gyrator / Faraday-Lenz sign & emergent $L = \gamma^2 C$ inductance:** Prove Tellegen orthogonality $\langle i, v \rangle = 0$ on cut/cycle subspaces and show that coupling capacitive storage $C$ through skew-symmetric $E_{\mathrm{std}}$ ($E_{\mathrm{std}}^T = -E_{\mathrm{std}}$) induces the Faraday-Lenz minus sign and dual inductive reactance $L = \gamma^2 C$.
4. **Hopf-Ampere linking law:** Relate circulation around a closed loop linked with a current-carrying strand to the Hopf link pairing in $H_n(q)$ / $U_q(\mathfrak{sl}_2)$.


- **2026-12-01T21:58Z (`merge-steward`):** Completed and landed on `origin/main` via **`PR #10820`** (`f457877a5f66` -> **`ea03a6597123fb69b3b7466ecfda9f02bcf58390`**).
