# After gen.lean and gen2.lean: splits check C348 (679 rows x 713, out of memory) into C348p0..7 + C348n,
# and switches the triple product literal to decN2 (its coefficients reach 2.4e19 > 2^64).
s=open('src/Q6/Assemble.lean').read()
s=s.replace("decN 1125 L365","decN2 1125 R2")
s=s.replace("import Q6.C348\n","".join(f"import Q6.C348p{k}\n" for k in range(8))+"import Q6.C348n\n")
starts=[158,243,328,413,498,583,668,753]; lens=[min(85,837-x) for x in starts]
ms=["(decN 197 M0)","(decN 109 M1)","(decN 85 M2)","(decN 85 M3)","(decN 85 M4)","(decN 85 M5)","(decN 85 M6)","(decN 84 M7)"]
s=s.replace("stepP (decN 837 L156) 158 679 837 rfl",", ".join(f"stepP (decN 837 L156) {a} {l} {a+l} rfl" for a,l in zip(starts,lens)))
s=s.replace("← ev_mulS hT hc hz (((decN 837 L156).drop 158).take 679) (decN 713 L195), c348",", ".join(f"← ev_mulS hT hc hz (((decN 837 L156).drop {a}).take {l}) (decN 713 L195), c348p{k}" for k,(a,l) in enumerate(zip(starts,lens))))
def rn(xs): return f"ev A T {xs[0]}" if len(xs)==1 else f"ev A T {xs[0]} + ({rn(xs[1:])})"
hv=f"  have h348n : ev A T (decN 689 L347) = {rn(ms)} := by\n    rw [← c348n, ev_normS hc]; simp only [ev_append, add_assoc]\n"
i=s.index("  have h361 :"); s=s[:i]+hv+s[i:]
s=s.replace("    rw [h360, h351, h354, h357]\n","    rw [h360, h351, h354, h357, h348n]\n")
open('src/Q6/Assemble.lean','w').write(s)
