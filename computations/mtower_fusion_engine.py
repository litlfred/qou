"""Coloured Reshetikhin-Turaev traces J_k of Hecke words in the fusion (path) basis.

Front F7 (epic qou-mfx2), 2026-11-30: the derived colour-fidelity mass tower needs the coloured traces
J_k(W) and J_k(W^dag W) up to high colour k. The F6b engine (computations/probes/mtower/f6b_colour_tower_probe.py,
used by F2c/F10h/F11b) traces rho_k(W) on all of V_k^(x)n, so its cost grows like (k+1)^(2n); at n = 4 it stops near
k = 4. This engine computes the same invariant on the multiplicity spaces of V_k^(x)n:

    QT_k(T) = Sum_J [J+1] tr_{M_J}(rho(T)),     M_J = paths (k, j_2, ..., j_n = J), j_(i+1) in j_i (x) k,

with sigma_0 diagonal (eigenvalue lambda(j_2) of the braiding on the channel j_2 of V_k (x) V_k), and sigma_g (g >= 1)
acting on the label j_(g+1) through the orthogonal q-6j recoupling matrix U:
    sigma_g = U diag(lambda(c)) U^T,
    U[e, c] = (-1)^((a + 2k + J)/2) sqrt([e+1][c+1]) {a k e; k J c}_q,   a = j_g, J = j_(g+2),
with the quantum Racah formula. All labels are doubled spins (j = 2s). lambda(c) = (-1)^((2k-c)/2) q^(c(c+2)/4)
up to one scalar, which cancels in the unframed invariant (the framing scalars A, B below are computed from the same
lambda, exactly as F6b's framing(k)).

The unframed invariant is assembled as in F6b (J = a^n b^(Sum sg) W_k on lifted words):
    J_k(W) = A^n tr( Prod_letters (alpha B rho(sigma_g) + beta B^-1 rho(sigma_g^-1)) ),
    Hecke letter s_g + d = alpha sigma_g + beta sigma_g^-1, beta = -d/h, alpha = 1 - beta,
    kp = QT(sigma_0; n=2)/QT(1; n=1), km = QT(sigma_0^-1; 2)/QT(1; 1), A = 1/sqrt(kp km), B = sqrt(km/kp).

Arithmetic: python-flint arb balls at ctx.prec bits (no float64); every returned value carries its error radius.
The engine is cross-checked against F6b at k = 1, 2, 3 by computations/mtower_colour_fidelity.py.
"""
import os
from functools import lru_cache

from flint import arb, arb_mat, ctx

ctx.prec = 360          # ~108 decimal digits; results are converted to mpmath at COMPUTE_DPS

_Q = None


def set_q(q_decimal: str):
    """Set q from a decimal string (the 50+ digit proton pin, loaded by the caller)."""
    global _Q
    _Q = arb(q_decimal)
    qint.cache_clear(); qfact.cache_clear(); sixj.cache_clear(); lam.cache_clear()
    _ops.cache_clear(); _local.cache_clear(); _sparse_pair.cache_clear(); _paths.cache_clear(); framing.cache_clear()


def Q():
    return _Q


@lru_cache(maxsize=None)
def qint(m: int):
    """[m] = (q^m - q^-m)/(q - q^-1)."""
    q = _Q
    return (q ** m - q ** (-m)) / (q - 1 / q)


@lru_cache(maxsize=None)
def qfact(m: int):
    out = arb(1)
    for i in range(1, m + 1):
        out *= qint(i)
    return out


def _tri(a, b, c):
    return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b


def _delta(a, b, c):
    return (qfact((a + b - c) // 2) * qfact((a - b + c) // 2) * qfact((-a + b + c) // 2)
            / qfact((a + b + c) // 2 + 1)).sqrt()


@lru_cache(maxsize=None)
def sixj(j1, j2, j3, j4, j5, j6):
    """Quantum 6j symbol {j1 j2 j3; j4 j5 j6}_q, doubled labels (Racah formula with q-factorials)."""
    if not (_tri(j1, j2, j3) and _tri(j1, j5, j6) and _tri(j4, j2, j6) and _tri(j4, j5, j3)):
        return arb(0)
    a1 = (j1 + j2 + j3) // 2; a2 = (j1 + j5 + j6) // 2; a3 = (j4 + j2 + j6) // 2; a4 = (j4 + j5 + j3) // 2
    b1 = (j1 + j2 + j4 + j5) // 2; b2 = (j2 + j3 + j5 + j6) // 2; b3 = (j3 + j1 + j6 + j4) // 2
    s = arb(0)
    for t in range(max(a1, a2, a3, a4), min(b1, b2, b3) + 1):
        term = qfact(t + 1) / (qfact(t - a1) * qfact(t - a2) * qfact(t - a3) * qfact(t - a4)
                               * qfact(b1 - t) * qfact(b2 - t) * qfact(b3 - t))
        s += -term if t % 2 else term
    return _delta(j1, j2, j3) * _delta(j1, j5, j6) * _delta(j4, j2, j6) * _delta(j4, j5, j3) * s


@lru_cache(maxsize=None)
def lam(k: int, c: int, sign: int):
    """Braiding eigenvalue on the channel c of V_k (x) V_k, up to a k-dependent scalar; sign = -1 inverts."""
    v = _Q ** (arb(c * (c + 2)) / 4)
    if ((2 * k - c) // 2) % 2:
        v = -v
    return v if sign == 1 else 1 / v


@lru_cache(maxsize=None)
def _paths(k: int, n: int):
    """Paths (j_1 = k, ..., j_n) grouped by the final label J: {J: [path, ...]}."""
    ps = [(k,)]
    for _ in range(n - 1):
        ps = [p + (j,) for p in ps for j in range(abs(p[-1] - k), p[-1] + k + 1, 2)]
    out = {}
    for p in ps:
        out.setdefault(p[-1], []).append(p)
    return out


@lru_cache(maxsize=None)
def _local(k: int, a: int, Jr: int, sign: int):
    """The recoupled braiding on one label, U diag(lambda) U^T, as {e: [(e2, value)]}.

    It depends only on (k, a = j_g, Jr = j_(g+2), sign), not on the rest of the path, so it is built once per
    block instead of once per path. Same arithmetic, in the same order, as the per-path loop it replaces
    (verified bit-identical; /mnt/project-files/dispersion-audit, round 4)."""
    es = [e for e in range(abs(a - k), a + k + 1, 2) if _tri(e, k, Jr)]
    ph = -1 if ((a + 2 * k + Jr) // 2) % 2 else 1
    cs = [c for c in range(0, 2 * k + 1, 2) if _tri(a, c, Jr)]
    U = {e: [ph * (qint(e + 1) * qint(c + 1)).sqrt() * sixj(a, k, e, k, Jr, c) for c in cs] for e in es}
    lv = [lam(k, c, sign) for c in cs]
    out = {}
    for e in es:
        u0 = U[e]
        row = []
        for e2 in es:
            u1 = U[e2]
            val = arb(0)
            for i in range(len(cs)):
                val += u1[i] * lv[i] * u0[i]
            row.append((e2, val))
        out[e] = row
    return out


@lru_cache(maxsize=None)
def _ops(k: int, n: int, g: int, sign: int):
    """{J: dense arb_mat of rho(sigma_g^sign) on M_J}."""
    out = {}
    for J, plist in _paths(k, n).items():
        idx = {p: i for i, p in enumerate(plist)}
        d = len(plist)
        Mx = arb_mat(d, d)
        if g == 0:
            for i, p in enumerate(plist):
                Mx[i, i] = lam(k, p[1], sign)
        else:
            for i, p in enumerate(plist):
                a, e, Jr = p[g - 1], p[g], p[g + 1]
                # every e' with (a, e', Jr) admissible: same path except label g
                for e2, val in _local(k, a, Jr, sign)[e]:
                    p2 = p[:g] + (e2,) + p[g + 1:]
                    if p2 not in idx:
                        continue
                    Mx[idx[p2], i] = val
        out[J] = Mx
    return out


@lru_cache(maxsize=None)
def _sparse_pair(k: int, n: int, g: int):
    """{J: columns [(row, rho(sigma_g)_rj, rho(sigma_g^-1)_rj)]} over the rows where either entry is not an
    exact zero. sigma_0 is diagonal and sigma_g (g >= 1) only moves the label j_(g+1), so a column has at most
    k + 1 entries, against d = dim M_J (d ~ 300 at k = 20, n = 4)."""
    out = {}
    plus, minus = _ops(k, n, g, 1), _ops(k, n, g, -1)
    for J, Mp in plus.items():
        Mm = minus[J]
        d = Mp.nrows()
        cols = []
        for j in range(d):
            col = []
            for r in range(d):
                a, b = Mp[r, j], Mm[r, j]
                if not (a.is_exact() and a == 0 and b.is_exact() and b == 0):
                    col.append((r, a, b))
            cols.append(col)
        out[J] = cols
    return out


def qtrace(k: int, n: int, letters):
    """Dispatch: the Rust MPFR kernel by default for n >= 4 (owner, 2026-12-03, decision card in the qou-sv7h
    thread: "Rust by default"), else the arb path `qtrace_arb`. See `_qtrace_rust_checked` for what the
    returned radius means on the Rust path. QOU_MTOWER_ENGINE=arb restores the arb path everywhere."""
    if _ENGINE == "rust" and n >= _RUST_MIN_N and os.path.exists(_RUST_BIN):
        return _qtrace_rust_checked(k, n, letters)
    return qtrace_arb(k, n, letters)


def qtrace_arb(k: int, n: int, letters):
    """Sum_J [J+1] tr_{M_J}(Prod_i L_i), letters = [(g, coeff_plus, coeff_minus)] meaning
    coeff_plus rho(sigma_g) + coeff_minus rho(sigma_g^-1); product taken left to right.

    The running product P is kept as a list of column vectors and multiplied by each sparse letter,
    column (P L)_j = Sum_r P_r L_rj over the <= k + 1 nonzero L_rj: cost d^2 (k + 1) per letter instead of
    the dense d^3. Same entries L_rj = cp Op_rj + cm Om_rj as qtrace_dense; only the order of the arb
    roundings inside each product differs (agreement is far inside the ball radii)."""
    tot = arb(0)
    for J, plist in _paths(k, n).items():
        d = len(plist)
        cols = None
        for g, cp, cm in letters:
            Lsp = _sparse_pair(k, n, g)[J]
            new = []
            for j in range(d):
                if cols is None:
                    v = arb_mat(d, 1)
                    for r, a, b in Lsp[j]:
                        v[r, 0] = a * cp + b * cm
                else:
                    v = None
                    for r, a, b in Lsp[j]:
                        t = cols[r] * (a * cp + b * cm)
                        v = t if v is None else v + t
                new.append(v)
            cols = new
        tr = arb(d) if cols is None else sum((cols[i][i, 0] for i in range(d)), arb(0))
        tot += qint(J + 1) * tr
    return tot


def qtrace_dense(k: int, n: int, letters):
    """Reference: the same trace with dense arb_mat products (the engine's original form)."""
    tot = arb(0)
    for J, plist in _paths(k, n).items():
        d = len(plist)
        P = None
        for g, cp, cm in letters:
            Op = _ops(k, n, g, 1)[J]; Om = _ops(k, n, g, -1)[J]
            L = Op * cp + Om * cm
            P = L if P is None else P * L
        tr = arb(d) if P is None else sum((P[i, i] for i in range(d)), arb(0))
        tot += qint(J + 1) * tr
    return tot


@lru_cache(maxsize=None)
def framing(k: int):
    w1 = qtrace(k, 1, [])
    kp = qtrace(k, 2, [(0, arb(1), arb(0))]) / w1
    km = qtrace(k, 2, [(0, arb(0), arb(1))]) / w1
    return 1 / (kp * km).sqrt(), (km / kp).sqrt()


def J_hecke(word, k: int, n: int, h):
    """Unframed coloured trace of a Hecke word [(c, d, g)] (c = 1, d an arb), F6b normalisation
    (J(unknot) = [k+1]); h = q - 1/q as an arb."""
    A, B = framing(k)
    letters = []
    for c, d, g in word:
        beta = -d / h
        alpha = 1 - beta
        letters.append((g, alpha * B, beta / B))
    return A ** n * qtrace(k, n, letters)


def channel_traces_hecke(word, k: int, n: int, h):
    """Per-channel traces of a Hecke word: {J: (d_J, A^n tr_{M_J} rho(W))}, same normalisation as J_hecke,
    so J_hecke = Sum_J [J+1] t_J. Used by the centre-averaged chart (owner 2026-12-04 ~18:08Z):
    E_Z(W) = (+)_J (t_J/d_J) 1_{M_J}, the trace-preserving conditional expectation onto the centre
    (Lean: QOU/MassTheory/CentreAveraging.lean)."""
    A, B = framing(k)
    letters = []
    for c, d, g in word:
        beta = -d / h
        alpha = 1 - beta
        letters.append((g, alpha * B, beta / B))
    out = {}
    for J, plist in _paths(k, n).items():
        dJ = len(plist)
        cols = None
        for g, cp, cm in letters:
            Lsp = _sparse_pair(k, n, g)[J]
            new = []
            for j in range(dJ):
                if cols is None:
                    v = arb_mat(dJ, 1)
                    for r, a, b in Lsp[j]:
                        v[r, 0] = a * cp + b * cm
                else:
                    v = None
                    for r, a, b in Lsp[j]:
                        t = cols[r] * (a * cp + b * cm)
                        v = t if v is None else v + t
                new.append(v)
            cols = new
        tr = arb(dJ) if cols is None else sum((cols[i][i, 0] for i in range(dJ)), arb(0))
        out[J] = (dJ, A ** n * tr)
    return out


def centre_fidelity(word, k: int, n: int, h):
    """(J_k(W), J_k(E_Z(W)^+ E_Z(W))) = (Sum_J [J+1] t_J, Sum_J [J+1] t_J^2/d_J)."""
    ch = channel_traces_hecke(word, k, n, h)
    j = sum((qint(J + 1) * t for J, (d, t) in ch.items()), arb(0))
    num = sum((qint(J + 1) * t * t / d for J, (d, t) in ch.items()), arb(0))
    return j, num

# ---------------------------------------------------------------------------------------------------------------
# Optional Rust kernel (bean qou-sv7h). Same blocks, same letters, same column-product order as qtrace above; the
# product runs in MPFR (crate hecke-engine, CLI fusion-qtrace-mpfr). DEFAULT for n >= 4 since 2026-12-03 (owner
# decision card, qou-sv7h): the K = 20 gate put 240/240 Rust values inside the arb balls of qtrace_arb, max
# deviation 0.0029 of the radius, 3.8x faster (computations/probes/binding_scale_tl_rust/
# mtower-rust-kernel-gate.witness.json). For n = 3 the subprocess overhead makes Rust slower, so arb stays.
#
# What the Rust radius is. MPFR carries no error bound and the kernel uses the letters' midpoints only. The
# returned arb ball has radius 4|v(prec) - v(2 prec)| + 2^-340 |v|: precision agreement plus the input scale
# of the 360-bit arb letters. That is NOT a certified bound. Certification stays with arb: every
# QOU_MTOWER_CERTIFY_EVERY-th call (default 25; 1 = every call, 0 = never) also runs qtrace_arb and raises if
# the Rust midpoint is outside the arb ball.

_RUST_BIN = os.environ.get("FUSION_QTRACE_BIN", "/tmp/qou-shared-cargo-target/release/fusion-qtrace-mpfr")
_ENGINE = os.environ.get("QOU_MTOWER_ENGINE", "rust")
_RUST_MIN_N = 4
_CERTIFY_EVERY = int(os.environ.get("QOU_MTOWER_CERTIFY_EVERY", "25"))
_calls = [0]
_STR_DIGITS = 120        # > ctx.prec = 360 bits (~108 digits): the arb midpoints pass through unrounded


def _s(a) -> str:
    return a.mid().str(_STR_DIGITS, radius=False)


def _blocks_json(k: int, n: int):
    blocks = []
    for J, plist in _paths(k, n).items():
        ops = []
        for g in range(n - 1):
            cols = _sparse_pair(k, n, g)[J]
            ops.append([[[r, _s(a), _s(b)] for r, a, b in col] for col in cols])
        blocks.append({"weight": _s(qint(J + 1)), "dim": len(plist), "ops": ops})
    return blocks


def qtrace_rust_batch(k: int, n: int, jobs: dict, prec: int = 448) -> dict:
    """{name: letters} -> {name: decimal string of Sum_J [J+1] tr_J(Prod letters)} via the Rust kernel."""
    import json
    import subprocess
    payload = {"prec": prec, "digits": (prec * 30103) // 100000 - 3,
               "groups": [{"blocks": _blocks_json(k, n),
                           "jobs": [{"name": nm, "letters": [[g, _s(cp), _s(cm)] for g, cp, cm in lets]}
                                    for nm, lets in jobs.items()]}]}
    res = subprocess.run([_RUST_BIN], input=json.dumps(payload), stdout=subprocess.PIPE, stderr=subprocess.PIPE,
                         text=True)
    if res.returncode != 0:
        raise RuntimeError(f"fusion-qtrace-mpfr exit {res.returncode}: {res.stderr[-2000:]}")
    return {r["name"]: r["value"] for r in json.loads(res.stdout)["results"]}


def _qtrace_rust_checked(k: int, n: int, letters, prec: int = 448):
    lo = qtrace_rust_batch(k, n, {"x": letters}, prec)["x"]
    hi = qtrace_rust_batch(k, n, {"x": letters}, 2 * prec)["x"]
    v = arb(hi)
    rad = 4 * abs(arb(hi) - arb(lo)) + abs(v) * arb(2) ** -340
    out = arb(v.mid(), rad.upper())
    _calls[0] += 1
    if _CERTIFY_EVERY and _calls[0] % _CERTIFY_EVERY == 1 % _CERTIFY_EVERY:
        ref = qtrace_arb(k, n, letters)
        if not ref.contains(arb(v.mid())):
            raise RuntimeError(f"Rust qtrace outside the arb ball at k={k} n={n}: {v.mid()} vs {ref}")
    return out


def hecke_letters(word, k: int, h):
    """The (g, c+, c-) letters J_hecke builds for a Hecke word, without the framing factor A^n."""
    A, B = framing(k)
    out = []
    for c, d, g in word:
        beta = -d / h
        out.append((g, (1 - beta) * B, beta / B))
    return out
