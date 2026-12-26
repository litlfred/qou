"""F3c L1/L2(i): knot-operator eigenphases as Kenyon angles; the slot polylog as FG's Psi.

Owner, 2026-11-30 (via the lead): "are we wokring on q-tetrahedar? can we lok at eignvlaues of knot
operatiors?". Pre-registered (posted to the owner before computing; nothing tuned):
L1  Phases of BRAID-WORD operators only (conditional wraps have real spectra: PR #10488, F8):
    V = s1 s2^-1 on (2,1) [cos theta = -(q^4-q^2+1)/(2q^2), F8 Lean]; V^3 [F2d psi = 3 phi - 2 pi];
    the nucleon words p, n and V^3 (= G) on (2,1); single-crossing letters s^+-1; the p-n letter;
    the colour-ladder transfer matrix [[[2], -1], [1, 0]].  Kenyon candidates c in
    {tan t, tan(t/2), cot t, cot(t/2)} over the phases t in (0, pi); conductances: F11b 1/r~_k and
    r~_k (p, n, G, bond.p/n/G, k <= 4), bond R values {3.0051383, 3.9140896, 5.6202037}^{+-1},
    unknot-ladder K3 rungs q^-(2m+1)/r_k (m <= 3, k <= 6). Equality would need agreement to 1e-30;
    report the closest relative distance. Prediction: refuted (real-q transfer is hyperbolic).
L2(i) f(x) = -h ln Psi_Q(x), Q = 1/q, Psi_Q(x) = prod_m (1 + Q^{2m+1} x)^-1 (Fock-Goncharov compact
    quantum dilog, erratum-corrected form -L2(-x; q), F12 CitedClusterDilog), and the shift
    E(x) = (1 + x/q) E(x/q^2) (F12 psiTrunc_shift with Q = 1/q).

Run from the repository root:
    python3 computations/probes/mtower/f3c_eigenphase_kenyon_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3b_slot_sum_variants_probe as G  # noqa: E402
import f3c_colour_characters_probe as C  # noqa: E402

mp, X, M = G.mp, G.X, G.M
q, h = X.q, X.h
f = M.tower_term_li2q
S0, S1 = C.rep21()
I2 = mp.eye(2)


def rho21(word):
    m = mp.eye(2)
    for c, d, g in word:
        m = m * (c * (S0 if g == 0 else S1) + d * I2)
    return m


def phases(m):
    ev = mp.eig(m)[0]
    return [(abs(e), mp.arg(e)) for e in ev]


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}")
    s, si = (1, 0), (1, -h)
    V = [(1, 0, 0), (1, -h, 1)]
    ops = {"V = s1 s2^-1": rho21(V), "V^3 (= G nucleon)": rho21(V * 3),
           "p": rho21(M.atom_braid_word_3A(1, 0, q=q)), "n": rho21(M.atom_braid_word_3A(0, 1, q=q)),
           "s1": rho21([(1, 0, 0)]), "s1^-1": rho21([(1, -h, 0)]),
           "ladder transfer": mp.matrix([[q + 1 / q, -1], [1, 0]])}
    cosV = -(q ** 4 - q ** 2 + 1) / (2 * q ** 2)
    angles = []
    for lab, m in ops.items():
        ph = phases(m)
        print(f"  {lab:>18}: " + "  ".join(f"|l| = {mp.nstr(a, 12)}, arg/pi = {mp.nstr(t / mp.pi, 15)}" for a, t in ph))
        for a, t in ph:
            if abs(a - 1) < mp.mpf(10) ** -50 and mp.mpf(10) ** -50 < abs(t) < mp.pi - mp.mpf(10) ** -50:
                angles.append((lab, abs(t)))
    print(f"  check cos theta_V = {mp.nstr(cosV, 20)}; from eigenvalues: "
          f"{mp.nstr(mp.cos(next(t for l, t in angles if l.startswith('V ='))), 20)}")
    print(f"  unit-modulus phases found: {[(l, mp.nstr(t / mp.pi, 12)) for l, t in angles]}")
    cands = []
    for lab, t in angles:
        for nm, c in (("tan t", mp.tan(t)), ("tan t/2", mp.tan(t / 2)), ("cot t", 1 / mp.tan(t)), ("cot t/2", 1 / mp.tan(t / 2))):
            cands.append((f"{lab}: {nm}", abs(c)))
    # conductances — parsed live from sibling f11b_derived_form_probe.out.txt
    f11_path = Path(__file__).resolve().parent / "f11b_derived_form_probe.out.txt"
    F11 = {}
    for line in f11_path.read_text(encoding="utf-8").splitlines():
        if "r~_k =" in line and ":" in line:
            label = line.split(":", 1)[0].strip()
            rhs = line.split("r~_k =", 1)[1].strip().split()
            if label in ("p", "n", "G", "bond.p", "bond.n", "bond.G"):
                F11[label] = rhs
    assert len(F11) == 6, f"Expected 6 F11b conductance rows in {f11_path}, got {sorted(F11)}"
    cond = []
    for k, vals in F11.items():
        for i, r in enumerate(vals):
            cond += [(f"F11b {k} r~_{i+1}", mp.mpf(r)), (f"F11b {k} 1/r~_{i+1}", 1 / mp.mpf(r))]
    for r in ("3.00513830639828", "3.91408959993093", "5.62020373073422"):
        cond += [(f"bond R {r[:6]}", mp.mpf(r)), (f"1/bond R {r[:6]}", 1 / mp.mpf(r))]
    qn = lambda n: (q ** n - q ** -n) / h
    for k in range(1, 7):
        for m in range(4):
            cond.append((f"K3 rung k={k} m={m}", q ** (-(2 * m + 1)) * qn(k) / qn(k + 1)))
    best = []
    for cl, c in cands:
        for dl, d in cond:
            best.append((abs(c - d) / d, cl, dl, c, d))
    best.sort(key=lambda t: t[0])
    print("  closest (relative distance, candidate, conductance):")
    for rd, cl, dl, c, d in best[:5]:
        print(f"    {mp.nstr(rd, 4)}  {cl} = {mp.nstr(c, 12)}  vs  {dl} = {mp.nstr(d, 12)}")
    print(f"  equality (to 1e-30) found: {best[0][0] < mp.mpf(10) ** -30}"
          f"  (F11b inputs carry 10 digits: any distance > 1e-8 is a genuine mismatch)")

    print("== L2(i): f = -h ln Psi_{1/q}; shift relation ==")
    Q = 1 / q
    w1 = w2 = mp.mpf(0)
    for x in (mp.mpf("0.3"), mp.mpf(1), mp.mpf("2.5")):
        lpsi = mp.mpf(0); m = 0
        while True:
            t = Q ** (2 * m + 1) * x
            lpsi -= mp.log(1 + t)
            if t < mp.mpf(10) ** -75:
                break
            m += 1
        w1 = max(w1, abs(f(x) + h * lpsi))
        E = lambda y: mp.exp(f(y) / h)
        w2 = max(w2, abs(E(x) - (1 + x / q) * E(x / q ** 2)) / E(x))
    print(f"  max |f + h ln Psi_(1/q)| = {mp.nstr(w1, 3)};  max rel |E(x) - (1 + x/q) E(x/q^2)| = {mp.nstr(w2, 3)}")


if __name__ == "__main__":
    main()
