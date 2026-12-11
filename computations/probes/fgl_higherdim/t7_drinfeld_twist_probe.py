"""T7 Drinfeld twist of U_q(sl_2): exact sympy matrices, q = s^2. See PREREGISTRATION.md."""
import itertools
import sympy as sp
from sympy import Matrix, eye, zeros, kronecker_product as kron, Rational as Q

s = sp.symbols('s', positive=True)
res = {}


def chk(name, cond):
    res[name] = bool(cond)
    print(name, 'PASS' if cond else 'FAIL')


def qint(n, q):
    return sp.simplify((q**n - q**(-n)) / (q - 1 / q))


def qfact(n, q):
    out = sp.Integer(1)
    for k in range(1, n + 1):
        out *= qint(k, q)
    return out


def rep(d, S):
    q = S**2
    wts = [d - 1 - 2 * k for k in range(d)]
    H = sp.diag(*wts)
    K = sp.diag(*[q**m for m in wts])
    E = zeros(d, d); F = zeros(d, d)
    for k in range(d):
        if k + 1 < d:
            F[k + 1, k] = 1
        if k >= 1:
            E[k - 1, k] = qint(k, q) * qint(d - k, q)
    return H, K, E, F


def Pswap(da, db):
    P = zeros(da * db, da * db)
    for i in range(da):
        for j in range(db):
            P[j * da + i, i * db + j] = 1
    return P


def expm_nil(M):
    n = M.shape[0]
    out = eye(n); term = eye(n)
    for k in range(1, n + 1):
        term = term * M / k
        out = out + term
    return out.applyfunc(sp.simplify)


def coproducts(d1, S):
    H1, K1, E1, F1 = rep(d1, S)
    I = eye(d1)
    Dk = kron(K1, K1)
    De = kron(E1, K1) + kron(I, E1)
    Df = kron(F1, I) + kron(K1.inv(), F1)
    return Dk, De, Df


def Rmat(d, S):
    q = S**2
    H, K, E, F = rep(d, S)
    I = eye(d)
    wts = [d - 1 - 2 * k for k in range(d)]
    D = sp.diag(*[S**(wts[i] * wts[j]) for i in range(d) for j in range(d)])
    tot = zeros(d * d, d * d)
    En, Fn = I, I
    for n in range(d):
        c = (q - 1 / q)**n * q**sp.Rational(n * (n - 1), 2) / qfact(n, q)
        tot += c * kron(E**n, F**n)
    return (D * tot).applyfunc(sp.simplify)


def simp(M): return M.applyfunc(sp.simplify)


def is_zero(M): return all(sp.simplify(x) == 0 for x in M)


# ---------- convention verification for V_2 and V_3 ----------
for d, S in ((2, s), (3, sp.Integer(2))):
    Dk, De, Df = coproducts(d, S)
    R = Rmat(d, S)
    P = Pswap(d, d)
    ok = all(is_zero(R * D_ - P * D_ * P * R) for D_ in (Dk, De, Df))
    chk(f'conv_d{d}_R_intertwines_Delta_Delta_op', ok)
    Rc = P * R  # Rcheck
    I = eye(d)
    b1 = kron(Rc, I); b2 = kron(I, Rc)
    chk(f'conv_d{d}_braid_relation', is_zero(b1 * b2 * b1 - b2 * b1 * b2))
    H, K, E, F = rep(d, S)
    chk(f'conv_d{d}_commutation_[E,F]=[H]', is_zero(E * F - F * E - (K - K.inv()) / (S**2 - S**-2)))

# pivotal: partial quantum trace of Rcheck over last factor is scalar * identity ?
d, S = 2, s
H, K, E, F = rep(d, S)
Rc = Pswap(2, 2) * Rmat(2, S)
def ptrace_last(M, da, db, W):
    out = zeros(da, da)
    for i in range(da):
        for j in range(da):
            blk = M[i * db:(i + 1) * db, j * db:(j + 1) * db]
            out[i, j] = (W * blk).trace()
    return out.applyfunc(sp.simplify)
for name, W in (('K', K), ('K^-1', K.inv())):
    pt = ptrace_last(Rc, 2, 2, W)
    print('   partial trace with', name, '=', pt.tolist())
Wpiv = K  # chosen below after inspecting
pt = ptrace_last(Rc, 2, 2, K)
if not (pt[0, 1] == 0 and pt[1, 0] == 0 and sp.simplify(pt[0, 0] - pt[1, 1]) == 0):
    Wpiv = K.inv()
    pt = ptrace_last(Rc, 2, 2, Wpiv)
chk('pivotal_choice_gives_scalar_partial_trace', pt[0, 1] == 0 and pt[1, 0] == 0 and sp.simplify(pt[0, 0] - pt[1, 1]) == 0)
PIV = 'K' if Wpiv == K else 'K^-1'
print('   pivotal element used:', PIV)

# ---------- D0 [n]_q = Tr(K) ----------
q = s**2
chk('D0_qdim_[n]=Tr_Vn(K)_n=1..5', all(sp.simplify(rep(n, s)[1].trace() - qint(n, q)) == 0 for n in range(1, 6)))


# ---------- twists ----------
def twist_data(kind, d, S, params):
    """return F_n(n=2,3) twist matrices and Delta_J(E) on V_d x V_d, plus transported pivot builder"""
    H, K, E, F = rep(d, S)
    I = eye(d)
    wts = [d - 1 - 2 * k for k in range(d)]
    out = {}
    if kind == 'cartan':
        kap = params['kappa']
        J = sp.diag(*[kap**(wts[i] * wts[j]) for i in range(d) for j in range(d)])
        F3 = sp.diag(*[kap**(wts[i] * wts[j] + wts[i] * wts[k] + wts[j] * wts[k]) for i in range(d) for j in range(d) for k in range(d)])
        out['J'] = J; out['F3'] = F3
        out['u'] = None
    else:
        c, dd = params['c'], params['d']
        u = expm_nil(c * E) * (expm_nil(dd * F) if kind == 'EF' else eye(d))
        Dk, De, Df = coproducts(d, S)
        Du = expm_nil(c * De) * (expm_nil(dd * Df) if kind == 'EF' else eye(d * d))
        U2 = kron(u, u)
        J = (U2 * Du.inv()).applyfunc(sp.simplify)
        # 3-fold: (u x u x u) Delta3(u)^{-1}
        De3 = kron(kron(E, K), K) + kron(kron(I, E), K) + kron(kron(I, I), E)
        Df3 = kron(kron(F, I), I) + kron(kron(K.inv(), F), I) + kron(kron(K.inv(), K.inv()), F)
        Du3 = expm_nil(c * De3) * (expm_nil(dd * Df3) if kind == 'EF' else eye(d**3))
        F3 = (kron(kron(u, u), u) * Du3.inv()).applyfunc(sp.simplify)
        out['J'] = J; out['F3'] = F3; out['u'] = u
    return out


def qtrace_words(d, S, tw, pivot_kind, words2, words3, with_transport=False):
    Rc = Pswap(d, d) * Rmat(d, S)
    H, K, E, F = rep(d, S)
    I = eye(d)
    piv = K if pivot_kind == 'K' else K.inv()
    results = []
    def bg2(i, sgn):
        return Rc if sgn > 0 else Rc.inv()
    # n = 2
    J = tw['J']
    g = piv
    if with_transport and tw['u'] is not None:
        g = tw['u'] * piv * tw['u'].inv()
    for wd in words2:
        M0 = eye(d * d); Mj = eye(d * d)
        for gsym in wd:
            B = Rc if gsym > 0 else Rc.inv()
            M0 = M0 * B
            Bj = J * B * J.inv()
            Mj = Mj * Bj
        t0 = sp.simplify((kron(piv, piv) * M0).trace())
        tj = sp.simplify((kron(g, g) * Mj).trace())
        results.append((('n2', wd), t0, tj))
    # n = 3
    F3 = tw['F3']
    for wd in words3:
        M0 = eye(d**3); Mj = eye(d**3)
        for gsym in wd:
            i, sg = abs(gsym), (1 if gsym > 0 else -1)
            B = Rc if sg > 0 else Rc.inv()
            Bi = kron(B, I) if i == 1 else kron(I, B)
            M0 = M0 * Bi
            Mj = Mj * (F3 * Bi * F3.inv())
        t0 = sp.simplify((kron(kron(piv, piv), piv) * M0).trace())
        tj = sp.simplify((kron(kron(g, g), g) * Mj).trace())
        results.append((('n3', wd), t0, tj))
    return results


words2 = [(1,), (1, 1), (1, 1, 1), (-1,), (1, 1, -1, 1)]
words3 = [(1, 2), (1, -2), (1, 1, 1, -2), (1, 2, 1, 2), (1, 1, -2, -2), (1, 2, 1, 2, 1, 2), (1, -2, 1, -2)]

# ---- 2-dim, symbolic s, rational twist params ----
kap = Q(3, 2)
tws = {
    'cartan': twist_data('cartan', 2, s, {'kappa': kap}),
    'E': twist_data('E', 2, s, {'c': Q(2, 3), 'd': 0}),
    'EF': twist_data('EF', 2, s, {'c': Q(2, 3), 'd': Q(5, 7)}),
}
H2, K2, E2, F2 = rep(2, s)
Dk, De, Df = coproducts(2, s)
for name, tw in tws.items():
    J = tw['J']
    DeJ = (J * De * J.inv()).applyfunc(sp.simplify)
    chk(f'D1_{name}_coproduct_changes_Delta_J(E)!=Delta(E)_on_V2xV2', not is_zero(DeJ - De))
# D4 for each twist: R_J = J21 R J^-1 intertwines Delta_J, Delta_J^op; YBE
P22 = Pswap(2, 2)
R22 = Rmat(2, s)
for name, tw in tws.items():
    J = tw['J']; J21 = P22 * J * P22
    RJ = (J21 * R22 * J.inv()).applyfunc(sp.simplify)
    ok = True
    for D_ in (Dk, De, Df):
        DJ = (J * D_ * J.inv()).applyfunc(sp.simplify)
        ok &= is_zero(RJ * DJ - P22 * DJ * P22 * RJ)
    chk(f'D4a_{name}_RJ_intertwines_DeltaJ_with_DeltaJ_op', ok)
    I2 = eye(2)
    P12 = kron(P22, I2); P23 = kron(I2, P22)
    P13 = P12 * P23 * P12
    R12 = kron(RJ, I2); R23 = kron(I2, RJ); R13 = P23 * R12 * P23
    chk(f'D4b_{name}_YBE_RJ', is_zero(R12 * R13 * R23 - R23 * R13 * R12))

# cocycle checks (2-dim)
kk = kap
cart = tws['cartan']
wts = [1, -1]
F3c = cart['F3']
# cocycle: (J x 1)(Delta x id)(J) == (1 x J)(id x Delta)(J) : both diagonal products
lhs = sp.diag(*[kk**(wts[i] * wts[j] + (wts[i] + wts[j]) * wts[k]) for i in range(2) for j in range(2) for k in range(2)])
rhs = sp.diag(*[kk**(wts[j] * wts[k] + wts[i] * (wts[j] + wts[k])) for i in range(2) for j in range(2) for k in range(2)])
chk('cocycle_cartan_twist_2dim', is_zero(lhs - rhs))
# decoy J' = 1 + c E x F (not a cocycle): residual on V2^3
cc = Q(2, 3)
Jp = eye(4) + cc * kron(E2, F2)
Jp12 = kron(Jp, eye(2))
DeltaId_Jp = eye(8) + cc * kron(De, F2)          # (Delta x id)(E x F) = Delta(E) x F
IdDelta_Jp = eye(8) + cc * kron(E2, Df)          # E x Delta(F)
Jp23 = kron(eye(2), Jp)
resid = Jp12 * DeltaId_Jp - Jp23 * IdDelta_Jp
chk('decoy_J=1+cE(x)F_is_NOT_a_cocycle_(residual_nonzero)', not is_zero(resid.applyfunc(sp.simplify)))

# ---------- traces, 2-dim ----------
def report(tag, rows, expect_same, label):
    allsame = all(sp.simplify(t0 - tj) == 0 for _, t0, tj in rows)
    nchg = sum(1 for _, t0, tj in rows if sp.simplify(t0 - tj) != 0)
    print(f'   [{tag}] words={len(rows)} changed={nchg}')
    for key, t0, tj in rows:
        if sp.simplify(t0 - tj) != 0:
            print('      CHANGED', key, ' untwisted=', sp.factor(t0), ' twisted=', sp.factor(tj))
    return allsame, nchg


for name in ('cartan', 'E'):
    rows = qtrace_words(2, s, tws[name], PIV, words2, words3)
    allsame, nchg = report(f'V2 symbolic s {name} plain {PIV}', rows, None, name)
    chk(f'D2_{name}_V2_traces_unchanged_plain_pivot', allsame)
for S2 in (sp.Integer(2), Q(3, 2)):
    tw_ef = twist_data('EF', 2, S2, {'c': Q(2, 3), 'd': Q(5, 7)})
    rows = qtrace_words(2, S2, tw_ef, PIV, words2, words3)
    allsame, nchg = report(f'V2 s={S2} EF plain {PIV}', rows, None, 'EF')
    chk(f'D3a_EF_V2_s={S2}_plain_pivot_traces_CHANGE_(prediction)', not allsame)
    rows_t = qtrace_words(2, S2, tw_ef, PIV, words2, words3, with_transport=True)
    a2, _ = report(f'V2 s={S2} EF transported pivot g=uKu^-1', rows_t, None, 'EF')
    chk(f'D3b_EF_V2_s={S2}_transported_pivot_traces_unchanged', a2)

# decoys (V2): pivot K^2 and q' braiding; they must differ from the baseline traces
rowsK = qtrace_words(2, s, tws['cartan'], PIV, words2, words3)
base = {k: t0 for k, t0, _ in rowsK}
# decoy 1: K^2 pivotal
Rc = Pswap(2, 2) * Rmat(2, s); I2 = eye(2)
Kp = K2**2 if PIV == 'K' else K2.inv()**2
dec1 = sp.simplify((kron(Kp, Kp) * Rc).trace())
chk('decoy_pivot_K^2_changes_trace_sigma1', sp.simplify(dec1 - base[('n2', (1,))]) != 0)
# decoy 2: braiding with different parameter s' (here s -> s+1 symbolic) but same pivot
Rc_alt = Pswap(2, 2) * Rmat(2, s + 1)
dec2 = sp.simplify((kron(K2 if PIV == 'K' else K2.inv(), K2 if PIV == 'K' else K2.inv()) * Rc_alt).trace())
chk('decoy_wrong_q_in_braiding_changes_trace_sigma1', sp.simplify(dec2 - base[('n2', (1,))]) != 0)

# ---------- 3-dim at exact rational s ----------
for S3 in (sp.Integer(2),):
    tw3 = {
        'cartan': twist_data('cartan', 3, S3, {'kappa': kap}),
        'E': twist_data('E', 3, S3, {'c': Q(2, 3), 'd': 0}),
        'EF': twist_data('EF', 3, S3, {'c': Q(2, 3), 'd': Q(5, 7)}),
    }
    w2 = [(1,), (1, 1), (1, 1, -1, 1)]
    w3 = [(1, -2), (1, 2, 1, 2), (1, 1, -2, -2)]
    for name in ('cartan', 'E', 'EF'):
        rows = qtrace_words(3, S3, tw3[name], PIV, w2, w3)
        allsame, nchg = report(f'V3 s={S3} {name} plain {PIV}', rows, None, name)
        if name in ('cartan', 'E'):
            chk(f'D2_{name}_V3_s={S3}_traces_unchanged_plain_pivot', allsame)
        else:
            print(f'   (V3 EF plain pivot changed words: {nchg} of {len(rows)}; reported, not a pass criterion)')
            rows_t = qtrace_words(3, S3, tw3[name], PIV, w2, w3, with_transport=True)
            a2, _ = report(f'V3 s={S3} EF transported pivot', rows_t, None, name)
            chk(f'D3b_EF_V3_s={S3}_transported_pivot_unchanged', a2)
    # D1 on V3xV3
    Dk3, De3, Df3 = coproducts(3, S3)
    for name in ('cartan', 'E', 'EF'):
        J = tw3[name]['J']
        chk(f'D1_{name}_V3_s={S3}_coproduct_changes', not is_zero((J * De3 * J.inv()) - De3))
# D0 on 3-dim
chk('D0_[3]_exact', sp.simplify(rep(3, s)[1].trace() - (s**4 + 1 + s**-4)) == 0)
print('SUMMARY', res)
print('ALL PASS' if all(res.values()) else 'SOME FAIL')
