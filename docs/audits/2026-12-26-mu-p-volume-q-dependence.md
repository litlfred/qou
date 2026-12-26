# Can the factor Vol(4₁) depend on q and spare the proton? (2026-12-26)

Bean `qou-6gf9`. Owner, 2026-12-26 11:52Z: *"Keep exploring"*. Follows [the relation-degree audit](2026-12-26-mu-p-muon-relation-degree.md).
[Preregistration](../../computations/probes/mu_p_volume_q_dependence/PREREGISTRATION.md), [probe](../../computations/probes/mu_p_volume_q_dependence/probe.py),
[output](../../computations/probes/mu_p_volume_q_dependence/probe.out.txt). Parts 2 and 3 are transcendental, so their script and output are outside the exact-compute scope,
in the project folder (`muon-proton-side-2026-12-26/volume_deformation.py`). Nothing is wired and no pin moves.

## Result

1. **No q-dependence shared by both laws works, whatever its form.** Each law can be solved for the volume it needs, at the q of the fine-structure pin (Form C).

   | law | volume needed, relative to `Vol(4₁)`, minus 1 |
   |---|---|
   | proton | (+0.7 ± 4.7) × 10⁻¹⁰ |
   | muon | (−2.11 ± 0.22) × 10⁻⁷ |

   One function of q has one value, and these differ by 9.5σ. No formula for the function enters the argument.
2. **The proton uses the bare volume to better than one part in 10⁹.** Of any correction to the muon, the proton can feel a share of −0.0003 ± 0.0022. So a correction that reaches the proton at a third or a ninth of its strength is excluded too.
3. **A deformed geometry for the muon alone has the right sign and the wrong size.** The complete hyperbolic structure has the largest volume, so every deformation lowers the mass, as the gap requires.
   The parameters the repository derives lower it far too much:

   | deformation of 4₁ | relative loss | loss / gap |
   |---|---|---|
   | meridian parameter `u = log q` | 4.7e-3 | 22,000 |
   | `u = 2 log q` | 1.9e-2 | 90,000 |
   | mildest of the 87 hyperbolic fillings with slopes up to 12 | 9.1e-3 | 43,000 |

   The gap would need `u ≈ 7.0e-4`, where `log q = 0.104`, or a filling slope (p, q) with `p² + 12 q² ≈ 8.0e7`. Nothing in the repository supplies either.

No candidate survives.

## Scope

- **Conditional on Form C:** results 1 and 2. They use the q of the fine-structure pin in place of the proton pin, to avoid using the proton law to test itself.
- **A coefficient to note.** The [2026-07-17 audit](2026-07-17-murakami-deformed-vc-q0.md) writes `Re 𝔙(u) = Vol(4₁) − (√3/4) u²`. For the geometric volume I find `√3/2`: the glued tetrahedra give it, and it reproduces the filling volumes
  (`π²/Q` with `Q = (p² + 12 q²)/2√3`, slope (11, 12): 0.01849 predicted, 0.01846 computed). I did not re-derive the coefficient of `Re 𝔙`. With `√3/4` the losses halve and the conclusion is the same.
- **A match to ignore.** With `√3/4` the needed u is 9.95e-4, close to `ħ³ = 9.73e-4`. The preregistration recorded this as found by looking. With the geometric coefficient it is gone.

## Literature

Neumann and Zagier, *Volumes of hyperbolic three-manifolds*, Topology 24 (1985): the expansion of the volume near the complete structure. Thurston's notes, ch. 4 to 6: the gluing equations of 4₁, and the drop of volume under filling.
Murakami and Yokota (math/0401084) is already used in the 2026-07-17 audit. No source ties a filling or a meridian parameter to a lepton mass.

## What this leaves

A correction has to act on the muon and not on the proton at all. The count, the grading, an offset, a cutoff and the volume have now each been tested, and none does this.
Two possibilities remain: a mechanism specific to the muon that is outside these classes, or a measured ratio that is off. The sibling thread found that the 9.5σ rests on the theory of the muonium hyperfine splitting, and that the other determinations of the ratio
are compatible at 2.1σ and 0.3σ. That theory would have to be off by about 930 Hz, against an estimated 70 to 85 Hz of uncalculated terms, so an error there is not the likely explanation. An independent measurement of the ratio at about 20 parts per billion would settle which it is.
