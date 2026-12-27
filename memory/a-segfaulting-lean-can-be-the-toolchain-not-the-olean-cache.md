---
$schema: folio-memory/v1
id: a-segfaulting-lean-can-be-the-toolchain-not-the-olean-cache
label: trap
summary: "a segfaulting `lean` can be the TOOLCHAIN, not the olean cache"
createdAt: 2026-09-06
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
`import Mathlib.*` exiting **139** here was diagnosed for days as a cache problem. It
was not. The **toolchain's own core oleans** under `/tmp/lean-v4.24.0/lib/lean` were
byte-inconsistent, and `gdb` put the fault in `ImportedModule_getData_x3f` — reading an
imported module's mmapped region. Scope: `Init`, `Lean.Expr`, `Lean.Parser`,
`Lean.Environment` all exit 0, but ~40 of 89 `Lean/Elab/*` modules segfault, so anything
needing the elaborator dies, and every Mathlib module reaches it via `Mathlib.Init`.

**🛑 The artifact-count discriminator OVER-FIRES — measured 2026-09-11.** This
container's `/tmp/lean-v4.24.0/lib/lean` holds **1885 `.olean` / 1885 `.ilean` /
0 `.trace` / 0 `.c`** — two of the four at zero, which the rule below calls
corrupt — and the toolchain is **healthy**: `theorem t : 1+1=2 := by decide` plus
`#eval` exits 0, and every Mathlib-importing file compiles. The GitHub-release
zip simply does not ship `.trace`/`.c`. **Run the elaborator, don't count files:**
a 2-line scratch with a `by decide` and an `#eval` is the sound 15-second test;
fall back to counting only to explain a segfault you have already observed.

**The (weaker) count check:** count the FOUR artifact
types under the toolchain's `lib/lean`. A healthy 4.24 core has all four in near-equal
numbers (measured: 1885 / 1884 / 1884 / 1884). Mathlib itself legitimately has
`.olean` only and **zero** of the other three — it is not module-system'd at
`f897ebcf72cd` — so zeros there are NOT a defect and the cache branch has never carried
them. Do not "fix" the cache on the strength of that.

**The repair, measured end to end, ~10 min and NON-destructive if staged:**

```sh
C=$(git rev-parse FETCH_HEAD)     # after: git fetch --depth=1 origin lake-cache/toolchain-v4-24-0
P=$(git ls-tree --name-only "$C" | grep '^lean-toolchain\.tgz\.part' | sort)
mkdir -p /tmp/lean-tc-stage
( for p in $P; do git show "$C:$p"; done ) | tar xzf - -C /tmp/lean-tc-stage   # no archive stored

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
