---
name: bound-neutron-qbeta-budget
description: 2026-12-03 nuclear Q_β error budget (³H, ¹⁴C): −4.23% ³H row uses measured split; binding gap dominates; PR #10900, issue #10899
metadata:
  type: project
  modified: 2026-12-03T13:12:33.359Z
---
- Exact frame Q(A,Z)=Q_n−ΔB; weak vertex enters only via Q_n; g_A/radiative don't enter Q.
- ³H: amplification ×42; 1% needs Q_n 238 ppm, ΔB 186 eV. Scored −4.23% row uses AME split 0.76375 as "Coulomb" → binding part 0, it is Q_n −988 ppm ×42, not derived. Derived ΔB arms: binding 86–99.9% of error (Watson +27.6%, FCC Poisson +149%, derived tanh Coulomb +3861%). Strong cancellation is hypothesis hcs: χpp=χnn.
- ¹⁴C: weak ×5 (−0.5%); ΔB = Coulomb (×18.8) − T=1/T=0 split (×14.8); no derived route.
- Lean `tritium_qbeta_classical_coulomb_rat` labels measured total split "Coulomb"; not edited, owner call.
- Branch claude/project-thread-d1i6ru, PR #10900 (probe only), files /mnt/project-files/bound-neutron-qbeta/. See [[nine-strand-qbeta-amplitude]].
- 14:10Z addendum (f35bb90b7): weak error is absolute (~0.8 keV every nucleus). Live γγ chain (#9039): B_log mirror ΔB_strong = 0 for nnp/ppn, npn/pnp; +3.77 keV pnn/npp; B_diff +0.33/+0.95 keV. Up to 20× the 1% ³H tolerance → order and binding form must be ruled first.
