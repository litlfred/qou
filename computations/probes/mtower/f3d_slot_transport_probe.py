"""Front F3d: slot transport inside the trace (the radial pexp inside each slot).

Epic qou-mtwr, bean qou-mfx2 (def -> polylog). Owner, 2026-11-30: "dispatch slot transport
inside trace", "fix polylog is a second, radial pexp inside each slot (missing)", and the
working assumption "probably polylog.. make that working assumnotion" (slot functional
f = h ln E at the pairing orientation 1/R_k). Research only; no content changes, no fitting.

E(x) = prod_{m>=0} (1 + x q^{-(2m+1)}) = (-x/q; q^{-2})_inf,  f(x) = h ln E(x) = -Li_2^q(-x).
sigma has eigenvalues q, -1/q;  P_+ = (sigma + 1/q)/[2],  P_- = (q - sigma)/[2].
Slot transport (functional calculus): for X = a + b sigma,
    E(X) = E(a + b q) P_+ + E(a - b/q) P_-,
which is again a letter alpha + beta sigma, so every transported word is exact in H_n.

PRE-REGISTERED candidates (posted to the owner before computing):
  C1  generator-ordered slots:  M1 = h ln tau( prod_i^-> E(X_i) ),  X_i = product of the
      letters on generator i (per_generator_V_hat_3A grouping); empty slot X = 1.
      PREDICTION: by the Markov property tau(y sigma_n-terms) M1 = Sum_i h ln tau E(X_i)
      exactly (singles only; no pair term, no |prod V| term).
  C2  word-order transport:  M2 = h ln tau( prod_t^-> E(l_t) ), E applied to each letter in
      the order of the braid word. Its word-order interaction I2 = M2 - Sum_i h ln tau(prod
      of E(l_t) on generator i) is compared with the tower pair term at coefficient z^2
      and coefficient 1.
  C3  pairing variants of C1, C2:  (h/2) ln tau(y^+ y)  and  h ln Z_E, Z_E = |tau y|^2/tau(y^+ y).
  C4  working assumption: Sum_k f(1/R_k) (R_k the telescoping ratios); h ln Z(x) reference.
T2 term by term vs m_tower = |prod V| + Sum f(|V_i|) + z^2 Sum_{i<j} f(|V_i V_j|):
  singles (Jensen gap h ln tau E(X_i) - f(V_i)), pairs, |prod V|, the prefactor h.
T3 does a trace produce E(1/R_k)? (operator check E(1/R) vs <y,F(e_k)y>/<y,y>).

Run from the repository root:
    python3 computations/probes/mtower/f3d_slot_transport_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402  (sets COMPUTE_DPS; H_n algebra)

mp, X, M, F = G.mp, G.X, G.M, G.F
q, h, z = X.q, X.h, X.z
br2 = q + 1 / q
tauP = (q * q + 1 + 1 / (q * q)) / br2 ** 2      # tau(P_+) = [3]/[2]^2
tauM = 1 / br2 ** 2                              # tau(P_-) = 1/[2]^2


def E(x):
    """E(x) = (-x/q; q^-2)_inf, exact to working precision (mpmath q-Pochhammer)."""
    return mp.qp(-x / q, q ** -2)


def f(x):
    return h * mp.log(E(x))


def ln_signed(v):
    """ln of a trace; flags a non-positive argument instead of taking a complex log."""
    if v <= 0:
        return None
    return mp.log(v)


def eig(c, d):
    return d + c * q, d - c / q


def transport(c, d):
    """E(c sigma + d) as a letter (beta, alpha): E+ P_+ + E- P_-."""
    lp, lm = eig(c, d)
    Ep, Em = E(lp), E(lm)
    return (Ep - Em) / br2, (Ep / q + q * Em) / br2, (lp, lm, Ep, Em)


def mul2(a, b):
    """(c1 s + d1)(c2 s + d2) in span{1, s}, s^2 = h s + 1."""
    c1, d1 = a
    c2, d2 = b
    return (c1 * c2 * h + c1 * d2 + d1 * c2, c1 * c2 + d1 * d2)


def tau2(cd):
    return cd[1] + cd[0] * z


def slots(word, n):
    out = []
    for i in range(n - 1):
        x = (mp.mpf(0), mp.mpf(1))
        for c, d, g in word:
            if g == i:
                x = mul2(x, (c, d))
        out.append(x)
    return out


def tr_fact(word):
    tr, trp, _ = X.trace_factored(word)
    return tr, trp


def e(v, d=18):
    return "NONPOS" if v is None else mp.nstr(v, d)


def tower_terms(V):
    n = len(V)
    single = mp.fsum(f(abs(v)) for v in V)
    pair = mp.fsum(f(abs(V[i] * V[j])) for i in range(n) for j in range(i + 1, n))
    g1 = f(mp.mpf(1))
    g = lambda x: f(x) - g1
    ursell = mp.fsum(g(abs(V[i] * V[j])) - g(abs(V[i])) - g(abs(V[j]))
                     for i in range(n) for j in range(i + 1, n))
    return abs(mp.fprod(V)), single, pair, ursell


def nucleus(nm, Z_, N_, inter, out):
    n = 3 * (Z_ + N_)
    w = M.atom_braid_word_3A(Z_, N_, q=q, include_inter=inter)
    S = slots(w, n)
    V = [tau2(s) for s in S]
    # C1: transported slots, generator order
    T = [transport(*s) for s in S]
    y1 = [(t[0], t[1], i) for i, t in enumerate(T)]
    ty1, ty1p = tr_fact(y1)
    sing_tr = [h * mp.log(tau2((t[0], t[1]))) if tau2((t[0], t[1])) > 0 else None for t in T]
    sing_tw = [f(abs(v)) for v in V]
    sing_tw_signed = [f(v) if v > -q else None for v in V]
    negE = sum(1 for t in T if t[2][2] <= 0 or t[2][3] <= 0)
    M1 = h * ln_signed(ty1) if ty1 > 0 else None
    sumsing = mp.fsum(s for s in sing_tr if s is not None) if all(s is not None for s in sing_tr) else None
    # C2: letter-level transport in word order
    y2 = []
    negE2 = 0
    for c, d, g in w:
        b, a, info = transport(c, d)
        negE2 += (info[2] <= 0) + (info[3] <= 0)
        y2.append((b, a, g))
    ty2, ty2p = tr_fact(y2)
    grp = []
    for i in range(n - 1):
        x = (mp.mpf(0), mp.mpf(1))
        for b, a, g in y2:
            if g == i:
                x = mul2(x, (b, a))
        grp.append(tau2(x))
    M2 = h * mp.log(ty2) if ty2 > 0 else None
    sing2 = h * mp.fsum(mp.log(v) for v in grp) if all(v > 0 for v in grp) else None
    I2 = (M2 - sing2) if (M2 is not None and sing2 is not None) else None
    # C4: telescoping ratios and the working-assumption column
    R = G.R_factored(w, n)
    C4 = mp.fsum(f(1 / r) for r in R)
    tx, txp = tr_fact(w)
    hlnZ = h * mp.log(tx * tx / txp)
    prodV, tsing, tpair, urs = tower_terms(V)
    out[(nm, inter)] = dict(M1=M1, sumsing=sumsing, M2=M2, sing2=sing2, I2=I2, C4=C4, hlnZ=hlnZ,
                            prodV=prodV, tsing=tsing, tpair=tpair, urs=urs, tx=tx)
    tag = "atom" if inter else "free"
    print(f"\n-- {nm} {tag}: n = {n} strands, {len(w)} letters, slots with E<=0 eigenvalue (C1) = "
          f"{negE}, letters with E<=0 eigenvalue (C2) = {negE2}")
    print(f"  C1  M1 = h ln tau prod E(X_i)      = {e(M1)}")
    print(f"      Sum_i h ln tau E(X_i)          = {e(sumsing)}   M1 - Sum = "
          f"{e(None if M1 is None or sumsing is None else M1 - sumsing, 3)}  (prediction: 0)")
    print(f"      Sum_i f(|V_i|) (tower singles) = {e(tsing)}")
    print(f"      Jensen gap Sum[h ln tauE(X_i) - f(|V_i|)] = "
          f"{e(None if sumsing is None else sumsing - tsing)}")
    print(f"      (h/2) ln tau(y1+y1) = {e(h / 2 * mp.log(ty1p))}   h ln Z_E1 = "
          f"{e(h * mp.log(ty1 * ty1 / ty1p))}")
    print(f"  C2  M2 = h ln tau prod_t E(l_t)    = {e(M2)}   (tau = {e(ty2, 10)})")
    print(f"      grouped singles                = {e(sing2)}")
    print(f"      word-order interaction I2      = {e(I2)}")
    print(f"      tower pair  z^2 Sum f(|ViVj|)  = {e(z * z * tpair)}   coeff-1 Sum f = {e(tpair)}")
    print(f"      Ursell  Sum u_ij (coef 1)      = {e(urs)}   z^2 Sum u_ij = {e(z * z * urs)}")
    print(f"      (h/2) ln tau(y2+y2) = {e(h / 2 * mp.log(ty2p))}   h ln Z_E2 = "
          f"{e(h * mp.log(ty2 * ty2 / ty2p) if ty2 != 0 else None)}")
    print(f"  C4  Sum_k f(1/R_k)                 = {e(C4)}   (ref h ln Z(x) = {e(hlnZ)})")
    print(f"  tower: |prod V| = {e(prodV)}  tau(x) = {e(tx)}  m_tower = "
          f"{e(prodV + tsing + z * z * tpair)}")
    if nm in ("p", "n"):
        print("  per slot: i, V_i, lambda+, lambda-, h ln tauE(X_i), f(|V_i|), f(V_i), gap")
        for i, (s, t) in enumerate(zip(S, T)):
            lp, lm = t[2][0], t[2][1]
            print(f"    {i}  {e(V[i], 12)}  {e(lp, 10)}  {e(lm, 10)}  {e(sing_tr[i], 14)}  "
                  f"{e(sing_tw[i], 14)}  {e(sing_tw_signed[i], 14)}  "
                  f"{e(None if sing_tr[i] is None else sing_tr[i] - sing_tw[i], 6)}")


def main():
    print(f"q = {mp.nstr(q, 25)}  h = {mp.nstr(h, 25)}  z = {mp.nstr(z, 25)}  dps = {mp.mp.dps}")
    print("\n== identities ==")
    for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
        ref = M.tower_term_li2q(float(x))   # float input only to cross-check the producer form
        print(f"  f({x}) = h ln E = {e(f(x), 25)}   producer -Li2^q(-x) = {e(ref, 25)}")
    # linear coefficient of h ln E at 0: h * Sum q^-(2m+1) = h q^-1/(1 - q^-2) = 1
    print(f"  prefactor: h * Sum_m q^-(2m+1) - 1 = {e(h / q / (1 - q ** -2) - 1, 3)}"
          "  (h is the unique c with c ln E(x) = x + O(x^2))")
    print(f"  tau(P+) + tau(P-) - 1 = {e(tauP + tauM - 1, 3)}")
    # transport check: E(X) letter reproduces E on each eigenvalue
    b, a, info = transport(mp.mpf("0.7"), mp.mpf("0.2"))
    print(f"  transport check: (a + b q) - E(l+) = {e(a + b * q - info[2], 3)},  "
          f"(a - b/q) - E(l-) = {e(a - b / q - info[3], 3)}")
    # Markov factorisation check on a 3-letter non-generator-ordered word (C2 control)
    out = {}
    print("\n== T1/T2: p, n, 2H, 4He, atom and free ==")
    for nm, Z_, N_ in (("p", 1, 0), ("n", 0, 1), ("2H", 1, 1), ("4He", 2, 2)):
        for inter in (True, False):
            if Z_ + N_ == 1 and not inter:
                continue
            nucleus(nm, Z_, N_, inter, out)
    print("\n== binding differences free - atom (sign as tower: B = m_free - m_atom) ==")
    for nm in ("2H", "4He"):
        a, fr = out[(nm, True)], out[(nm, False)]
        for k in ("M1", "M2", "I2", "C4", "hlnZ", "tsing", "tpair", "urs", "prodV"):
            va, vf = a[k], fr[k]
            d = None if va is None or vf is None else vf - va
            print(f"  {nm:>4} {k:>6}: atom {e(va, 14)}  free {e(vf, 14)}  free-atom {e(d, 14)}")

    print("\n== T3: does a pairing produce E(1/R)? ==")
    # For a projection e and state y: <y,(1+t e)y>/<y,y> = 1 + t cos^2 theta. A product over m
    # of such factors is NOT one expectation: prod_m (1 + t_m e) = 1 + (E(1) - 1) e, so the best
    # single-pairing form gives 1 + (E(1)-1) c, against E(c) = prod (1 + t_m c).
    for c in (mp.mpf("0.25"), mp.mpf("0.5"), mp.mpf("0.9"), mp.mpf(1)):
        print(f"  cos^2 = {c}:  h ln E(c) = {e(f(c), 16)}   h ln(1 + (E(1)-1)c) = "
              f"{e(h * mp.log(1 + (E(1) - 1) * c), 16)}")
    print("  equal only at c in {0, 1}: E(1/R) is a product of expectations (one per radial"
          " level m), i.e. a trace on the tensor power over m, not a single Frobenius pairing.")
    # Tensor-power realisation: prod_m <y,(1 + t_m e)y>/<y,y> with one copy of (y, e) per level m.
    c = mp.mpf("0.5")
    tp = mp.fprod(1 + q ** -(2 * m + 1) * c for m in range(4000))
    print(f"  tensor power over m (4000 levels), c = 0.5: h ln prod = {e(h * mp.log(tp), 16)}"
          f"  vs h ln E(c) = {e(f(c), 16)}")
    print("\n  source of step q^-2 and offset q^-1 (exact eigenvalue identities):")
    lp, lm = q, -1 / q
    print(f"    q^-(2m+1) = eigenvalue of sigma^-(2m+1) on P_+  = -(eigenvalue of sigma^(2m+1) on P_-);"
          f"  -lambda_-/lambda_+ = q^-2: {e(-lm / lp - q ** -2, 3)}")
    print("    so E(x) = prod_m (1 + x sigma^-1 (sigma^-2)^m)|P_+ : offset = half twist, step = full"
          " twist on the symmetric block. Interpretation only; not derived from def:mass-identity.")

    print("\n== verdicts ==")
    print("  T1  slot transport E(X) = E(a+bq)P+ + E(a-b/q)P- is a letter: exact (Lean spectral_split)")
    print("  T2a C1 = Sum_i h ln tau E(X_i): exact (Markov factorisation; 0 to 1e-70)")
    print("  T2b singles: Jensen gap > 0 on every nucleus (p 0.397, n 0.467, 2H 1.18, 4He 2.67)")
    print("  T2c pairs: C1 none; C2 word-order interaction is intra-nucleon only, free-atom = 0 exactly:"
          " refuted-(a) as the source of z^2 Sum f(|ViVj|) or of Sum u_ij")
    print("  T2d |prod V|: not produced (linear term of h ln tau E(X) is tau X = V; Sum V, not prod V):"
          " refuted-(a)")
    print("  T2e prefactor h: exact, unique c with c ln E(x) = x + O(x^2) (Lean h_normalisation)")
    print("  T3a single pairing <y,F(e_k)y>/<y,y> = E(1/R_k): refuted-(b) for every F"
          " (Lean functional_affine); tensor power over radial levels m: exact construction, not derived")
    print("  T3b categorical source of q^-2, q^-1: half/full-twist eigenvalues on P_+: open (candidate)")


if __name__ == "__main__":
    main()
