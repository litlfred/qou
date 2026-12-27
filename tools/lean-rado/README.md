# Radó's triangulation theorem in Lean

Every second-countable connected Riemann surface has a triangulation, each vertex in finitely
many triangles: `MathlibExt.Rado.nonempty_triangulation` in [`Rado/Main.lean`](Rado/Main.lean).
A compact one has a finite triangulation: `MathlibExt.Rado.nonempty_finiteTriangulation` in
[`Rado/Compact.lean`](Rado/Compact.lean).

For both theorems `#print axioms` reports `[propext, Classical.choice, Quot.sound]`. There is no `sorry`.

This is a standalone Lake package on Lean v4.32.2. It needs only Mathlib and
[`alonamaloh/schoenflies-lean`](https://github.com/alonamaloh/schoenflies-lean) (Apache-2.0), required by pinned commit.
The qou workspace stays on v4.24.0, so qou modules cannot import this package until a later toolchain bump.

Build: `cd tools/lean-rado && lake exe cache get && lake build`.

## The proof, file by file

| step | files |
|---|---|
| Triangulations, discs, fans, gluing | `Triangulation`, `JordanDisc`, `ConvexDisc`, `Fan`, `JordanFan`, `Glue` |
| Cutting a disc along chains | `Crosscut`, `Cutting`, `Chains`, `ChainCut`, `ChainLoop`, `ChainOrder`, `ChainVertices`, `RunsNat` |
| Chart discs and a good cover | `Generic`, `Circles`, `ChartDisc`, `Cover`, `RSCover` (compact), `OpenCover` (non-compact, locally finite) |
| Segments and cells | `CircleSegments`, `SurfaceSegments`, `ChartSystem`, `ChartRuns`, `ChartCells`, `FaceCells`, `GlobalCells` |
| Locally finite triangulations and gluing | `LocTriangulation` |
| Cell structure to triangulation | `Assembly` |
| The theorems | `Compact`, `Main` |

Bean `qou-0nr6`. Still open: topological surfaces (Radó's theorem without a complex structure),
which needs a different way to make the circles meet in finitely many points.
