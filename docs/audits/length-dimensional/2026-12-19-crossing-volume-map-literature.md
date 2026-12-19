# Crossing number to volume: literature and corpus check (scope a, scope (b) for one claim)

Question: can the Gibbs volume factor W(V) take V from a derived map of the crossing number k? Written before any compute; no probe is run.

## Literature (read first)
- Thurston: a link complement with a hyperbolic structure has a volume that is a sum of Bloch-Wigner values D(z_i) over the ideal tetrahedra of a triangulation; the Borromean-rings complement is two regular ideal octahedra, Vol = 7.3277 = 8 G (G the Catalan constant, D(i) = G). Checked here: 8 G = 7.32772 at 30 digits.
- Neumann and Zagier 1985 (`library/neumann-zagier-1985-volumes-of-hyperbolic-three-manifolds`): volume is the imaginary part of the Neumann-Zagier potential on the gluing variety; it is a function of the shapes, not of any word length.
- Murakami (`folio/references/murakami2004.json`) and Habiro (`habiro2000.json`): the volume conjecture asserts Vol = 2 pi lim log|J_N(e^{2 pi i/N})|/N; the colored Jones polynomial recovers volume only in a limit, not at finite crossing number.
- Known upper bounds (Agol, Thurston; Lackenby, Dasbach-Lin for alternating links) bound Vol by multiples of the crossing number but give no equality: arXiv is blocked here, so these are cited from memory and are not machine-verified.

## Check on the census (standard values: 4_1 2.0299 at c=4; 5_2 2.8281 and Whitehead 3.6639 at c=5; 6_1 3.1640, 6_2 4.4008, 6_3 5.6930 and Borromean 7.3277 at c=6)
At c = 6 the volume ranges from 3.164 to 7.328, a factor 2.32. So the volume is not a function of the crossing number alone. This is a scope (b) claim for the proposition
"V = f(k) for one function f of the crossing number k": the invariant is that two links of equal c have different V. It does not exclude a map from the cell (tetrahedra and their shapes).

## What the map has to be
V(cell) = sum over ideal tetrahedra of D(z_i). For the Borromean cell: 8 tetrahedra (or 2 octahedra) with z = i gives 8 G exactly, so the corpus proton cell has a derived volume.
The step crossing number to volume is therefore replaced by cell data (tetrahedra count and shapes), which the corpus triangulation supplies, and the open derivation is the dictionary k (crossing steps of the Hecke tower) to cell data.
Nothing is wired; no Lean (the exact identity Vol(Borromean) = 8 G is a classical fact, cited, not proved here).

## Addendum: SnapPy check and the tetrahedra-count rule (scope a/b)
SnapPy (pip install snappy, 2026-12-19) verified every census volume above (4_1 2.0298832128, 5_2 2.8281220883, 6_1 3.1639632289, 6_2 4.4008325161, 6_3 5.6930210913,
Whitehead 5^2_1 3.6638623767, Borromean 6^3_2 7.3277247534). arXiv.org was not reachable (HTTP 000), so Lackenby and Dasbach-Lin stay cited from memory.

Rule fixed before any radius was looked at: "the minimal triangulation's tetrahedra count t is a function of the crossing number c". SnapPy's t:
| link | c | t | Vol / t |
|---|---|---|---|
| 4_1 | 4 | 2 | 1.0149 |
| 5_2 | 5 | 3 | 0.9427 |
| Whitehead | 5 | 4 | 0.9160 |
| 6_1 | 6 | 4 | 0.7910 |
| 6_2 | 6 | 5 | 0.8802 |
| 6_3 | 6 | 6 | 0.9488 |
| Borromean | 6 | 8 | 0.9160 |
The rule fails: at c = 5 t is 3 or 4, at c = 6 it is 4, 5, 6 or 8. So neither V nor t is a function of c (scope b for both). The census triangulation from SnapPy is a software output, not a proof of minimality.
What holds throughout: Vol / t <= v_3 = 1.01494 (a regular ideal tetrahedron has maximal volume). The crossing-to-volume dictionary has to go through the cell, not the word length. Not run against any radius.
