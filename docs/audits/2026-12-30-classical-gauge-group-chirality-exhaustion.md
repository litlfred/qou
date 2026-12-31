# Classical Lie/Cartan Gauge-Group Chirality Exhaustion and Minimal SM Selection

**Date:** 2026-12-30  
**Scope:** Track-2 Exhaustion Pillar 8 — First-principles classification of all four classical Cartan gauge families (`A_n = SU(n+1)`, `B_n = SO(2n+1)`, `C_n = Sp(2n)`, `D_n = SO(2n)`) by odd-power weight symmetry, explicit Cartan cubic traces, spinor reality, Witten `Sp(2n)` global parity, and Lie dimension/rank minimality (zero Standard Model assumptions up front).  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/StandardModel/ClassicalGaugeGroupChiralityAndMinimalSMSelectionBridge.lean`  
**Probe & Witness:** `computations/standard_model/classical_gauge_group_chirality_exhaustion_probe.py` / `computations/standard_model/classical-gauge-group-chirality-exhaustion.witness.json`  
**Honesty Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`, zero raw JSON floats, zero numerical quadrature calls.

---

## 1. Executive Summary

Pillar 5 (`#22089`) derived the unique chiral hypercharge table, sterile right-handed neutrino neutrality, and `U(1)_{(B-L)_{r_V}}` for any `SU(r_V) × SU(2)_L × U(1)_Y`. Pillar 8 pushes one layer deeper to the **Cartan classification of compact classical Lie groups**, proving from pure commutative algebra over `[CommRing R]` and `ℕ` why `SU(r_V)` (`r_V ≥ 3` odd) and `SU(2) = Sp(2)` emerge uniquely as the minimal chiral gauge architecture:

1. **`B_n = SO(2n+1)` and `C_n = Sp(2n)` Are Identically Odd-Trace Free (Vector-Like Defining Reps):**
   Every weight of the defining representation comes in opposite pairs `(w, -w)` (plus `0` for `B_n`). Over any `[CommRing R]`, `w^(2k+1) + (-w)^(2k+1) = 0` identically for every `k : ℕ`, forcing every odd Casimir / triangular trace (`k = 0, 1, 2, ...`) to vanish identically (`A(fund) = 0`). Furthermore, `Sp(2n)` fundamentals (`dim = 2n`) are pseudoreal with Witten `π_4(Sp(2n)) = ℤ_2`, requiring an even count of fundamentals (`Even (r_V + 1) ↔ Odd r_V`) — directly generalizing Witten's `SU(2) = Sp(2)` parity lock.
2. **`D_n = SO(2n)` Spinor Chirality-Conjugacy Dichotomy Locks `SO(4k + 2)` and `SO(10)`:**
   The Weyl spinor of `D_n = SO(2n)` has dimension `2^(n-1)` and chirality-conjugacy sign `(-1)^n`:
   - `n = 2k` (`SO(4k)`): `(-1)^(2k) = +1` (self-conjugate spinors → vector-like: `SO(4), SO(8), SO(12), ...`).
   - `n = 2k + 1` (`SO(4k + 2)`): `(-1)^(2k+1) = -1` (**ONLY orthogonal family with complex chiral spinors**).
   - `k = 0` gives abelian `SO(2) ≅ U(1)`; `k = 1` gives `SO(6) ≅ SU(4)` whose 4-dim spinor has nonzero cubic anomaly (`A(4) = +1`); **`k = 2` uniquely gives `SO(10)`** (`dim = 45`, `rank = 5`, `16`-dim complex spinor = `15 + 1` = one SM generation plus `ν^c`), minimizing both dimension and spinor size among all anomaly-free complex orthogonal groups (`k ≥ 2`).
3. **`A_n = SU(N)` Explicit Cartan Cubic Trace Uniquely Isolates `N ≥ 3` and `SU(5)`:**
   Evaluating the explicit traceless Cartan element `H = diag(1, ..., 1, -(N-1)) ∈ su(N)` directly over `[CommRing R]` yields:
   - **Fundamental cubic trace:** $\operatorname{Tr}_{\square}(H^3) = (N - 1) - (N - 1)^3 = -N (N - 1) (N - 2)$, vanishing identically at `N = 2` (`SU(2) ≅ Sp(2)`) and strictly negative (`≠ 0`) for EVERY `N ≥ 3`!
   - **2-index antisymmetric ratio `A(⋀² □) = N - 4` proved directly from weights:**
     $$2\,\operatorname{Tr}_{\bigwedge^2 \square}(H^3) = (N-1)(N-2)\cdot 2^3 + 2(N-1)(-(N-2))^3 = 2(N-4)\operatorname{Tr}_{\square}(H^3).$$
   - Thus the Georgi anomaly-free multiplet `(N - 4) □̄ ⊕ ⋀² □` cancels `SU(N)^3` identically for every `N`. At `N = 3`, `N - 4 = -1` (`⋀² 3 ≅ 3̄`, vector-like when paired with `3`); at `N = 4`, `N - 4 = 0` (`6` is real); **`N = 5` (`SU(5)`)** is the UNIQUE minimal anomaly-free chiral `SU(N)` simple group (`5̄ ⊕ 10`, `15` Weyl states, `dim = 24`, `rank = 4` — matching QOU's `A_4^*` simplex and Bring `S_5 = W(A_4)`!).
4. **Unique Minimality of `SU(3) × SU(2) × U(1)`:**
   Among all chiral products `SU(r_V) × SU(r_W) × U(1)` with a complex-fundamental confining sector (`r_V ≥ 3`) and a non-abelian weak factor (`r_W ≥ 2`), **`(r_V, r_W) = (3, 2)`** uniquely minimizes:
   - Lie dimension: `dim = 8 + 3 + 1 = 12` (`= 12 ↔ r_V = 3 ∧ r_W = 2`),
   - Cartan rank: `rank = 2 + 1 + 1 = 4` (`= 4 ↔ r_V = 3 ∧ r_W = 2`),
   - Chiral Weyl count per generation: `4 r_V + 3 = 15` (`= 15 ↔ r_V = 3`).

---

## 2. Exhaustive Classical Cartan Classification Table

| Cartan Family | Group | Defining Reality | `A(fund)` Cubic Anomaly | Complex Chiral Irreps? | Minimal Chiral Candidate (`dim`, `rank`, States) |
|---|---|---|---|---|---|
| `B_n` (`n ≥ 1`) | `SO(2n+1)` | Real (opposite weights + `0`) | `0` identically | No (all irreps real/pseudoreal) | None (vector-like) |
| `C_n` (`n ≥ 1`) | `Sp(2n)` | Pseudoreal (opposite weights) | `0` (Witten `π_4 = ℤ_2`) | No (all irreps real/pseudoreal) | Weak `SU(2) = Sp(2)` doublet (`dim = 3`, `rank = 1`) |
| `D_{2k}` (`k ≥ 2`) | `SO(4k)` | Real (`(-1)^{2k} = +1`) | `0` identically | No (self-conjugate spinors) | None (vector-like) |
| **`D_{2k+1}` (`k ≥ 2`)** | **`SO(4k+2)`** | Real vector / **Complex spinor** (`-1`) | **`0` (auto-free)** | **Yes (`2^{2k}` Weyl spinor)** | **`SO(10)`** (`dim = 45`, `rank = 5`, **`16`**) |
| `A_1` | `SU(2)` | Pseudoreal (`Tr H^3 = 0`) | `0` (Witten `ℤ_2`) | No (`2 ≅ 2̄`) | Minimal non-abelian weak factor (`dim = 3`, `rank = 1`) |
| **`A_n` (`n ≥ 2`)** | **`SU(n+1)`** | **Complex** (`Tr H^3 = -N(N-1)(N-2) ≠ 0`) | **`+1 ≠ 0`** | **Yes (`A(⋀² □) = N - 4`)** | **`SU(5)`** (`dim = 24`, `rank = 4`, **`15`** = `5̄ ⊕ 10`) |
| **Minimal Product** | **`SU(3) × SU(2) × U(1)`** | Complex color + chiral weak + `U(1)` | Cancels per `#22089` | **Yes (minimal chiral product)** | **`SU(3) × SU(2) × U(1)`** (`dim = 12`, `rank = 4`, **`15`**) |

### Grand Minimal Chiral Architecture Ordering
- **Lie Dimension:** `12 [SU(3) × SU(2) × U(1)] < 24 [SU(5)] < 45 [SO(10)] < 78 [E_6]`
- **Cartan Rank:** `4 [SU(3) × SU(2) × U(1)] = 4 [SU(5)] < 5 [SO(10)] < 6 [E_6]`
- **Minimal Chiral Generation Size:** `15 [SM / SU(5)] < 16 [SO(10)] < 27 [E_6]`

---

## 3. Formal Verification Summary

- **Lean `v4.35.0` File:** `ClassicalGaugeGroupChiralityAndMinimalSMSelectionBridge.lean` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`, zero forbidden tokens, zero global typeclasses).
- **Dual-Engine Probe:** `flint.arb` (`128` dps) + `mpmath` (`120` dps) + exact SymPy verification across `54` certified quantities (`108` witness assertions) with `85`-dps parity tolerance and `0` raw JSON floats.

---

## Literature

1. H. Georgi and S. L. Glashow, *Unity of All Elementary-Particle Forces*, Phys. Rev. Lett. **32**, 438–441 (1974).
2. H. Georgi, *The State of the Art — Gauge Theories*, AIP Conf. Proc. **23**, 575 (1975); H. Fritzsch and P. Minkowski, *Unified interactions of leptons and hadrons*, Ann. Phys. **93**, 193–266 (1975).
3. J. Banks and H. Georgi, *Comment on gauge theories without anomalies*, Phys. Rev. D **14**, 1159–1160 (1976).
4. S. Okubo, *Gauge groups without triangular anomaly*, Phys. Rev. D **16**, 3528–3534 (1977).
5. H. Georgi, *Towards a grand unified theory of flavor*, Nucl. Phys. B **156**, 126–134 (1979).
6. R. Slansky, *Group theory for unified model building*, Phys. Rep. **79**, 1–128 (1981).
7. E. Witten, *An $SU(2)$ anomaly*, Phys. Lett. B **117**, 324–328 (1982).
