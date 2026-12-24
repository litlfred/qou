import mpmath as mp


def main():
    with mp.workdps(50):
        a = 1 / mp.mpf('137.035999177')
        Ry = mp.mpf('109737.31568157')
        mc2 = 2 * Ry / a ** 2
        q = mp.mpf('1.1099785827513808')
        Z = 6
        za = Z * a
        pref = 4 * a * za ** 4 / (3 * mp.pi) * mc2
        Ls = 196 / pref
        L0 = mp.log(1 / za ** 2)
        print(
            'T1 L*=', mp.nstr(Ls, 6), 'L0=', mp.nstr(L0, 6), 'c=L0-L*=', mp.nstr(L0 - Ls, 5),
            ' Bethe ln k0-19/30=', mp.nstr(mp.mpf('2.984128556') - mp.mpf(19) / 30, 5),
        )

        def qn(n):
            return (q ** n - q ** -n) / (q - 1 / q)

        for N in (10, 100, 1000, 10000):
            print('T2 N=', N, mp.nstr(sum(1 / qn(n) for n in range(1, N + 1)), 12))
        print('T2 bound q/(q-1)=', mp.nstr(q / (q - 1), 8))
        h = q - 1 / q
        c = {
            'h': h, 'h2': h ** 2, 'h3': h ** 3, 'h/pi': h / mp.pi,
            'h2/pi': h ** 2 / mp.pi, 'h/2pi': h / (2 * mp.pi), '(h/2)^2': (h / 2) ** 2,
        }
        tol = mp.mpf('0.01')
        for t, tv in (('1/15', mp.mpf(1) / 15), ('4/15', mp.mpf(4) / 15)):
            for k, v in c.items():
                print('T3', t, k, mp.nstr(v, 6), 'rel', mp.nstr(abs(v / tv - 1), 4),
                      'MATCH' if abs(v / tv - 1) < tol else '')


if __name__ == '__main__':
    main()
