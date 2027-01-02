import Mathlib
open Lean
/-
Writes `<module>\t<name>` for every public constant Mathlib and its dependencies
declare, to the file named by LEAN_DOCS_NAMES. `scripts/lean-docs-refresh.ts`
gives these names to doc-gen4, so a signature links to Mathlib's documentation
without Mathlib itself being rendered.
-/
run_cmd do
  let some path ← IO.getEnv "LEAN_DOCS_NAMES" | throwError "LEAN_DOCS_NAMES is not set"
  let env ← getEnv
  let h ← IO.FS.Handle.mk path .write
  let mods := env.header.moduleNames
  for (n, _) in env.constants.map₁.toList do
    if n.isInternalDetail then continue
    if let some i := env.getModuleIdxFor? n then
      h.putStrLn s!"{mods[i.toNat]!}\t{n}"
