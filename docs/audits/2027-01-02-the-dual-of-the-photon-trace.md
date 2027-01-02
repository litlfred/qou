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

The rules were committed in b23c939e95.

## 2. Answer

**Selected. This is the best form so far, and it comes from the photon of the book.**
The number 1/([n][n+1]) is an entry of the dual operator of the photon, for every number n of strands, and the two elements it joins are named without a choice. D1 and D2 hold. D3 and D4 fail, and D5 speaks against the reading as a coupling.
**With the photon as the book defines it, n = 3, and the value is 1/([3][4]), not 1/([9][10]).**

## 3. D1 and D2 hold

Let e_0, ..., e_(n-2) be the generators of TL_n, and c = e_0 e_1 ... e_(n-2) the product of each one once. Then

> inverse form (1, c) = (-1)^(n-1) / ([n][n+1]), for every n >= 2.

*Why.* The Jones-Wenzl projector p_n is killed by every e_i, and its closed value is [n+1]. So p_n/[n+1] is the dual of 1, and the entry is the coefficient of c in p_n, divided by [n+1]. In the expansion of p_n in the last strand, the term p_(n-1) e_(n-2) ... e_0 has the coefficient (-1)^(n-1) [1]/[n], and it is the only one that contains that word. For the reversed word the mirror image gives the same. (By hand, from the standard expansion; exact check for n = 2 to 6.)

*In words.* The two elements are "do nothing" and "meet every neighbour once". The entry says how much the response to the second counts when one reconstructs the first.

*At n = 3* the word is e_0 e_1. The photon's vertex term is s_0 s_1^-1 = (q - e_0)(q^-1 - e_1), and e_0 e_1 is its new part. So the pair [3][4] belongs to the vertex of the book's own photon. The same pair is in `prop:photons-cannot-hear-tl-kernel`, item 6: the photons hear all of TL_3 exactly when [3] and [4] are not zero divisors.

*The denominators of the whole inverse* are the least common multiple of [2], ..., [n+1] (exact for n = 2, 3, 4, as polynomials in d). That is the manager's pattern.

This is the cup and cap number of the earlier notes, now with a meaning. It is not the level n of the sphere operator: that one needs 2n strands in the state of spin n. I found no operator that is both.

## 4. What fails

*D3, the factor q.* In the basis 1, s_0, s_1, s_0 s_1^-1, s_1 s_0^-1 the inverse form times [3][4] has the entries 1 for (vertex, vertex) and q^4 for (1, vertex). So powers of q do come from the photon's own basis, but the power is 0 or 4, and not -1. The fifth element is also my choice.

*D4, nine strands.* `def:observation` allows a probe space in H_n for every n. But the photon is given only on three strands. In `prop:pieri-photon-shift` it acts on three neighbours inside a larger body, and it stays a three-strand photon. The nine-strand object of the book is the core of neutron decay, which consists of quarks. Free particles side by side also have nine strands, for instance three electrons, but then nothing singles out three.

*D5, one coupling for all.* If n is the number of strands of the object, the coupling changes with the object. An electron has three strands and would give [3][4]. Charge is measured to be the same for all. So n must be a number of the photon or of the model, not of the object.

## 5. What is left

The form is now natural: one entry of the dual of the photon. The open question is sharper: **why would the photon act on nine strands, and not on three?**

## 6. Limits

Script: `scripts/photon_dual_check.py`, exact; it tests its own multiplication for associativity and trace property. No Lean yet; the general statement would be a good Lean target. Jones-Wenzl projectors and their expansion: Wenzl; Frenkel and Khovanov; Morrison, from memory, not read here.
