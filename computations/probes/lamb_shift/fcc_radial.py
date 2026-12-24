import itertools
import sys
import mpmath as mp


def main():
    with mp.workdps(50):
        rho = int(sys.argv[1])
        E = []
        for i, j in ((0, 1), (0, 2), (1, 2)):
            for s1 in (1, -1):
                for s2 in (1, -1):
                    v = [0, 0, 0]
                    v[i] = s1
                    v[j] = s2
                    E.append(tuple(v))
        key = lambda p: tuple(sorted(abs(t) for t in p))
        pts = [
            p for p in itertools.product(range(-rho, rho + 1), repeat=3)
            if (p[0] + p[1] + p[2]) % 2 == 0 and p[0] ** 2 + p[1] ** 2 + p[2] ** 2 <= rho * rho
        ]
        orbs = {}
        for p in pts:
            orbs.setdefault(key(p), p)
        keys = sorted(orbs, key=lambda k: (sum(t * t for t in k), k))
        idx = {k: i for i, k in enumerate(keys)}
        A = []
        for k in keys:
            x = orbs[k]
            row = {}
            for e in E:
                y = (x[0] + e[0], x[1] + e[1], x[2] + e[2])
                ky = key(y)
                if ky in idx:
                    row[idx[ky]] = row.get(idx[ky], 0) + 1
            A.append(row)
        n = len(keys)
        g = [mp.mpf(0)] * n
        omega = mp.mpf('1.85')
        tol = mp.mpf('1e-14')
        sweep = 0
        for sweep in range(6000):
            delta = mp.mpf(0)
            for i in range(n):
                s = sum(c * g[j] for j, c in A[i].items())
                new = ((1 if i == 0 else 0) + s) / 12
                # SOR
                new = g[i] + omega * (new - g[i])
                delta = max(delta, abs(new - g[i]))
                g[i] = new
            if delta < tol:
                break
        print(
            'rho', rho, 'orbits', n, 'sweeps', sweep,
            'g0', mp.nstr(g[0], 8),
            'g0+1/(16 pi rho)', mp.nstr(g[0] + 1 / (16 * mp.pi * rho), 8),
            'target 0.112055',
        )
        rtol = mp.mpf('1e-9')
        for i in range(n):
            r = mp.sqrt(sum(t * t for t in keys[i]))
            if i > 0 and abs(r - round(r)) < rtol and 3 <= r <= mp.mpf(rho) / 2 + 1:
                print('  r', mp.nstr(r, 3), '16 pi r g', mp.nstr(16 * mp.pi * r * g[i], 5))


if __name__ == '__main__':
    main()
