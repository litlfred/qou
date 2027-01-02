# A Hall sheet on Bring's surface

Date: 2027-01-02. Status: research note, draft. Work item `qou-vwl3`. No page text. No comparison with the measured coupling.

Owner, verbatim, relayed by the swarm manager: "what does electric circuit say". The manager's candidate (a): light crosses a sheet with one quantum of Hall conductance and turns by θ with tan θ = α. The algebra of sheets and wires and the network of the line belong to another session and are not done here.

## 1. Rules, fixed before the checks

- **H1.** State what number a Hall sheet gives and what number the vacuum gives. If the chain can only give the first, α is not obtained, and the answer is "restates the gap".
- **H2.** Is the response of the chain a Hall conductance in the usual sense, charge vector and inverse of a symmetric whole-number form? For which q. If yes, name the known states.
- **H3.** The Hall conductance of the closed surface itself: what the loops give, and whether q, 9 or 10 occurs.
- **H4.** Handedness: does turning the surface over change q to 1/q in the response, or only the sign of the angle?
- **H5.** Is any pair "vacuum on both sides" and "nine or ten wires" given by a page?
- **H6.** Sources are read before they are cited, or marked "from memory".

## 2. Answer

**It restates the gap, and it says more sharply what the number from the chain is.**

1. A Hall sheet with the number ν turns light by θ with **tan θ = α ν**. The number ν belongs to the sheet, and α belongs to the vacuum around it. A sheet with ν = 1 shows α, but it does not fix it.
2. **The response of the chain is a ν, not an α.** At q = 1 it is the Hall conductance of a known family of states: n/(n+1) in units of e²/h. The step from eight to nine curves is then 1/90 of a quantum. Light would turn by α/90 more, not by α.
3. Bring's surface itself as a Hall system gives the numbers ±1 and 0. There is no q, no 9 and no 10 in them.
4. The handedness fixes the sign of the angle. It does not choose between q and 1/q.

| Rule | Result |
|---|---|
| H1, which number | the chain gives ν; **restates the gap** |
| H2, Hall conductance | **holds at q = 1** and for whole numbers q; fails when q is not a whole number |
| H3, the closed surface | ±1 and 0 |
| H4, handedness | the sign only |
| H5, vacuum as nine or ten wires | no page found |

## 3. The sheet (H1)

By hand. Let light fall straight on a thin sheet in empty space, with the Hall current j = σ ẑ × E in the sheet. E is the same on both sides, and the magnetic field jumps by the current. For the two circular polarisations the transmitted part is 1/(1 ± iZ₀σ/2). So the plane of polarisation turns by θ with tan θ = Z₀σ/2. With σ = ν e²/h and Z₀/2 = α h/e² this is

> tan θ = α ν.

So the two numbers enter as a product. In the circuit picture: α compares the vacuum with *one quantum*, and ν counts the quanta of the sheet. Whatever the sheet is, α stays what it was. The circuit does remove the length and the 4π from the question, and this is a real gain: α = (Z₀/2)/(h/e²). The question is then why the *vacuum* has this resistance, and a model of the sheet does not answer it.

In the book `QuantumHallJosephsonAndImpedanceBridge` has Z₀ = 2αR_K, with α put in.

## 4. The chain as a Hall state (H2)

Exact: `hall_sheet.py`. In the usual description a Hall state has a symmetric form K of whole numbers and a vector v of charges, and the conductance is v K^-1 v in units of e²/h. At q = 1 the form of the chain of n curves is the Cartan form of A_n. With the charge on the end curve this gives n/(n+1).

This is a known state. The form with 2 on the diagonal and 1 elsewhere, with charge 1 everywhere, becomes the chain with the charge at the end, after a change of basis by whole numbers (checked for n = 1 to 10). It is the form of the Jain states of bosons at n/(n+1) (from memory). So **"read at the end" has a reason in this picture**: it is the only curve with charge. The determinant is n+1, which is the number of kinds of quasi-particles: nine for eight curves.

*Other q.* For a whole number q the form with 1 + q² on the diagonal and −q beside it has whole numbers too, for instance 5 and −2 at q = 2. Its entry at the end is exactly [n]/(q[n+1]) (independent reader; n = 1 to 6 at q = 2: 1/5, 5/21, 21/85, ...). So [n] and the factor q do have a place in the picture, at whole q.

*Limits of the picture.* When q is not a whole number the form is not that of such a state, and the book has no reason for a whole q. And it is a picture of the chain as a *state of matter*. The book has no such state on the surface.

*Against #23027.* That note (section 5) says that the step is a divider of ordinary resistances and not a Hall effect. There is no conflict. It uses the form itself as a resistance, and its part that is odd under exchange is 0 at q = 1. In the Hall picture the symmetric form K is not a resistance. It couples fields, and its inverse is a Hall conductance. The same numbers n/(n+1) fit both pictures, and this is one more sign that the numbers alone do not say what they are.

*So what is 1/90?* The difference of the conductance of two sheets, in quanta. As ν it multiplies α. To read it as α means to say that the vacuum has the admittance, in quanta, that this step has. That is the missing statement once more.

## 5. The closed surface (H3)

Avron, Seiler and Zograf (hep-lat/9405017, read) treat a closed surface with h handles in a strong magnetic field, with a flux through each of the 2h loops. The conductance between two fluxes is ±1 in units of e²/h if the loops intersect, and 0 otherwise. Their form "depends only on the topology of the surface". For Bring's surface this is the intersection form of the eight loops. Its inverse has whole numbers. So neither q nor a fraction can come from the filled level on the closed surface. The fraction n/(n+1) needs the symmetric form of the chain and not the intersection form.

## 6. Handedness (H4)

Seen from behind, or in the mirror, a Hall sheet turns light the other way, so θ changes its sign. In the chain, turning all meetings round takes the form V + tV^T to V^T + tV. The response at the end is the same (exact). The inverse crossing takes t to 1/t and gives q/([n][n+1]). This is a change of the crossing and not of the sign. So a handed sheet knows left from right, but which of them is called q is still not decided.

## 7. Choices

None falls for the coupling. If one takes the Hall picture, "read at the end" gets a reason at q = 1, and "the chain is a Hall state" comes as a new choice.

## 8. Literature

Read: Avron, Seiler, Zograf, hep-lat/9405017. Not read: arXiv could not be reached from here. Known only from search results or from memory: Tse and MacDonald (1010.0240, 1108.3858) and Wu and others (1603.04317) on the rotation in units of α; Wen on the form K; Jain states of bosons at p/(p+1) (2302.06501). Section 3 is derived here and does not rest on them. No measured value was used.
