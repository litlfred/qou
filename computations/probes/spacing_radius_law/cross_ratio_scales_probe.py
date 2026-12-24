"""Cross-ratio reading of omega = X [3]_q: score the three weak-sector unit candidates X in {E0, U1, m_e}
against the flat-coefficient null (scope a; nothing wired). Preregistered here: X is NOT chosen by score; the
three are the units already in the corpus (E0 = m_e/(q(q-1)); U1 = m_e/f, f = q^2(q^2-1)/(q^4+1); m_e)."""
import io, contextlib, json, sys
from pathlib import Path
H = Path(__file__).resolve().parent
sys.path.insert(0, str(H))
with contextlib.redirect_stdout(io.StringIO()):
    import spacing_radius_law_probe as S
from mpmath import mp, mpf
me = S.mpf(str(S.M_E_MEV)); q = S.q
E0 = me / (q * (q - 1)); U1 = me * (q**4 + 1) / (q**2 * (q**2 - 1)); T3 = q**2 + 1 + q**-2
out = {}
for nm, X in (("E0", E0), ("U1", U1), ("m_e", me)):
    w = X * T3
    r = S.score(lambda a, w=w: S.Lp2(a) * w / 12)
    bb = sum(1 for t in S.flat if t[1] < r["B_mean"]); bq = sum(1 for t in S.flat if t[2] < r["Q_med"])
    out[nm] = {"w_MeV": mp.nstr(w, 6), "B_mean": mp.nstr(r["B_mean"], 5), "Q_med": mp.nstr(r["Q_med"], 5), "flat_beat_B": bb, "flat_beat_Q": bq}
    print(nm, out[nm])
(H / "cross-ratio-scales.result.json").write_text(json.dumps(out, indent=1, default=str))
