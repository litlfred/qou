# Six speculative conjectures (2027-01-02)

Chapters: speculative-open-problems/q-geometric-langlands and exceptional-divisor-framing. Main a173710e2db or later.

Literature: Arinkin–Gaitsgory, Selecta Math. 21 (2015) 1–199 (singular support, IndCoh_Nilp);
Gaitsgory–Raskin et al., proof of geometric Langlands (2024–25, arXiv 2405.03599 ff.); Ben-Zvi–Nadler,
Betti geometric Langlands (2016, arXiv 1606.08523); Frenkel–Reshetikhin, deformed W-algebras (1998);
Lusztig, affine Hecke algebras and their graded version, JAMS 2 (1989) 599–635 (unequal parameters);
Bourbaki, Lie groups ch. VI §1 (Coxeter number from a_st a_ts); Weil (1952) explicit formula.

| Conjecture | Verdict | What was done |
|---|---|---|
| quantum-langlands-dual | **Provable: all three items.** Item 1 is on main. Item 2 is a norm fact. Item 3: duality transposes the Cartan matrix, which keeps every Coxeter number (it depends on a_st a_ts) and swaps long and short, so H(Φ; q_L, q_S) and H(Φ^∨; q_S, q_L) have the same presentation. | Lean `QOU/Audit/QuantumLanglandsDual.lean` compiles: inv_small_iff_large, inv_unit_circle, coxeter_dual, parameters_dual. Candidate: conjecture becomes a proposition. |
| q-gl-classical-limit | **Open research.** Both torus cases are already proved blocks; the general case needs D_q-modules on Bun_{G_q}, not yet defined, and a q-version of IndCoh_Nilp. The three "ingredient" limits are true one at a time, as the page says. | Nothing new to prove; page already accurate. |
| q-geometric-langlands | **Research programme.** Its precise parts are the torus cases (proved elsewhere) and the Hecke-relation limit. Nothing further is precise. | None; leave open. |
| explicit-formula | **Open, not well posed yet.** "The Reeb spectrum of an actual geometry" has no definition; the page already shows the finite form is satisfiable only by an empty geometry. | None. |
| tannaka-krein-isomorphism | **Not well posed.** Rep_loc(A) and H_ξ are not defined; the Lean carrier has no instance and the page says so. | None. |
| vertex-is-exceptional-divisor | **A reading.** "Supported on S_p" is undefined (page and 2026-12-07 note). Its Lean carrier is independent of its data: the identity satisfies it, negation on Bool does not (VertexDivisor.lean, compiles). | Candidate: becomes a remark marked as a reading. |

Proposed card: quantum-langlands-dual to a proposition with the new Lean; vertex-is-exceptional-divisor
to a remark (reading); the other four keep their wording.

## What this PR does (owner card 2027-01-02 10:33Z, "PR: dual proved, divisor a reading")

- `conj:quantum-langlands-dual` becomes `prop:quantum-langlands-dual` with `prf:quantum-langlands-dual`. Lean:
  item 1 on main (`quantumLanglandsDualItem1Statement_holds`), items 2 and 3 in `QOU/Audit/QuantumLanglandsDual.lean`.
- `conj:vertex-is-exceptional-divisor` becomes `rem:vertex-is-exceptional-divisor`, marked as a reading; Lean
  `QOU/Audit/VertexDivisor.lean`. Bean qou-qb7u closes once this merges.
- References updated; old wording in fsh-guts `retired-blocks/six-conjectures-2027-01-02`. The other four keep
  their wording. No number or accuracy row moves.
