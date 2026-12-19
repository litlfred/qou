import mpmath as mp
pred={"Si2":3.49297,"P2":3.15501,"S2":3.0565,"Se2":1.10165,"Te2":0.610571}
obs={"Si2":2.02,"P2":2.83,"S2":2.844,"Se2":0.9636,"Te2":0.5148}   # NIST Huber-Herzberg X (0g+ row for Se2, Te2)
ok=0
for k in pred:
    e=(pred[k]-obs[k])/obs[k]*100; ok+=abs(e)<=15
    print(f"{k}: pred {pred[k]} obs {obs[k]} err {e:+.1f}% {'PASS' if abs(e)<=15 else 'FAIL'}")
print(ok,"of 5 pass")
