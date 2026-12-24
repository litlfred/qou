"""Dependency map of the active named choices (register on main bc2301c08, 2026-12-05).

Edges are the register's "Rests on" column: choice X is *stated in terms of* Y. That is context,
not implication: a choice that rests on another is still an independent assumption unless a
separate argument derives it. This script only measures the graph; the relation claims
(equivalent / special case / derived) are in the audit, each with its own evidence.
Integers only; no measured values.
"""
RESTS = {
 "N29": [], "N1": [], "N2": ["N1"], "N3": ["N1", "N2"],
 "N5": ["N29"], "N8": [], "N9": ["N3", "N8", "N29"], "N4": ["N3", "N9"],
 "N11": ["N1", "N4"], "N26": ["N9"], "N13": [], "N15": [], "N12": [],
 "N30": ["N13"], "N31": ["N5", "N26"], "N32": ["N13"], "N33": ["N9", "N30"],
 "N17": [], "N18": [], "N20": [], "N24": ["N18"], "N25": ["N18"], "N28": [],
 "N34": [], "N35": ["N9", "N34"], "N36": ["N35"], "N37": ["N5", "N32", "N36"],
 "N42": ["N9", "N34", "N35"], "N40": ["N34"],
}
# Edges the audit adds from the blocks (not in the register column): N30 uses the rank-3 W of N34.
EXTRA = {"N30": ["N34"]}

def closure(rests):
    memo = {}
    def up(n):
        if n not in memo:
            s = set()
            for m in rests[n]:
                s |= {m} | up(m)
            memo[n] = s
        return memo[n]
    return {n: up(n) for n in rests}

def report(rests, label):
    up = closure(rests)
    direct = {n: sorted(m for m in rests if n in rests[m]) for n in rests}
    down = {n: sorted(m for m in rests if n in up[m]) for n in rests}
    roots = sorted(n for n in rests if not rests[n])
    print(f"== {label}: {len(rests)} active, {len(roots)} with no 'rests on' ==")
    print("roots:", " ".join(roots))
    print("direct dependents / all downstream (sorted by downstream):")
    for n in sorted(rests, key=lambda n: (-len(down[n]), n)):
        if down[n]:
            print(f"  {n:4} direct {len(direct[n]):2}  downstream {len(down[n]):2}  {' '.join(direct[n])}")
    leaves = sorted(n for n in rests if not direct[n])
    print("nothing rests on:", " ".join(leaves))

assert len(RESTS) == 29
report(RESTS, "register as published")
merged = {k: sorted(set(v) | set(EXTRA.get(k, []))) for k, v in RESTS.items()}
report(merged, "register plus block-level edges (N30->N34)")

# Proposed groups: each group is one proposed row.  Count after the proposal.
GROUPS = {
 "P1 photon rule": ["N1", "N2"],
 "M1 matter module": ["N35", "N36"],
 "E1 electroweak conjecture row": ["N12", "N15"],
}
DERIVED_GIVEN = ["N4", "N17"]      # N4: Lean NamedChoiceReductions; N17: PR 11733 (tap pending)
CONVENTION = ["N37"]               # sign of charge: a relabelling (Option B)
n = len(RESTS) - sum(len(v) - 1 for v in GROUPS.values()) - len(DERIVED_GIVEN)
print("Option A active count:", n, " Option B (N37 a convention):", n - len(CONVENTION))
