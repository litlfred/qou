import mpmath as mp


def main():
    with mp.workdps(50):
        a = 1 / mp.mpf('137.035999177')
        Ry = mp.mpf('109737.31568157')
        mc2 = 2 * Ry / a ** 2
        lnk0 = mp.mpf('2.984128556')

        def E(Z, orders):
            za = Z * a
            L = mp.log(1 / za ** 2)
            A41 = mp.mpf(4) / 3
            A40 = mp.mpf(10) / 9 - mp.mpf(4) / 3 * lnk0 - mp.mpf(4) / 15
            t = A40 + A41 * L
            if orders >= 5:
                A50 = 4 * mp.pi * (mp.mpf(139) / 128 - mp.log(2) / 2) + 5 * mp.pi / 48
                t += za * A50
            if orders >= 6:
                A62 = -1
                A61 = 28 * mp.log(2) / 3 - mp.mpf(21) / 20
                A60 = mp.mpf('-30.924')
                t += za ** 2 * (A62 * L ** 2 + A61 * L + A60)
            return a * za ** 4 * mc2 / mp.pi * t

        for Z, tg in [(6, 196)]:
            for o in (4, 5, 6):
                print('C VI order', o, mp.nstr(E(Z, o), 6), 'ratio', mp.nstr(E(Z, o) / tg, 5))
        print('O VIII', [mp.nstr(E(8, o), 6) for o in (4, 5, 6)])
        print(
            '4order check A40: 19/30 form', mp.nstr(mp.mpf(10) / 9 - mp.mpf(4) / 15, 6),
            'vs 4/3*(19/30-lnk0)', mp.nstr(mp.mpf(4) / 3 * (mp.mpf(19) / 30 - lnk0), 6),
        )


if __name__ == '__main__':
    main()
