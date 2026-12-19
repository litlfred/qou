"""Ordinal ionization-energy test, Z = 1..36. Rule: IE_pred = Zeff^2/(2 n^2) Hartree, n = highest occupied principal quantum number
(Madelung filling), Zeff = Z - (electrons with principal quantum number below n). Scored only by order.
Preregistered: docs/audits/diatomic/2026-12-19-ionization-ordinal-preregistration.md. Scope (a), bean qou-zf2c."""
import csv, json, sys
ORDER = [("1s", 1, 2), ("2s", 2, 2), ("2p", 2, 6), ("3s", 3, 2), ("3p", 3, 6), ("4s", 4, 2), ("3d", 3, 10), ("4p", 4, 6)]
def pred(Z):
    occ, left = [], Z
    for _, n, cap in ORDER:
        k = min(cap, left); occ.append((n, k)); left -= k
        if not left: break
    nval = max(n for n, k in occ if k)
    core = sum(k for n, k in occ if n < nval)
    zeff = Z - core
    return zeff * zeff / (2 * nval * nval), zeff, nval
rows = list(csv.reader(open("computations/data/nist-ground-levels/neutral-ground-levels.tsv"), delimiter="\t"))
obs = {int(r[0].strip('"')): float(r[10].strip('"')) for r in rows[1:] if len(r) > 10 and r[0].strip('"').isdigit() and r[2].strip('"') == "0" and int(r[0].strip('"')) <= 36}
P = {Z: pred(Z) for Z in range(1, 37)}
noble = [2, 10, 18, 36]
def rank(v):
    s = sorted(range(len(v)), key=lambda i: v[i]); r = [0.0] * len(v); i = 0
    while i < len(v):
        j = i
        while j + 1 < len(v) and v[s[j + 1]] == v[s[i]]: j += 1
        for k in range(i, j + 1): r[s[k]] = (i + j) / 2
        i = j + 1
    return r
a = [P[Z][0] for Z in range(1, 37)]; b = [obs[Z] for Z in range(1, 37)]
ra, rb = rank(a), rank(b); n = len(a)
ma, mb = sum(ra) / n, sum(rb) / n
rho = sum((x - ma) * (y - mb) for x, y in zip(ra, rb)) / (sum((x - ma) ** 2 for x in ra) * sum((y - mb) ** 2 for y in rb)) ** 0.5
order_pred = sorted(noble, key=lambda Z: -P[Z][0]); order_obs = sorted(noble, key=lambda Z: -obs[Z])
periods = {1: range(1, 3), 2: range(3, 11), 3: range(11, 19), 4: range(19, 37)}
o2 = {p: max(zs, key=lambda Z: P[Z][0]) for p, zs in periods.items()}
print("noble IE_pred (Eh):", {Z: round(P[Z][0], 4) for Z in noble}, "observed eV:", {Z: obs[Z] for Z in noble})
print("O1 predicted order", order_pred, "observed order", order_obs, "pass", order_pred == order_obs)
print("O2 max-IE_pred element per period", o2, "pass", all(o2[p] == [2, 10, 18, 36][p - 1] for p in o2))
print("O3 Spearman rho", round(rho, 3), "pass", rho >= 0.6)
json.dump({"pred": {Z: P[Z] for Z in P}, "obs": obs, "O1": order_pred == order_obs, "O2": o2, "rho": rho}, open(sys.argv[1], "w"), indent=1)
