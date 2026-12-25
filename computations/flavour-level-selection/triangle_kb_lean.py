import sys
sys.path.insert(0,'computations/flavour-level-selection')
from triangle_kb import build
def L(w): return '[' + ', '.join(w) + ']' if w else '([] : List G)'
def chain_term(steps, start, rules, rn):
    # returns term proving (start).prod = (end).prod, and end word
    w=start; terms=[]
    for (i,p,s,d) in steps:
        l,r,_=rules[i]
        assert w==p+l+s, (w,p,l,s)
        terms.append(f"(step ({rn(i)}) {L(p)} {L(s)} : ({L(p+l+s)}).prod = ({L(p+r+s)}).prod)")
        w=p+r+s
    if not terms: return f"(rfl : ({L(start)}).prod = ({L(start)}).prod)", w
    t=terms[0]
    for u in terms[1:]: t=f"({t}).trans {u}"
    return t,w
def gen(N):
    rules,nf,red=build(N)
    ns=f"T{N}"
    out=[f"namespace {ns}", "variable {G : Type*} [Group G] (x y : G) (hx : x * x = 1) (hy : y * y * y = 1)",
         f"  (hN : (x * y) ^ {N} = 1)", "include hx hy hN", ""]
    rn=lambda i: f"r{i} x y hx hy hN"
    for i,(l,r,pf) in enumerate(rules):
        head=f"theorem r{i} : ({L(l)}).prod = ({L(r)}).prod := by" if pf[0]=='H' else f"theorem r{i} : ({L(l)}).prod = ({L(r)}).prod :="
        if pf[0]=='H':
            k=pf[1]
            if k==0: body="  simpa using hx"
            elif k==1: body="  simpa [mul_assoc] using hy"
            else: body=f"  simpa [pow_succ, mul_assoc] using hN"
            out+= [head, body, ""]
        else:
            _,pa,pb,u=pf
            ta,ea=chain_term(pa,u,rules,rn); tb,eb=chain_term(pb,u,rules,rn)
            assert ea==l and eb==r
            out+=[head, f"  ({ta}).symm.trans ({tb})", ""]
    M=len(nf)
    out.append(f"/-- The {M} normal forms. -/")
    out.append(f"def nf : Fin {M} → List G := ![" + ", ".join(L(w) for w in nf) + "]")
    out.append("")
    idx={w:k for k,w in enumerate(nf)}
    for g in 'xy':
        out.append(f"theorem closed_{g} : ∀ i : Fin {M}, ∃ j : Fin {M}, (nf x y i).prod * {g} = (nf x y j).prod := by")
        out.append("  intro i; fin_cases i")
        cases=[]
        for k,w in enumerate(nf):
            v,steps=red(w+g)
            t,e=chain_term(steps,w+g,rules,rn); assert e==v
            cases.append(f"  · exact ⟨{idx[v]}, append_one _ _ _ ({t})⟩")
        out+=cases; out.append("")
    out.append(f"theorem card_le : ∀ g ∈ Subgroup.closure ({{x, y}} : Set G), ∃ i : Fin {M}, (nf x y i).prod = g :=")
    out.append(f"  mem_range_of_closed (nf x y) 0 rfl (by simpa [mul_assoc] using hy) hx (closed_x x y hx hy hN) (closed_y x y hx hy hN)")
    out.append(f"end {ns}\n")
    return "\n".join(out)
print("\n".join(gen(N) for N in (2,3,4,5)))
