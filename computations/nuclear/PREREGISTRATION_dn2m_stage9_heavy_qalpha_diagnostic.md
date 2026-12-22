# Preregistration: dn2m stage 9, where c1bP loses Q_α above A = 210 (`qou-dn2m`)

- **Date (UTC):** 2026-12-18 ~19:55Z, committed before any run.
- **Requested by:** the standing pick on card cmsg_01CLiYvjTLE97k3bqmy2GDQMKSpGAntc8gcKd2RX71tgDr, "Fix the A≥210 Q_α loss" (coordinator relay, 19:53Z).
- **Kind:** a diagnostic decomposition. It defines no new arm and changes no number. Nothing is adopted.

## What is computed

The emitters are the 1,051 Q_α emitters with parent A ≥ 210. For each emitter, both arm_4 (main) and the wired c1bP-Thomas arm (stage 8 witness `dn2m-stage8-species-d-scored-thomas-rescore`) give the signed error Q_pred − Q_AME and its split into differences (parent minus daughter) of these terms:

1. **Shell:** arm_4's `tot_def_sh`, against c1bP's `−ħω·shell*`.
2. **Deformation:** arm_4's part of `tot_def_sh` beyond the spherical term, against c1bP's `−E_LD`.
3. **Pairing:** `dpair` old against new.
4. **Pauli blocking:** old against new (c1bP re-evaluates it at its own θ₂²).

The core (volume, surface, symmetry, octupole, Coulomb) is common to both arms and cancels in the arm difference.

## Reported (no threshold, no selection)

- The median of each term's contribution to ΔQ(c1bP − arm_4), split by sub-band: 210–229, 230–249, 250+, and by whether the parent and the daughter sit at different grid points (shape change).
- The fraction of A≥210 emitters where the parent or the daughter is spherical in c1bP while arm_4 gives θ₂² > 0, and the reverse.
- The c1bP grid point (β₂, γ, β₄) of the parent and the daughter, and whether it lies on the grid boundary.

## Mechanism readings, stated before the run

- **M1, shell:** the deformed shell difference across α emission dominates ΔQ.
- **M2, boundary:** the heavy nuclei sit at the β₂ or β₄ grid edge, so the minimum is truncated.
- **M3, Pauli/pairing:** re-evaluating Pauli blocking at c1bP's θ₂² moves Q.
- **M4, stiffness:** the liquid-drop cost E_LD differs between the parent and the daughter more than the shell gain does.

The mechanism is reported as the term with the largest median |contribution|. Ties within 10 % are reported as joint.
