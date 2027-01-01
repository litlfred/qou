# Formal Closure & Uniqueness Audit of All 7 Uncounted N-Table Entries (`N12, N26, N72, N74` + `N32, N37, N45`)

**Date:** `2026-12-30`  
**Lean File:** [`UncountedNTableIdentificationsAndConventionsBridge.lean`](../../folio/quantum-observable-universe/lean/QOU/StandardModel/UncountedNTableIdentificationsAndConventionsBridge.lean)  
**Dual-Engine Probe:** [`uncounted_ntable_identifications_and_conventions_probe.py`](../../computations/standard_model/uncounted_ntable_identifications_and_conventions_probe.py)  
**Stamped Witness:** [`uncounted-ntable-identifications-and-conventions.witness.json`](../../computations/standard_model/uncounted-ntable-identifications-and-conventions.witness.json)  
**Honesty Policy:** `selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`, `q0Anchor = "proton"`, `numerical_quadrature_calls = 0`; `intro-named-choices.md` untouched; all 7 rows stay honestly uncounted (4 physical identifications + 3 observable-invariant conventions).

---

## 1. Executive Summary — Complete 7-Row Audit

In `folio/meqou-foundations/introduction/intro-named-choices.md` (lines 17–23), alongside the 12 active counted choices (`3` roots + `4` dependents + `5` reopened, audited in PR `#22051`), there are **exactly 7 uncounted entries**: **4 identifications** (`N12, N26, N72, N74`, noting that `N74` — former `F34` — lies outside `N1–N73`) and **3 conventions** (`N32, N37, N45`). This PR proves every algebraic uniqueness lock, topological/tessellation identity, and observable-invariance theorem across all 7 rows in pure Stage-`T2` Lean `v4.35.0` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`) and certifies every quantitative value at `128/120/85`-dps dual FLINT + `mpmath` + exact SymPy:

| Row | Category | Proved Stage-`T2` Algebraic Structure (`Lean v4.35.0`) | Certified Boundary / Why Uncounted (`fake_retirements = 0`) |
|---|---|---|---|
| **`N12`** | Identification | Unique classification of positive-genus two-component torus links below Bring's genus (`0 < k - 1 < 4 ↔ k ∈ {2, 3, 4}`: `T(2,4), T(2,6), T(2,8)`), exact genus sum `1 + 2 + 3 = 6 = -χ(Σ_4)`, and strict quantum-dimension ordering `0 < [4]_q < [6]_q < [8]_q` for every `q > 1`. | Assigning those three links to physical `W, Z, H` is an external identification (`N12`). |
| **`N26`** | Identification | Exact color-singlet commutator triviality `d_1 d_2 d_1^{-1} d_2^{-1} = 1` on `Λ^3 W` (forcing nucleon binding onto `F` / `N71`), strict lepton rung ordering `0 < 1 < 2 < 3` (`ν, e, μ, τ`), and pure-braid even linking parity. | Naming which braid corresponds to which measured particle is an identification (`N26`); renaming changes no braid mass. |
| **`N72`** | Identification | Exact Bring `{5, 4}` tessellation Euler-Poincaré identity `V - E + F = 30 - 60 + 24 = -6 = 2 - 2g`, `S_5` flag transitivity `5 × 24 = 120`, shared 24-face lid weight `144/[2]_q` (`24 × 6/[2]_q`), and unique axis-cut lock `w_face = 6a ↔ [2]_q a = 1` (`a = 1/[2]_q`). | Sharing one cap/cup lid across all 24 faces is a structural definition/reading (compared with no measured datum). |
| **`N74`** *(former `F34`)* | Identification | Exact 1+1D Lorentz boost mass-shell invariance `(c_h E - s_h p)^2 - (-s_h E + c_h p)^2 = E^2 - p^2` (`c_h^2 - s_h^2 = 1`) and exact dimensionless mass-ratio invariance `(κ m_A) m_B = m_A (κ m_B)`. | No independent boost action on braid classes is constructed yet; fixes one overall inertial mass unit anchor. |
| **`N32`** | Convention | Complete invariance of the bar-even subring `ℤ[δ]` (`δ, |Q|, h^2, [n]_q, c_{10} = [3]_q^2, dim_q Φ, h W_FG(2)`) under `q ↔ q^{-1}`, exact `sl_N` Markov shift `z_N(q) - h = z_N(q^{-1})` for **all three ranks `N = 2, 3, 5`**, Bessho–Sato particle-hole antisymmetry `S(q^{-1}, z) = -S(q, z^{-1})`, and strict naïve-reading trap `q^{-6} < 1 < q^6` for `q > 1`. | Pure root-naming convention: exchanging `q ↔ q^{-1}` gives the isomorphic mirror theory (`Vac(V)^op`). |
| **`N37`** | Convention | Exact `16 = 16` exterior-algebra balance (`Λ^even 5` vs `Λ^odd 5`), and exact invariance of `-6 Y_{Q_L} Q_e = 1`, all squared charges (`Q_e^2 = 1, 9 Q_u^2 = 4, 9 Q_d^2 = 1`), and `Q_ν = 0` under `ε → -ε` (`ε^2 = 1`). | Pure binary sign convention exchanging electron/positron names without altering any mass or `q_0`. |
| **`N45`** | Convention | Exact Markov-family dictionary `z_OJ = t · z_N45` (`Q = q^2, t = -q^3, z_OJ = q^3/(1+Q), z_N45 = -1/(1+Q)`), exact Hecke quadratic transfer `(T - Q)(T + 1) = 0` for `T = -q σ^{-1}`, and Snyder–Tingley sign-torsor (`ε^2 = 1`) invariance of `θ^2` and trace ratios. | Pure normalization/sign dictionary leaving all masses and `q_0` invariant. |

---

## 2. Certified Dual-Engine `128/120/85`-dps Values at Proton-Anchored $q_0$

Evaluated at proton-anchored $q_0 = 1.10997858275\dots$ (`[2]_{q_0} = 2.0108968666\dots`, `|Q(q_0)| = 0.0108968666\dots`, `h(q_0) = 0.2090603516\dots`):
- **`N12` Torus-Link Quantum Dimensions:** `[4]_{q_0} = 4.109682411\dots < [6]_{q_0} = 6.388086592\dots < [8]_{q_0} = 8.945689818\dots` (strictly ordered, matching the isolated PDG 2024 ordering `m_W = 80.3692 < m_Z = 91.1880 < m_H = 125.20 GeV`).
- **`N72` Bring 24-Pentagon Lid Weights:** axis cut `a = 1/[2]_{q_0} = 0.4972905456\dots`, single-face weight `6/[2]_{q_0} = 2.983743274\dots`, shared 24-face network value `144/[2]_{q_0} = 71.60983857\dots`.
- **`N32` Deck-Involution & Naïve-Mirror Trap:** `q_0^6 = 1.870198027\dots` vs. `q_0^{-6} = 0.534702735\dots` (confirming `q_0^6 ≠ q_0^{-6}` and why the mirror positron MUST be read in `Vac(V)^op`); `sl_2, sl_3, sl_5` Markov shifts `z_N(q_0) - h(q_0) = z_N(q_0^{-1})` verified to `1.94 × 10^{-121}`.
- **`N45` Markov-Family Dictionary:** `Q = q_0^2 = 1.232052454\dots`, `t = -q_0^3 = -1.367551841\dots`, `z_OJ = 0.6126880371\dots`, `z_N45 = -0.4480181450\dots`, with `|z_OJ - t z_N45| < 10^{-120}` and dual-engine `max_rel_err = 2.22 × 10^{-121}`.

---

## Literature

- **V. F. R. Jones (1987):** *Hecke algebra representations of braid groups and link polynomials*, Ann. of Math. **126**, 335–388 (1987).
- **N. Yu. Reshetikhin & V. G. Turaev (1990):** *Ribbon graphs and their invariants derived from quantum groups*, Commun. Math. Phys. **127**, 1–26 (1990).
- **N. Snyder & P. Tingley (2009):** *The half-twist for $U_q(\mathfrak{g})$ representations*, Algebra & Number Theory **3**, 809–834 (2009), `arXiv:0810.0084`.
- **W. L. Edge (1978):** *Bring's curve*, J. London Math. Soc. **s2-18**, 539–545 (1978).
- **K. Bessho & M. Sato (2021):** *Nielsen–Ninomiya theorem with bulk topology: duality in Floquet and non-Hermitian systems*, Phys. Rev. Lett. **127**, 196404 (2021).
- **J. Bichon (2003):** *The representation category of the quantum group of a non-degenerate bilinear form*, Comm. Algebra **31**, 4831–4851 (2003).
- **S. Doplicher, R. Haag, & J. E. Roberts (1971):** *Local observables and particle statistics I*, Commun. Math. Phys. **23**, 199–230 (1971).
- **S. Navas et al. (Particle Data Group) (2024):** *Review of Particle Physics*, Phys. Rev. D **110**, 030001 (2024).
- **QOU Cross-References:** `folio/meqou-foundations/introduction/intro-named-choices.md` (lines 17–23), PR `#21902` (`N69N28N47ActiveNTableClosureBridge`), PR `#22051` (`F18F39F40AndTopLevelNTableClosureBridge`).
