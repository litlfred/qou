This formalization blueprint records classical piecewise-linear (PL) knot and link theory in $\mathbb{R}^3$ after Reidemeister \cite{reidemeister1932} and Alexander \cite{alexander1923}, staged for contribution to Mathlib (`mathlib-contrib`) with no claim of original mathematical authorship. A link is a :refterm[polygonal link]{#polygonal-link}, a finite family of disjoint closed :refterm[polygons]{#polygon}, and two links are equivalent when one is carried to the other by Reidemeister's $\Delta$-moves \cite{reidemeister1932, lickorish1997}.

The first chapter fixes :refterm[polygons]{#polygon}, links and their equivalence, and reduces simplicity of a :refterm[polygon]{#polygon} to a single injectivity statement about its :refterm[edge parametrisation]{#edge-parametrisation}. The second chapter shows that the simplest :refterm[polygons]{#polygon}, triangles and axis-parallel rectangles, are :refterm[unknotted]{#unknot}. The third chapter realises the closure of a braid word \cite{alexander1923, birman1974} as an explicit :refterm[polygonal link]{#polygonal-link} and proves that a strand returning to its own position closes to an :refterm[unknot]{#unknot}.

The fourth chapter sets up embedded :refterm[triangle complexes]{#triangle-complex} and proves that the two components of a pure two-strand braid closure :refterm[cobound an annulus]{#cobound-an-annulus}, the :refterm[twisted band]{#twisted-band}.

Later chapters will treat Seifert surfaces of braid closures, a genus bound from the Conway polynomial, and the classification of links bounding an annulus.

Every statement block is verified in Lean without unproved steps; its formal counterpart is recorded in the block metadata.
