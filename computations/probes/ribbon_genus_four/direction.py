"""The share (A^-1 aV)_ii at the two ends, for every order of neighbouring curves. Exact, A = V + t V^T, t = q^2."""
from itertools import product
from degree_zero import K, T, one, S, mul, DomainMatrix
unit = T**8/(S(9)*S(10))                 # q^-1/([9][10])
def share(dirs):
    n = len(dirs)+1
    V = [[K(int(i == j)) for j in range(n)] for i in range(n)]
    for i, d in enumerate(dirs):
        if d: V[i][i+1] = -one
        else: V[i+1][i] = -one
    A = [[V[i][j]+T*V[j][i] for j in range(n)] for i in range(n)]
    return mul(DomainMatrix(A, (n, n), K).inv().to_list(), V)
if __name__ == "__main__":
    near, far = {}, {}
    for d in product((1, 0), repeat=7):
        g8 = share(d)
        for last in (1, 0):
            near.setdefault(d[0], set()).add(str((share(d+(last,))[0][0]-g8[0][0])/unit))      # ninth curve at the far side
            far.setdefault(d[-1], set()).add(str((share((last,)+d)[8][8]-g8[7][7])/unit))      # ninth curve at the near side
    print("near end, by V_12 = -1 (1) or V_21 = -1 (0): change over q^-1/([9][10]):", near)
    print("far end, by V_78 = -1 (1) or V_87 = -1 (0):", far)
    print("all V_i,i+1 = -1: share at near end [8]/(q[9]):", share((1,)*7)[0][0] == S(8)/S(9),
          "; at far end 1 - q[8]/[9]:", share((1,)*7)[7][7] == one-T*S(8)/S(9))
    n = 9; V = [[K(int(i == j)-int(j == i+1)) for j in range(n)] for i in range(n)]
    inv = lambda x: DomainMatrix([[V[i][j]+x*V[j][i] for j in range(n)] for i in range(n)], (n, n), K).inv().to_list()
    a, b = inv(T), inv(one/T)
    print("out with the turn, back with it: D_9^2 * =", a[0][8]*a[8][0]*S(10)**2, "; back against it: D_9^2 * =", a[0][8]*b[8][0]*S(10)**2)
