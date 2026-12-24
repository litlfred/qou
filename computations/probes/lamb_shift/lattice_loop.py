import sys
import time
import mpmath as mp


def main():
    with mp.workdps(50):
        h = mp.mpf(sys.argv[1])
        R = mp.mpf(sys.argv[2])
        N = int(R / h)

        def spectrum(l):
            H = mp.zeros(N, N)
            for j in range(1, N + 1):
                r = j * h
                H[j - 1, j - 1] = 1 / h ** 2 - 1 / r + mp.mpf(l * (l + 1)) / (2 * r ** 2)
                if j < N:
                    H[j - 1, j] = H[j, j - 1] = -1 / (2 * h ** 2)
            return mp.eigsy(H)

        t = time.time()
        Es, Us = spectrum(0)
        Ep, Up = spectrum(1)
        print('time', time.time() - t, 'N', N)
        E1 = Es[0]
        u = [Us[j, 0] for j in range(N)]
        nrm = h * sum(x * x for x in u)
        u = [x / mp.sqrt(nrm) for x in u]
        print('E1', mp.nstr(E1, 8), '(-0.5)  E2,E3', mp.nstr(Es[1], 6), mp.nstr(Es[2], 6))
        print('N5 pi|psi(0)|^2 =', mp.nstr(mp.pi * (u[0] / h) ** 2 / (4 * mp.pi) * 1, 8))
        rs = [(j + 1) * h for j in range(N)]
        S1 = S0 = S2 = mp.mpf(0)
        for m in range(N):
            dE = Ep[m] - E1
            if dE <= 0:
                continue
            v = [Up[j, m] for j in range(N)]
            nv = h * sum(x * x for x in v)
            x = h * sum(v[j] * rs[j] * u[j] for j in range(N)) / mp.sqrt(nv)
            w = x * x
            S0 += dE ** 2 * w
            S1 += dE ** 3 * w
            S2 += dE ** 3 * w * mp.log(dE)
        print('N4 completeness sum dE^2 r^2 (1) =', mp.nstr(S0, 6))
        print('sum rule S1 (2) =', mp.nstr(S1, 6))
        lk0 = S2 / S1 + mp.log(2)
        print('lattice ln k0 =', mp.nstr(lk0, 6), ' lit 2.984129')
        a = 1 / mp.mpf('137.035999177')
        Ry = mp.mpf('109737.31568157')
        mc2 = 2 * Ry / a ** 2
        for Z in (6, 8):
            za = Z * a
            pref = 2 * a * za ** 4 * mc2 / (3 * mp.pi) * S1
            v = pref * (mp.log(1 / za ** 2) - (S2 / S1))
            print('Z', Z, 'assembled NR loop (Z a)^4 order cm^-1', mp.nstr(v, 6))


if __name__ == '__main__':
    main()
