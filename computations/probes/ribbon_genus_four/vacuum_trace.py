"""Levels, traces and ways for L with the levels q[n][n+1]. Exact."""
import sympy as sp
q = sp.symbols("q", positive=True); br = lambda n: sum(q**(n-1-2*j) for j in range(n)); z = lambda e: sp.cancel(sp.together(e)) == 0
if __name__ == "__main__":
    print("[n][n+1] = [2] + [4] + ... + [2n]:", all(z(br(n)*br(n+1)-sum(br(2*k) for k in range(1, n+1))) for n in range(1, 12)))
    h = lambda N: sum(k*(k+1) for k in range(1, N+1)); s = lambda N: sum((2*k+1)*k*(k+1) for k in range(1, N+1))
    print("q = 1, trace of L up to level N, height functions:", [h(N) for N in range(1, 8)], "whole sphere:", [s(N) for N in range(1, 6)], "- 90 among them:", 90 in [h(N) for N in range(1, 99)]+[s(N) for N in range(1, 99)])
    print("q = 1, pairs of charged states on the first n levels (dimension 2k each): ", [sum(2*k for k in range(1, n+1)) for n in range(1, 11)])
    # ways from strand i of nine to strand j of ten, each with the weight of i times that of j, over one way
    for n in range(1, 10):
        p = lambda m, i: q**(m+1-2*i)/br(m)
        assert all(z(sum(p(n, a)*p(n+1, b) for a in range(1, n+1) for b in range(1, n+2))/(p(n, i)*p(n+1, n+2-i))-q*br(n)*br(n+1)) for i in range(1, n+1))
    print("all ways over the one way i -> n+2-i: q[n][n+1] for every i: n = 1..9")
