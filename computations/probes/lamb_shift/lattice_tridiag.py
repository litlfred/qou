import sys
import mpmath as mp


def main():
    with mp.workdps(50):
        h = mp.mpf(sys.argv[1])
        R = mp.mpf(sys.argv[2])
        N = int(R / h)
        off = -1 / (2 * h ** 2)

        def diag(l):
            return [
                1 / h ** 2 - 1 / ((j + 1) * h) + mp.mpf(l * (l + 1)) / (2 * ((j + 1) * h) ** 2)
                for j in range(N)
            ]

        def count(d, x):
            c = 0
            p = d[0] - x
            if p < 0:
                c += 1
            for j in range(1, N):
                if p == 0:
                    p = mp.mpf('1e-30')
                p = d[j] - x - off * off / p
                if p < 0:
                    c += 1
            return c

        def eig(d, k, lo, hi):
            for _ in range(70):
                mid = (lo + hi) / 2
                if count(d, mid) > k:
                    hi = mid
                else:
                    lo = mid
            return (lo + hi) / 2

        def vec(d, lam):
            x = [mp.mpf(1)] * N
            for _ in range(2):
                # solve (T-lam)y=x, Thomas
                a = [d[j] - lam + mp.mpf('1e-18') for j in range(N)]
                b = list(x)
                cp = [0] * N
                cp[0] = off / a[0]
                b[0] = b[0] / a[0]
                for j in range(1, N):
                    m = a[j] - off * cp[j - 1]
                    cp[j] = off / m
                    b[j] = (b[j] - off * b[j - 1]) / m
                for j in range(N - 2, -1, -1):
                    b[j] -= cp[j] * b[j + 1]
                nr = mp.sqrt(sum(t * t for t in b))
                x = [t / nr for t in b]
            return x

        ds = diag(0)
        dp = diag(1)
        lo = min(ds) - abs(off) * 2
        hi = max(ds) + abs(off) * 2
        E1 = eig(ds, 0, lo, mp.mpf(0))
        u = vec(ds, E1)
        nrm = sum(t * t for t in u)  # sum over sites; normalise so h*sum=1
        u = [t / mp.sqrt(h * nrm) for t in u]
        c5 = (u[0] / h) ** 2 / 4
        r = [(j + 1) * h for j in range(N)]
        v0 = [u[j] * r[j] for j in range(N)]
        S0 = S1 = S2 = mp.mpf(0)
        hi = max(dp) + abs(off) * 2
        lo = min(dp) - abs(off) * 2
        for k in range(N):
            lam = eig(dp, k, lo, hi)
            dE = lam - E1
            if dE <= 0:
                continue
            y = vec(dp, lam)
            w = (sum(y[j] * v0[j] for j in range(N))) ** 2 * h
            S0 += dE ** 2 * w
            S1 += dE ** 3 * w
            S2 += dE ** 3 * w * mp.log(dE)
        print(
            'h', sys.argv[1], 'E1', mp.nstr(E1, 8), 'N5', mp.nstr(c5, 8),
            'S0', mp.nstr(S0, 8), 'S1', mp.nstr(S1, 8),
            'lnk0', mp.nstr(S2 / S1 + mp.log(2), 8),
        )


if __name__ == '__main__':
    main()
