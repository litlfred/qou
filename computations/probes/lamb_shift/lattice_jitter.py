import mpmath as mp


def main():
    with mp.workdps(50):
        q = mp.mpf('1.1099785827513808')
        b2 = q + 1 / q
        # Exact closed form: (1/(2*pi)) * int_{-pi}^{pi} dt / (2*sqrt(b2 - 2*cos(t)))
        #   = K(4 / (b2 + 2)) / (pi * sqrt(b2 + 2))
        jit = mp.ellipk(4 / (b2 + 2)) / (mp.pi * mp.sqrt(b2 + 2))
        print('<x^2>_q =', mp.nstr(jit, 10), ' (q->1 limit diverges as log)')
        print('IR/UV ratio ([2]+2)/([2]-2) =', mp.nstr((b2 + 2) / (b2 - 2), 8),
              ' ln =', mp.nstr(mp.log((b2 + 2) / (b2 - 2)), 6))
        a = 1 / mp.mpf('137.035999177')
        print('Z that matches ln(1/(Z a)^2)=that ln:',
              mp.nstr(mp.exp(-mp.log((b2 + 2) / (b2 - 2)) / 2) / a, 5))
        print('Z^4 O/C =', mp.nstr((mp.mpf(8) / 6) ** 4, 5), ' data 2.786')
        c = mp.mpf('29979245800')
        H1s = mp.mpf('7.106e9') / c / (mp.mpf(7) / 8)
        print('H 1S shift cm^-1', mp.nstr(H1s, 6), ' C VI/H data',
              mp.nstr(196 / H1s, 5), ' Z^4 1296')


if __name__ == '__main__':
    main()
