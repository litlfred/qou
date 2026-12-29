import Lake
open Lake DSL

/-
Verso Blueprint for the QOU Lean library (owner decision 2026-11-24, verbatim:
"upgrade lean and do verso"). A separate Lake project so the main
`lake build UGB QOU Leitner2005 FothLeitner2003` never pulls in Verso.
`packagesDir` reuses the root checkout's packages, so Mathlib and its built
oleans are shared rather than cloned a second time.

Build and render (from this directory):
  lake build QOUBlueprint && lake exe qou-blueprint
The site is written to `_out/site/html-multi/`.
-/

require VersoBlueprint from git
  "https://github.com/leanprover/verso-blueprint"@"509987ac41aac6db241e26cf39b482c11055c268"
require qou from "../../folio/quantum-observable-universe/lean"

package QOUBlueprint where
  packagesDir := "../../.lake/packages"
  precompileModules := false
  leanOptions := #[⟨`experimental.module, true⟩]

@[default_target]
lean_lib QOUBlueprint where

@[default_target]
lean_exe «qou-blueprint» where
  root := `QOUBlueprintMain
