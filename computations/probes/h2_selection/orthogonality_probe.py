import itertools, json
from base import *
e3, e21, e111 = blocks()
res = {"q": "2"}
res["e3_e21_product_terms"] = len(mul(e3, e21, 3))
res["e3_x_e21_nonzero_words"] = sum(1 for w in itertools.permutations(range(3)) if mul(mul(e3, T(w, 3), 3), e21, 3))
A = tensor(e3, e3); B = tensor(e3, e21); C = tensor(e21, e21)
def nz(L, R):
    for w in itertools.permutations(range(6)):
        if mul(mul(L, T(w, 6), 6), R, 6): return list(w)
    return None
res["odd_quartic_1_witness_word"] = nz(A, B)
res["odd_quartic_3_witness_word"] = nz(B, C)
print(json.dumps(res, indent=1)); json.dump(res, open("h2_orthogonality_results.json", "w"), indent=1)
