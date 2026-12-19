import mpmath as mp
q=mp.mpf("1.1099785827513808"); r=mp.sqrt(q+1+1/q)
D={"CSe":(3,4.86,0.5750),"GeO":(3,4.29,0.4856962),"GeS":(3.5,1.80,0.18656575),"GeSe":(4,1.36,0.096340508),
   "OSe":(3,4.52,0.4738),"OSn":(3.5,3.73,0.3557191),"SSn":(4,1.358,0.13686139),"SeSn":(4.5,0.736,0.0649977)}  # pbar, w_e x_e, B_e (NIST HH X rows)
ok=0
for k,(p,w,B) in D.items():
    P=(r+p-1)**2; R=w/B; e=(R/P-1)*100; ok+=abs(e)<=20
    print(f"{k} pbar {p} R_obs {float(R):.2f} R_pred {float(P):.2f} err {float(e):+.1f}% {'PASS' if abs(e)<=20 else 'FAIL'}")
print(ok,"of",len(D))
