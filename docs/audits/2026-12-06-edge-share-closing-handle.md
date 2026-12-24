# Factor for a triangle closing an existing cycle: 2-handle / skein reading (scope a, nothing wired, nothing Derived)
Stacked on PR 12333 (Markov property derives V-2 triangles). Preregistration first: `computations/probes/edge_share_markov_property/PREREGISTRATION_CLOSING.md`. Probe + witness same dir; N3 reproduced (3.4319 / 1.9745).
Literature: light ingest, search hits only, unread: arXiv 2511.19352, 2512.14849, 2210.05640 (skein/TL 2-handlebody invariants); Kirby/Turaev-Viro 2-handle = projector on the attaching loop (MEMORY).

## Result
- Exact (sympy, zero residual): with sigma = q - e, tau(sigma) = z_D: **tau(e) = 1/[2]** and **z_D = q^2 tau(e)**. So the production per-triangle weight is the loop (cup-cap) value times a framing factor q^2.
- A disc glued along a cycle, evaluated by contraction with framing 0, gives w = tau(e) = 0.49729, **not** z_D = 0.61269 (ratio q^-2 = 0.81165). Preregistered bar "reproduces production" fails.
- Scored as a stated different value (strand part z_D^((V-2)/n_e), closing part w^(c/n_e)): mean 13.68 %, weighted 12.81 %, median -12.94 % against 3.43 / 1.97 / -1.46. Bulk share 0.408 against 0.520. Fails the bar (<= N3 + 0.05), as predicted.
## Verdict
Negative as a derivation of the production weight, with a precise residue: the data want the closing triangle to carry loop value times q^2, i.e. a framing/twist factor q^2 per closing triangle that the skein contraction at framing 0 does not supply. Whether a q^2 framing (three kinks, or a q per crossing of the triangle's unsigned holonomy, cf. owner ruling on unsigned holonomy) is forced by the 2-cell is not derived; asserting it restates the premise. Not tried: signed-framing evaluation of a 3-crossing triangle boundary in TL (no letter rule in corpus; see 12251), omega-projector sums (give D-type constants, per-cycle not per-triangle). No Lean class, nothing wired.
