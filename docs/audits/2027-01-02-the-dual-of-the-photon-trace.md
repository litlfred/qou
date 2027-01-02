# The dual operator of the photon: the inverse of its trace form

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text, no measured value.
Owner, relayed by the swarm manager: "there is a photon operator defined in terms of braid relations i thought... way back in vol 0", after "there is a spectral/dual operator at play".

**The object.** `def:observation` and `rem:observation-photon-probe`: the photon probes with the span of s_0, s_1, s_0 s_1^-1 in H_3. What it hears is the trace form (x, y) -> t(xy) on the Temperley-Lieb algebra TL_3 (`prop:photons-cannot-hear-tl-kernel`). The dual operator is the inverse of this form. Here the form is the closed loop value, with the loop d = [2], on n strands.

## 1. Rules, fixed before the checks

- **D1.** For every n, an entry of the inverse form is exactly +-1/([n][n+1]), and it joins two elements that are named without a choice.
- **D2.** At n = 3 these two elements belong to the photon of the book.
- **D3.** The factor q appears in the photon's own basis 1, s_0, s_1, s_0 s_1^-1, and not only after a choice.
- **D4.** The book defines the photon for n strands, or has a free object on nine strands that the coupling belongs to.
- **D5.** The value does not depend on the object that the photon meets, since the coupling is the same for all charges.

*Derived* needs all five. Known before this commit: for n = 2 to 5 the manager's common denominators of the inverse, and by hand that the dual of 1 is the Jones-Wenzl projector divided by [n+1].
