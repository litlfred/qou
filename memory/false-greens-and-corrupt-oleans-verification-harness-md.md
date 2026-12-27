---
$schema: folio-memory/v1
id: false-greens-and-corrupt-oleans-verification-harness-md
label: trap
summary: "false greens and corrupt oleans → `verification-harness.md`"
createdAt: 2026-12-26
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
1. **Green against a STALE dependency olean is a FALSE GREEN.** Imports resolve
   from disk; a consumer compiles against the olean its dependency had *before*
   the edit (measured 2026-08-30: exit 0 → exit 1 once rebuilt; red on `main`
   six days). Rebuild each changed module from source, then its reverse-import
   cone computed from the import graph — a grep for `[Foo …]` binders misses
   files that *construct* an instance.
2. **A partial `LEAN_PATH` overlay shadows the whole namespace** — the first
   root holding a `QOU/` dir wins. Use a complete `cp -al` mirror, `rm -f`-ing
   each olean before rebuilding it (else you truncate the shared inode). The
   same rule has a **second failure direction**: an overlay placed *after* the
   real tree is **inert**, not layered — `lean` never falls through to it for a
   module the earlier root also has (measured 2026-09-14; harness §2).
3. **Truncated oleans segfault**: exit 139, zero errors, 0–1 s. Olean SIZE is
   not a test (50–226 KB inside a normal range). Two causes: a disk-full local
   build, **and the restored cache itself** — so a clean `df` does NOT clear it
   (measured 2026-09-05, `ComplexDilogarithmSlit` 192,512 vs 279,688 B on a
   healthy disk). One bad olean segfaults its whole downstream cone while every
   consumer's source is clean; bisect to the deepest module whose own deps all
   pass, recompile that one. Harness §4a.
4. **Most cone failures are the harness** (8 measured, 1 real). `object file …
   does not exist` usually = a non-cone dependency with no olean; `ls` it.
   Decisive test: re-run against main's own oleans with your changes off the path.
5. **A dead constant hides behind `abbrev` hops** (three, measured); grepping
   consumers is not a blast-radius check.
6. **`lean -o` refuses a source outside its root** (cwd, or `--root`): stand-in /
   mutant modules go under a scratch root laid out `QOU/…/Mod.lean` — harness §10.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
