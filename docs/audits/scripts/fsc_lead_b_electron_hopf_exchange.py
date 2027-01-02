#!/usr/bin/env python3
"""
Lead B: Direct Derivation from the Electron Word e^- = s0 s1 s0 in B_3,
Hopf-Link Closure, and Exact Multi-Strand Exchange in H_3(q), H_4(q), and H_6(q).

Pre-registered in docs/audits/2027-01-02-fsc-all-leads-preregistration.md (commit a84486fb34a).
All algebra is 100% exact over Q(q) using sympy DomainMatrix over QQ.frac_field(q)
(zero expression swell, exact GCD reduction at every multiplication) and exact
Ocneanu-Markov trace weights! Evaluations at the rational q_0 cut use exact
fractions.Fraction arithmetic over Q (zero floating-point / zero mpmath).
"""

from fractions import Fraction
import sympy as sp
from sympy import Symbol, Rational, factor, simplify, cancel, limit, S
from sympy.polys.matrices import DomainMatrix

q = Symbol('q', positive=True)
K = sp.QQ.frac_field(q)
qk = K(q)
hk = qk - K.one / qk
z_D_k = qk**3 / (qk**2 + K.one)

h = q - 1/q
z_D = q**3 / (q**2 + 1)
q0_rat = Rational(Fraction('1.10997858275138080759166909563814828947692623747751011495763699848224'))

def qint_sym(n):
    if n == 0:
        return S.Zero
    if n < 0:
        return -qint_sym(-n)
    return cancel((q**n - q**(-n)) / (q - q**(-1)))

def qint_k(n):
    if n == 0:
        return K.zero
    if n < 0:
        return -qint_k(-n)
    return (qk**n - qk**(-n)) / (qk - qk**(-1))

def to_sym(x):
    return K.to_sympy(x)

def eval_q0(expr):
    return Rational(expr.subs(q, q0_rat))

def fmt_rat(r, digits=12):
    return str(r.evalf(digits))

def dm_eye(n):
    return DomainMatrix.eye(n, K)

def dm_trace(M):
    s = K.zero
    for i in range(M.shape[0]):
        s = s + M[i, i].element
    return s

# ============================================================================
# Young's Seminormal Form for H_n(q) over DomainMatrix(QQ(q))
# ============================================================================
def partitions(n, max_val=None):
    if max_val is None:
        max_val = n
    if n == 0:
        yield ()
        return
    for first in range(min(n, max_val), 0, -1):
        for rest in partitions(n - first, first):
            yield (first,) + rest

def standard_tableaux(lam):
    n = sum(lam)
    rows = len(lam)
    res = []
    row_lens = [0] * rows
    pos = [None] * n

    def backtrack(k):
        if k == n:
            res.append(tuple(pos))
            return
        for r in range(rows):
            c = row_lens[r]
            if c < lam[r] and (r == 0 or c < row_lens[r - 1]):
                row_lens[r] += 1
                pos[k] = (r, c)
                backtrack(k + 1)
                row_lens[r] -= 1

    backtrack(0)
    return res

def seminormal_generators(lam):
    n = sum(lam)
    tabs = standard_tableaux(lam)
    dim = len(tabs)
    tab_idx = {t: idx for idx, t in enumerate(tabs)}
    mats = []
    for i in range(n - 1):
        rows_dict = {}
        for idx, t in enumerate(tabs):
            r1, c1 = t[i]
            r2, c2 = t[i + 1]
            d = (c2 - r2) - (c1 - r1)
            a_d = (qk**d) / qint_k(d)
            rows_dict.setdefault(idx, {})[idx] = a_d
            if abs(d) > 1:
                t_list = list(t)
                t_list[i], t_list[i + 1] = t_list[i + 1], t_list[i]
                jdx = tab_idx[tuple(t_list)]
                if d > 0:
                    rows_dict.setdefault(jdx, {})[idx] = K.one
                else:
                    ad = abs(d)
                    rows_dict.setdefault(jdx, {})[idx] = (qint_k(ad - 1) * qint_k(ad + 1)) / (qint_k(ad)**2)
        mats.append(DomainMatrix(rows_dict, (dim, dim), K))
    return mats

def verify_hecke(mats, lam):
    dim = mats[0].shape[0]
    I = dm_eye(dim)
    Z = DomainMatrix({}, (dim, dim), K)
    for i, S_i in enumerate(mats):
        assert (S_i * S_i - S_i * hk - I) == Z, f"Quad failed for {lam}, i={i}"
    for i in range(len(mats) - 1):
        assert (mats[i] * mats[i+1] * mats[i] - mats[i+1] * mats[i] * mats[i+1]) == Z, f"Braid failed for {lam}, i={i}"
    for i in range(len(mats)):
        for j in range(i + 2, len(mats)):
            assert (mats[i] * mats[j] - mats[j] * mats[i]) == Z, f"Far comm failed for {lam}, i={i}, j={j}"

def schur_dim_sl2_k(lam):
    if len(lam) > 2:
        return K.zero
    l1 = lam[0]
    l2 = lam[1] if len(lam) == 2 else 0
    return qint_k(l1 - l2 + 1)

def convD_markov_weight_k(lam, n):
    return schur_dim_sl2_k(lam) / (qint_k(2)**n)

def tr_M_from_reps(reps_dict, n, word_fn):
    total = K.zero
    for lam, mats in reps_dict.items():
        w = convD_markov_weight_k(lam, n)
        if w != K.zero:
            M = word_fn(mats)
            total = total + w * dm_trace(M)
    return to_sym(total)

def inv_gen(S_i):
    return S_i - dm_eye(S_i.shape[0]) * hk

# ============================================================================
# Verify H_3(q) and compute Lead B1
# ============================================================================
print("=" * 78)
print("VERIFICATION & LEAD B1: ELECTRON WORD e^- = s0 s1 s0 & PHOTON IN H_3(q)")
print("=" * 78)

H3_reps = {lam: seminormal_generators(lam) for lam in partitions(3)}
for lam, mats in H3_reps.items():
    verify_hecke(mats, lam)

assert simplify(tr_M_from_reps(H3_reps, 3, lambda m: dm_eye(m[0].shape[0])) - 1) == 0
assert simplify(tr_M_from_reps(H3_reps, 3, lambda m: m[0]) - z_D) == 0
assert simplify(tr_M_from_reps(H3_reps, 3, lambda m: m[0]*m[1]) - z_D**2) == 0
assert simplify(tr_M_from_reps(H3_reps, 3, lambda m: m[0]*m[1]*m[0]) - (h*z_D**2 + z_D)) == 0
print("  H_3(q) DomainMatrix reps + Convention D trace verified against Lead A: EXACT PASS!")

def e_word(m):
    return m[0] * m[1] * m[0]

def e_inv_word(m):
    return inv_gen(m[0]) * inv_gen(m[1]) * inv_gen(m[0])

tr_e = factor(tr_M_from_reps(H3_reps, 3, e_word))
tr_e_inv = factor(tr_M_from_reps(H3_reps, 3, e_inv_word))
print(f"  tr_M(e^-)       = {tr_e}   (q->1: {limit(tr_e, q, 1)})")
print(f"  tr_M((e^-)^-1)  = {tr_e_inv}   (q->1: {limit(tr_e_inv, q, 1)})")

for wname, wfn in [
    ("s0", lambda m: m[0]),
    ("s1", lambda m: m[1]),
    ("V = s0 s1^-1", lambda m: m[0] * inv_gen(m[1])),
    ("s0 + s1", lambda m: m[0] + m[1]),
    ("s0 - s1", lambda m: m[0] - m[1]),
    ("e^-", e_word),
]:
    num = factor(tr_M_from_reps(H3_reps, 3, lambda m, wf=wfn: e_word(m) * wf(m)))
    rat = factor(num / tr_e)
    conn = factor(tr_M_from_reps(H3_reps, 3, lambda m, wf=wfn: e_word(m)*wf(m)*e_word(m)*wf(m)) - num**2)
    print(f"  w = {wname:12s}: tr(e w)/tr(e) = {rat} (q->1: {limit(rat, q, 1)})")
    print(f"                    conn tr(e w e w) - tr(e w)^2 = {conn} (q->1: {limit(conn, q, 1)})")

print("\n  Compton / Conjugated overlaps tr_M(e^- w1 (e^-)^-1 w2) - tr_M(w1 w2):")
W_fns = [("s0", lambda m: m[0]), ("s1", lambda m: m[1]), ("V", lambda m: m[0]*inv_gen(m[1]))]
for n1, f1 in W_fns:
    for n2, f2 in W_fns:
        c_val = tr_M_from_reps(H3_reps, 3, lambda m, a=f1, b=f2: e_word(m)*a(m)*e_inv_word(m)*b(m))
        p_val = tr_M_from_reps(H3_reps, 3, lambda m, a=f1, b=f2: a(m)*b(m))
        diff = factor(c_val - p_val)
        if diff != 0:
            print(f"    ({n1}, {n2}): diff = {diff}  (q->1: {limit(diff, q, 1)})")

# ============================================================================
# LEAD B2: TWO-ELECTRON BRAIDED EXCHANGE IN H_6(q) (ALL EXACT OVER Q(q))
# ============================================================================
print("\n" + "=" * 78)
print("LEAD B2: TWO-ELECTRON BRAIDED EXCHANGE IN H_6(q) (EXACT OVER Q(q))")
print("=" * 78)

two_row_6 = [(6,), (5, 1), (4, 2), (3, 3)]
H6_reps = {}
for lam in two_row_6:
    mats = seminormal_generators(lam)
    verify_hecke(mats, lam)
    H6_reps[lam] = mats
    print(f"  Verified H_6(q) irrep {lam}: dim = {mats[0].shape[0]}, q-dim = {factor(to_sym(schur_dim_sl2_k(lam)))}")

assert tr_M_from_reps(H6_reps, 6, lambda m: dm_eye(m[0].shape[0])) == 1
def eA_6(m):
    return m[0] * m[1] * m[0]
def eB_6(m):
    return m[3] * m[4] * m[3]
def C33(m):
    return (m[2] * m[1] * m[0]) * (m[3] * m[2] * m[1]) * (m[4] * m[3] * m[2])

tr_eA_eB = factor(tr_M_from_reps(H6_reps, 6, lambda m: eA_6(m) * eB_6(m)))
assert simplify(tr_eA_eB - tr_e**2) == 0
print(f"  Verified unlinked factorization tr_M(e_A e_B) == tr_M(e^-)^2 = {tr_eA_eB}")

# Reidemeister-I framing factor: z_D * [2]_q = q^2, (z_D - h) * [2]_q = q^{-2}
assert simplify(z_D * qint_sym(2) - q**2) == 0
assert simplify((z_D - h) * qint_sym(2) - q**(-2)) == 0

exchanges = [
    ("M_1 = s2^2 (single-strand double-crossing, W=+2)", lambda m: m[2] * m[2], 2),
    ("M_1^- = s2^-2 (negative single-strand, W=-2)", lambda m: inv_gen(m[2]) * inv_gen(m[2]), -2),
    ("M_Hopf = C_{3,3}^2 (full 3-strand Hopf link, W=+18)", lambda m: C33(m) * C33(m), 18),
    ("M_seam_s2 = s2 (seam strand, W=+1)", lambda m: m[2], 1),
    ("M_seam_V = s2 s3^-1 (seam photon vertex, W=0)", lambda m: m[2] * inv_gen(m[3]), 0),
]

eps = Symbol('eps', positive=True)
for label, mfn, writhe in exchanges:
    raw_tr = factor(tr_M_from_reps(H6_reps, 6, lambda m, mf=mfn: eA_6(m) * eB_6(m) * mf(m)))
    ratio = factor(raw_tr / tr_eA_eB)
    framed = factor(ratio * q**(-2 * writhe))
    diff1 = factor(framed - 1)
    lim_r = limit(ratio, q, 1)
    lim_f = limit(framed, q, 1)
    r_q0 = eval_q0(ratio)
    f_q0 = eval_q0(framed)
    ser = sp.series(diff1.subs(q, 1 + eps), eps, 0, 4).removeO()
    print(f"\n  [{label}]")
    print(f"    Raw ratio A(q)          = {ratio}")
    print(f"    Framed ratio q^(-2W)A   = {framed}")
    print(f"    Framed - 1              = {diff1}")
    print(f"    Limits q->1: raw = {lim_r}, framed = {lim_f}")
    print(f"    (Framed - 1) at q=1+eps = {ser}")
    print(f"    At q_0 (exact Q): raw = {fmt_rat(r_q0, 12)}, framed = {fmt_rat(f_q0, 12)}")
    if f_q0 != 1:
        print(f"                      1/(framed - 1) = {fmt_rat(1/(f_q0 - 1), 12)}, 1/framed = {fmt_rat(1/f_q0, 12)}")

# ============================================================================
# LEAD B3: BACKUP TREFOIL EXCHANGE IN H_4(q) & U_q(sl_2) RIBBON S-MATRIX
# ============================================================================
print("\n" + "=" * 78)
print("LEAD B3: BACKUP TREFOIL EXCHANGE IN H_4(q) & RIBBON HOPF-LINK S-MATRIX")
print("=" * 78)

two_row_4 = [(4,), (3, 1), (2, 2)]
H4_reps = {lam: seminormal_generators(lam) for lam in two_row_4}
for lam, mats in H4_reps.items():
    verify_hecke(mats, lam)

tr_tref = factor(tr_M_from_reps(H4_reps, 4, lambda m: m[0]*m[0]*m[0]))
tr_tref2 = factor(tr_M_from_reps(H4_reps, 4, lambda m: (m[0]*m[0]*m[0]) * (m[2]*m[2]*m[2])))
assert simplify(tr_tref2 - tr_tref**2) == 0
print(f"  tr_M(trefoil = s0^3) = {tr_tref}  (q->1: {limit(tr_tref, q, 1)})")

def C22(m):
    return (m[1] * m[0]) * (m[2] * m[1])

for label, mfn, writhe in [
    ("Trefoil single-strand s1^2 (W=+2)", lambda m: m[1] * m[1], 2),
    ("Trefoil full Hopf C_{2,2}^2 (W=+8)", lambda m: C22(m) * C22(m), 8),
]:
    raw_tr = factor(tr_M_from_reps(H4_reps, 4, lambda m, mf=mfn: (m[0]*m[0]*m[0]) * (m[2]*m[2]*m[2]) * mf(m)))
    ratio = factor(raw_tr / tr_tref2)
    framed = factor(ratio * q**(-2 * writhe))
    diff1 = factor(framed - 1)
    ser = sp.series(diff1.subs(q, 1 + eps), eps, 0, 4).removeO()
    f_q0 = eval_q0(framed)
    print(f"\n  [{label}]")
    print(f"    Raw ratio A(q)          = {ratio}")
    print(f"    Framed ratio q^(-2W)A   = {framed}")
    print(f"    Framed - 1              = {diff1}")
    print(f"    (Framed - 1) at q=1+eps = {ser}")
    print(f"    At q_0 (exact Q): framed = {fmt_rat(f_q0, 12)}, 1/(framed-1) = {fmt_rat(1/(f_q0-1), 12)}")

print("\n  U_q(sl_2) Ribbon Hopf-Link S-matrix ratios S_{j1,j2} / (S_{0,j1} S_{0,j2}) = [d1 d2]_q / ([d1]_q [d2]_q):")
for d1, d2 in [(2, 2), (2, 4), (4, 4)]:
    s_rat = factor(qint_sym(d1 * d2) / (qint_sym(d1) * qint_sym(d2)))
    s_diff = factor(s_rat - 1)
    ser = sp.series(s_diff.subs(q, 1 + eps), eps, 0, 4).removeO()
    val = eval_q0(s_rat)
    print(f"    (d1={d1}, d2={d2}): S_norm = {s_rat}")
    print(f"              S_norm - 1 = {s_diff}  (~ {ser})")
    print(f"              at q_0: S_norm = {fmt_rat(val, 12)}, 1/(S_norm - 1) = {fmt_rat(1/(val-1), 12)}")
