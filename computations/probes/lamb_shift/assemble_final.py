import mpmath as mp


def main():
    with mp.workdps(50):
        a = 1 / mp.mpf('137.035999177')
        Ry = mp.mpf('109737.31568157')
        mc2 = 2 * Ry / a ** 2
        lk_lat = mp.mpf('2.90768')
        lk_lit = mp.mpf('2.984128556')
        cases = (
            (6, mp.mpf('196.0'), mp.mpf('195.62') - mp.mpf('183.242')),
            (8, mp.mpf('545.98'), mp.mpf('543.986') - mp.mpf('493.832')),
        )
        for Z, tg, high in cases:
            za = Z * a
            pref = 4 * a * za ** 4 * mc2 / (3 * mp.pi)
            L0 = mp.log(1 / za ** 2)
            lit = pref * (L0 - lk_lit + mp.mpf(19) / 30)
            nr_lat = pref * (L0 - lk_lat + mp.log(2))  # NR loop, K=mc^2, Richardson lattice ln k0
            nr_litlk = pref * (L0 - lk_lit + mp.log(2))
            print(
                'Z', Z, 'order4: lit Bethe', mp.nstr(lit, 6),
                ' NR loop with lattice lnk0', mp.nstr(nr_lat, 6),
                ' NR loop with lit lnk0', mp.nstr(nr_litlk, 6),
            )
            print(
                '   plus literature higher orders (same increment):',
                mp.nstr(nr_lat + high, 6),
                'ratio to target',
                mp.nstr((nr_lat + high) / tg, 5),
            )


if __name__ == '__main__':
    main()
