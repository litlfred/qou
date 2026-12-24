import mpmath as mp


def main():
    with mp.workdps(50):
        a = 1 / mp.mpf('137.035999177')
        q = mp.mpf('1.1099785827513808')
        lam = mp.log(q)
        for Z in (1, 6, 8):
            L = mp.log(1 / (Z * a) ** 2)
            print(Z, 'L=', mp.nstr(L, 6), 'N(ln q)=', mp.nstr(L / lam, 6),
                  'N(2 ln q)=', mp.nstr(L / (2 * lam), 6))
        print('ln Z/ln q for Z=6,8:', mp.nstr(mp.log(6) / lam, 5), mp.nstr(mp.log(8) / lam, 5))


if __name__ == '__main__':
    main()
