import mpmath as mp


def main():
    with mp.workdps(50):
        a = 1 / mp.mpf('137.035999177')
        Ry = mp.mpf('109737.31568157')
        mc2 = 2 * Ry / a ** 2
        q = mp.mpf('1.1099785827513808')
        lk0 = mp.mpf('2.984128556')

        def qn(n):
            return (q ** n - q ** -n) / (q - 1 / q)

        def E(Z, qd):
            za = Z * a
            lnZ = mp.log(qn(Z)) if qd else mp.log(Z)
            L = mp.log(1 / a ** 2) - 2 * lnZ
            t = mp.mpf(10) / 9 - mp.mpf(4) / 3 * lk0 - mp.mpf(4) / 15 + mp.mpf(4) / 3 * L
            t += za * (4 * mp.pi * (mp.mpf(139) / 128 - mp.log(2) / 2) + 5 * mp.pi / 48)
            t += za ** 2 * (-L ** 2 + (28 * mp.log(2) / 3 - mp.mpf(21) / 20) * L - mp.mpf('30.924'))
            return a * za ** 4 * mc2 / mp.pi * t

        o_target = mp.mpf('545.98')
        for qd in (False, True):
            C, O = E(6, qd), E(8, qd)
            print(
                'q-dim' if qd else 'plain Z',
                'C VI', mp.nstr(C, 6), mp.nstr(C / 196, 5),
                'O VIII', mp.nstr(O, 6), mp.nstr(O / o_target, 5),
                'O/C', mp.nstr(O / C, 5), '(data 2.786)',
            )
        print('[6],[8] =', mp.nstr(qn(6), 6), mp.nstr(qn(8), 6))


if __name__ == '__main__':
    main()
