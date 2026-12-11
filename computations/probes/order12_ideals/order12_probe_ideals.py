"""Part C: ideals, trace form, orthogonal complements, bar and # in H_3(q). Exact sympy over Q(q). See PREREGISTRATION.md."""
import sympy as sp, itertools, hashlib
print("prereg sha256", hashlib.sha256(open("PREREGISTRATION.md","rb").read()).hexdigest()[:16])
q, z = sp.symbols('q z')
h = q - 1/q
R = {}
def chk(n, c, d=""):
    R[n] = bool(c); print(("PASS " if c else "FAIL ") + n, d)
S1 = sp.Matrix([[q,1],[0,-1/q]]); S2 = sp.Matrix([[-1/q,0],[1,q]])
# element = (a, b, M): triv scalar, sign scalar, 2x2.  rep sigma1 -> (q, -1/q, S1), sigma2 -> (q, -1/q, S2)
class E:
    def __init__(s, a, b, M): s.a, s.b, s.M = sp.together(a), sp.together(b), M.applyfunc(sp.together)
    def __mul__(s, o): return E(s.a*o.a, s.b*o.b, s.M*o.M)
    def __add__(s, o): return E(s.a+o.a, s.b+o.b, s.M+o.M)
    def scale(s, c): return E(c*s.a, c*s.b, c*s.M)
    def vec(s): return sp.Matrix([s.a, s.b] + list(s.M))
one = E(1, 1, sp.eye(2)); s1 = E(q, -1/q, S1); s2 = E(q, -1/q, S2)
inv = lambda e: e + one.scale(0) if False else E(1/e.a, 1/e.b, e.M.inv().applyfunc(sp.simplify))
s1i, s2i = inv(s1), inv(s2)
words = [one, s1, s2, s1*s2, s2*s1, s1*s2*s1]
Bm = sp.Matrix.hstack(*[w.vec() for w in words])  # 6x6, columns = basis images
chk("C0_braid", all(sp.simplify(x)==0 for x in (s1*s2*s1 - s2*s1*s2 if False else (s1*s2*s1).vec() - (s2*s1*s2).vec())))
chk("C0_hecke", all(sp.simplify(x)==0 for x in (s1*s1).vec() - (s1.scale(h) + one).vec()))
detB = sp.factor(sp.simplify(Bm.det())); print("C0 det of basis images:", detB)
chk("C0_faithful_6dim", detB != 0)
Binv = Bm.inv().applyfunc(sp.simplify)
def coords(e): return (Binv*e.vec()).applyfunc(sp.simplify)
def from_vec(v): return E(v[0], v[1], sp.Matrix(2, 2, list(v[2:])))
def elem(c): return from_vec(Bm*c)
blocks = {"triv": [0], "sign": [1], "V2": [2,3,4,5]}
def block_idem(name):
    v = sp.zeros(6,1)
    if name == "triv": v[0]=1
    elif name == "sign": v[1]=1
    else: v[2]=1; v[5]=1
    return from_vec(v)
# trace weights
y3, y21, y111 = sp.symbols('y3 y21 y111')
t_s1s2 = sp.simplify((S1*S2).trace())
eqs = [y3 + 2*y21 + y111 - 1, y3*q + y21*(q-1/q) + y111*(-1/q) - z, y3*q**2 + y21*t_s1s2 + y111/q**2 - z**2]
ysol = sp.solve(eqs, [y3, y21, y111], dict=True)[0]
ysol = {k: sp.factor(sp.simplify(v)) for k, v in ysol.items()}
def tr(e, zz=None):
    ys = {k: v if zz is None else v.subs(z, zz) for k, v in ysol.items()}
    return sp.simplify(ys[y3]*e.a + ys[y111]*e.b + ys[y21]*e.M.trace())
zD = q**3/(q**2+1)
print("C weights at z_D:", {k: sp.factor(v.subs(z, zD)) for k,v in ysol.items()})
o = (q**2-1)/(q**2+1)
chk("C6_weights_in_o", sp.simplify(ysol[y3].subs(z,zD) - (1+o**2)/2)==0 and sp.simplify(ysol[y21].subs(z,zD) - (1-o**2)/4)==0 and sp.simplify(ysol[y111].subs(z,zD))==0)
chk("C6_dual_weight_is_[2]^2", sp.simplify(1/ysol[y21].subs(z,zD) - (q+1/q)**2)==0 and sp.simplify(1/ysol[y21].subs(z,zD) - 4/(1-o**2))==0)
zb = lambda zz: zz.subs(q, 1/q)
chk("C6_zD_over_zDbar_is_q4_and_product_is_y21", sp.simplify(zD/zb(zD) - q**4)==0 and sp.simplify(zD*zb(zD) - ysol[y21].subs(z,zD))==0)
# ---- Gram matrix of the trace form ----
def gram(zz):
    return sp.Matrix(6, 6, lambda i, j: tr(words[i]*words[j], zz))
def rank_(M): return M.applyfunc(sp.simplify).rank(simplify=True)
zs = {"generic z": z, "z_D": zD, "z=q": q, "z=1 (decoy)": sp.Integer(1), "z=q/[2] (decoy)": q/(q+1/q), "z=h/2": h/2}
Gm = {}
for nm, zz in zs.items():
    Gm[nm] = gram(zz); print("C2 rank of trace form at", nm, "=", rank_(Gm[nm]))
chk("C2_generic_6", rank_(Gm["generic z"])==6)
chk("C2_zD_5", rank_(Gm["z_D"])==5)
chk("C2_z=q_1", rank_(Gm["z=q"])==1)
# radical as block support
def support(Cmat):
    """Given columns spanning a subspace (coordinate vectors), report dims of its projection to each block and whether it equals a sum of full blocks."""
    cols = [from_vec(Bm*Cmat[:, k]).vec() for k in range(Cmat.shape[1])]
    if not cols: return {"dim": 0, "blocks": []}
    V = sp.Matrix.hstack(*cols)
    d = V.applyfunc(sp.simplify).rank(simplify=True)
    full = []
    for bn, idx in blocks.items():
        sub = sp.zeros(6, len(idx))
        for k, i in enumerate(idx): sub[i, k] = 1
        # block fully contained iff rank(V|sub) == rank(V)
        if sp.Matrix.hstack(V, sub).applyfunc(sp.simplify).rank(simplify=True) == d: full.append(bn)
    return {"dim": d, "full_blocks_contained": full}
def radical(G): return sp.Matrix.hstack(*G.nullspace(simplify=True)) if G.nullspace(simplify=True) else sp.zeros(6,0)
rad = {nm: radical(Gm[nm]) for nm in ("z_D", "z=q", "z=1 (decoy)")}
for nm, Rm in rad.items(): print("C2 radical at", nm, support(Rm) if Rm.shape[1] else "0")
chk("C2_radical_zD_is_sign", support(rad["z_D"]) == {"dim":1, "full_blocks_contained":["sign"]})
chk("C2_radical_z=q_is_sign+V2", support(rad["z=q"]) == {"dim":5, "full_blocks_contained":["sign","V2"]})
# ---- ideals ----
def ideal_gen(e):
    prods = [(words[i]*e*words[j]).vec() for i in range(6) for j in range(6)]
    V = sp.Matrix.hstack(*prods).applyfunc(sp.simplify)
    return V
def ideal_info(e):
    V = ideal_gen(e); d = V.rank(simplify=True)
    full = []
    for bn, idx in blocks.items():
        sub = sp.zeros(6, len(idx))
        for k, i in enumerate(idx): sub[i, k] = 1
        if sp.Matrix.hstack(V, sub).applyfunc(sp.simplify).rank(simplify=True) == d: full.append(bn)
    return d, full, V
Delta2 = (s1*s2)*(s1*s2)*(s1*s2)
gens = {"(s1-q)": s1 + one.scale(-q), "(s1+1/q)": s1 + one.scale(1/q), "Delta2-q^6": Delta2 + one.scale(-q**6)}
ideals = {}
for nm, e in gens.items():
    d, full, V = ideal_info(e); ideals[nm] = (d, full, V); print("C1 ideal generated by", nm, ": dim", d, "= sum of full blocks", full)
chk("C1_dims_5_5_5", all(ideals[n][0]==5 for n in ideals))
chk("C1_blocks", ideals["(s1-q)"][1]==["sign","V2"] and ideals["(s1+1/q)"][1]==["triv","V2"] and ideals["Delta2-q^6"][1]==["sign","V2"] or ideals["Delta2-q^6"][1]==["V2","sign"])
# block ideals and complements at each z
blk_ideals = {"M_triv": ["triv"], "M_V2": ["V2"], "M_sign": ["sign"], "triv+V2": ["triv","V2"], "sign+V2": ["sign","V2"], "triv+sign": ["triv","sign"], "all": ["triv","V2","sign"]}
def ideal_cols(bl):
    cols = []
    for bn in bl:
        for i in blocks[bn]:
            v = sp.zeros(6,1); v[i] = 1; cols.append(v)
    return cols
def perp(bl, Gram):
    # coordinates c in basis words: x = sum c_i B_i ; ideal vectors u (block-vector) -> coords Binv u
    U = sp.Matrix.hstack(*[Binv*c for c in ideal_cols(bl)]) if bl else sp.zeros(6,1)
    cond = (U.T*Gram).applyfunc(sp.simplify)
    ns = cond.nullspace(simplify=True)
    return sp.Matrix.hstack(*ns) if ns else sp.zeros(6,0)
def blk_of_perp(P):
    if P.shape[1]==0: return {"dim":0,"full_blocks_contained":[]}
    vecs = sp.Matrix.hstack(*[Bm*P[:,k] for k in range(P.shape[1])])
    d = vecs.applyfunc(sp.simplify).rank(simplify=True)
    full=[]
    for bn, idx in blocks.items():
        sub = sp.zeros(6,len(idx))
        for k,i in enumerate(idx): sub[i,k]=1
        if sp.Matrix.hstack(vecs, sub).applyfunc(sp.simplify).rank(simplify=True)==d: full.append(bn)
    # sum of full blocks?
    tot = sum(len(blocks[b]) for b in full)
    return {"dim": d, "full_blocks_contained": full, "is_sum_of_blocks": tot==d}
perp_tab = {}
for zn in ("z_D", "z=q", "generic z"):
    for bn, bl in blk_ideals.items():
        P = perp(bl, Gm[zn]); info = blk_of_perp(P); perp_tab[(zn,bn)] = info
        print(f"C3 at {zn}: perp of {bn} (dim {sum(len(blocks[b]) for b in bl)}): {info}")
# dimension formula at z_D
radD = 1
ok = True
for bn, bl in blk_ideals.items():
    dI = sum(len(blocks[b]) for b in bl); dI_rad = 1 if "sign" in bl else 0
    ok &= perp_tab[("z_D",bn)]["dim"] == 6 - dI + dI_rad
chk("C3_dim_formula_zD", ok)
chk("C3_perp_is_sum_of_blocks_zD", all(perp_tab[("z_D",bn)]["is_sum_of_blocks"] for bn in blk_ideals))
chk("C3_perp_contains_sign_always_zD", all("sign" in perp_tab[("z_D",bn)]["full_blocks_contained"] for bn in blk_ideals))
print("C3 key: at z_D, perp(sum of non-trivial-under-s1 blocks = sign+V2) =", perp_tab[("z_D","sign+V2")])
# ---- bar involution psi ----
def word_bar(ws):  # ws: list of 1/2 (sigma indices), returns E of sigma^{-1} word in same order (psi(sigma_i)=sigma_i^{-1}), evaluated at q
    r = one
    for i in ws: r = r * (s1i if i==1 else s2i)
    return r
bar_words = [word_bar([]), word_bar([1]), word_bar([2]), word_bar([1,2]), word_bar([2,1]), word_bar([1,2,1])]
Binv_bar = sp.Matrix.hstack(*[w.vec() for w in bar_words])  # images of psi(words) at q
def psi(e):
    c = coords(e)                       # coordinates c_i(q)
    cb = c.applyfunc(lambda t: sp.simplify(t.subs(q, 1/q)))
    return from_vec((Binv_bar*cb).applyfunc(sp.simplify))
chk("C4_bar_is_involution_sample", all(sp.simplify(x)==0 for x in (psi(psi(words[5])) .vec() - words[5].vec())) and all(sp.simplify(x)==0 for x in (psi(psi(block_idem("V2"))).vec() - block_idem("V2").vec())))
# psi is an algebra map: check psi(xy) = psi(x)psi(y) on basis
am = all(sp.simplify(t)==0 for i in range(6) for j in range(6) for t in (psi(words[i]*words[j]).vec() - (psi(words[i])*psi(words[j])).vec()))
chk("C4_bar_multiplicative_on_basis", am)
fix = {bn: all(sp.simplify(t)==0 for t in (psi(block_idem(bn)).vec() - block_idem(bn).vec())) for bn in blocks}
print("C4 bar fixes central block idempotents:", fix)
chk("C4_bar_fixes_all_block_idempotents", all(fix.values()))
# bar covariance of the form for several z
def covariant(zz):
    ok = True
    for i in range(6):
        for j in range(6):
            lhs = tr(psi(words[i]*words[j]), zz)
            rhs = tr(words[i]*words[j], zz).subs(q, 1/q) if False else None
            # B_z(psi x, psi y) = bar B_z(x,y) where bar acts on q AND on the parameter function z(q)->z(1/q): psi(x)psi(y) at (q,z(q))
            rhs = sp.simplify(tr(words[i]*words[j], zz).subs(q, 1/q))
            ok &= sp.simplify(lhs - rhs) == 0
    return ok
cov = {nm: covariant(zz) for nm, zz in zs.items() if nm != "generic z"}
print("C4 form bar-covariant (tr_z(psi x) = bar tr_z(x), x ranging over the 36 products):", cov)
chk("C4_cov_pattern", cov["z_D"] and cov["z=q"] and cov["z=h/2"] and not cov["z=1 (decoy)"] and not cov["z=q/[2] (decoy)"])
# ---- sharp automorphism sigma -> -sigma^{-1} ----
m1, m2 = inv(s1).scale(-1), inv(s2).scale(-1)
chk("C5_sharp_braid", all(sp.simplify(t)==0 for t in (m1*m2*m1).vec() - (m2*m1*m2).vec()))
chk("C5_sharp_hecke", all(sp.simplify(t)==0 for t in (m1*m1).vec() - (m1.scale(h)+one).vec()))
print("C5 # on 1-dim characters: triv sigma ->", sp.simplify(-1/q), " (sign char value is -1/q): swaps triv<->sign;  V2 char poly of #(s1):", sp.factor((m1.M).charpoly().as_expr()))
def sharp_word(ws):
    r = one
    for i in ws: r = r * (m1 if i==1 else m2)
    return r
sharp_words = [sharp_word([]), sharp_word([1]), sharp_word([2]), sharp_word([1,2]), sharp_word([2,1]), sharp_word([1,2,1])]
SharpM = sp.Matrix.hstack(*[w.vec() for w in sharp_words])
def sharp(e): return from_vec((SharpM*coords(e)).applyfunc(sp.simplify))
chk("C5_sharp_multiplicative_on_basis", all(sp.simplify(t)==0 for i in range(6) for j in range(6) for t in (sharp(words[i]*words[j]).vec() - (sharp(words[i])*sharp(words[j])).vec())))
chk("C5_sharp_swaps_triv_sign_fixes_V2", all(sp.simplify(t)==0 for t in (sharp(block_idem("triv")).vec()-block_idem("sign").vec())) and all(sp.simplify(t)==0 for t in (sharp(block_idem("V2")).vec()-block_idem("V2").vec())))
# inner on V2: find u with u S_i = (#S_i) u
u = sp.Matrix(2,2, sp.symbols('u0:4'))
eq = list(u*S1 - m1.M*u) + list(u*S2 - m2.M*u)
us = sp.solve(eq, list(u), dict=True)[0]
uu = u.subs(us).applyfunc(sp.simplify); print("C5 # on V2 is Ad(u), u =", uu.tolist(), " u^2 =", (uu*uu).applyfunc(sp.simplify).tolist())
# tr_z o # = tr_{h-z}
chk("C5_trace_sharp_is_h_minus_z", all(sp.simplify(tr(sharp(words[i]), z) - tr(words[i], h - z))==0 for i in range(6)) )
chk("C5_on_bar_covariant_h_minus_z_is_minus_bar_z", sp.simplify((h - zD) + zb(zD))==0)
orb = [zD, zD - h, h - zD, 2*h - zD]
print("C5 orbit of z_D under <#,bar>:", [sp.factor(sp.simplify(t)) for t in orb])
for t in orb:
    ys = {k: sp.factor(sp.simplify(v.subs(z, t))) for k, v in ysol.items()}
    print("   z =", sp.factor(sp.simplify(t)), "weights (triv, V2, sign):", ys[y3], ys[y21], ys[y111])
zsharp = sp.simplify(h - zD)
chk("C5_sharp_zD_has_y3_zero", sp.simplify(ysol[y3].subs(z, zsharp))==0 and sp.simplify(zsharp + 1/(q*(q**2+1)))==0)
print("C5 rank of form at # image of z_D:", rank_(gram(zsharp)), "; radical support:", support(radical(gram(zsharp))))
# TL quotient dimension
print("C6 dim H/rad at z_D =", 6 - 1, "= Catalan(3) =", sp.catalan(3))
print("SUMMARY", {k:v for k,v in R.items()})
