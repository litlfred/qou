"""C7: block structure of the group algebra of each order-12 group (exact, finite) and the sum/average distinction."""
import itertools, re, runpy, io, contextlib, sys
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    ns = runpy.run_path("order12_probe_groups.py")
G = ns["G"]
def classes_and_ab(g):
    S, mul, inv, e = g["S"], g["mul"], g["inv"], g["e"]
    seen=set(); ncl=0
    for x in S:
        if x in seen: continue
        ncl+=1
        for y in S: seen.add(mul(mul(y,x),inv(y)))
    comm = {mul(mul(a,b),mul(inv(a),inv(b))) for a in S for b in S}
    H={e}; fr=[e]
    while fr:
        n=[]
        for x in fr:
            for c in comm:
                y=mul(c,x)
                if y not in H: H.add(y); n.append(y)
        fr=n
    return ncl, len(S)//len(H)
for nm in ("A4","D6","Z12","Z2xZ6","Dic3"):
    g=G[nm]; ncl, nab = classes_and_ab(g)
    # irreps: nab linear chars, rest of dim d with sum squares: solve small
    rest_cnt = ncl - nab; rest_sq = 12 - nab
    dims = "linear x%d" % nab + (", %d irreps of total square %d" % (rest_cnt, rest_sq) if rest_cnt else "")
    # S = sum g: S^2 = 12 S exactly in the group algebra
    from collections import Counter
    c = Counter(g["mul"](a,b) for a in g["S"] for b in g["S"])
    print(f"C7 {nm}: classes {ncl}, |G/G'| {nab}: {dims}; S*S = {set(c.values())} x S (=> S^2 = 12 S: {set(c.values())=={12}}), idempotent S/12; augmentation ideal dim 11, annihilator dim 1")
