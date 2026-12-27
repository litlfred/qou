"""Mass readouts in the quadratic extension; see PREREGISTRATION.md."""
import json
from mpmath import mp, mpf, findroot, pi, clsin, sqrt
with mp.workdps(50):
    VOL = 2 * clsin(2, pi / 3)
    MU, P = mpf('206.7682827'), mpf('1836.152673426')
    qn = lambda q, n: (q**n - q**-n) / (q - 1 / q)
    def trM(q):
        h2 = (q - 1 / q)**2
        return (4 + h2 - 3 * h2**2 - h2**3) / (h2 + 4)
    dl = lambda q: q + 1 / q
    b = lambda q: trM(q) * qn(q, 2) * qn(q, 3)          # bar-even
    a_mu = lambda q: VOL / (dl(q) - 2)
    a_p = lambda q: 2 * VOL * b(q) / (dl(q) - 2)
    x_mu = lambda q: q * a_mu(q); xb_mu = lambda q: a_mu(q) / q
    x_p = lambda q: a_p(q) / q**2 - 12; xb_p = lambda q: a_p(q) * q**2 - 12
    R = {'R0': (lambda q: x_mu(q), lambda q: x_p(q)),
         'R1': (lambda q: sqrt(x_mu(q) * xb_mu(q)), lambda q: sqrt(x_p(q) * xb_p(q))),
         'R2': (lambda q: (x_mu(q) + xb_mu(q)) / 2, lambda q: (x_p(q) + xb_p(q)) / 2)}
    out = {}
    for k, (fm, fp) in R.items():
        qm = findroot(lambda q: fm(q) - MU, mpf('1.11'))
        qp = findroot(lambda q: fp(q) - P, qm)
        out[k] = {'q_mu': str(qm), 'q_p': str(qp), 'q_p/q_mu-1': str(qp / qm - 1),
                  'proton_miss_at_q_mu_ppb': str((fp(qm) / P - 1) * 10**9)}
    print(json.dumps(out, indent=1)); json.dump(out, open('result.json', 'w'), indent=1)
