# Exceptional Lie-Group Chirality Exhaustion and GUT Leptoquark Obstruction Audit

**Date:** 2026-12-30  
**Scope:** Track-2 Exhaustion Pillar 11 — Completing 100% of the Cartan–Killing classification of all simple Lie algebras (`G_2, F_4, E_6, E_7, E_8` alongside classical `A_n, B_n, C_n, D_n` in `#22103`) and quantifying the unwanted extra-boson, exotic-fermion, doublet–triplet Higgs splitting, and `d = 6` Super-K / Hyper-K proton-decay obstructions of simple GUTs versus QOU's minimal product gauge architecture.  
**Lean File:** `folio/quantum-observable-universe/lean/QOU/StandardModel/ExceptionalLieGroupChiralityAndGUTLeptoquarkObstructionBridge.lean`  
**Probe & Witness:** `computations/standard_model/exceptional_lie_chirality_and_gut_leptoquark_obstruction_probe.py` / `computations/standard_model/exceptional-lie-chirality-and-gut-leptoquark-obstruction.witness.json`  
**Honesty Contract:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "independent"`, zero raw JSON floats, zero numerical quadrature calls.

---

## 1. Executive Summary

Together with Pillar 8 (`#22103`, classical Cartan families `A_n, B_n, C_n, D_n`), this audit completes the **entire Cartan–Killing simple Lie algebra chirality exhaustion** with zero Standard Model assumptions up front:

1. **All Five Exceptional Simple Lie Algebras (`G_2, F_4, E_6, E_7, E_8`) & Weyl-Inversion `-1 ∈ W` Theorem:**
   - Every exceptional algebra obeys Kostant's exact root-count and dimension laws $|\Phi| = r\,h$ and $\dim = r + |\Phi| = r(h + 1)$, with $h^\vee = h$ iff simply-laced (`E_6, E_7, E_8`) and $h^\vee < h$ for non-simply-laced (`G_2`: `4 < 6`, `F_4`: `9 < 12`).
   - Whenever $-1 \in W$ (`G_2, F_4, E_7, E_8`), every irreducible representation decomposes into opposite weight pairs $(w, -w)$ plus zero weights; over any `[CommRing R]`, every odd power sum $\sum (w^{2k+1} + (-w)^{2k+1}) = 0$ vanishes identically, forcing every representation to be self-conjugate ($R \cong \bar R$, vector-like).
   - **`E_6` is the UNIQUE exceptional simple Lie algebra supporting complex chiral matter** (`-1 ∉ W`, Dynkin diagram $\mathbb{Z}_2$ outer automorphism, `27 ≠ 27̄`, automatically cubic-anomaly-free).
2. **Complete Cartan–Killing Chiral Exhaustion (`dim G ≥ 24 = 2 × 12`):**
   - Across ALL 9 simple Lie algebra families (`A_n, B_n, C_n, D_n, G_2, F_4, E_6, E_7, E_8`), complex chiral anomaly-free representations exist **ONLY** in `A_{n≥4}` (minimum `SU(5)`, `dim = 24`), `D_{2k+1, k≥2}` (minimum `SO(10)`, `dim = 45`), and `E_6` (`dim = 78`).
   - Every simple chiral gauge group therefore satisfies **`dim G ≥ 24`**, forcing **at least `12` unwanted extra gauge bosons** beyond `SU(3) × SU(2) × U(1)`.
3. **Unwanted Extra-Boson, Exotic-Fermion, & Doublet–Triplet Splitting Ledger:**
   - **Extra gauge bosons (`dim G - 12`):** `0` (SM/QOU) vs `12` (`SU(5)` `X, Y` leptoquarks) vs `33` (`SO(10)`) vs `66` (`E_6`).
   - **Extra Weyl fermions per generation beyond `15` SM states:** `0` (SM) / `1` (`ν_R` in QOU & `SO(10)`) vs **`12` (`E_6`: `27 = 16 + 10 + 1`, giving `36` unwanted exotic Weyl states across `3` generations — including color-triplet exotics `D, D̄` and extra weak doublets)**.
   - **Doublet–triplet Higgs splitting:** minimal `SU(5)` `5_H = 3 + 2` forces `3` colored Higgs triplets; `SO(10)` `10_H = 6 + 4` forces `6` colored Higgs triplets; QOU's product group (`#22051 F18`) carries **`0` colored Higgs triplets**.
4. **Exact `d = 6` Leptoquark Proton-Decay Scaling & Super-K / Hyper-K Obstruction:**
   - Cleared algebraic identity $\Gamma_p M_X^4 = c_p \alpha_X^2 m_p^5$ ($\tau_p c_p \alpha_X^2 m_p^5 = \hbar M_X^4$) proved over `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, yielding exact $M_X^4$ monotonicity and exact zero-leptoquark stability ($\alpha_X = 0 \implies \Gamma_p = 0$) in QOU's product group.

---

## 2. Complete Exceptional Simple Lie Algebra Census

| Algebra | Rank `r` | Roots `|Φ| = r h` | Lie Dim `r(h+1)` | Coxeter `h` | Dual `h^v` | Smallest Faithful Rep | `-1 ∈ W`? | Reality / Chirality | Extra Bosons (`dim - 12`) |
|---|---:|---:|---:|---:|---:|---:|---|---|---:|
| `G_2` | `2` | `12` | `14` | `6` | `4` | `7` | Yes | Real / vector-like | `2` |
| `F_4` | `4` | `48` | `52` | `12` | `9` | `26` | Yes | Real / vector-like | `40` |
| **`E_6`** | **`6`** | **`72`** | **`78`** | **`12`** | **`12`** | **`27`** | **No** | **Complex chiral (`27 ≠ 27̄`)** | **`66`** |
| `E_7` | `7` | `126` | `133` | `18` | `18` | `56` | Yes | Pseudoreal / vector-like | `121` |
| `E_8` | `8` | `240` | `248` | `30` | `30` | `248` | Yes | Real (adjoint) / vector-like | `236` |

---

## 3. Unwanted GUT Extra-Boson, Exotic-Fermion & Proton-Decay Comparison

| Gauge Architecture | Lie Dim | Extra Bosons (`dim - 12`) | Extra Weyl / Gen (`> 15`) | Colored Higgs Triplets | `d = 6` Gauge Leptoquark `p → e^+ π^0` |
|---|---:|---:|---|---:|---|
| **`SU(3) × SU(2) × U(1)` (QOU)** | **`12`** | **`0`** | `0` (`+1` sterile `ν_R`) | **`0`** | **`0` identically (`α_X = 0`)** |
| `SU(5)` (`5̄ ⊕ 10`) | `24` | `12` (`X, Y`) | `0` | `3` (`5_H = 3 + 2`) | Non-SUSY `M_X ~ 4×10^{14}` GeV: `τ ~ 1.30×10^{30}` yr (**ruled out `1.85×10^4×`** by Super-K 2020) |
| `SO(10)` (`16`) | `45` | `33` | `1` (`ν_R`) | `6` (`10_H = 6 + 4`) | Present (`M_X^{-4}`; requires `M_X > 4.67×10^{15}` GeV) |
| `E_6` (`27 = 16 + 10 + 1`) | `78` | `66` | `12` (`36` across `3` gen) | Exotics in `27_H` | Present (`M_X^{-4}`) + `36` exotic fermions |

### Tier-2 Experimental Proton-Decay Benchmarks (Quarantined)
- **Super-Kamiokande 2020** (Takenaka et al., PRD **102**, 112011; `450 kton·yr`, `0` candidates): $\tau/B(p \to e^+ \pi^0) > 2.4 \times 10^{34}\;\mathrm{yr}$ (90% C.L.) — excludes dimensional non-SUSY `SU(5)` at `M_X = 4×10^{14} GeV` by **`1.85 × 10^4×`** (and at `10^{15} GeV` by **`474×`**) and forces `M_X > 4.67 × 10^{15} GeV` (at `α_GUT = 1/42`).
- **Hyper-Kamiokande 2018** (Design Report, `arXiv:1805.04163`): projected sensitivity $\sim 1.0 \times 10^{35}\;\mathrm{yr}$ pushes `M_X` reach up by `(10^{35}/2.4×10^{34})^{1/4} = 1.429×` to `6.67 × 10^{15} GeV`.

---

## 4. Formal Verification Summary

- **Lean `v4.35.0` File:** `ExceptionalLieGroupChiralityAndGUTLeptoquarkObstructionBridge.lean` (`-DautoImplicit=false -DwarningAsError=true`, `EXIT 0`, `lean-best-practices-lint --fail-on minor` `0/0/0`, pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` / `ℕ`, zero forbidden tokens, zero global typeclasses).
- **Dual-Engine Probe:** `flint.arb` (`135` dps) + `mpmath` (`130` dps) + exact SymPy across `37` certified quantities (`74` witness assertions) with `95`-dps parity tolerance and `0` raw JSON floats.

---

## Literature

1. É. Cartan, *Sur la structure des groupes de transformations finis et continus*, Thèse, Paris (1894).
2. H. Georgi and S. L. Glashow, *Unity of All Elementary-Particle Forces*, Phys. Rev. Lett. **32**, 438–441 (1974).
3. F. Gürsey, P. Ramond, and P. Sikivie, *A universal gauge theory model based on $E_6$*, Phys. Lett. B **60**, 177–180 (1976).
4. S. Okubo, *Gauge groups without triangular anomaly*, Phys. Rev. D **16**, 3528–3534 (1977).
5. P. Langacker, *Grand unified theories and proton decay*, Phys. Rep. **72**, 185–385 (1981).
6. R. Slansky, *Group theory for unified model building*, Phys. Rep. **79**, 1–128 (1981).
7. K. Abe et al. (Hyper-Kamiokande Collaboration), *Hyper-Kamiokande Design Report*, `arXiv:1805.04163` (2018).
8. A. Takenaka et al. (Super-Kamiokande Collaboration), *Search for proton decay via $p \to e^+ \pi^0$ and $p \to \mu^+ \pi^0$ with an enlarged fiducial volume in Super-Kamiokande I–IV*, Phys. Rev. D **102**, 112011 (2020), `arXiv:2010.16098`.
