import json
d=json.load(open('index_certificate.json'))
reps=d['reps'];cert=d['cert'];K=d['K']
G={'T':'T','U':'U','A':'A','L':'L','Ti':'T⁻¹','Ui':'U⁻¹','Ai':'A⁻¹','Li':'L⁻¹','x':'x','xi':'x⁻¹','y':'y','yi':'y⁻¹'}
def prod(ws):
    return ' * '.join(G[w] for w in ws) if ws else '1'
L=[]
L.append("/-- The 12 coset representatives `r i` (left cosets `r i · Γ`), as words in `T, U, A, L`. -/")
L.append("def r : Fin 12 → SL2 (Eis ℤ)")
for i,w in enumerate(reps):
    L.append(f"  | {i} => {prod(w)}")
L.append("")
L.append("/-- Generators of the Bianchi group with their inverses, as a list. -/")
L.append("def bianchiGens : List (SL2 (Eis ℤ)) := [T, U, A, L, T⁻¹, U⁻¹, A⁻¹, L⁻¹]")
L.append("")
# certificate: for each s and i: s * r i = r j * W
for s in ['T','U','A','L','Ti','Ui','Ai','Li']:
    rows=[c for c in cert if c['s']==s]
    rows.sort(key=lambda c:c['i'])
    L.append(f"/-- Coset certificate for `{G[s]}`: `{G[s]} · r i = r j · w` with `w ∈ Γ` an explicit word. -/")
    L.append(f"theorem cert_{s} : ∀ i : Fin 12, ∃ j : Fin 12, ∃ w ∈ riley, {G[s]} * r i = r j * w := by")
    L.append("  intro i")
    L.append("  fin_cases i")
    for c in rows:
        W=prod(c['W']) if c['W'] else '1'
        if c['neg']: W=f"({W}) * (-1)" if c['W'] else "(-1)"
        L.append(f"  · exact ⟨{c['j']}, {W}, by riley_mem, by decide⟩")
    L.append("")
def z4(v):return f"⟨{v[0]}, {v[1]}⟩"
Ks=",\n   ".join("⟨"+", ".join(z4(e) for e in k)+"⟩" for k in K)
L.append("/-- The image of `Γ` in `SL(2, ℤ[ω]/4)`: 320 raw matrices `(a, b, c, d)` over `(ℤ/4)[ω]`. -/")
L.append("def K4 : List (Raw4) :=\n  ["+Ks+"]")
open('lean_certificate_data.txt','w').write("\n".join(L))
print(len(L))
