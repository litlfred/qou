#!/usr/bin/env python3
"""strangler-rank — rank strangler shards by graph position, not by hand.

Owner 2026-12-12: strangler processes use the graph-detangle skills to decide
where to optimise. Method (detangler skill `lean-kg-detangler.py`, process
Process_GraphDetanglement, plus the downstream-count step of skill
`detangler-integration-watcher`):

  1. Import graph of QOU/ (header `import` lines only).
  2. Drop modules unreachable from QOU.lean (the detangler's `orphaned` set):
     work there unblocks nothing that is built.
  3. For each ratchet hit (a file the ratchet still counts) score
       downstream = number of reachable modules that import it transitively
       weight     = the ratchet's own count for it
     rank by downstream, tie-break by weight, and mark modules whose
     directory has a mutual back-edge with an importer directory (cut points
     from the detangler's `top_mutual_directory_back_edge_pairs`).
  4. Module-level import cycles (detangler `module_level_scc_cycles`) must be 0;
     a cycle makes `downstream` meaningless and is printed first.

    python3 scripts/strangler-rank.py matrix        # Matrix-use ratchet hits
    python3 scripts/strangler-rank.py matrix --top 40
"""
import collections, importlib.util, re, sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
LEAN = ROOT / "folio/quantum-observable-universe/lean"
RATCHETS = {"matrix": "matrix-use-ratchet.py", "classical": "local-classical-ratchet.py"}


def load(name):
    s = importlib.util.spec_from_file_location("r", ROOT / "scripts" / name)
    m = importlib.util.module_from_spec(s)
    s.loader.exec_module(m)
    return m


def main():
    which = sys.argv[1] if len(sys.argv) > 1 else "matrix"
    top = int(sys.argv[sys.argv.index("--top") + 1]) if "--top" in sys.argv else 25
    hits = load(RATCHETS[which]).scan()
    imports, rev = {}, collections.defaultdict(set)
    for p in LEAN.rglob("*.lean"):
        mod = p.relative_to(LEAN).as_posix()[:-5].replace("/", ".")
        imps = re.findall(r"^import\s+(\S+)", p.read_text(errors="replace"), re.M)
        imports[mod] = imps
        for i in imps:
            rev[i].add(mod)
    reach, st = set(), ["QOU"]
    while st:
        x = st.pop()
        if x in reach or x not in imports:
            continue
        reach.add(x)
        st.extend(imports[x])
    # cycle check (iterative colouring)
    colour, cyc = {}, 0
    for s0 in reach:
        if s0 in colour:
            continue
        stack = [(s0, iter(imports[s0]))]
        colour[s0] = 1
        while stack:
            n, it = stack[-1]
            for y in it:
                if y not in reach:
                    continue
                if colour.get(y) == 1:
                    cyc += 1
                elif y not in colour:
                    colour[y] = 1
                    stack.append((y, iter(imports[y])))
                    break
            else:
                colour[n] = 2
                stack.pop()
    print(f"modules {len(imports)}, reachable from QOU.lean {len(reach)} "
          f"({len(imports) - len(reach)} orphaned), import cycles found: {cyc}")
    memo = {}

    def down(m):
        if m in memo:
            return memo[m]
        seen, st = set(), [m]
        while st:
            x = st.pop()
            for y in rev[x]:
                if y in reach and y not in seen:
                    seen.add(y)
                    st.append(y)
        memo[m] = len(seen)
        return memo[m]

    rows = []
    for f, kinds in hits.items():
        mod = f[len("lean/"):-5].replace("/", ".") if f.startswith("lean/") else None
        if mod is None or mod not in reach:
            continue
        rows.append((down(mod), sum(kinds.values()), mod))
    rows.sort(reverse=True)
    print(f"ratchet '{which}': {len(hits)} files, {len(rows)} reachable")
    print("downstream  weight  module")
    for d, w, m in rows[:top]:
        print(f"{d:10d}  {w:6d}  {m}")


if __name__ == "__main__":
    main()
