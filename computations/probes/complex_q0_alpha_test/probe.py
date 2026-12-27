"""Complex q0 from the muon and proton laws (modulus readout), tested on alpha. See PREREGISTRATION.md."""
import json
from mpmath import mp, mpf, mpc, findroot, fabs, sqrt, log, pi, clsin
with mp.workdps(50):
    VOL = 2 * clsin(2, pi / 3)  # Cl2(pi/3)=1.01494..., Vol(4_1)=2.02988...
    MU, P, AINV = mpf('206.7682827'), mpf('1836.152673426'), mpf('137.035999177')
    qn = lambda q, n: (q**n - q**-n) / (q - 1 / q)
    hb = lambda q: 1 - 1 / q
    def trM(q):
        h2 = (q - 1 / q)**2
        return (4 + h2 - 3 * h2**2 - h2**3) / (h2 + 4)
    fact3 = lambda q: qn(q, 2) * qn(q, 3)
    def mu(q): return VOL / hb(q)**2
    S = None
    def fbor(q): return S * trM(q) * fact3(q) / q**3
    def prot(q): return 2 * VOL * fbor(q) / hb(q)**2 - 12
    def alpha(q): return 1 / (q * qn(q, 9) * qn(q, 10))
    qm = findroot(lambda q: mu(q) - MU, mpf('1.11'))
    s0 = trM(qm); S = 1 if s0 > 0 else -1
    qp = findroot(lambda q: prot(q) - P, qm)
    def eqs(x, y):
        q = mpc(x, y)
        return [fabs(mu(q)) - MU, fabs(prot(q)) - P]
    sol = None
    for y0 in ['1e-4', '1e-3', '1e-2', '3e-2']:
        try:
            x, y = findroot(eqs, (qp, mpf(y0)))
            if y > 0: sol = (x, y); break
        except Exception as e:
            pass
    out = {'Vol41': str(VOL), 'sign_S': S, 'q_mu': str(qm), 'q_p': str(qp)}
    a = {}
    for k, q in [('q_p', qp), ('q_mu', qm)] + ([('q_c', mpc(*sol))] if sol else []):
        al = fabs(alpha(q)); a[k] = str((al * AINV - 1))
    out['alpha_rel_miss'] = a
    if sol:
        qc = mpc(*sol)
        out['q_c'] = [str(sol[0]), str(sol[1])]
        out['check'] = [str(fabs(mu(qc)) - MU), str(fabs(prot(qc)) - P)]
    print(json.dumps(out, indent=1))
    json.dump(out, open('result.json', 'w'), indent=1)
