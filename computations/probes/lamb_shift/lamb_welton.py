"""Welton and Bethe leading-order 1s Lamb shift. mpmath throughout (NO-FLOAT64)."""
import mpmath as mp


def main():
    with mp.workdps(50):
        alpha = 1 / mp.mpf('137.035999177')          # CODATA 2022
        Ry_cm = mp.mpf('109737.31568157')            # R_inf, cm^-1 (CODATA 2022)
        mc2_cm = 2 * Ry_cm / alpha ** 2              # m c^2 / hc in cm^-1
        c_cm = mp.mpf('29979245800')
        lnk0 = {1: mp.mpf('2.984128556'), 2: mp.mpf('2.811769893')}

        def pref(Z, n):
            return 4 * alpha * (Z * alpha) ** 4 / (3 * mp.pi * n ** 3) * mc2_cm

        def arm(Z, n, which):
            L0 = mp.log(1 / (Z * alpha) ** 2)
            if which == 'W0':
                L = L0
            elif which == 'W1':
                L = L0 + mp.log(2)
            else:
                L = L0 - lnk0[n] + mp.mpf(19) / 30
            return pref(Z, n) * L

        for Z, name, target in [(1, 'H 1S-2S', None), (6, 'C VI 1s', 196), (8, 'O VIII 1s', None)]:
            for w in ('W0', 'W1', 'B'):
                if Z == 1:
                    v = arm(1, 1, w) - arm(1, 2, w)
                    print(name, w, mp.nstr(v * c_cm, 8), 'Hz', 'ratio to 7.1e9:',
                          mp.nstr(v * c_cm / mp.mpf('7.1e9'), 5))
                else:
                    v = arm(Z, 1, w)
                    r = (' ratio to 196: ' + mp.nstr(v / 196, 5)) if target else ''
                    print(name, w, mp.nstr(v, 6), 'cm^-1', r)
        print('Z alpha (C VI) =', mp.nstr(6 * alpha, 6), ' Z^4 scaling 826 vs', 6 ** 4)


if __name__ == '__main__':
    main()
