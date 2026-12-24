# N66 via the thermal circle, 2026-12-22: negative

Coordinator relay of the owner's "Keep working" (2026-12-21 21:39:22Z) for the N66 attack; owner card tap 2026-12-22 02:04:29Z, option verbatim *"Land it, Lean and audit"* on "Land the N66 thermal-circle negative result?". Count unchanged (14); no row text changed.

## The hypothesis tested

N66 gets one chiral species per fermion from Kaplan's domain wall: the root-weighted hopping runs along an extra direction with a boundary, and the half-chain carries one zero mode `φ_m = φ_0 q^{-2m}` (`DomainWallZeroMode.zeroMode_iff`). What stays chosen is the boundary. The Reeb grading already has an extra direction, the thermal circle of `def:reeb-thermal-circle`, closed by the thermal step `σ_q = φ_{q⁻²}`. If that circle could carry the hopping, the boundary would no longer be chosen.

## Why it fails

1. The two sublattice zero-mode equations advance by `q⁻²` and `q²` per site (`zeroMode_step`, `zeroModeMinus_step`): the thermal multipliers at Reeb weights `+1` and `−1`.
2. On a closed chain of `Ω` sites with twist `u`, the `+` mode needs `φ_0 (q^{-2Ω} − u) = 0` and the `−` mode `ψ_0 (q^{2Ω} − u) = 0` (`zeroMode_twisted`, `zeroModeMinus_twisted`).
3. Untwisted (`u = 1`, `Ω ≥ 1`, real `q > 1`): neither chirality has a nonzero zero mode (`untwisted_no_zeroMode`).
4. Thermal twist at weight `n` (`u = q^{-2n}`): the `+` mode lives only at `n = Ω`, the `−` mode only at `n = −Ω`, and both occur (`thermal_twist_pairs`). The circle carries the chiral pair at opposite weights and no net chirality.

A closed extra direction, twisted or not, gives back Nielsen–Ninomiya. The boundary of N66 stays a choice, as written.

Lean: `QOU/PreTranscription/T2N66ThermalCircleWall.lean` (sorry-free; axioms propext, Classical.choice, Quot.sound, the last two from the ordered-ring library). No measured value.

## Literature

- Nielsen and Ninomiya, *Nucl. Phys. B* 185 (1981) 20; *Phys. Lett. B* 105 (1981) 219.
- Kaplan, *Phys. Lett. B* 288 (1992) 342 (domain-wall fermions).
- Haar state on `SU_q(2)` and its modular (KMS) twist: Woronowicz, *Comm. Math. Phys.* 111 (1987); Klimyk–Schmüdgen (1997) §11.3.
