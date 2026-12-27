# Preregistration: is the √−3 part of S₂ labelling-invariant on L12n2208? (2026-12-27)

Written and committed before the run. This follows `loop_invariants_flattening_fix` (gate F2 failed there, so L12n2208 was not run). That run showed the √−3 coefficient of S₂ is labelling-invariant on m004, m203, m129 and L6a4, and that the real part moves by multiples of 1/24 everywhere. This probe asks one question with the same code (`_s2_reference.s2`, HS = −1, integer flattening from `loop_invariants_flattening_fix/probe.py`): on L12n2208, at 6 random labellings and 2 sets of dropped edges, is the √−3 coefficient the same?

- **Pass:** a single value c. Report it, and S₂ mod 1/24.
- **Fail:** several values. Then the earlier mismatch is in the reference formula on this manifold, not in the flattening, and the probe stops.

No value is compared with any measurement or with 12. One try.
