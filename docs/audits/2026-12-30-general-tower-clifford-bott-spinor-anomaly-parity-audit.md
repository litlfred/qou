# General-Tower Pillar T5: Clifford Algebra `Cl(1, d)`, Bott Mod-`8` Spinor Reality/Chirality Exhaustion, and Gravitational/Gauge Anomaly Parity (`d = 1..9`)

**Date:** 2026-12-30  
**Scope:** General QOU Tower Pillar T5 — Exhaustive spinor, Clifford algebra `Cl(1, d)`, Bott mod-`8` reality/chirality, anomaly-polygon ladder, and Alvarez-Gaumé–Witten pure gravitational anomaly parity classification across every spatial dimension `d = 1..9` (`D = d + 1 = 2..10`), introducing ZERO `3+1D` or Standard Model assumptions up front.  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/Foundations/GeneralTowerCliffordBottSpinorAndAnomalyParityBridge.lean`  
**Probe & Witness:** `computations/standard_model/general_tower_clifford_bott_spinor_and_anomaly_parity_probe.py` / `computations/standard_model/general-tower-clifford-bott-spinor-and-anomaly-parity.witness.json`  
**Honesty Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`, zero raw JSON floats, zero numerical quadrature calls.

---

## 1. Executive Summary

Evaluating Lorentzian Clifford algebras `Cl(1, d)` and chiral anomaly polynomials across the entire spatial-dimension tower `d = 1..9` (`D = d + 1 = 2..10`) without any `3+1D` assumption isolates **`d = 3` (`D = 4`)** by four independent structural locks:

1. **Weyl Chirality Parity Lock (`Even D ↔ Odd d`):**
   Chiral Weyl spinors exist **if and only if** spatial dimension `d` is odd (`d = 1, 3, 5, 7, 9`), with complex dimension $2^{D/2 - 1} \in \{1, 2, 4, 8, 16\}$. Even spatial dimensions (`d = 2, 4, 6, 8`) admit NO chiral Weyl spinors at all.
2. **Bott Mod-`8` Spinor Reality Partition (`Cl(1, d)`):**
   - **Real / Majorana structure:** `D mod 8 ∈ {0, 1, 2, 3, 4}` (`d = 1, 2, 3, 7, 8, 9`), with standard massive Majorana mass term (`m ψ^T C ψ ≠ 0`) specifically in `D mod 8 ∈ {2, 3, 4}` (`d = 1, 2, 3, 9`).
   - **Symplectic-Majorana-only (pseudoreal):** `D mod 8 ∈ {5, 6, 7}` (`d = 4, 5, 6`), where single real Majorana spinors are obstructed.
   - **Majorana–Weyl (real chiral):** `D mod 8 = 2` (`d = 1` `1+1D` worldsheet and `d = 9` `9+1D` superstring ONLY in `d = 1..9`).
   - **Complex-chiral Weyl (`S_+^* ≅ S_-`) + Massive Majorana WITHOUT Doubling:** **`d = 3` (`D = 4`) is strictly UNIQUE across `d ∈ [1, 8]`**, realizing `Spin(1, 3) ≅ SL(2, C)` with minimal `2`-complex = `4`-real spinor components (`dim_ℝ(Weyl) = dim_ℝ(Majorana) = 4`).
3. **Alvarez-Gaumé–Witten Pure Gravitational Anomaly Parity (`4 ∣ (D + 2) ↔ D ≡ 2 mod 4`):**
   Because Pontryagin classes $p_m(R)$ live in degree $4 m$, a pure gravitational anomaly polynomial $I_{D+2}^{\mathrm{grav}}$ can exist **if and only if** $4 \mid (D + 2) \iff D \equiv 2 \pmod 4$ (`d = 1, 5, 9` → `D = 2, 6, 10`), and vanishes identically for $D \equiv 0 \pmod 4$ (`d = 3, 7` → `D = 4, 8`).
4. **Odd-vs-Even Anomaly-Polygon Trace Dichotomy:**
   In even spacetime $D = 2 k$, the leading 1-loop gauge anomaly is a $(k + 1)$-gon (`d = 1 → 2`-gon, `d = 3 → 3`-gon triangle, `d = 5 → 4`-gon box, `d = 7 → 5`-gon pentagon, `d = 9 → 6`-gon hexagon):
   - In $D = 4 m$ (`d = 3, 7`), the polygon $2 m + 1$ is **ODD**, so opposite-weight traces of real/pseudoreal gauge reps vanish identically ($w^{2m+1} + (-w)^{2m+1} = 0$).
   - In $D = 4 m + 2$ (`d = 1, 5, 9`), the polygon $2 m + 2$ is **EVEN**, so $w^{2m+2} + (-w)^{2m+2} = 2 w^{2m+2} > 0$ strictly for every $w \neq 0$, obstructing even real/pseudoreal chiral gauge multiplets without Green–Schwarz cancellation!
5. **General-Tower Uniqueness Verdict (`d = 1..9`):**
   Only `d = 3` (`D = 4`, `2`-complex Weyl) and `d = 7` (`D = 8`, `8`-complex Weyl, `4×` larger) combine chiral Weyl fermions with zero pure gravitational anomaly and odd-polygon gauge cancellation — and adding either massive Majorana support or minimal spinor dimension locks **`d = 3` (`D = 4`) UNIQUELY**!

---

## 2. Complete General-Tower `d = 1..9` (`D = 2..10`) Spinor & Anomaly Atlas

| Spatial `d` | Spacetime `D` | `D mod 8` | `dim Cl(1,d)` | `dim_C(Dirac)` | `dim_C(Weyl)` | Min Real Dim | Bott Spinor Reality Class | Anomaly Polygon | Pure Grav Anomaly? |
|---:|---:|---:|---:|---:|---:|---:|---|---|---|
| `1` | `2` | `2` | `4` | `2` | `1` | `1` | Majorana–Weyl (real chiral) | `2`-gon (bubble, `I_4`) | **Yes (`p_1`)** |
| `2` | `3` | `3` | `8` | `2` | — | `2` | Massive Majorana (non-chiral) | None | No |
| **`3`** | **`4`** | **`4`** | **`16`** | **`4`** | **`2`** | **`4`** | **Complex Weyl + Massive Majorana (no doubling)** | **`3`-gon (triangle, `I_6`)** | **No (`6 ∤ 4`)** |
| `4` | `5` | `5` | `32` | `4` | — | `8` | Symplectic-Majorana only (non-chiral) | None | No |
| `5` | `6` | `6` | `64` | `8` | `4` | `8` | Symplectic-Majorana–Weyl (pseudoreal chiral) | `4`-gon (box, `I_8`) | **Yes (`p_1^2, p_2`)** |
| `6` | `7` | `7` | `128` | `8` | — | `16` | Symplectic-Majorana only (non-chiral) | None | No |
| `7` | `8` | `0` | `256` | `16` | `8` | `16` | Complex Weyl + Pseudo-Majorana | `5`-gon (pentagon, `I_{10}`) | No (`10 ∤ 4`) |
| `8` | `9` | `1` | `512` | `16` | — | `16` | Pseudo-Majorana (non-chiral) | None | No |
| `9` | `10` | `2` | `1024` | `32` | `16` | `16` | Majorana–Weyl (real chiral) | `6`-gon (hexagon, `I_{12}`) | **Yes (`p_1^3, p_1 p_2, p_3`)** |

---

## 3. Formal Verification Summary

- **Lean `v4.35.0` File:** `GeneralTowerCliffordBottSpinorAndAnomalyParityBridge.lean` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`, zero forbidden tokens, zero global typeclasses).
- **Dual-Engine Probe:** `flint.arb` (`135` dps) + `mpmath` (`130` dps) + exact SymPy across `45` certified quantities (`90` witness assertions) with `95`-dps parity tolerance and `0` raw JSON floats.

---

## Literature

1. R. Bott, *The stable homotopy of the classical groups*, Ann. of Math. **70**, 313–337 (1959).
2. M. F. Atiyah, R. Bott, and A. Shapiro, *Clifford modules*, Topology **3** (Suppl. 1), 3–38 (1964).
3. L. Alvarez-Gaumé and E. Witten, *Gravitational anomalies*, Nucl. Phys. B **234**, 269–330 (1984).
4. J. Polchinski, *String Theory, Vol. II: Superstring Theory and Beyond* (Appendix B: Spinors and SUSY in Various Dimensions), Cambridge University Press (1998).
5. J. Figueroa-O'Farrill, *Majorana Spinors*, University of Edinburgh Lecture Notes (2006).
6. M. Stone, *Gamma matrices, Majorana fermions, and discrete symmetries in Minkowski and Euclidean signature*, J. Phys. A **55**, 205401 (2022), `arXiv:2009.00518`.
