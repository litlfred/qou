---
name: coulomb-error-cartan-graph-circuit
description: 2026-12-03 ³H Coulomb error attack (PR #10975, issue #10973): not Cartan/Hecke; graph radius/Hartree/Pauli E8-E12; d (absolute length) still underived
metadata:
  type: project
---
- Error is EM, in pair-kernel size α·ħc⟨1/r_pp⟩, not Cartan (Lean `mirror_split_eq`) nor Hecke (#10965). Graph circuit L⁺: zero mirror split on every graph (Lean).
- E8: pressure radius R_Q=1/√λ₀ of grounded FCC cluster Laplacian in place of A^{1/3}: median 6.6%, flat; bond units only.
- E9: no spacing d forced (needed 1.925 fm; d_Bor·q₀² 0.99 post hoc).
- E10 (c=q₀², #11007 shapes): A13 13.0%, N3 10.4%, N1 45%, NL 404%.
- E11: H1 anchor R=π√2·d·R_Q (continuum limit, derived; light-nuclei thread proving in Lean): c-free median 9.6%. H2 one-orbital graph Hartree failed (72%, rises with A).
- E12 (f99b1f30b): Pauli filling, HF median 55%, direct (no exchange) 17% flat 0.80–0.90 → A-law close, ³H reference (no exchange) is the outlier (post hoc). d still underived.
- E13 capacitance kernel overscreens (−86..−93%); E14 braid stiffness step q0^±2 by isospin channel: +3..5%, direct median 17→14.4%. Wiring check: H1 graph radius not better than main (median 13.3 vs 11.8%), nothing wired.
- E15: BallMatching (#11013) vacuous as stated; R_b = R_V(A^{1/3} bulk) + surface shift 0.61→0.40 bond. Surface shift explains H1 p-shell excess exactly; A^{1/3} = bulk limit. Real open problem: main heavy-pair drift −21..−24%.
- Branch claude/project-thread-29qq98. See [[c9-lambda-scale]], [[coulomb-pshell-wired]].
