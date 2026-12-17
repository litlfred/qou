"""w1dk route 1 step 4 (PREREGISTRATION_w1dk_route1_odd_L_from_range_overlap.md).
PYTHONPATH=computations:computations/substrate:tools/qou-substrate/python"""
import mpmath as mp, json
mp.mp.dps = 60
from q_parameter import q_at
q = q_at(); r = q**2/(q**4+q**2+1)
d = mp.mpf(3)/2
rows = []
for name, xi in [("lambda", mp.mpf(1)), ("a=lambda/2", mp.mpf(1)/2), ("d=3lambda/2", mp.mpf(3)/2), ("2lambda", mp.mpf(2)), ("lambda/4", mp.mpf(1)/4)]:
    S = mp.e**(-d/xi); rho = (1-S)/(1+S)
    rows.append(dict(xi=name, S=mp.nstr(S, 10), rho=mp.nstr(rho, 10), rel_to_r=mp.nstr(rho/r-1, 6)))
    print(rows[-1])
print("r=", mp.nstr(r, 12))
json.dump(dict(r=mp.nstr(r, 20), rows=rows, selected="none"), open("computations/nuclear/w1dk-route1-odd-L-range-overlap.result.json", "w"), indent=1)
