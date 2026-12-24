"""Numeric table for the Lean sharp Borromean band (BorromeanSharpBand.lean).

Evaluates, for several N, the true value
    t_N = log<B>_N - 4NG/pi - (3/2) log N + 2 log 2
and the proved interval
    [c_N - e_N + log(L_W/(sqrt N/2)),  c_N + e_N + log(U_N/(sqrt N/2))]
with every constant exactly as defined in Lean (borCentre, borPeakErr,
borUpper, borLower), W chosen to maximise the lower end.  No fitted values.
"""
from mpmath import mp, mpf, pi, sin, cos, log, exp, sqrt, catalan, fsum
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)

def logg(N, k):  # log of kashaevProd = prod_{j<=k} (2 sin(j pi/N))^2
    return fsum(2 * log(2 * sin(j * pi / N)) for j in range(1, k + 1))

def table(N):
    h = pi / N
    G = catalan
    # true sum: log T_l = 4 log g_l - log g_{2l+1-N} - 2 log N
    cum = [mpf(0)]
    for j in range(1, N):
        cum.append(cum[-1] + 2 * log(2 * sin(j * h)))
    logs = [4 * cum[l] - cum[2 * l + 1 - N] - 2 * log(N)
            for l in range((N - 1 + 1) // 2, N)]
    m = max(logs)
    logB = m + log(fsum(exp(x - m) for x in logs))
    t = logB - 4 * N * G / pi - mpf(3) / 2 * log(N) + 2 * log(2)
    l0 = (3 * N - 1) // 4
    i0 = 2 * l0 + 1 - N
    th, thi = l0 * h, i0 * h
    X = 2 * N / pi
    e0, ei = th - 3 * pi / 4, thi - pi / 2
    c = (4 * log(2 * N * sin(th)) - log(2 * N * sin(thi))
         + (pi / (6 * N)) * (4 * cos(th) / sin(th) - cos(thi) / sin(thi))
         - 2 * X * e0 ** 2 - 3 * log(N) - log(2))
    err = lambda k: 2 * (1 / (144 * mpf(k) ** 2) + mpf(7) / 12 * h ** 2
                         + h ** 2 / (12 * sin(k * h) ** 2))
    e = 4 * err(l0) + err(i0) + X * (4 * (4 * abs(e0) ** 3 / 6) + 4 * abs(ei) ** 3 / 6)
    eta = 1 / cos(h) - 1
    a = 2 * (2 - 3 * h) * h
    Wn = N // 12
    U = exp(2 * eta * N) * (4 + sqrt(pi / a) + N * exp(-2 * h * Wn * (Wn + 1)))
    best = None
    for W in range(1, l0 + 1):
        tau = 2 * (W + 1) * h
        if not (l0 + W + 1 <= N and N <= 2 * (l0 - W) + 1):
            continue
        if not ((tau + h) ** 2 < 2 and tau + 2 * h <= pi / 2):
            continue
        lam = 2 / (1 - (tau + h) ** 2 / 2)
        b = 2 * lam * h
        L = exp(-2 * eta * W) * (sqrt(pi / b)
                                 - 2 * exp(-b * (W + 2) ** 2) / (b * (W + 2)) - 3)
        if L > 0 and (best is None or L > best[1]):
            best = (W, L)
    half = sqrt(N) / 2
    hi = c + e + log(U / half)
    lo = c - e + log(best[1] / half) if best else None
    return t, lo, hi, best[0] if best else None

if __name__ == "__main__":
    print("N      lo          true        hi          width      W")
    for N in [48, 128, 512, 2048, 8192]:
        t, lo, hi, W = table(N)
        los = f"{float(lo):+.4e}" if lo is not None else "   none   "
        w = f"{float(hi - lo):.3e}" if lo is not None else "-"
        print(f"{N:<6} {los}  {float(t):+.4e}  {float(hi):+.4e}  {w}  {W}")
