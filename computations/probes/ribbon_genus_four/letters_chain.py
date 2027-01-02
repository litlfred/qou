"""Chains of arrows of N letters, crossing numbers delta(a,d) - delta(b,c). Exact integers."""
from itertools import permutations
f = lambda x, y: int(x[0] == y[1])-int(x[1] == y[0])
def longest(N, want):
    A = list(permutations(range(N), 2)); best = []
    def go(c):
        nonlocal best
        if len(c) > len(best): best = c[:]
        if len(best) >= want: return True
        for y in A:
            if y not in c and abs(f(c[-1], y)) == 1 and all(f(x, y) == 0 for x in c[:-1]):
                if go(c+[y]): return True
        return False
    for a in A[:1]: go([a])                      # all arrows are alike under the letters
    return best
if __name__ == "__main__":
    for N in range(2, 9):
        c = longest(N, 2*N-2)
        print("letters", N, "chain with 2N-2 =", 2*N-2, "curves:", len(c) == 2*N-2, "longest found", len(c), " ".join("%d%d" % (a+1, b+1) for a, b in c))
    for N in (3, 4, 5): print("letters", N, "longer than 2N-2:", len(longest(N, 2*N-1)) > 2*N-2)
