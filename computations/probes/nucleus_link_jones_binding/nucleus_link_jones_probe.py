"""Binding from the Jones/Markov trace of the nucleus link (route A).

Preregistered in PREREGISTRATION.md (committed 07d046c795 before this file ran).
Exact arithmetic throughout: python-flint fmpq, q0 = Rational(Q_50_DIGIT_STR).
The Markov trace at z_D is computed in two-row Young seminormal representations of H_n(q)
with weights y_(n-k,k) = [n-2k+1]_q / [2]_q^n (all >= 3-row shapes have weight 0 under D).
Writes nucleus-link-jones.witness.json beside this file.
"""
from __future__ import annotations

import itertools
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys
import time
from pathlib import Path

import flint
from flint import fmpq
from mpmath import mp

HERE = Path(__file__).resolve().parent
ROOT = HERE.parents[2]
sys.path.insert(0, str(ROOT / "tools" / "qou-substrate" / "python"))
from qou_substrate.constants import Q_50_DIGIT_STR  # noqa: E402
from qou_substrate.precision import fmt, set_compute_dps  # noqa: E402

WORK_DPS = 60
OUT_DPS = 30

M_E_STR = "0.51099895069"  # CODATA 2022 m_e in MeV (CAL-1; comparison scale only)


def frac_from_decimal(s: str) -> fmpq:
    s = s.strip()
    if "." in s:
        a, b = s.split(".")
        return fmpq(int(a + b), 10 ** len(b))
    return fmpq(int(s))


Q = frac_from_decimal(Q_50_DIGIT_STR)
QI = 1 / Q
H = Q - QI
ZD = Q ** 3 / (Q ** 2 + 1)
TWO_Q = Q + QI


def qint(m: int) -> fmpq:
    # [m]_q = (q^m - q^-m)/(q - q^-1)
    return (Q ** m - QI ** m) / H


# ---------------- two-row seminormal representations ----------------
def tableaux(n: int, k: int):
    """Ballot sequences: row (0 or 1) of each of 1..n, shape (n-k, k)."""
    out = []

    def rec(seq, r0, r1):
        if len(seq) == n:
            out.append(tuple(seq))
            return
        if r0 < n - k:
            rec(seq + [0], r0 + 1, r1)
        if r1 < k and r1 < r0:
            rec(seq + [1], r0, r1 + 1)

    rec([], 0, 0)
    return out


def contents(t):
    r0 = r1 = 0
    c = []
    for row in t:
        if row == 0:
            c.append(r0)
            r0 += 1
        else:
            c.append(r1 - 1)
            r1 += 1
    return c


class Rep:
    """Generator data for H_n on shape (n-k,k): sigma_i = sparse 2x2 blocks."""

    def __init__(self, n: int, k: int):
        self.n, self.k = n, k
        self.tabs = tableaux(n, k)
        self.dim = len(self.tabs)
        idx = {t: j for j, t in enumerate(self.tabs)}
        self.gens = []  # per i: list of (j, a, partner, b) meaning col j: diag a, off b to partner
        for i in range(n - 1):
            g = {}
            for j, t in enumerate(self.tabs):
                c = contents(t)
                r = c[i + 1] - c[i]
                if t[i] == t[i + 1]:  # same row
                    g[j] = (Q, None, None)
                    continue
                if abs(r) == 1:  # same column (cannot be same row here)
                    g[j] = (-QI, None, None)
                    continue
                a = H * Q ** r / (Q ** r - QI ** r)
                s = list(t)
                s[i], s[i + 1] = s[i + 1], s[i]
                jp = idx[tuple(s)]
                ap = H * QI ** r / (QI ** r - Q ** r)
                # sigma v_T = a v_T + b v_T'; choose b = 1 if t[i] == 0 (i in row 0), else b = a*ap + 1
                b = fmpq(1) if t[i] == 0 else a * ap + 1
                g[j] = (a, jp, b)
            self.gens.append(g)

    def right_mul_letter(self, M, i: int, c: fmpq, d: fmpq):
        """M <- M * (c*sigma_i + d*I); M is list of rows (lists of fmpq). Columns: v_T images.

        Convention: matrix S with S[row][col]; sigma v_col = sum_row S[row][col] v_row.
        """
        g = self.gens[i]
        dim = self.dim
        newcols = {}
        for j in range(dim):
            a, jp, b = g[j]
            # column j of (c S + d I): entries at row j: c*a + d ; at row jp: c*b
            col = [M[r][j] * (c * a + d) for r in range(dim)]
            if jp is not None:
                cb = c * b
                for r in range(dim):
                    col[r] += M[r][jp] * cb
            newcols[j] = col
        for j in range(dim):
            col = newcols[j]
            for r in range(dim):
                M[r][j] = col[r]

    def word_trace(self, word):
        dim = self.dim
        M = [[fmpq(1) if r == s else fmpq(0) for s in range(dim)] for r in range(dim)]
        for c, d, i in word:
            self.right_mul_letter(M, i, c, d)
        return sum((M[r][r] for r in range(dim)), fmpq(0))

    def dense(self, i):
        S = [[fmpq(0)] * self.dim for _ in range(self.dim)]
        for j, (a, jp, b) in self.gens[i].items():
            S[j][j] = a
            if jp is not None:
                S[jp][j] = b
        return flint.fmpq_mat(S)


REPS: dict[int, list[tuple[fmpq, Rep]]] = {}


def reps(n: int):
    if n not in REPS:
        lst = []
        for k in range(0, n // 2 + 1):
            y = qint(n - 2 * k + 1) / TWO_Q ** n
            lst.append((y, Rep(n, k)))
        REPS[n] = lst
    return REPS[n]


def markov(n: int, word) -> fmpq:
    return sum((y * R.word_trace(word) for y, R in reps(n)), fmpq(0))


# ---------------- words (verbatim from gamma_gamma_bond_is_pair_independent_probe) ----------------
ONE, ZERO = fmpq(1), fmpq(0)


def vertex(i):
    return [(ONE, ZERO, i), (ONE, -H, i + 1)]


def bond_G3(k):
    """gamma-gamma bond between nucleon k and k+1: (s_{3k+2} s_{3k+3}^-1)^3."""
    i = 3 * k + 2
    return vertex(i) * 3


def nucleon_block(kind, offset):
    g0, g1 = offset, offset + 1
    w = []
    for _ in range(3):
        w.append((ONE, ZERO, g0))
        w.append((ONE, -H, g1))
    if kind == "p":
        w += [(ONE, ZERO, g0), (ONE, -H / 2, g0), (ONE, -H / 2, g1)]
    else:
        w += [(ONE, -H / 2, g0), (ONE, -H / 2, g0), (ONE, -H, g1)]
    w += [(ONE, ZERO, g0), (ONE, ZERO, g0)]
    return w


def words(seq):
    free = []
    for k, kind in enumerate(seq):
        free += nucleon_block(kind, 3 * k)
    atom = list(free)
    for k in range(len(seq) - 1):
        atom += bond_G3(k)
    return free, atom


def to_dec(x: fmpq, digits=30) -> str:
    p, qq = int(x.p), int(x.q)
    neg = p < 0
    p = abs(p)
    ip, rem = divmod(p, qq)
    s = str(ip) + "."
    for _ in range(digits):
        rem *= 10
        d, rem = divmod(rem, qq)
        s += str(d)
    return ("-" if neg else "") + s


def mpf_q(x: fmpq):
    return mp.mpf(int(x.p)) / int(x.q)


def ln_fmpq(x: fmpq):
    # MeV output only; the exact ratio is recorded as a decimal string. The log is
    # taken in mpmath at WORK_DPS from the exact rational, never through float64.
    p, qq = int(x.p), int(x.q)
    return (mp.log(p) - mp.log(qq)) if p > 0 else mp.nan


# ---------------- controls ----------------
def controls():
    out = {}
    ok = True
    for n in range(2, 13):
        t1 = markov(n, [])
        ts = markov(n, [(ONE, ZERO, n // 2 - 1 if n > 2 else 0)])
        ok &= (t1 == 1) and (ts == ZD)
    out["C1_tr1_and_trsigma"] = ok
    c2 = True
    for n in (3, 4, 6):
        for y, R in reps(n):
            S = [R.dense(i) for i in range(n - 1)]
            I = flint.fmpq_mat(R.dim, R.dim, [fmpq(1) if r == s else 0 for r in range(R.dim) for s in range(R.dim)])
            for i in range(n - 1):
                c2 &= (S[i] * S[i] == S[i] * H + I)
                if i + 1 < n - 1:
                    c2 &= (S[i] * S[i + 1] * S[i] == S[i + 1] * S[i] * S[i + 1])
                for j in range(i + 2, n - 1):
                    c2 &= (S[i] * S[j] == S[j] * S[i])
    out["C2_hecke_braid"] = bool(c2)
    free, atom = words("pn")
    tf, ta = markov(6, free), markov(6, atom)
    mu = ta / tf
    out["C3_tr_free_pn"] = to_dec(tf)
    out["C3_mu_pn"] = to_dec(mu)
    out["C3_pass"] = to_dec(tf, 28).startswith("0.2990150171846400767021604267") and \
        to_dec(mu, 28).startswith("1.0006111914068807796135184390")
    rot = atom[5:] + atom[:5]
    out["C4_cyclic"] = markov(6, rot) == ta
    flip = [(c, d, 4 - i) for (c, d, i) in atom]
    out["C5_delta_conjugation"] = markov(6, flip) == ta
    return out


AME = {}


def ame(z, n):
    if not AME:
        data = json.loads((ROOT / "computations" / "data" / "ame2020.json").read_text())
        AME["data"] = data
    data = AME["data"]
    for r in data["entries"]:
        if r["Z"] == z and r["N"] == n:
            # exact from the decimal the data file records (no float64 division)
            return frac_from_decimal(repr(r["binding_energy_total_keV"])) / 1000
    return None


def main():
    set_compute_dps(WORK_DPS)
    t0 = time.time()
    me = frac_from_decimal(M_E_STR)
    E0 = me / (Q * (Q - 1))
    ctrl = controls()
    print("controls:", json.dumps(ctrl, indent=1, default=_mpf_strict_json_default))
    if not (ctrl["C1_tr1_and_trsigma"] and ctrl["C2_hecke_braid"] and ctrl["C3_pass"]
            and ctrl["C4_cyclic"] and ctrl["C5_delta_conjugation"]):
        print("CONTROL FAILURE: run void")
        (HERE / "nucleus-link-jones.witness.json").write_text(json.dumps({"controls": ctrl, "void": True}, indent=1, default=_mpf_strict_json_default))
        return 1
    nuclides = [(1, 1, "2H"), (1, 2, "3H"), (2, 1, "3He"), (2, 2, "4He")]
    pfac, nfac = Q / TWO_Q, QI / TWO_Q
    results = {}
    for z, n, name in nuclides:
        A = z + n
        seqs = sorted(set(itertools.permutations("p" * z + "n" * n)))
        per = []
        for s in seqs:
            free, atom = words(s)
            tf, ta = markov(3 * A, free), markov(3 * A, atom)
            entered = s[1:]
            wa = fmpq(1)
            for kind in entered:
                wa *= pfac if kind == "p" else nfac
            wb = fmpq(1)
            for kind in entered:
                wb *= nfac if kind == "p" else pfac
            per.append(("".join(s), tf, ta, wa, wb))
            print(f"  {name} {''.join(s)}: tr_free={to_dec(tf,15)} tr_atom={to_dec(ta,15)} mu={to_dec(ta/tf,15)}  t={time.time()-t0:.1f}s", flush=True)
        arms = {}
        b_ame = ame(z, n)
        for arm, wi in (("P0", None), ("P1a", 3), ("P1b", 4)):
            ws = [fmpq(1) if wi is None else row[wi] for row in per]
            num = sum((w * row[2] for w, row in zip(ws, per)), fmpq(0))
            den = sum((w * row[1] for w, row in zip(ws, per)), fmpq(0))
            ratio = num / den
            e0 = mpf_q(E0)
            B = -e0 * ln_fmpq(ratio)
            logavg = -e0 * sum(mpf_q(w) * ln_fmpq(row[2] / row[1]) for w, row in zip(ws, per)) / mpf_q(sum(ws, fmpq(0)))
            arms[arm] = {"ratio_atom_over_free": to_dec(ratio, 30), "B_MeV": fmt(B, OUT_DPS),
                         "B_logavg_MeV": fmt(logavg, OUT_DPS),
                         "B_over_AME": fmt(B / mpf_q(b_ame), OUT_DPS) if b_ame else None}
        results[name] = {"Z": z, "N": n, "AME_B_MeV": to_dec(b_ame, 7) if b_ame is not None else None,
                         "placements": [{"seq": r[0], "tr_free": to_dec(r[1]), "tr_atom": to_dec(r[2]),
                                         "mu": to_dec(r[2] / r[1])} for r in per],
                         "arms": arms}
        print(f"{name}: AME {results[name]['AME_B_MeV']}  " + "  ".join(f"{k}: B={v['B_MeV'][:10]} MeV" for k, v in arms.items()), flush=True)
    wit = {"schema": "witness/v1", "engine": "python-flint fmpq (exact)", "q0Anchor": "proton",
           "convention": "D, z = q^3/(q^2+1)", "prereg": "PREREGISTRATION.md (07d046c795)",
           "E0_MeV": to_dec(E0, 20), "controls": ctrl, "results": results,
           "elapsed_s": round(time.time() - t0, 1)}
    from witness_base import WitnessBuilder as _WB_prov  # noqa: E402  provenance (bean qou-7aum)
    _WB_prov.stamp_staleness_metadata(wit, script_path=__file__, engine=wit.get("engine") or "python")
    (HERE / "nucleus-link-jones.witness.json").write_text(json.dumps(wit, indent=1, default=_mpf_strict_json_default))
    print("done", round(time.time() - t0, 1), "s")
    return 0


if __name__ == "__main__":
    sys.exit(main())
