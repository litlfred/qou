# Preregistration part 2: factor for a triangle closing an existing cycle (written before any closing-factor number was computed)
Scope (a), nothing wired, no empirical input in any argument.

## Literature (light ingest, bib + search listing only, not read in full)
Kirby calculus / 2-handle = omega-colour projector on the attaching loop (standard, MEMORY); Turaev-Viro state sums (2-handle = projector, MEMORY);
arXiv 2511.19352 (surface skein TQFTs and extension to 2-handlebodies), arXiv 2512.14849 (TL category invariants of 4-d 2-handlebodies), arXiv 2210.05640: search hits, unread.
Reading used: a disc glued along a closed loop in the TL category evaluates the loop by the cup-cap contraction, i.e. by tau(e) (loop value), with a framing factor from the twist of the attaching curve.

## Setup
TL realisation per 12251: sigma = q - e, tau(sigma) = z_D, z_D = q^3/(q^2+1). So tau(e) = q - z_D (exact). Closing a cycle by a disc contracts it: weight w = tau(e), framing 0.
Production assumes w = z_D. Exact identity to be checked symbolically: tau(e) = 1/[2] and z_D / tau(e) = q^2.

## Candidates
W0 production z_D per closing triangle (reproduce N3). W1 derived-in-this-reading w = tau(e) = 1/[2] (framing 0).
Share = z_D^((V-2)/n_e) * w^(c/n_e), c = n_t-(V-2) (clipped like the 12333 probe).

## Bar and prediction
Bar: W1 counts as reproducing production only if |W1/W0 - 1| < 1e-6 (it will not: ratio q^-2). Otherwise W1 is a stated different value, scored on the table:
passes if mean |error| <= N3 + 0.05 and weighted <= N3 + 0.05. Prediction before running: fails; bulk share z^(1/6)*w^(7/6) lower than N3's 0.520, median signed error more negative than -1.46 %.
Selection warning: no other framing exponent is scored, only the one the TL realisation fixes; q^2 is reported as the exact gap, not tuned.
