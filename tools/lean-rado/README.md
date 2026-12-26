# Radó's triangulation theorem in Lean

Every compact connected Riemann surface has a finite triangulation:
`MathlibExt.Rado.nonempty_finiteTriangulation` in [`Rado/Compact.lean`](Rado/Compact.lean).

`#print axioms` reports `[propext, Classical.choice, Quot.sound]`. There is no `sorry`.

This is a standalone Lake package on Lean v4.32.2. It needs only Mathlib and
[`alonamaloh/schoenflies-lean`](https://github.com/alonamaloh/schoenflies-lean) (Apache-2.0), required by pinned commit.
The qou workspace stays on v4.24.0, so qou modules cannot import this package until a later toolchain bump.

Build: `cd tools/lean-rado && lake exe cache get && lake build`.

## The proof, file by file

| step | files |
|---|---|
| Triangulations, discs, fans, gluing | `Triangulation`, `JordanDisc`, `ConvexDisc`, `Fan`, `JordanFan`, `Glue` |
| Cutting a disc along chains | `Crosscut`, `Cutting`, `Chains`, `ChainCut`, `ChainLoop`, `ChainOrder`, `ChainVertices`, `RunsNat` |
| Chart discs and a good cover | `Generic`, `Circles`, `ChartDisc`, `Cover`, `RSCover` |
| Segments and cells | `CircleSegments`, `SurfaceSegments`, `ChartSystem`, `ChartRuns`, `ChartCells`, `FaceCells`, `GlobalCells` |
| Cell structure to triangulation | `Assembly` |
| The theorem | `Compact` |

Bean `qou-0nr6`. The non-compact and topological cases are still open.
