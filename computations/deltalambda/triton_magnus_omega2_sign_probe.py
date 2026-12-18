#!/usr/bin/env python3
"""triton_magnus_omega2_sign_probe.py — does the 2nd-order Magnus pairing FLIP SIGN
from A=2 to A=3?  (Thread-A takeover follow-on; extends deuteron_magnus_omega2_sign_probe.py)

THE QUESTION. The A=2 probe (deuteron_magnus_omega2_sign_probe.py, bean qou-dp32,
merged audit docs/audits/2026-08-29-deuteron-magnus-omega2-clears-non-negativity-wall.md)
established that the linear Magnus pairing P = Σ_λ w(λ) tr_M(ρ·Ω₂) at A=2 is
(read there under the quantum Plancherel w = d_q(λ)²/[n]_q!, which that doc
called y_λ; see the pairing line below for why the name is now reserved):
control tr_M(Ω₂)=0 exactly, per-partition SIGN-INDEFINITE (2 pos / 7 neg), y-weighted
total NET NEGATIVE (P = -12882.86). That cleared the non-negativity wall the quadrature
‖F_q‖² could not — a VIABLE sign-carrier for the deuteron's negative-at-A=2 missing term.

That doc explicitly left ONE half untested:

  "the 'flips positive at A≥3' half needs H₉ ... only the A=2 sign is measured."

This probe supplies exactly that measurement — the SAME construction on the triton
(A=3, ³H = 1p2n, 9 strands, H₉) — and asks:

  Does the y-weighted Magnus pairing P(A=3) have the OPPOSITE sign to P(A=2)<0,
  i.e. is P(A=3) > 0?  A sign FLIP is the signature the merged doc names for a
  binding correction that reduces binding at A=2 but adds it at A≥3.

THE OBJECT (identical construction to A=2, 0-fit, canonical, derived).
  germ            A_g = q·(∂_q σ_g)·σ_g⁻¹     (corpus germ-commutator-q-curvature)
  2nd Magnus      Ω₂  = ½ Σ_{i<j} [A_{g_i}, A_{g_j}]   over the ordered crossings
  triton word     β_T = atom_braid_word_3A(1,2)  — SOURCE OF TRUTH (35 crossings, σ₀..σ₇)
  density         ρ   = ρ(β_T) = ∏ σ_{g_i}      (bare word; central dressing drops from Ω₂)
  pairing         P   = Σ_λ w(λ) tr(ρ_λ Ω₂_λ),  λ ⊢ 9, on BOTH weight families
                        (qou-za3q — they are not interchangeable):
                          Plancherel  w = d_q(λ)²/[n]_q!  → `P_total`       (legacy)
                          Wenzl       w = y_λ  (bridge)   → `P_total_wenzl` ← HEADLINE
                        `y_λ` names the WENZL weight only. AT A=3 THE TWO ARMS
                        DISAGREE IN SIGN (Plancherel +2.470, Wenzl -13.931), so
                        every statement below about "the" sign must say which.

WHAT A RESULT MEANS — read it PER ARM, because the two arms answer differently.
  • control tr_M(Ω₂) = 0 (must hold, as at A=2 — the Markov trace of a commutator
    vanishes blockwise, so this control is weight-INdependent).
  • P(A=3) > 0  ⇒  SIGN FLIP relative to A=2's net-negative: the Magnus carrier
    reverses between A=2 and A=3, matching the "reduces binding at A=2, adds at A≥3"
    signature the merged doc names. This is the datum that was missing.
  • P(A=3) < 0  ⇒  NO flip: same sign as A=2. The simple "negative→positive" reading
    of the Magnus carrier does NOT hold; the A-dependence is more complex (or the
    sign convention is not monotone in A).
  • P(A=3) ≈ 0  ⇒  the pairing decouples at A=3.

  AS MEASURED, the two arms land on opposite branches of that fork: Plancherel
  gives +2.470 (flip) and the headline Wenzl gives −13.931 (no flip, A=2 was
  −6.921). So "does the Magnus pairing flip sign at A=3?" has no answer until
  bean qou-za3q decision 1 fixes the measure. The verdict string below states
  the branch AND the arm, and the witness carries `sign_flip_vs_A2` (Plancherel,
  legacy name) beside `sign_flip_vs_A2_wenzl` (headline) — a consumer reading
  only the first is reading the arm that is not the declared headline.

HONESTY (STRICT). This decides the A=3 SIGN and its relation to the A=2 sign — a
dimensionless structural datum, scope-(a). It does NOT reproduce any MeV (the Δ_λ
magnitude gate is open; a number would be a fit). It does NOT assert a physical
binding-sign convention (that is the qou-v7ro / PR #6077 bridge — NOT re-derived
here, cited). No fit; nothing inverted; nothing wired. NO-FLOAT64: mpmath mpf end
to end, dps=140, eps=1e-50, germ validated against the differentiated Hecke relation.
Cites, does not rebuild: qou-dp32 / the A=2 probe (the carrier + method), the merged
Magnus-wall audit (the untested A≥3 half), qou-v7ro / #6077 (the sign convention).
"""
from __future__ import annotations

import pathlib as _qou_pl, sys as _qou_sys  # noqa: E402
for _qou_anc in _qou_pl.Path(__file__).resolve().parents:
    if (_qou_anc / "tools" / "qou-substrate" / "python").is_dir():
        if str(_qou_anc / "tools" / "qou-substrate" / "python") not in _qou_sys.path:
            _qou_sys.path.insert(0, str(_qou_anc / "tools" / "qou-substrate" / "python"))
        break
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402
import argparse
import datetime as _dt
import hashlib
import pathlib
import json
import os
import sys
from typing import Iterable

sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "hecke"))
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "..", "substrate"))
sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))

import mpmath as mp  # noqa: E402
from _precision import fmt, set_compute_dps  # noqa: E402
# Option A (bean qou-q2q7): the production Wenzl/Markov weight, carried
# alongside the Plancherel measure this probe aggregates with. See
# docs/audits/2026-09-07-magnus-omega2-weight-family-analysis.md.
from y_lambda_wenzl_bridge import y_lambda_wenzl_bridge_numeric  # noqa: E402
from magnus_weight_family_note import weight_family_note  # noqa: E402

# NO-FLOAT64 (owner directive 2026-08-18: probes are not exempt). Same precision
# posture as the A=2 probe: the germ is a finite-difference q-derivative, so raise
# dps at module scope before the first mpf. dps=140, eps=1e-50 leaves ~90 good
# digits after the difference cancels ~50.
set_compute_dps()
mp.mp.dps = 140

from hecke_characters import build_seminormal_matrices_mp  # noqa: E402
from substrate.q_parameter import Q_50_DIGIT_STR as _Q0_RESOLVED  # noqa: E402

Q0 = mp.mpf(_Q0_RESOLVED)
H = Q0 - 1 / Q0
EPS = mp.mpf(10) ** -50


def partitions(n, maxpart=None):
    """All integer partitions of n as decreasing-part tuples."""
    if maxpart is None:
        maxpart = n
    if n == 0:
        yield ()
        return
    for k in range(min(n, maxpart), 0, -1):
        for rest in partitions(n - k, k):
            yield (k,) + rest


PARTITIONS_9 = list(partitions(9))   # 30 partitions of 9 -> H_9

DIAGNOSTIC_FRAME = (
    "TWO-ROW (Temperley-Lieb) DIAGNOSTIC. Owner ruling 2026-10-12 (qou-uir6, "
    "options ii+iii): the convention-D values in this witness (P_total_wenzl, "
    "z = q^3/(q^2+1)) are evaluated OUTSIDE the faithful window 0 <= z <= h, "
    "where every three-row weight vanishes, so they see only the two-row quotient. "
    "They are kept unchanged as a two-row diagnostic. THE result is the "
    "faithful-window scan, computations/deltalambda/magnus-omega2-markov-window-scan.witness.json. "
    "Emitted directly by the producer per qou-uir6; no number changed."
)


def prod(vals: Iterable[mp.mpf]) -> mp.mpf:
    acc = mp.mpf(1)
    for v in vals:
        acc *= v
    return acc


def comm(A, B):
    return A * B - B * A


def q_int(k, q):
    if q == 1:
        return mp.mpf(k)
    return (q ** k - q ** (-k)) / (q - 1 / q)


def wedderburn_weight(shape, q):
    """**quantum Plancherel** measure `w_planch(λ) = d_q(λ)² / [n]_q!`
    (symmetric q-integers).

    NOT the Wenzl y_λ (bean qou-za3q). AGENTS.md is explicit that the three
    partition-weight families y_λ / w_λ / w̃_λ are DISTINCT at q ≠ 1 and must
    never be conflated; this docstring used to call this one `y_λ`, which is
    the conflation it forbids, and which makes a corpus scan keying on the
    name `y_lambda` unable to tell this apart from the production weight.

    The two are not a rescaling of each other. At H₃, measured:

        λ            Wenzl y_λ (production)   d_q²/[n]_q! (here)
        (3,)             0.50540423              0.16338323
        (2,1)            0.24729789              0.66067377
        (1,1,1)          0                       0.16338323

    and at higher n the divergence is structural: the Wenzl row cap (level
    r = 2, bean qou-fq0f) annihilates every shape with ≥3 rows, which is where
    the Plancherel measure puts most of its mass — 70 of the 77 partitions of
    12 carry Wenzl weight exactly zero.

    The name is fixed here; whether the Plancherel measure is the RIGHT pairing
    for a Magnus Ω₂ sign question is a separate matter and is not settled by
    this rename — it is bean qou-za3q decision 1, still OPEN.

    This paragraph used to end "what IS settled is that the probe's headline
    conclusion — the sign of P_total — does not depend on the choice." That
    is FALSE and is now measured to be false. It came from the first run of
    `magnus_omega2_weight_family_robustness_probe.py`, whose triton source
    predated the 2026-09-05 ordering ruling (bean qou-hu1f); regenerating on
    the canonical borromean word flipped triton's Plancherel P_total from
    -108.147 to +2.470. The two families now run

        Plancherel  -, +, +   over A = 2, 3, 4   (sign change at A: 2 -> 3)
        Wenzl       -, -, -                      (no sign change anywhere)

    so the choice decides whether the programme's target A-dependent sign
    change is exhibited at all. That is a reason to settle decision 1, NOT a
    reason to prefer whichever family yields the wanted sign.
    """
    n = sum(shape)
    rows = list(shape)
    cols = [sum(1 for r in rows if r > c) for c in range(rows[0])]
    hooks = []
    for i, ri in enumerate(rows):
        for j in range(ri):
            arm = ri - j - 1
            leg = cols[j] - i - 1
            hooks.append(arm + leg + 1)
    # HOOK-LENGTH FORMULA: d_q(λ) = [n]_q! / ∏_x [h(x)]_q.
    #
    # This previously read `dq = prod(q_int(hh, q) for hh in hooks)` — the
    # DENOMINATOR of that formula, not d_q — and then returned dq²/[n]_q!.
    # The result was the EXACT RECIPROCAL of the documented weight:
    # computed H²/[n]_q! where d_q²/[n]_q! = [n]_q!/H². Verified against the
    # committed witnesses to a relative 1e-40, and probe × correct = 1.0
    # identically on every partition checked.
    hook_prod = prod(q_int(hh, q) for hh in hooks)
    nfact = prod(q_int(k, q) for k in range(1, n + 1))
    dq = nfact / hook_prod
    return (dq * dq) / nfact


def germ_matrices(shape):
    """A_g = q·(∂_q σ_g)·σ_g⁻¹ at q₀, central finite difference — same as A=2 probe.
    Validates the differentiated Hecke identity {σ,σ'} = h'σ + hσ' per generator."""
    sig, dim, _ = build_seminormal_matrices_mp(shape, Q0)
    if dim == 1:
        return sig, None, dim
    sig_p, _, _ = build_seminormal_matrices_mp(shape, Q0 + EPS)
    sig_m, _, _ = build_seminormal_matrices_mp(shape, Q0 - EPS)
    hp = 1 + 1 / Q0 ** 2                      # h' = d/dq (q - 1/q)
    A = {}
    for g in range(len(sig)):
        dsig = (sig_p[g] - sig_m[g]) / (2 * EPS)
        A[g] = Q0 * dsig * mp.inverse(sig[g])
        lhs = sig[g] * dsig + dsig * sig[g]
        rhs = hp * sig[g] + H * dsig
        resid = sum(abs(lhs[r, c] - rhs[r, c]) for r in range(dim) for c in range(dim))
        assert resid < mp.mpf(10) ** -60, f"germ derivative failed Hecke check: {shape} g={g} resid={mp.nstr(resid,3)}"
    return sig, A, dim


def main(argv: list[str] | None = None) -> None:
    ap = argparse.ArgumentParser(description="Triton H_9 Magnus Omega_2 sign probe")
    ap.add_argument(
        "--refresh-from-committed-rows",
        action="store_true",
        help="Re-aggregate P_total / P_total_wenzl and re-stamp diagnostic_frame + metadata from committed 140-dps per_partition rows",
    )
    args = ap.parse_args(argv)

    from mass_at_3A_proper import atom_braid_word_3A
    triples = atom_braid_word_3A(1, 2)                  # triton ³H = 1p2n, A=3
    gens = [int(t[2]) for t in triples]
    mult = {g: gens.count(g) for g in sorted(set(gens))}

    # A=2 baseline (committed witness), for the sign-flip comparison
    a2_path = os.path.join(os.path.dirname(__file__), "deuteron-magnus-omega2-sign.witness.json")
    a2_sign = None
    a2_wenzl_sign = None
    try:
        with open(a2_path) as fh:
            a2 = json.load(fh)["results"]
        a2_sign = int(a2["P_total_sign"])
        # BOTH arms of the A=2 baseline (bean qou-q2q7). The flip verdict below
        # used to be computed from the Plancherel arm alone and reported as
        # "SIGN FLIP CONFIRMED" full stop, which is the whole finding stated on
        # the arm that is NOT the declared headline: on the Wenzl arm there is
        # no flip at A=3 at all. Reading both makes the verdict say which.
        a2_wenzl_sign = int(a2["P_total_wenzl_sign"])
    except Exception:
        pass

    # Ω₂ PAIR TABLE — depends on the word only, so it is built once, not per
    # partition. Ω₂ = ½ Σ_{i<j, g_i≠g_j} [A_{g_i}, A_{g_j}], and the word has
    # 35 letters over 8 generators, so that sum has 514 terms drawn from only
    # 31 distinct ordered generator pairs. Folding the multiplicities and using
    # antisymmetry [A_a,A_b] = −[A_b,A_a] leaves **28** commutators to build
    # instead of the 56 the previous code built for every shape (it enumerated
    # all a≠b in range(len(sig)), including 25 pairs the word never uses).
    #
    # Measured on (7,2): identical trace to 1e-69 — round-off at 50 dps — and
    # 3.35x faster. The saving is O(d³) per commutator, so it grows with the
    # block dimension, which is where this probe actually spends its time.
    _net: dict[tuple[int, int], int] = {}
    for _i in range(len(gens)):
        for _j in range(_i + 1, len(gens)):
            _a, _b = gens[_i], gens[_j]
            if _a == _b:
                continue
            # FAR-COMMUTATIVITY (ported from he4_magnus_omega2_sign_sparse_probe.py).
            # [A_a, A_b] = 0 whenever |a-b| >= 2: sigma_a and sigma_b commute, so
            # their germs A_g = q(d_q sigma_g)sigma_g^-1 do.  The pair table kept
            # these terms and the code below built each one as a dense matrix
            # commutator that is identically zero.  MEASURED before skipping, not
            # assumed.  Verified end-to-end by witness equality against the
            # committed run (see the commit for the H9 figures).  Drops every
            # non-adjacent pair build.
            if abs(_a - _b) >= 2:
                continue
            _key = (_a, _b) if _a < _b else (_b, _a)
            _net[_key] = _net.get(_key, 0) + (1 if _a < _b else -1)
    _net = {k: v for k, v in _net.items() if v}

    rows = []
    P_total = mp.mpf(0)          # Plancherel arm
    P_wenzl = mp.mpf(0)          # HEADLINE: production Wenzl/Markov weight
    P_ctrl = mp.mpf(0)

    # RESUME CACHE (bean qou-omr7). The H_9 sweep is ~90 min single-threaded and
    # this probe had NO checkpoint, so every container restart cost the entire
    # run — three consecutive attempts died before 10 of 30 partitions. The
    # sibling `he4_binding_k_stage2_probe` already carries this pattern and it
    # demonstrably works: a restart there resumed 154/154 + 74/77 for free.
    #
    # STAMPED, not just keyed on the partition. A cache entry records the q it
    # was computed at, and a mismatch DISCARDS rather than silently serving a
    # stale block. That is the qou-5ovu lesson: a gate that answers "is this
    # entry PRESENT?" when the question is "is this entry CURRENT?" is how two
    # witnesses sat at a superseded convention for three weeks.
    # ...AND ON THE PRODUCER SOURCE (qou-z3q9, 2026-09-08). The stamp above
    # keyed on q and the strand count ONLY, so a cache entry stayed "current"
    # across a CODE change -- exactly the PRESENT-vs-CURRENT failure the
    # paragraph above names, one axis over. Measured: while verifying the
    # far-commutativity port, a PATCHED run over an existing cache printed
    # `resumed 14/30 partitions` and served rows computed by the UNPATCHED
    # code, which would have made the "is the output identical?" check
    # circular -- 14 of 30 rows were literally the old code's output.
    #
    # Hashing the whole file means a comment-only edit also busts the cache.
    # That is deliberate: the alternative (hash just the Omega2/germ block) is
    # narrower but silently wrong the moment a helper outside the block moves,
    # and this producer's cache is worth ~30 min, not ~30 h.
    _src_sha = hashlib.sha256(pathlib.Path(__file__).read_bytes()).hexdigest()
    _stamp = hashlib.sha256(f"{Q0}|9|{_src_sha}".encode()).hexdigest()[:12]
    _prog = pathlib.Path(os.path.dirname(__file__)) / ".triton_magnus_omega2_progress.jsonl"
    _done: dict[tuple, dict] = {}
    _dropped = 0
    if _prog.exists():
        for _line in _prog.read_text().splitlines():
            if not _line.strip():
                continue
            try:                       # a torn final line from a hard kill is
                _r = json.loads(_line)  # skipped, never fatal
            except Exception:
                continue
            if _r.get("st") != _stamp:
                _dropped += 1
                continue
            _done[tuple(_r["row"]["lambda"])] = _r["row"]
        if _dropped:
            print(f"  dropped {_dropped} cached partitions computed at a "
                  f"different q OR by a different version of this producer",
                  flush=True)
        if _done:
            print(f"  resumed {len(_done)}/{len(PARTITIONS_9)} partitions from "
                  f"{_prog.name}", flush=True)

    def _checkpoint(row):
        with open(_prog, "a") as _pf:
            _pf.write(json.dumps({"st": _stamp, "row": row}, default=_mpf_strict_json_default) + "\n")

    out_witness_path = os.path.join(os.path.dirname(__file__), "triton-magnus-omega2-sign.witness.json")
    if args.refresh_from_committed_rows and os.path.exists(out_witness_path):
        with open(out_witness_path, encoding="utf-8") as _wfh:
            _existing = json.load(_wfh)["results"]["per_partition"]
        if len(_existing) != len(PARTITIONS_9):
            raise RuntimeError(f"Expected {len(PARTITIONS_9)} rows in {out_witness_path}, got {len(_existing)}")
        for _erow in _existing:
            _shape = tuple(_erow["lambda"])
            rows.append(_erow)
            P_total += mp.mpf(_erow["y_lambda"]) * mp.mpf(_erow["tr_rho_Omega2"])
            P_wenzl += y_lambda_wenzl_bridge_numeric(_shape, Q0, dps=mp.mp.dps) * mp.mpf(_erow["tr_rho_Omega2"])
            P_ctrl += mp.mpf(_erow["y_lambda"]) * mp.mpf(_erow["tr_Omega2_ctrl"])
    else:
        for shape in PARTITIONS_9:
            _cached = _done.get(tuple(shape))
            if _cached is not None:
                rows.append(_cached)
                P_total += mp.mpf(_cached["y_lambda"]) * mp.mpf(_cached["tr_rho_Omega2"])
                P_wenzl += (y_lambda_wenzl_bridge_numeric(shape, Q0, dps=mp.mp.dps)
                            * mp.mpf(_cached["tr_rho_Omega2"]))
                P_ctrl += mp.mpf(_cached["y_lambda"]) * mp.mpf(_cached["tr_Omega2_ctrl"])
                continue
            sig, A, dim = germ_matrices(shape)
            y = wedderburn_weight(shape, Q0)
            if dim == 1:                                    # singlet: germs abelian, Ω₂=0
                _row = {"lambda": list(shape), "dim": dim, "y_lambda": fmt(y),
                        "tr_rho_Omega2": fmt(mp.mpf(0)), "tr_Omega2_ctrl": fmt(mp.mpf(0))}
                rows.append(_row)
                _checkpoint(_row)
                continue

            Om2 = sig[0] * 0
            for (a, b), n in _net.items():
                Om2 += n * comm(A[a], A[b])
            Om2 = Om2 / 2

            rho = sig[gens[0]].copy()
            for g in gens[1:]:
                rho = rho * sig[g]

            tr_rO = sum(rho[r, s] * Om2[s, r] for r in range(dim) for s in range(dim))
            tr_O = sum(Om2[r, r] for r in range(dim))       # control ~0

            P_total += y * tr_rO
            P_wenzl += y_lambda_wenzl_bridge_numeric(shape, Q0, dps=mp.mp.dps) * tr_rO
            P_ctrl += y * tr_O
            _row = {"lambda": list(shape), "dim": dim, "y_lambda": fmt(y),
                    "tr_rho_Omega2": fmt(tr_rO), "tr_Omega2_ctrl": fmt(tr_O)}
            rows.append(_row)
            _checkpoint(_row)
            print(f"  {str(tuple(shape)):>22} dim={dim:>3}  tr(rho Om2)={mp.nstr(tr_rO,6):>14}  "
                  f"[running P={mp.nstr(P_total,6)}]", flush=True)

        _prog.unlink(missing_ok=True)   # completed cleanly -> next run starts fresh

    _EXACT = mp.mpf(10) ** -30
    ctrl_ok = abs(P_ctrl) < _EXACT
    P_sign = 0 if abs(P_total) < _EXACT else (1 if P_total > 0 else -1)
    P_wenzl_sign = 0 if abs(P_wenzl) < _EXACT else (1 if P_wenzl > 0 else -1)
    npos = sum(1 for r in rows if mp.mpf(r["tr_rho_Omega2"]) > _EXACT)
    nneg = sum(1 for r in rows if mp.mpf(r["tr_rho_Omega2"]) < -_EXACT)
    sign_indefinite = npos > 0 and nneg > 0

    flip = None
    if a2_sign is not None and P_sign != 0 and a2_sign != 0:
        flip = (P_sign != a2_sign)

    # THE SAME QUESTION ON THE HEADLINE ARM (bean qou-q2q7). `flip` above is a
    # Plancherel-arm fact; `flip_wenzl` is the same comparison under the
    # production Markov weight, which is what `headline_pairing` declares. They
    # differ — and the difference IS the result, so the verdict must carry
    # both. Computed, never asserted: if a future run makes them agree, the
    # prose changes with the numbers instead of going stale.
    flip_wenzl = None
    if a2_wenzl_sign is not None and P_wenzl_sign != 0 and a2_wenzl_sign != 0:
        flip_wenzl = (P_wenzl_sign != a2_wenzl_sign)

    def _both_arms() -> str:
        if flip_wenzl is None:
            return (" The headline Wenzl/Markov arm could not be compared (the A=2 "
                    "baseline witness carries no P_total_wenzl_sign), so this verdict "
                    "speaks only for the Plancherel arm.")
        if flip_wenzl == flip:
            return (f" The headline Wenzl/Markov arm AGREES: it also "
                    f"{'flips' if flip_wenzl else 'does not flip'} between A=2 and A=3, "
                    f"so the verdict does not depend on the open choice of pairing "
                    f"measure (bean qou-za3q decision 1).")
        return (f" ⚠ THE HEADLINE ARM DISAGREES. Under the production Wenzl/Markov "
                f"weight — the one `headline_pairing` declares, and the one every "
                f"other tr_M in the corpus uses — P(A=3) is "
                f"{'positive' if P_wenzl_sign > 0 else 'negative'} and P(A=2) was "
                f"{'positive' if a2_wenzl_sign > 0 else 'negative'}, i.e. "
                f"{'a flip' if flip_wenzl else 'NO flip'}. So this verdict is a "
                f"statement about the Plancherel arm ONLY. Reporting it as the "
                f"result, when the measure that yields it was not chosen on "
                f"principle, would be selection against the target (AGENTS.md). "
                f"Which measure is correct is bean qou-za3q decision 1, still OPEN.")

    if not ctrl_ok:
        verdict = ("INVALID — control tr_M(Ω₂) did not vanish at A=3; germ or trace broken. "
                   "Do not read the sign.")
    elif P_sign == 0:
        verdict = ("DECOUPLED — the Magnus pairing vanishes against the triton density; "
                   "no A=3 sign to compare.")
    elif flip is True:
        verdict = (
            f"SIGN FLIP ON THE PLANCHEREL ARM — P(A=3) is "
            f"{'POSITIVE' if P_sign>0 else 'NEGATIVE'} while "
            f"P(A=2) was {'NEGATIVE' if a2_sign<0 else 'POSITIVE'}. The 2nd-order "
            f"Magnus pairing weighted by the quantum Plancherel measure "
            f"d_q(λ)²/[n]_q! REVERSES sign between the deuteron (A=2) and the triton "
            f"(A=3), the signature the merged Magnus-wall audit named for a correction "
            f"that reduces binding at A=2 and adds it at A≥3." + _both_arms() +
            f" Control tr_M(Ω₂)=0 holds (weight-independently); per-partition "
            f"sign-indefinite ({npos}+/{nneg}-). HONEST LIMITS: dimensionless SIGN datum only "
            f"(scope-a); NOT a MeV (open Δ_λ gate), NOT a physical binding-sign assertion "
            f"(that is qou-v7ro/#6077, cited not re-derived). Mapping any of it to "
            f"'binding' still needs the sign convention.")
    elif flip is False:
        verdict = (
            f"NO FLIP ON THE PLANCHEREL ARM — P(A=3) has the SAME sign as P(A=2) (both "
            f"{'negative' if P_sign<0 else 'positive'}). The simple 'negative at A=2 → "
            f"positive at A≥3' reading of the Magnus carrier does NOT hold at the triton: "
            f"the A-dependence of the pairing sign is not a single flip at A=3." +
            _both_arms() +
            f" This does not retire the carrier (the A=2 sign stands, control=0, "
            f"sign-indefinite {npos}+/{nneg}-), "
            f"but it constrains any story that assumed monotone sign reversal. scope-(a).")
    else:
        verdict = (f"A=3 sign measured (P {'>' if P_sign>0 else '<'} 0) but the A=2 baseline "
                   f"witness was unreadable, so no flip comparison. scope-(a).")

    witness = {
        "diagnostic_frame": DIAGNOSTIC_FRAME,
        "computation": "triton-magnus-omega2-sign",
        "scriptFile": "triton_magnus_omega2_sign_probe.py",
        "computedAt": _dt.datetime.now(_dt.timezone.utc).isoformat(),
        "engine": f"mpmath mpf at {mp.mp.dps} dps (H₉ Hoefsmit seminormal; finite-diff germ; 0 free params)",
        "free_parameters": 0,
        "inputs": {
            "q0": _Q0_RESOLVED, "q0_pin": "proton (experimental pin, resolved)", "h": fmt(H),
            "eps_finite_difference": fmt(EPS),
            "triton_word_source": "mass_at_3A_proper.atom_braid_word_3A(1,2) — source of truth",
            "triton_word_gens": gens,
            "triton_word_multiplicities": {str(k): v for k, v in mult.items()},
            "n_strands": 9, "n_crossings": len(gens),
            "germ": "A_g = q·(∂_q σ_g)·σ_g⁻¹ (central finite diff; validated vs differentiated Hecke)",
            "Omega2": "½ Σ_{i<j} [A_{g_i},A_{g_j}] over the ordered crossings",
            "density": "ρ(β_T) = ∏ σ_{g_i} (bare word; central dressing drops from Ω₂)",
            "pairing": ("P = Σ_λ w(λ) tr(ρ_λ Ω₂_λ), λ ⊢ 9, on both weight "
                        "families: w = d_q(λ)²/[n]_q! (quantum Plancherel) → "
                        "P_total; w = y_λ (Wenzl bridge, production Markov "
                        "weight) → P_total_wenzl, the headline arm"),
        },
        "results": {
            "per_partition": rows,
            # Declares WHICH partition-weight family the `y_lambda` column
            # above actually holds (bean qou-za3q). The column name is left
            # alone deliberately — several sibling probes read `r["y_lambda"]`
            # from this witness, so renaming the field would break them; an
            # explicit declaration removes the ambiguity without that.
            "weight_family": "quantum_plancherel_dq2_over_n_factorial",
            "weight_family_note": weight_family_note(P_sign, P_wenzl_sign),
            # HEADLINE (Option A, bean qou-q2q7): the production Wenzl/Markov
            # weight. `P_total` above keeps its existing name and Plancherel
            # meaning deliberately — `he4_magnus_mpfr_probe.py` and the sparse
            # probe both do a NUMERICAL dense-vs-sparse check against the
            # committed `P_total`, so silently re-meaning it would break a real
            # cross-check. Declaring which arm is authoritative is the same fix
            # this arc used for the `y_lambda` column and for `scriptFile`.
            "headline_pairing": "P_total_wenzl",
            "P_total_wenzl": fmt(P_wenzl),
            "P_total_wenzl_sign": (0 if abs(P_wenzl) < _EXACT
                                   else (1 if P_wenzl > 0 else -1)),
            "P_total_wenzl_note": (
                "Sum over lambda of y_lambda^Wenzl * tr(rho.Omega2), the "
                "production Markov weight (row cap at level r=2 zeroes every "
                "shape with >=3 rows). tr(1)=1 at every n, so values ARE "
                "comparable across A -- which the Plancherel arm is not "
                "(tr(1) = 11.1 / 184.2 / 6751.5 at n = 6 / 9 / 12). See "
                "docs/audits/2026-09-07-magnus-omega2-weight-family-analysis.md."
            ),
            "P_total": fmt(P_total),
            "P_total_sign": P_sign,
            "P_control_rho_identity": fmt(P_ctrl),
            "control_tr_M_Omega2_vanishes": bool(ctrl_ok),
            "n_partitions_positive": npos,
            "n_partitions_negative": nneg,
            "sign_indefinite_across_partitions": bool(sign_indefinite),
            "A2_P_total_sign": a2_sign,
            "sign_flip_vs_A2": flip,
            # The same comparison on the arm `headline_pairing` declares. A
            # consumer reading only `sign_flip_vs_A2` is reading the Plancherel
            # arm — which is the legacy field name, kept because siblings read
            # it, so the headline answer needs its own key rather than a
            # silent re-meaning of that one.
            "A2_P_total_wenzl_sign": a2_wenzl_sign,
            "sign_flip_vs_A2_wenzl": flip_wenzl,
            "sign_flip_arms_agree": (None if (flip is None or flip_wenzl is None)
                                     else bool(flip == flip_wenzl)),
        },
        "verdict": verdict,
        "scope": (
            "scope-(a): decides the A=3 SIGN of tr_M(ρ·Ω₂) and its relation to the A=2 sign. "
            "Dimensionless structural datum. Does NOT reproduce any MeV (open Δ_λ gate — a "
            "number would be a fit). Does NOT assert a physical binding-sign convention "
            "(qou-v7ro / PR #6077, cited not re-derived). No fit; nothing inverted; nothing wired."
        ),
        "wired": False,
        "notes": ("Thread-A takeover follow-on: the A≥3 half the merged deuteron-magnus-omega2 "
                  "audit (2026-08-29) left untested. Same construction as "
                  "deuteron_magnus_omega2_sign_probe.py (qou-dp32) on the triton (H₉). Cites "
                  "qou-v7ro/#6077 for the sign convention; does not re-derive it."),
    }

    from witness_base import WitnessBuilder as _WB
    witness.setdefault("scriptFile", os.path.basename(__file__))
    _WB.stamp_staleness_metadata(witness, script_path=__file__, engine=None, q0_anchor="proton")

    out = os.path.join(os.path.dirname(__file__), "triton-magnus-omega2-sign.witness.json")
    atomic_write_json(out, witness, indent=1, ensure_ascii=True)

    print(f"\nq0={mp.nstr(Q0,17)}  triton word: {mult}  ({len(gens)} crossings, 9 strands, H_9)")
    print(f"P_control (ρ=I, must be 0) = {mp.nstr(P_ctrl, 6)}  -> vanishes: {ctrl_ok}")
    print(f"P_total(A=3) = {mp.nstr(P_total, 8)}   sign = {P_sign:+d}   "
          f"(per-partition {npos}+ / {nneg}-)   [Plancherel arm]")
    print(f"P_total_wenzl(A=3) = {mp.nstr(P_wenzl, 8)}   sign = {P_wenzl_sign:+d}"
          f"   [HEADLINE, production Markov weight]")
    print(f"A=2 sign was {a2_sign:+d} (Plancherel) / "
          f"{a2_wenzl_sign if a2_wenzl_sign is None else format(a2_wenzl_sign, '+d')} (Wenzl)"
          f"   ->   sign_flip = {flip} (Plancherel) / {flip_wenzl} (Wenzl)")
    print(f"\n[verdict] {verdict}")
    print(f"wrote {out}")
    assert ctrl_ok, "control tr_M(Ω₂) must vanish by cyclicity"
    print("CONTROL ASSERTION PASSES")


if __name__ == "__main__":
    main()
