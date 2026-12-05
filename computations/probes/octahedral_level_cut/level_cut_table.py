"""Numerical probe (not a proof): the per-level cuts {L_N | R_N} of
BorromeanLevelCut.lean and WhiteheadLevelCut.lean, and the true gap.

Borromean: 8G in [L_N, R_N],
  L_N = (2pi/N) log B_N - (2pi/N) log N - 2 S(N) - 24 E(N)
  R_N = (2pi/N) log B_N + 2 S(N) + 24 E(N) + (12 pi/N) log 2
Whitehead (N = 2M+1): 4G in [L_N, R_N],
  L_N = (2pi/N) log P_M - (2pi/N) log N - W(N) - 10 E(N)
  R_N = (2pi/N) log P_M + W(N) + 10 E(N) + (3 pi/N) log 2
"""
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
set_compute_dps(40)
pi, ln = mp.pi, mp.log
G = mp.catalan

def cl(x):
    return mp.clsin(2, x)

def masterErr(N):
    h = pi / N
    a = abs(ln(2 * mp.sin(h)))
    return abs(-cl(2 * h) / 2) + h * a + 7 * (h * (a + ln(2)))

def borSlack(N):
    h = pi / N
    return (abs(cl(2 * pi - 2 * h)) + abs(cl(2 * h)) + 4 * abs(cl(pi - h))
            + 2 * (h * (abs(ln(2 * mp.sin(h))) + ln(2))))

def whSlack(N):
    g = pi / (2 * N)
    return 4 * (g * (abs(ln(2 * mp.sin(g))) + ln(2))) + abs(cl(pi - pi / N))

def logsum(logs):
    m = max(logs)
    return m + ln(mp.fsum(mp.e ** (x - m) for x in logs))

def two_sin(j, N):
    return 2 * mp.sin(j * pi / N)

def log_bor(N):
    logs = []
    for l in range(N // 2, N):
        if 2 * l + 1 < N:
            continue
        num = 3 * 2 * mp.fsum(ln(abs(two_sin(j, N))) for j in range(1, l + 1))
        den = 2 * mp.fsum(ln(abs(two_sin(j, N))) for j in range(l + 1, 2 * l + 2) if j != N)
        logs.append(num - den)
    return logsum(logs)

def log_wh(M):
    N = 2 * M + 1
    den = mp.fsum(ln(two_sin(j, N)) for j in range(1, M + 1))
    logs = [2 * mp.fsum(ln(two_sin(j, N)) for j in range(k + 1, k + M + 1)) - den
            for k in range(M + 1)]
    return logsum(logs)

print("Borromean (8G = %s)" % mp.nstr(8 * G, 12))
print("N, scaled-8G, L_N-8G, R_N-8G")
for N in (24, 96, 384, 1536):
    s = 2 * pi / N * log_bor(N)
    L = s - 2 * pi / N * ln(N) - 2 * borSlack(N) - 24 * masterErr(N)
    R = s + 2 * borSlack(N) + 24 * masterErr(N) + 12 * pi / N * ln(2)
    print(N, mp.nstr(s - 8 * G, 6), mp.nstr(L - 8 * G, 6), mp.nstr(R - 8 * G, 6))
print("Whitehead octahedron (4G = %s)" % mp.nstr(4 * G, 12))
print("N, scaled-4G, L_N-4G, R_N-4G")
for M in (12, 48, 192, 768):
    N = 2 * M + 1
    s = 2 * pi / N * log_wh(M)
    L = s - 2 * pi / N * ln(N) - whSlack(N) - 10 * masterErr(N)
    R = s + whSlack(N) + 10 * masterErr(N) + 3 * pi / N * ln(2)
    print(N, mp.nstr(s - 4 * G, 6), mp.nstr(L - 4 * G, 6), mp.nstr(R - 4 * G, 6))
