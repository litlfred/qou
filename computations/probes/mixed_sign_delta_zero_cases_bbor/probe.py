"""The Delta = 0 insertions of the mixed-sign cyclic square on beta_Bor. See PREREGISTRATION.md."""
import itertools, sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import importlib.util
P = Path(__file__).resolve().parents[1] / "mixed_sign_cyclic_square_does_reopen_milnor_probe.py"
spec = importlib.util.spec_from_file_location("mp", P); mp = importlib.util.module_from_spec(spec)
sys.modules["mp"] = mp; spec.loader.exec_module(mp)
cases = []; span = 0
for (Z, N, name) in mp.ISOTOPES:
    n = 3*(Z+N)
    base = [(g, -1) for (g, _c) in mp.atom_canonical_crossings(Z, N)]
    L = len(base); step = max(1, L // mp.POSITION_SAMPLES)
    for pat in mp.SIGN_PATTERNS:
        for pos in range(0, L + 1, step):
            for m in range(n - 2):
                ins = [(m, pat[0]), (m+1, pat[1]), (m, pat[2]), (m+1, pat[3])]
                comp, lam, lk, _ = mp.analyse(base[:pos] + ins + base[pos:], n)
                sp = {comp[m], comp[m+1], comp[m+2]}
                if len(sp) != 3: continue
                span += 1
                a, b, c = sorted(sp)
                trip = [lk.get((a, b), 0), lk.get((b, c), 0), lk.get((a, c), 0)]
                if all(v == 0 for v in trip):
                    d, v = mp.mubar(lam, comp, lk, a, b, c)
                    cases.append((name, pat, pos, m, trip, d, v))
print("spanning", span, "Delta0 cases", len(cases))
for c in cases: print(c)
