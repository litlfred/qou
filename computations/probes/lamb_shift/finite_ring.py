import mpmath as mp


def main():
    with mp.workdps(50):
        q = mp.mpf('1.1099785827513808')
        b2 = q + 1 / q

        def J(N):
            return sum(1 / (2 * mp.sqrt(b2 - 2 * mp.cos(2 * mp.pi * j / N))) for j in range(N)) / N

        Jinf = mp.ellipk(4 / (b2 + 2)) / (mp.pi * mp.sqrt(b2 + 2))
        prev = None
        for N in (2, 3, 4, 6, 8, 12, 16, 24, 32, 48, 64, 100, 200):
            v = J(N)
            s = '' if prev is None else ' dJ/dlnN=%s' % mp.nstr((v - prev[1]) / mp.log(mp.mpf(N) / prev[0]), 4)
            print('N', N, 'J_N', mp.nstr(v, 8), 'J_N-Jinf', mp.nstr(v - Jinf, 4), s)
            prev = (N, v)

        # Richardson from radial runs
        def rich(f):
            h = [mp.mpf('0.2'), mp.mpf('0.1'), mp.mpf('0.05')]
            A = mp.matrix([[1, x, x * x] for x in h])
            return mp.lu_solve(A, mp.matrix(f))[0]

        data = {
            'N5(1)': ['0.65902713', '0.81493793', '0.9037461'],
            'S0(1)': ['0.96179191', '0.99011918', '0.99750764'],
            'S1(2)': ['1.4424659', '1.7345117', '1.8768514'],
            'lnk0(2.984)': ['1.9119008', '2.3367715', '2.6039696'],
        }
        for k, f in data.items():
            print('Richardson', k, mp.nstr(rich([mp.mpf(x) for x in f]), 6))


if __name__ == '__main__':
    main()
