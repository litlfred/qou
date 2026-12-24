# PREREGISTRATION: A2 (pion = 1 by structure) representation readings, and A3 (ε² Casimir identity) (2026-12-18)

Written before any rule below was evaluated and before any D-meson mass was entered into a file or script in this attack.
Folder: `mk-mpi-attack-2026-12-18/a2a3/`. Repo read-only at `/tmp/qou` main @57934ec33.

**Disclosure.** I know the rough size of the D masses (about 1.87 GeV) from general knowledge, and that cannot be
undone. The safeguards: every formula and the pass band are fixed here; the rule list was not chosen by
closeness to any heavy-meson number; and the PDG values are entered only in the final comparison block of the script.

## Fixed inputs (corpus)

- Constituent label n = crossing count of the lepton partner (`lepton-meson-torus-knot-dictionary.md`,
  `knot-particle-dictionary-table4-data.md`): u, d → 3 (gen 1, e); **s, c → 5** (gen 2, μ, both "← T(2,4)");
  b, t → 7 (gen 3, τ). Charm and strange differ in the corpus **only** by strand weight 2T₃ = +1 / −1, which is
  also the only datum that separates u from d.
- Meson X = (a, b), a ≤ b; h = (a+b)/2; Δ = (b−a)/2; excitation e(n) = (n−3)/2 = generation − 1.
- Labels of the mesons to be predicted (from the dictionary alone):
  π = (3,3), K = (3,5), **D⁺ = c d̄ = (3,5), D⁰ = c ū = (3,5), D_s⁺ = c s̄ = (5,5)**, φ/η_s = s s̄ = (5,5),
  B = b ū = (3,7), B_s = (5,7), B_c = (5,7).
- [n] = (qⁿ − q⁻ⁿ)/(q − q⁻¹); V_n = n-dimensional irrep of U_q(sl₂); qdim V_n = [n];
  qdim of U_q(sl₃) Sym^k C³ = [k+1][k+2]/[2]. q₀ = 1.1099785827513808076.

## Rules (each a map (a,b) ↦ module M(a,b); reading m_X²/m_π² = qdim M(X), with NO division by a pion value)

| id | module M(a,b) | provenance |
|---|---|---|
| R1 | V_3 ⊗ V_h ("fuse with pion") | audit §1 |
| R2 | V_{h−1} ⊗ V_h ("predecessor") | audit §1 |
| R3 | V_a ⊗ V_b (split pair of labels) | hopf/ split-unlink remark |
| R4 | V_{a−2} ⊗ V_{b−2} (labels shifted so 3 ↦ trivial) | natural "pion trivial" shift |
| R5 | V_{e(a)+1} ⊗ V_{e(b)+1} (generation dims) | natural "pion trivial" |
| R6 | V_{2Δ+1} ⊗ V_{3Δ+1} (difference spins Δ, 3Δ/2) | lit-review A2(i); (iii) CG sum is the same qdim |
| R7 | V_2^{⊗Δ} ⊠ Sym^{2Δ}C³ (U_q(sl₂)×U_q(sl₃)) | lit-review A2(ii) |
| R8 | M(a)⊗M(b), M(n) = V_{2e(n)+1} ⊗ V_{3e(n)+1} | constituent-factorised version of R6 |
| R9 | M(a)⊗M(b), M(n) = V_2^{⊗e(n)} ⊠ Sym^{2e(n)}C³ | constituent-factorised version of R7 |
| R6′ | V_{2Δ+1} ⊗ V_{Δ²+2Δ+1} | ansatz-variance probe for R6 (equal to R6 at Δ ≤ 1) |

R6–R9 (and R6′) have coefficients **read off the kaon** (dims 3, 4 at Δ = 1). They are listed so that their
extensions can be tested, not as derivations. Pre-declared: they are two-point interpolations, so they count as fits
for the kaon and can only earn credit through the next-flavour test.

## Checks for each rule (all fixed in advance)

- **C-func**: is M a function of the corpus labels alone (no per-meson choice)? (All rules above are, by construction.)
- **C-π**: qdim M(3,3) = 1 identically in q.
- **C-K**: qdim M(3,5) = [3][4] identically in q.
- Report predictions for (3,5)=D, (5,5)=D_s/φ, (3,7)=B, (5,7)=B_s/B_c, (7,7), as q-expressions and at q₀.

**Pre-stated structural consequence (before evaluation).** Every rule is a function of (a,b). Charm and strange have
the same label, so every rule gives F(D) = F(K) and F(D_s) = F(φ). Every rule passing C-K therefore predicts
m_D²/m_π² = [3][4]_{q₀}, i.e. m_D = m_K.

## Pass/fail versus PDG (fixed band)

Targets: T1 = m_{D⁺}²/m_{π⁺}² and T2 = m_{D_s⁺}²/m_{K⁺}² (charged states, PDG central values, entered only in the
final block). **PASS** if |F_pred(q₀)/T − 1| ≤ 1 % for both T1 and T2. Also reported, with no pass credit: a loose
10 % band. A rule that fails C-π or C-K is recorded as failing and is not tested against D data. No rule is added,
removed or re-weighted after the comparison.

## A3 preregistered statements

1. For all positive integers a, b: [a][b](e^ε) = ab(1 + ((a²−1)+(b²−1))ε²/6 + c₄ε⁴ + O(ε⁶)). Give c₄ in closed form.
2. (a²−1)+(b²−1) = 2ab − 1 ⇔ |a−b| = 1.
3. Operator test: is the ε² coefficient equal to a Casimir expectation (e.g. ⟨J²_tot⟩ on V_a⊗V_b, or the
   second ε-derivative of the energy U = −q d/dq log F)? If it is, does that operator statement contain m_s/m̂
   **independently** of R(1) = 12? The kill criterion: if the identification of the ε² coefficient with LO m_s/m̂
   reduces to the adjacency condition |a−b| = 1 plus LO GMOR m_s/m̂ = 2R − 1 evaluated on R itself, A3 is
   declared numerology (a restatement, not a derivation).
