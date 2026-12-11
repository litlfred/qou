---
name: discrete-analogs-survey
description: 2026-12-03 literature survey of discrete analogs for QOU gaps; best lead open XXZ bulk+surface energy
metadata:
  type: project
  modified: 2026-12-03T16:32:27.695Z
---
Thread "Survey discrete-physics literature for gap closers" (2026-12-03). Table: /mnt/project-files/discrete-analogs/survey.md.
- Best lead: open U_q(sl2) XXZ chain (TL = XXZ already proved, Lean QOU.Confinement.TLIsXXZChain; massive regime proved) has exact bulk + surface ground energy (Pasquier-Saleur 1990, Hamer-Quispel-Batchelor 1987, Baxter). Not used in corpus. Targets qou-brng intensive/extensive gap. Needs named choice: energy = ground energy of -sum e_i.
- Action labels: Beggs-Majid bimodule wedge/Ricci on graphs + Chamseddine-Connes spectral action (partial).
- No new lead for Coulomb heavy drift; g_A via Skyrme/large-N_c/Gavrilik: no.
**How to apply:** don't re-survey; await owner card on which lead. See [[coulomb-error-cartan-graph-circuit]], [[energy-bridge-decay-phase]].
- 2026-12-03 owner chose both leads; #11036 and #11040 MERGED 17:08Z. Lead 1: PR #11036 (issue #11031) probe, all 4 prereg held; joined-chain binding ratios 1:1.66:2.54 vs AME 1:3.82:12.74 = scope-(a) negative; f_bulk matches XXZ closed form 1.6e-3 at n=12; surface ~0.85-0.90. Lead 2+3: PR #11040 (issue #11038) Lean QOU.Core.WoronowiczHeckeWedge (P=[2]^-1(q-sigma), sigma P=-q^-1 P, sorry-free) + audit note; Hecke braiding on Omega1 and star_q still open; Ricci needs lift choice.
