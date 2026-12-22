---
# qou-pylz
$schema: bean/1.0.0
title: 'GAP: identify the Haar averaging on End(L) with an InnerAveraging, closing H2 = 0 from the QOU axioms'
status: in-progress
type: task
priority: normal
created_at: 2026-12-13T16:46:11Z
updated_at: 2026-12-22T11:20:27Z
parent: qou-rtxm
---

Thread 'Solve global inverse problem on aether filtrations', PR #14117. Proved: avg_idem, avg_natural, avg_rescaled_idem (HaarAveraging.lean); every_derivation_inner_of_averaging, h2_vanishes_of_averaging (HelmholtzFromComplement.lean). Open: build InnerAveraging (pi, inner, fix, equiv) from E on End(L) for the adjoint coaction: image of E consists of inner derivations, E fixes inner ones, ad-equivariance from comodule naturality. Literature: Reynolds operator / Weyl unitary trick; Hochschild-Mostow for Lie algebra cohomology of reductive actions. Preregistered: the image claim is expected to need semisimplicity (c invertible) and may fail for non-reductive coactions; a counterexample would be a scope-(a) negative.

2026-12-13: PR #14117 commit 3b65cfcf1: WeylAveraging.lean. Weyl projection built and proved equivariant; projection exists over a field; stability from preservation. H2=0 now conditional only on (i) normalised left-invariant composition-compatible integral over G and (ii) hbicomm (G-equivariant endomorphisms of End(L) commute with ad). Still open: derive hbicomm from the frame coaction. Bean stays in-progress.

2026-12-13 17:4xZ: commit c0ac62297, CoactionBicommutant.lean. hbicomm reduced to (a) ad x = (phi_x ⊗ id) ∘ delta (Lie algebra as tangent vectors at the counit) and (b) G-equivariant maps are comodule maps (cited). Open: put (a),(b) in the core or derive them. Stays in-progress.


2026-12-13: card option 'Try to derive (a) first' tried. Negative (scope b): core has no Lie algebra / comodule L, so (a) is a definition, not derivable. Positive: actBy_tensorCoaction (PointDerivationLeibniz.lean, commit c30e8b685) — a counit tangent vector acts as x_M⊗id + id⊗x_N on tensor comodules. Open: dual comodule for End(L), (b), braided q≠1.

2026-12-13: End(L) comodule built (EndComodule.lean, Antipode.lean); act_endComodule_eq_adActL discharges hev. (a) on End(L) reduces to (a) on L. Commit 920172488. (b) hard direction still cited.
