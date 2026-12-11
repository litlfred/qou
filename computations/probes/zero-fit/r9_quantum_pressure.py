import math
prof={"R7 min":[-3.821004,-4.837744,-3.451811],"R7 mean":[-3.036041,-3.695051,-3.152123],
      "R8b min":[-1.7134,-4.83774,-3.45181],"R8b mean":[-0.76036,-3.69505,-3.15212]}
for k,P in prof.items():
    a=[math.exp(-x) for x in P]
    Q=[-(a[1]/a[0]-1), -(a[0]/a[1]+a[2]/a[1]-2), -(a[1]/a[2]-1)]
    U=[-x for x in Q]
    s=f"{k}: U(s)={[round(u,4) for u in U]}"
    if U[1]<U[0] and U[1]<U[2]:
        am=0.5*math.log((U[0]-U[1])/(U[2]-U[1])); s+=f"  a={am:+.4f} pred {am*am:.4f} vs 1.994"
    else: s+="  no minimum at s=1 -> FAIL"
    print(s)
