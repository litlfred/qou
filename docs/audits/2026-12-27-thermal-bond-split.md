# Temperature-weighted bond placements do not split bonds evenly (bean qou-6ldx)

Follow-up to PR 20743, where a uniform mixture of 3-factors split a nucleon's bonds unevenly.

## Literature first
- Heilmann and Lieb (1972), monomer-dimer systems: the matching polynomial has real
  roots, so on a finite graph occupation is smooth in temperature, with no transition.
- Schrijver (2003), ch. 31–33, for b-matchings.

## Method
Preregistered (`computations/probes/thermal_bond_split/PREREGISTRATION.md`, 0dbea6048e).
- An exact placement polynomial over every placement with at most three bonds per
  nucleon on production's FCC cluster.
- Per-bond occupation P_e(x)/P(x) at x = 1, 2, 4, 16, 256 and in the limit x → ∞.

## Result
- No temperature gives an even split.
- The largest per-nucleon spread is smallest at x = 1 (⁸Be 0.106, ¹²C 0.161, ¹⁶O 0.118)
  and grows to the 3-factor limit (0.833, 0.534, 0.336).
- In ¹⁶O the interior bonds sit near 0.20 at every temperature, against an even share
  of 1/3.
- All three predictions pass, with T3 qualified in ⁸Be.

## Consequence
The even split that production's 3/geomean cap assumes is not the thermal average of
bond placements under equal bond energies. Neither the uniform ground-state mixture
(PR 20743) nor any temperature gives it. It stays a separate premise (register row F38). The conjecture
block is unchanged.

## Scope
(a). Equal bond energies, production cluster, A ≤ 16, five sampled temperatures.
Nothing wired.
