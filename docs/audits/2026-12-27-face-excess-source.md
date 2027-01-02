# Where production's extra faces come from

2026-12-27, bean qou-6ldx. Preregistered in
`computations/probes/face_excess_source/PREREGISTRATION.md`. Follows
`docs/audits/2026-12-27-fractional-face-optimum.md` (PR 20918). That audit showed production's
face mass `P` is 17 to 25 % above every fractional placement that uses at most three bonds per
nucleon and carries a face only as far as its weakest bond, and it left two readings open. This
audit measures both. No measured value is used, and nothing in the paper changes.

## Literature

Both programmes are linear relaxations of b-matching with face variables. A dual solution
bounds every primal solution (Schrijver, *Theory of Linear and Integer Programming*, ch. 7), and
the group average of an optimum of an invariant programme is again optimal
(Gatermann–Parrilo, J. Pure Appl. Algebra 192 (2004)). A face carried by the mean of its edges
rather than the least one is the relaxation of a covering constraint that is not tight. It is
the arithmetic-mean counterpart of production's geometric mean.

## Answer

**Neither reading settles it alone.**

1. **More bonds per nucleon.** Production's faces fit once each nucleon may spend 15/4 bonds at
   ⁸Be, ¹²C and ¹⁶O, and 7/2 at ⁴⁰Ca. Four bonds are enough at every nucleus, ²⁰Ne included.
   The preregistered B1 (four suffice) passed. B2 (7/2 suffices) failed at ⁸Be, ¹²C and ¹⁶O.
2. **A face carried by the mean of its bonds.** With three bonds per nucleon, this fits at ¹²C,
   ²⁰Ne and ⁴⁰Ca but not at ⁸Be (26/3 against 8.83) or ¹⁶O (20 against 20.44). B3 failed.

So no nucleus-independent reading among those tested reproduces `P` exactly. The face count
production uses corresponds to a per-nucleon budget between 7/2 and 15/4 bonds under the
weakest-bond rule, which is not the three-port count that `conj:three-strand-port-cap` names.
At ⁸Be and ¹⁶O, `P` exceeds even the mean-carried optimum. In this reading, then, production's
geometric-mean face weight spends more than three bonds per nucleon there, whichever of the
two face rules is used.

## What stays open

- The even split (register row F38) and the edge rule in `conj:three-strand-port-cap`.
- Whether production's face weight should be read as a budget of about 15/4 bonds. That would
  be a choice, and no tested reading derives it.

Scope (a): these two readings, production's cluster, ⁸Be to ⁴⁰Ca. Nothing is wired.
