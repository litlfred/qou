# Gravity gaps: a graviton idempotent from one premise, S_cell and N28 (2026-12-13)

**Beans:** qou-l0k8 (graviton idempotent g), qou-6lg3 (S_cell, N-table F14), qou-cm42 (N28). Epic qou-4iop.
**Scope:** l0k8 a conditional construction (Lean, sorry-free, class with no instance) plus a rank-one obstruction; 6lg3 and cm42 scope (a), each reduced to one named premise. Nothing is wired, no number moves, the graviton stays undefined (owner ruling 2026-12-05).
**Preregistration:** [`computations/probes/graviton_idempotent/PREREGISTRATION.md`](../../computations/probes/graviton_idempotent/PREREGISTRATION.md), committed alone first (`1f8631664d`). All three predictions held.

## 0. Literature first

- **Spin 2 as the traceless symmetric square.** Fierz and Pauli (1939): a massless spin-2 field is the symmetric traceless tensor of the frame (vector) representation; Sym^2 V = traceless + trace, the trace part being the projector d^{-1} eta eps through the metric. In four Euclidean dimensions this is the 9-dimensional (1,1) of so(4). This is the classical content of `def:graviton`'s P_0.
- **Frobenius-Schur indicator.** For a self-dual object the coevaluation lies in Sym^2 (indicator +1) or Lambda^2 (indicator -1); the SU(2) doublet has indicator -1, so its invariant is antisymmetric and the "trace part of the symmetric square" of a doublet is zero. Standard (e.g. Ng-Schauenburg 2007 for the categorical form).
- **Quantum groups and 3D gravity with a cosmological constant.** Held in the library: Dupuis-Girelli, *Observables in Loop Quantum Gravity with a cosmological constant* (`library/13116841v1`, Introduction): the Turaev-Viro {6j}_q asymptotics give the Regge action with cosmological constant, and the deformation is q = exp(-hbar G sqrt(Lambda)/sqrt(c^2)), i.e. ln q is the ratio of the Planck length to the cosmological radius. Turaev-Viro as an extended TQFT and state sums are also held (`arxiv-1004.1533v3`, `arxiv-2205.06874v2`).
- **Soldering as Cartan geometry.** MacDowell-Mansouri (1977) and Wise, *MacDowell-Mansouri gravity and Cartan geometry* (2010, not held): the Palatini action and a cosmological term follow from the curvature of an so(4,1) Cartan connection whose translational part is the coframe; soldering is the nondegeneracy of that part. Holst (1996): the general first-order action linear in curvature with two coframes is Palatini plus the Holst term.
- **Corpus:** `def:graviton`, `prop:higgs-vacuum-residual-idempotent` (Lean `QOU.Core.HiggsVacuumResidual`), `rem:higgs-vacuum-residual-graviton`, PR 13891 (units survey, sections 6-10: S_cell = hbar_q^2/q = |Q|/q^2, no braid word found), N28/N46 rows of `intro-named-choices.md`, owner rulings 2026-12-01 (Palatini), 2026-12-05 (graviton undefined).

## 1. qou-l0k8: the graviton idempotent

**Result (G1, Lean, sorry-free).** [`QOU/Gravity/GravitonFromSymmetricDuality.lean`](../../folio/quantum-observable-universe/lean/QOU/Gravity/GravitonFromSymmetricDuality.lean). One datum constructs both the missing P_0 and g: a point/copoint pair eta: U -> X(x)X, eps: X(x)X -> U with eps.eta = d.id_U, d != 0, both fixed by s = P_+(r(x)r) (the residual's coevaluation lies in its symmetric square). Then P_0 = d^{-1} eta eps (the existing `PointCopoint.proj`) and g = s - P_0 satisfy every equation of `def:graviton` (`graviton_equations`): g^2 = g, gs = sg = g, gE = Eg = 0, gP_0 = P_0 g = 0. For any cyclic trace, tr g = tr s - tr(id_U) (`tr_graviton`), so g != 0 whenever tr s != tr(id_U) (`graviton_ne_zero_of_tr`); and g = 0 when P_0 exhausts s (`graviton_eq_zero_of_P0_eq_s`). Over any field, no monoidal structure, no measured value. Lean-direct `-DautoImplicit=false -s 65536` exit 0; axioms propext, Classical.choice, Quot.sound. The premise is the structure `SymmetricResidualDuality`, **with no instance for A^(H)**.

**Exact check (G2, `probe.py`).** Matrix model X = K + K^n: all seven equations hold and rank g = n(n+1)/2 - 1 for n = 1..5 (0, 2, 5, 9, 14). n = 1 gives g = 0; n = 4 gives 9, the Fierz-Pauli count.

**Obstruction on the named object.** On X = A^(H) the residual has trace [2]_q - 1, which is 1 at q = 1 (rem item 2): a rank-one residual, so P_0 = s and g = 0. A doublet residual (indicator -1) has no symmetric coevaluation, so the premise fails there too. G3 (Reading check, layer straddle, not evidence): using the classical count with d = [2]_q - 1, tr g = |Q|(|Q|+3)/2, vanishing at q = 1 to order |Q|.

**Instance (Lean, sorry-free, added after the owner's "close conditional to derived").** [`QOU/Gravity/GravitonInvolutionModel.lean`](../../folio/quantum-observable-universe/lean/QOU/Gravity/GravitonInvolutionModel.lean). In `ModuleCat K`, for any residual with basis I paired by an involution tau (eta = sum_i e_i (x) e_{tau i}, eps f = sum_i f(i, tau i), eps.eta = |I|), `duality` is an instance of `SymmetricResidualDuality`, and `graviton_ne_zero` gives g != 0 whenever some tau i != j. `frame_graviton_ne_zero`: on End V = V (x) V* for V of rank two, with the **canonical trace form** tr(AB) (tau = index swap, no metric chosen), the premise holds with d = 4 and the graviton is nonzero, over any field with 2 != 0. Lean-direct exit 0, no sorry, axioms propext / Classical.choice / Quot.sound.

**Is End V the residual of the two-vacuum object? (owner: "work all tractable").** No, and the reason is exact: End V is the two-vacuum object itself, not its residual. End V = V (x) V* carries its own point/copoint pair, the identity (coevaluation) and the trace (evaluation), with tr(id) = 2. Its residual is therefore sl(V), of rank three, not End V. This is the custodial bidoublet of the Higgs literature: writing the doublet as the 2x2 matrix M = (Phi-tilde Phi), the vacuum is proportional to the identity and the unbroken symmetry is the diagonal SU(2) acting on sl(V) (Sikivie, Susskind, Voloshin, Zakharov 1980). On this reading:
- `bidoublet_graviton_ne_zero` (Lean, sorry-free, same axioms): with basis H, E, F of sl(V) and the trace form (H with itself, weight 2; E with F, weight 1), the premise holds with d = 3 and g != 0, over any field with 2 and 3 invertible. The model was generalised to weighted pairings for this (`pw`, weights fixed by the involution).
- `bidoublet_probe.py` (exact, **post hoc, not preregistered**): with X = M_2, vacuum id, copoint tr, all `def:graviton` equations hold, rank r = 3, rank g = 5, and g commutes with conjugation by two generic invertible matrices. Rank 5 is spin 2: the graviton is the traceless symmetric square of sl(V), as in Fierz-Pauli.
- q-dimensions (consistency only, braided P_+ not formalised): the residual has q-dimension [2]^2 - 1 = [3]_q, and [3]^2 = [5] + [3] + 1, so the graviton sits in the [5]_q summand.

The earlier `frame_graviton_ne_zero` (End V taken as the residual, d = 4, rank g = 9) stays proved but is the wrong identification: it treats End V as residual when End V already has a vacuum of its own.

**Verdict.** The gap reduces to one sharper premise, **G-BD: the paper's two-vacuum object is the bidoublet X = End(A^(H)) = A^(H) (x) A^(H)*, not A^(H).** Given G-BD the graviton is derived (spin 2, rank 5, nonzero) by the Lean above. Without it, on A^(H) itself, the residual has rank one and g = 0. G-BD is the standard custodial reading of the Higgs, so it has literature support, but nothing in the corpus states it. It is a candidate N-table row, not added without the owner.

Earlier wording, kept for the record: the graviton is derived on the N46 frame object taken as residual. What stays a premise is only the identification of that frame object with the residual of the paper's two-vacuum object (on A^(H) the residual has rank one and g = 0). `def:graviton` stays a conjecture.

**Reduction.** qou-l0k8 reduces to one named premise, **G-SD: the residual is symmetrically self-dual with invertible dimension and rank at least two.** The natural carrier is the rank-four frame V(x)V* of N46 (indicator +1, n = 4, 9-dimensional g), which ties the graviton to N28 rather than to A^(H). Bean stays open (rule 13a).

## 2. qou-6lg3: S_cell = (q-1)^2/q^3 = |Q|/q^2 (F14)

No derivation. Additions to PR 13891:
- Exact form: |Q| = (q^{1/2} - q^{-1/2})^2 = 4 sinh^2(ln q / 2).
- Literature reading (not adopted): in the quantum-group models of 3D gravity, ln q = (Planck length)/(cosmological radius), so |Q| ~ (ln q)^2 is the dimensionless cosmological constant l_P^2 |Lambda| to leading order, and q fixes Lambda in Planck units, not G. **Comparison line:** at the proton pin |Q| = 0.0109, against an observed 4D l_P^2 Lambda of order 10^-122. If S_cell were read as the cosmological term it fails at the comparison boundary by about 120 orders; this is a scope-(a) negative for that reading, and it is 3D literature applied to a 4D claim.
- The graviton trace of section 1 does not give S_cell (tr g = |Q|(|Q|+3)/2 is not |Q|/q^2).

**Reduction.** F14 stays one named premise, **S-cell: the gravity cell is the bulk quantum pressure over two q-spiral steps, S_cell = |Q|/q^2** (PR 13891 class `GravitySectorValue`, no instance).

## 3. qou-cm42: N28, coframe soldering

The row already derives the frame dimension 4, the epsilon contraction and the exclusion of the Holst channel. What remains is that R_int is an endomorphism of A with no form degree, so nothing in the action can produce a 4-form without a map from tangent directions to the frame. **Reduction: N28 is exactly one premise, N28-solder: a nondegenerate solder form theta identifying the tangent directions with V(x)V*** (the Cartan condition). Given theta, linearity in curvature, two coframes and the Holst exclusion, the Palatini form is the unique candidate up to scale (Holst 1996). Not formalised here; a route to derive theta is MacDowell-Mansouri (theta as the translational part of a larger Cartan connection), which would also produce a cosmological term and so connect to section 2. Left as the next target. Checked after the owner's "close conditional to derived": MacDowell-Mansouri does not remove the premise, it moves it. With F = R - (1/l^2) e^e for an so(4,1) Cartan connection, eps F F = eps R R - (2/l^2) eps e e R + (1/l^4) eps e e e e, so Palatini is forced as the cross term, but e is still the translational part of the connection, i.e. the solder form is still an input. N28 stays named; the MM form would add a cosmological term from the same datum, which is the link to section 2.

## 4. N table

- N28: unchanged, content sharpened to N28-solder.
- New candidate row for the graviton premise, now sharpened to G-BD (two-vacuum object = bidoublet End(A^(H))). Not added to the paper without the owner.
- F14: unchanged (S-cell premise); cosmological-constant reading recorded as refuted at the comparison boundary.
