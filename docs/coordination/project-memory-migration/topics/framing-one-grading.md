---
name: framing-one-grading
description: 2026-12-06 twist/framing/chiral/q-tower = one central grading in 3 roles; framing weights classified; PR 12423
---
- PR 12423, issue 12422, audit docs/audits/2026-12-06-framing-twist-chiral-tower-one-grading.md, probe computations/probes/framing_weights_one_grading/, Lean QOU/Core/FramingGrading.lean + QTetBarEven.lean (sorry-free, lean-direct).
- Proved: 4C = n(n-1)+m(m+2)-3n (two-row), twist = framing/θ1^n up to n-scalar; chiral step = bar involution (not a grading step); z_D = q^{1/2}θ_{1/2}/[2]; Jackson ball moment = q^-2[3]/[5]; Kauffman–Lins Tet evaluation bar-even (formula transcribed from memory, only trivial value checked).
- Fails: fold-ribbon (σ0σ1⁻¹)^m writhe 0; Tait tower q-free. Volume is bulk, meridian boost is cusp data; 2 ln q tetra volume ~1e-3.
- Lean setup in container: scripts/setup-lean-toolchain.sh then scripts/lean-cache-restore.sh (~5 min), then lean-direct with LEAN_PATH incl. folio/quantum-observable-universe/lean/.lake/build/lib/lean.
