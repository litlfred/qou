"""UNREGISTERED diagnostic, run after the preregistered tests: per-nuclide share of the light-band rise (E -> LE). Arithmetic decomposition of the PR 12275 metric, not a scored test."""
import runpy, sys, mpmath as mp
sys.argv=["x"]
import io, contextlib
buf=io.StringIO()
with contextlib.redirect_stdout(buf):
    g=runpy.run_path(__import__("os").path.join(__import__("os").path.dirname(__import__("os").path.abspath(__file__)),"light_band_shell_probe.py"))
TAB,rows,PL,epsF=g["TAB"],g["rows"],g["PL"],g["epsF"]
keys=sorted(rows)
pct={arm:{k:100*abs(TAB[arm][k]-TAB["AME"][k])/TAB["AME"][k] for k in keys} for arm in ("E","LE")}
n=len(keys)
for arm in ("E","LE"): print(arm,"mean|err|%",mp.nstr(mp.fsum(pct[arm].values())/n,5))
top=sorted(keys,key=lambda k:-(pct["LE"][k]-pct["E"][k]))[:8]
for k in top: print(k,"A",sum(k),"E%",mp.nstr(pct["E"][k],5),"LE%",mp.nstr(pct["LE"][k],5),"contrib_to_mean",mp.nstr((pct["LE"][k]-pct["E"][k])/n,4),"ladder_shift",mp.nstr(PL.ladder_shift(k[1],k[0],epsF),6),"B_AME",mp.nstr(TAB["AME"][k],6))
for excl in [{(1,1)},{(1,1),(1,2)}]:
    ks=[k for k in keys if k not in excl]
    for arm in ("E","LE"): print("excl",sorted(excl),arm,mp.nstr(mp.fsum(pct[arm][k] for k in ks)/len(ks),5))
