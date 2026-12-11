import math
q0=1.10997858275
def ratio(x): return (1-math.exp(x*(1-1/q0)))**2/(1-math.exp(-x*(q0-1)))**2
def solve(R):
    if R<=ratio(1e-9): return None
    lo,hi=1e-9,200.0
    if R>ratio(hi): return None
    for _ in range(200):
        m=(lo+hi)/2
        if ratio(m)<R: lo=m
        else: hi=m
    return lo
prof={"R7 min":[-3.821004,-4.837744,-3.451811],"R7 mean":[-3.036041,-3.695051,-3.152123],
      "R8b min":[-1.7134,-4.83774,-3.45181],"R8b mean":[-0.76036,-3.69505,-3.15212],
      "R9 R7min":[1.7642,-1.3881,2.9986],"R9 R7mean":[0.9329,-0.9016,0.721],
      "R9 R8bmin":[21.7449,-1.7059,2.9985],"R9 R8bmean":[17.8157,-1.3658,0.721]}
print(f"symmetric-limit ratio {ratio(1e-9):.4f}")
for k,U in prof.items():
    R=(U[0]-U[1])/(U[2]-U[1]); x=solve(R)
    print(f"{k}: ratio {R:.4f} -> " + (f"x={x:.3f} pred {x*x:.3f} vs 1.994 miss {100*(1.994/(x*x)-1):+.1f} %" if x else "no positive x (compress side not steeper) FAIL"))
