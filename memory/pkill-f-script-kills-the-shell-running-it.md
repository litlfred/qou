---
$schema: folio-memory/v1
id: pkill-f-script-kills-the-shell-running-it
label: trap
summary: "`pkill -f <script>` kills the shell running it"
createdAt: 2026-09-06
processes:
  - Process_PrepareMerge
  - Process_FormalizedPublicationAuthoring
references:
  - kind: agent
    id: lean-verifier
---
The shell's own command line contains the pattern, so `pkill -f ptolemy_class_sweep`
terminates the caller. `ps | awk '/[p]tolemy.../'` does not help: the bracket trick stops
the awk PROGRAM matching itself, not the surrounding bash command line. Cost two turns.
Kill by PID.

**Same defect in the DETECTION direction, and AGENTS.md hands it to you (2026-09-12).**
§17a says *"First move in a fresh session: `pgrep -f 'lake build'`"* — and that command
**self-matches**, because the harness wraps every call in a `bash -c` whose command line
contains the pattern. Measured: it returned two PIDs, both my own shell, alongside a
`lean -o` query that did the same; the genuinely-running `lake` was a *third* process the
noise nearly buried. **Filter the harness out** —
`ps -eo pid,etime,cmd | grep -E '(lake|lean) ' | grep -v shell-snapshots` — or read
`/tmp/qou-lean-build-status.json`, which names the step (`update`/`build`) and the attempt
count without any matching at all.

_Converted 2026-12-27 from `.claude/agent-memory/lean-verifier/memory-traps.md` (owner card "Traps and stable facts only")._
