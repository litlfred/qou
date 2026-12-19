# R22: QOU depth read as D0; see preregistration-R22-depth-reading.md. Exact (sympy), see exact_inputs.py
# The self-consistency De = D0 + w/2 - wx/4 is solved in closed form (frame A: quadratic in sqrt(De);
# frame B: quadratic in De) instead of by iteration.
import sys, os
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import sympy as sp
from sympy import sqrt, log
from exact_inputs import Q0, MEAS, PRIOR, fl
Eh = MEAS["Eh_cm"]; eV = MEAS["eV_cm"]
D0in = MEAS["D_QOU_H2_eV"]*eV
me_mp = MEAS["mp_me"]; mp, md = MEAS["mp_u"], MEAS["md_u"]
mu = {"H2": me_mp/2, "D2": me_mp*(md/mp)/2}
D0 = {"H2": MEAS["D0_H2"], "D2": MEAS["D0_D2"]}
wWang = {"H2": PRIOR["w_Wang_H2"], "D2": PRIOR["w_Wang_H2"]*sqrt(mu["H2"]/mu["D2"])}
half = sp.Rational(1, 2)
def rep(tag, p, o):
    m = fl((p-o)/o*100); print('    %s: pred %.3f obs %.3f miss %+.2f %% %s' % (tag, fl(p), fl(o), m, 'PASS' if abs(m) < 10 else 'FAIL'))
def ladder(frame, m, De):
    if frame == 'A': w = sqrt(2*De/Eh/mu[m])*Eh; wx = Eh/(2*mu[m])
    else: w = wWang[m]; wx = w*w/(4*De)
    return w, wx
def closed_form_depth(frame):
    if frame == 'A':
        # De = D0 + c sqrt(De) - wx/4 with c = sqrt(2 Eh/mu)/2: t = sqrt(De), t^2 - c t - (D0 - wx/4) = 0
        c = sqrt(2*Eh/mu["H2"])/2; K = D0in - Eh/(2*mu["H2"])/4
        t = (c + sqrt(c*c + 4*K))/2; return t*t
    # frame B: De = D0 + w/2 - w^2/(16 De): De^2 - (D0 + w/2) De + w^2/16 = 0, larger root
    w = wWang["H2"]; b = D0in + w/2
    return (b + sqrt(b*b - w*w/4))/2
for frame in ('A', 'B'):
    De = closed_form_depth(frame)
    print('Frame %s: De = %.2f cm^-1 = %.5f eV' % (frame, fl(De), fl(De/eV)))
    for m in ("H2", "D2"):
        w, wx = ladder(frame, m, De); x = wx/w; E = [D0[m][0]-t for t in D0[m]]
        print('  %s: omega %.2f, omega x %.3f, x %.5f, depth n %.2f' % (m, fl(w), fl(wx), fl(x), fl(1/x-2)))
        rep('(i) nu1', w-2*wx, E[1]-E[0])
        if frame == 'B': rep('(ii) omega x', wx, -(E[2]-2*E[1]+E[0])/2)
        if m == "D2": rep('(iii) D0(D2)', De - (w/2 - wx/4), D0[m][0])
        vD = 1/(2*x) - half; d = [fl(vD - v - sqrt(D0[m][v]/wx)) for v in range(7)]; spr = max(d)-min(d)
        print('    (iv) VQD delta(v) = %s ; spread %.4f %s' % (' '.join('%+.3f' % t for t in d), spr, 'PASS' if spr < 0.10 else 'FAIL'))
