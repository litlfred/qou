# Result: A2 (pion = 1 by structure) and A3 (ε² Casimir identity) (2026-12-18)

Preregistration: `PREREGISTRATION.md`, written before any evaluation. Script: `a2a3.py` (exact sympy; PDG values
appear only in its last block). Full output: `a2a3.out.txt`. Repo read-only at main @57934ec33. No Lean was written.

**Verdict.** A2 fails: no rule passes the preregistered D-meson test. A3 is numerology: it reduces to the adjacency
condition. The row stays **Selected**.

## A2

### Corpus fact that decides A2 before any representation theory enters

In the corpus, charm and strange carry the **same label 5**: both are generation 2, with lepton partner μ and descent
T(2,4) (`lepton-meson-torus-knot-dictionary.md`, `knot-particle-dictionary-table4-data.md`, `quark.md`). The only
datum that separates them is strand weight 2T₃ = ±1, which is also the only datum that separates u from d. So
D⁺ = c d̄ and D⁰ = c ū have the kaon's labels (3,5), and D_s⁺ = c s̄ has the φ/η_s labels (5,5).

**Lemma (charm degeneracy).** Let a rule be a function of the corpus meson labels (a,b). If it reproduces the kaon,
it predicts m_D²/m_π² = m_K²/m_π² = [3][4]_{q₀} = 12.509. That means m_D = m_K. PDG gives 179.45, so the prediction
is off by −93 %. This holds for **every** label rule, so every A2 reading fails on the D⁺ before its module is even
chosen.

Escaping the lemma requires weight dependence. A rule that uses T₃ must keep u ↔ d nearly symmetric (isospin:
m_K⁰ ≈ m_K⁺ to below 1 %). For c versus s, however, the same weight flip must change m² by a factor of about 14
(m_D²/m_K² ≈ 14.3). So the weight coupling would have to depend on generation. That is a new input; nothing in the
corpus supplies it.

### Rule table (preregistered; reading is qdim M(X), with no division by the pion)

| rule | module | C-func | C-π (=1) | C-K (=[3][4]) | (5,5) at q=1 | (3,7) at q=1 |
|---|---|---|---|---|---|---|
| R1 fuse with pion | V₃⊗V_h | yes | **no**: [3]², 9 | yes | 15 | 15 |
| R2 predecessor | V_{h−1}⊗V_h | yes | **no**: [2][3], 6 | yes | 20 | 20 |
| R3 split pair | V_a⊗V_b | yes | **no**: 9 | **no**: [3][5] | 25 | 21 |
| R4 shift 3 ↦ trivial | V_{a−2}⊗V_{b−2} | yes | yes | **no**: [3] | 9 | 5 |
| R5 generation dims | V_{g_a}⊗V_{g_b} | yes | yes | **no**: [2] | 4 | 3 |
| R6 = A2(i), (iii) | V_{2Δ+1}⊗V_{3Δ+1} | yes | yes | yes (fitted) | **1** | 35 = [5][7] |
| R7 = A2(ii) | V₂^{⊗Δ} ⊠ Sym^{2Δ}C³ | yes | yes | yes (fitted) | **1** | 60 = [2][5][6] |
| R8 factorised R6 | ⊗ over constituents, e = g−1 | yes | yes | yes (fitted) | 144 = ([3][4])² | 35 |
| R9 factorised R7 | ⊗ over constituents | yes | yes | yes (fitted) | 144 | 60 |
| R6′ variance probe | V_{2Δ+1}⊗V_{Δ²+2Δ+1} | yes | yes | yes (fitted) | 1 | 45 |

The q-expressions and q₀ values for (3,5), (5,5), (3,7), (5,7) and (7,7) are in `a2a3.out.txt`. Example at q₀:
R6 gives (3,7) = [5][7] = 39.81, and R7 gives [2][5][6] = 67.06.

### What the table shows

1. **The natural "pion trivial" maps (R4, R5) do not reach [3][4].** They give [3] and [2]. The natural maps that do
   reach [3][4] (R1, R2) give the pion 9 or 6. This is the §10–11 audit result again, now for absolute qdims.
2. **The only rules with π = 1 and K = [3][4] (R6–R9) have the kaon's dimensions (3, 4) built in.** Each is a
   two-point interpolation from {π trivial, K = V₃⊗V₄}. Within the linear ansatz dims (αΔ+1, βΔ+1), the q-polynomial
   [3][4] does force (α,β) = (2,3). The ansatz itself is free, though: R6′ agrees with R6 through Δ = 1 and then
   gives 45 instead of 35 at (3,7). So the rule **does not extend uniquely**, which was a preregistered kill criterion.
3. **The difference-based rules (R6, R7) set every diagonal meson to 1.** They give m_{η_s} = m_{D_s} = m_π. Building
   a rule from (b − a) is what makes the pion trivial, and the same construction kills the diagonal mesons.
4. **h = 5 split.** Among the passing rules, (3,7) is 35, 60 or 45. The audit's 15 versus 20 (R1 versus R2) is not
   resolved; the A2 family adds more branches.

### Preregistered PDG comparison (1 % band, charged states)

PDG: T1 = m_{D⁺}²/m_{π⁺}² = 179.448 and T2 = m_{D_s⁺}²/m_{K⁺}² = 15.897. As a check, the script gives
(m_K⁺/m_π⁺)² = 12.5112, against [3][4]_{q₀} = 12.5087.

| rule | pred T1 | Δ | pred T2 | Δ | verdict |
|---|---|---|---|---|---|
| R6, R7, R6′ | 12.509 | −93.0 % | 0.0799 | −99.5 % | FAIL |
| R8, R9 | 12.509 | −93.0 % | 12.509 | −21.3 % | FAIL |
| R1–R5 | — | — | — | — | not tested (fail C-π or C-K) |

Every rule also fails the loose 10 % band. The R8/R9 T2 value is the least wrong, at −21 %. It is not a near-miss
worth tuning, because T1 is fixed by the lemma at −93 % whatever is done to T2.

## A3

All of the following are exact in sympy for symbolic a, b.

- [a][b](e^ε) = ab · (1 + ((a²−1)+(b²−1)) ε²/6 + c₄ ε⁴ + O(ε⁶)), where
  c₄ = (3a⁴ + 10a²b² − 20a² + 3b⁴ − 20b² + 24)/360 = c₄(a) + c₄(b) + (a²−1)(b²−1)/36,
  and c₄(n) = (n²−1)(3n²−7)/360.
  For (3,4): [3][4] = 12 + 46ε² + (395/6)ε⁴ + …, so the relative coefficients are 23/6 and 395/72. This confirms the
  lit review's 395/6 as the absolute coefficient.
- Cumulants: log([n](e^ε)/n) = (n²−1)ε²/6 − (n²−1)(n²+1)ε⁴/180 + (n²−1)(n⁴+n²+1)ε⁶/2835 + ….
- (a²−1)+(b²−1) − (2ab−1) = (a−b−1)(a−b+1), so the two are equal **iff |a−b| = 1**.
  Checks: (2,3) gives 11 = 11 and (4,5) gives 39 = 39, but (3,5) gives 32 ≠ 29.

**Operator statement (derived; holds for every (a,b)).** qdim M = Tr_M e^{εH} with H = 2J_z. So log qdim is the
cumulant generating function of the weight distribution, and

  d²/dε² log qdim(V_a⊗V_b) |₀ = ⟨H²_tot⟩ = (4/3)(C₂(a) + C₂(b)) = ((a²−1)+(b²−1))/3,

where C₂ = j(j+1). Equivalently, the energy U = −q d/dq log F = −d/dε log F has U′(0) = −⟨H²_tot⟩. For (3,4) this
gives U = −23ε/3 + 67ε³/9 − …, and U(q₀) = −0.7916. So "23 = 4 × (Casimir sum)" is a theorem.

**Does it derive "deformation coefficient = LO m_s/m̂"? No.** LO GMOR gives m_s/m̂ = 2R − 1. Evaluated at R(1) = ab,
this is 2ab − 1. The claimed identity is therefore 4(C₂(a)+C₂(b)) = 2·dim(V_a⊗V_b) − 1. That equation holds exactly
on the adjacent pairs |a−b| = 1, a condition the corpus already imposes as n_K = n_π + 2 (audit §10, S3). It contains
no quark-mass operator, and its "m_s/m̂" is computed from R itself. Two further checks:

- At the physical point, 2[3][4]_{q₀} − 1 = 24.02, not 23.
- Phenomenological LO m_s/m̂ is 25.9 (Leutwyler, lit #10); NLO shifts it by about 10 %.

Nothing on the m_s/m̂ side predicts the ε⁴ coefficient (395/72 relative, or log-cumulant −67/36). **Verdict:
numerology.** A3 is a restatement of the adjacency (3,4), with no independent content, and is dropped under the
preregistered kill criterion.

## Prior art to cite (for the lit tracker)

- That qdim is a character at q^H, so log qdim is a cumulant generating function whose ε² term is (2/3)⟨C₂⟩: this is
  standard (Kirillov–Reshetikhin; any U_q(sl₂) text, e.g. Kassel ch. VI–VII, Klimyk–Schmüdgen ch. 3).
- LO GMOR m_s/m̂ = 2M_K²/M_π² − 1: Gell-Mann–Oakes–Renner 1968; Leutwyler 0911.1416 (lit #10).
- Charm in q-deformed flavour mass relations: Gavrilik's U_q(su_n) mass relations (lit #1, hep-ph/0103325) are
  written for general n. The n ≥ 4 (charm) case gives charm its own flavour label, which is the input the
  charm-degeneracy lemma shows QOU lacks. Check how #1 treats n = 4, and cite it if QOU adds a charm label.
