"""Generate `QOU/Core/HeckeBlockTLHecke{51,33,32,41}.lean` (`hecke_block_core.to_core`, bean qou-tnz3): each TL standard module is its Hecke block.

Thread "Model JWST little red dots as aeon relics", owner 2026-11-29 ("lean prove what you can");
coordinator 2026-11-29: do the remaining blocks (5,1), (3,3), (3,2) and (4,1).

`YoungTL6.lean` and `HoefsmitOrth42.lean` do this for (4,2). This script does the same for the other
two-row blocks the pair and bond results use, one self-contained file per block:

- Young's rational seminormal form `young k q` on the corpus's standard tableaux, written as
  `(dY q)⁻¹ • youngP_k`; an explicit polynomial intertwiner `tlIso` from the TL standard module
  (`BondCubicTL6` for H_6, `BondCubicTL` for H_5), solved exactly in sympy (unique up to a scalar),
  and its reduced adjugate, `tlIso * tlIsoAdj = tlIsoAdj * tlIso = dT * 1`;
- Hoefsmit's orthogonal form `orth k q`, with a, a', b = sqrt|a a' + 1| taken from
  `QOU.Mass.HoefsmitOrth42` (defined there literally as in `computations/hoefsmit_mpmath.py`), and
  a diagonal `D` with `D * young_k = orth_k * D`;
- the consequences, via `QOU.Mass.HeckeTransport`: every braid word has the same trace on the TL
  module and in the orthogonal form (`orth_word_trace`), and the bond cubic holds in the orthogonal
  form (`orth_bondCubic`).

Every entry is checked in Lean (`linear_combination` against q*qi = 1, or `ring`). No number is read.

Usage: PYTHONPATH=tools/pyhecke/python python3 tl_hecke_block_lean_gen.py [--check]
"""
from __future__ import annotations

import re
import sys
import textwrap
from pathlib import Path

import sympy as sp

sys.path.insert(0, str(Path(__file__).resolve().parent))

import hoefsmit_orth42_lean_gen as H  # noqa: E402
import young_tl6_lean_gen as Y  # noqa: E402
import hecke_block_core as HC  # noqa: E402

G = Y.G
q, qi = Y.q, Y.qi
L, mat, OPTS = Y.L, Y.mat, H.OPTS
OUTDIR = Y.OUT.parent

BLOCKS = {
    "51": dict(shape=(5, 1), N=6, p=4, tl="tlE{i}S6D4", bond="bondS6D4", mod="BondCubicTL6"),
    "33": dict(shape=(3, 3), N=6, p=0, tl="tlE{i}S6D0", bond="bondS6D0", mod="BondCubicTL6"),
    "32": dict(shape=(3, 2), N=5, p=1, tl="tlE{i}D1", bond="bondD1", mod="BondCubicTL"),
    "41": dict(shape=(4, 1), N=5, p=3, tl="tlE{i}D3", bond="bondD3", mod="BondCubicTL"),
}

H.POSF["q ^ 4 - q ^ 2 + 1"] = "nlinarith [sq_nonneg (q ^ 2 - 1)]"
H.POSF["q ^ 8 + q ^ 6 + q ^ 4 + q ^ 2 + 1"] = "positivity"
H.POSF["q ^ 2 + q - 1"] = "nlinarith"
NZ = H.NZ + """  have f7 : q ^ 4 - q ^ 2 + 1 ≠ 0 := by nlinarith [sq_nonneg (q ^ 2 - 1)]
  have n12 : q ^ 12 - 1 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (12:ℕ) ≠ 0); linarith
  have m12 : 1 - q ^ 12 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (12:ℕ) ≠ 0); linarith
  have n10 : q ^ 10 - 1 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (10:ℕ) ≠ 0); linarith
  have m10 : 1 - q ^ 10 ≠ 0 := by have := one_lt_pow₀ hq (by norm_num : (10:ℕ) ≠ 0); linarith
"""


def nz_facts(exprs):
    """`have` lines proving every irreducible factor of `exprs` nonzero for q > 1."""
    fs = []
    for e in exprs:
        for f, _ in sp.factor_list(e)[1]:
            s = L(f)
            if s not in fs:
                fs.append(s)
    return "".join(f"  have z{k} : {s} ≠ 0 := (show (0:ℝ) < {s} by {H.POSF[s]}).ne'\n"
                   for k, s in enumerate(fs)), [f"z{k}" for k in range(len(fs))]


def shared_values():
    """Names of the `hA_*`, `hA'_*`, `hB_*_sq`, `hB_*_pos` theorems `HeckeBlockHoefsmitOrth42` proves."""
    src = (HC.CORE / "HeckeBlockHoefsmitOrth42.lean").read_text()
    return re.findall(r"^theorem (h[AB]'?_\w+)", src, re.M)


def open_shared(src):
    """Extend the `open QOU.Mass.HoefsmitOrth42` line by the shared value theorems `src` uses."""
    used = [s for s in shared_values() if re.search(rf"(?<![\w']){re.escape(s)}(?![\w'])", src)]
    names = textwrap.fill(" ".join(["hA", "hA'", "hB"] + used), 98, initial_indent="  ",
                          subsequent_indent="  ")
    old = "open QOU.Mass.HoefsmitOrth42 (hA hA' hB)\n"
    assert src.count(old) == 1
    return src.replace(old, f"open QOU.Mass.HoefsmitOrth42 (\n{names})\n")


def orth_section(shape, N, K, n, pairs, YP, Mn, title):
    """The orthogonal form, the rescaling `hoefsmitD` and `orth_intertwine_k`, as Lean source.

    The values `hA_*`, `hA'_*`, `hB_*` that `HeckeBlockHoefsmitOrth42` already proves are not
    restated; `open_shared` brings them into scope.
    """
    shared = set(shared_values())
    out = []
    # ---- orthogonal form ----
    from hecke_characters import standard_young_tableaux
    syts, _, contents = standard_young_tableaux(shape)
    rhos = sorted({contents[syts[i][k + 1]] - contents[syts[i][k]] for i in range(n) for k in range(1, N)})
    brhos = sorted({r for prs in pairs for (_, _, r) in prs})
    rr = {r: sp.factor(H.h_a(r) * H.h_a(-r) + 1) for r in brhos}

    def frac(e):
        num, den = sp.fraction(sp.factor(e))
        if den == 1:
            return L(num), None
        return f"({L(num)}) / ({H.prod_str(den)})", H.pos_term(den)

    nm, zi = H.nm, H.zi
    for r in rhos:
        for nmA, val in (("hA", H.h_a(r)), ("hA'", H.h_a(-r))):
            if f"{nmA}_{nm(r)}" in shared:
                continue
            fs, dp = frac(val)
            out.append(OPTS + f"theorem {nmA}_{nm(r)} (q : ℝ) (hq : 1 < q) : {nmA} {zi(r)} q = {fs} := by\n"
                       + NZ + (f"  rw [eq_div_iff (ne_of_gt {dp})]\n" if dp else "")
                       + f"  simp only [{nmA}]; norm_num\n  field_simp <;> ring\n")
    for r in brhos:
        if f"hB_{nm(r)}_sq" in shared:
            continue
        num, den = sp.fraction(rr[r])
        expr = f"{H.prod_str(num)} / ({H.prod_str(den)})"
        da, dap = frac(H.h_a(r))[1], frac(H.h_a(-r))[1]
        out.append(OPTS + f"theorem hB_{nm(r)}_sq (q : ℝ) (hq : 1 < q) : hB {zi(r)} q ^ 2 = {expr} := by\n"
                   + NZ + f"  have hr : hA {zi(r)} q * hA' {zi(r)} q + 1 = {expr} := by\n"
                   f"    rw [hA_{nm(r)} q hq, hA'_{nm(r)} q hq, div_mul_div_comm,\n"
                   f"      div_add_one (mul_ne_zero (ne_of_gt {da})\n        (ne_of_gt {dap})),\n"
                   f"      div_eq_div_iff (mul_ne_zero (ne_of_gt {da})\n"
                   f"        (ne_of_gt {dap})) (ne_of_gt {H.pos_term(den)})]\n    ring\n"
                   f"  rw [hB, Real.sq_sqrt (abs_nonneg _), hr,\n"
                   f"    abs_of_pos (div_pos {H.pos_term(num)}\n      {H.pos_term(den)})]\n")
        out.append(f"theorem hB_{nm(r)}_pos (q : ℝ) (hq : 1 < q) : 0 < hB {zi(r)} q := by\n"
                   f"  have h := hB_{nm(r)}_sq q hq\n"
                   f"  have hpos : 0 < hB {zi(r)} q ^ 2 := by\n"
                   f"    rw [h]; exact div_pos {H.pos_term(num)}\n      {H.pos_term(den)}\n"
                   f"  have hnn : 0 ≤ hB {zi(r)} q := Real.sqrt_nonneg _\n"
                   f"  refine lt_of_le_of_ne hnn fun h0 => ?_\n"
                   f"  rw [← h0] at hpos; simp at hpos\n")
    nb = len(brhos)
    vec = {0: (0,) * nb}
    edges = [(i, j, r) for prs in pairs for (i, j, r) in prs]

    def unit(r):
        e = [0] * nb
        e[brhos.index(r)] = 1
        return e
    changed = True
    while changed:
        changed = False
        for i, j, r in edges:
            e = unit(r)
            if j in vec and i not in vec:
                vec[i] = tuple(a + c for a, c in zip(vec[j], e))
                changed = True
            elif i in vec and j not in vec:
                vec[j] = tuple(a - c for a, c in zip(vec[i], e))
                changed = True
    assert len(vec) == n, shape
    for i, j, r in edges:
        assert vec[i] == tuple(a + c for a, c in zip(vec[j], unit(r))), "inconsistent rescaling"
    mn = [min(v[t] for v in vec.values()) for t in range(nb)]
    vec = {i: tuple(v[t] - mn[t] for t in range(nb)) for i, v in vec.items()}

    def dstr(i):
        fs = []
        for t, r in enumerate(brhos):
            k = vec[i][t]
            if k:
                fs.append(f"hB {zi(r)} q" + (f" ^ {k}" if k > 1 else ""))
        return " * ".join(fs) if fs else "1"

    O, vals = [], []
    for k in range(K):
        Ok = [["0"] * n for _ in range(n)]
        vk = {}
        paired = set()
        for (i, j, r) in pairs[k]:
            Ok[i][i], Ok[j][j] = f"hA {zi(r)} q", f"hA' {zi(r)} q"
            Ok[i][j] = Ok[j][i] = f"hB {zi(r)} q"
            vk[(i, i)], vk[(j, j)] = ("hA", r), ("hA'", r)
            vk[(i, j)], vk[(j, i)] = ("one", r), ("bsq", r)
            paired |= {i, j}
        for i in range(n):
            if i not in paired:
                r = contents[syts[i][k + 2]] - contents[syts[i][k + 1]]
                Ok[i][i] = f"hA {zi(r)} q"
                vk[(i, i)] = ("hA", r)
        for i in range(n):
            for j in range(n):
                assert (YP[k][i, j] != 0) == ((i, j) in vk)
        O.append(Ok)
        vals.append(vk)
    dvec = ", ".join(dstr(i) for i in range(n))
    dinv = ", ".join(f"({dstr(i)})⁻¹" for i in range(n))
    out.append(f"""/-- The diagonal rescaling from Young's normalisation to Hoefsmit's orthogonal one. -/
noncomputable def hoefsmitD (q : ℝ) : {Mn} ℝ :=
  Matrix.diagonal ![{dvec}]

/-- Its inverse. -/
noncomputable def hoefsmitDInv (q : ℝ) : {Mn} ℝ :=
  Matrix.diagonal ![{dinv}]
""")
    bnz = "".join(f"  have b{nm(r)} : hB {zi(r)} q ≠ 0 := (hB_{nm(r)}_pos q hq).ne'\n" for r in brhos)
    for nme, lhs in (("hoefsmitD_mul_inv", "hoefsmitD q * hoefsmitDInv q"),
                     ("hoefsmitD_inv_mul", "hoefsmitDInv q * hoefsmitD q")):
        out.append(f"theorem {nme} (q : ℝ) (hq : 1 < q) : {lhs} = 1 := by\n" + bnz +
                   "  rw [hoefsmitD, hoefsmitDInv, Matrix.diagonal_mul_diagonal, ← Matrix.diagonal_one]\n"
                   "  congr 1; funext i; fin_cases i <;> simp <;> field_simp\n")
    out.append(f"/-- Hoefsmit's orthogonal `σ_{{k+1}}` on `{title}`, exactly as in `hoefsmit_mpmath.py`. -/\n"
               f"noncomputable def orth (k : Fin {K}) (q : ℝ) : {Mn} ℝ :=\n  ![" +
               ",\n    ".join("!![" + ";\n      ".join(", ".join(O[k][i]) for i in range(n)) + "]"
                              for k in range(K)) + "] k\n")
    lem = {}
    for k in range(K):
        for (i, j), (kind, r) in vals[k].items():
            P = YP[k][i, j]
            key = (sp.srepr(P), kind, r)
            if key in lem:
                continue
            name = f"val{len(lem)}"
            lem[key] = name
            if kind == "one":
                tgt = "1"
                prf = ("  rw [inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq), mul_one]\n"
                       "  all_goals (simp only [dY] <;> ring)\n")
            else:
                if kind == "hA":
                    tgt, pre, val = f"hA {zi(r)} q", f"hA_{nm(r)} q hq", H.h_a(r)
                elif kind == "hA'":
                    tgt, pre, val = f"hA' {zi(r)} q", f"hA'_{nm(r)} q hq", H.h_a(-r)
                else:
                    tgt, pre, val = f"hB {zi(r)} q ^ 2", f"hB_{nm(r)}_sq q hq", rr[r]
                dp = frac(val)[1]
                if dp:
                    prf = (f"  rw [{pre}, eq_div_iff (ne_of_gt {dp}),\n"
                           "    mul_assoc, inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq)]\n"
                           "  all_goals (simp only [dY] <;> ring)\n")
                else:
                    prf = (f"  rw [{pre}, inv_mul_eq_iff_eq_mul₀ (dY_ne_zero q hq)]\n"
                           "  all_goals (simp only [dY] <;> ring)\n")
            out.append(OPTS + f"theorem {name} (q : ℝ) (hq : 1 < q) :\n    (dY q)⁻¹ * ({L(P)}) = {tgt} := by\n"
                       + prf)
    for k in range(K):
        cases = []
        for i in range(n):
            for j in range(n):
                base = (f"  · simp [hoefsmitD, young, youngP_{k + 1}, orth, Matrix.diagonal_mul,\n"
                        f"      Matrix.mul_diagonal, -mul_eq_mul_left_iff, -mul_eq_mul_right_iff]")
                if (i, j) in vals[k]:
                    kind, r = vals[k][(i, j)]
                    name = lem[(sp.srepr(YP[k][i, j]), kind, r)]
                    base += f" <;>\n      linear_combination ({dstr(i)}) * {name} q hq"
                cases.append(base)
        out.append(OPTS + f"""/-- **Young to Hoefsmit**: `hoefsmitD · σ_{k + 1}^{{Young}} = σ_{k + 1}^{{orth}} · hoefsmitD`. -/
theorem orth_intertwine_{k + 1} (q : ℝ) (hq : 1 < q) :
    hoefsmitD q * young {k} q = orth {k} q * hoefsmitD q := by
  ext a b; fin_cases a <;> fin_cases b
""" + "\n".join(cases) + "\n")
    return out


def render(tag):
    b = BLOCKS[tag]
    shape, N, p = b["shape"], b["N"], b["p"]
    tlE = [b["tl"].format(i=i + 1) for i in range(N - 1)]
    Ms, dim, pairs = Y.young(shape)
    Bs, E = G.mats(p, N)
    n = len(Bs)
    assert n == dim, (tag, n, dim)
    S = [(q * sp.eye(n) - e).subs(qi, 1 / q) for e in E]
    T = sp.Matrix(n, n, sp.symbols("t0:%d" % (n * n)))
    eqs = []
    for k in range(N - 1):
        eqs += [sp.numer(sp.together(e)) for e in T * S[k] - Ms[k] * T]
    sol = sp.solve(eqs, list(T), dict=True)
    assert len(sol) == 1, tag
    Ts = T.subs(sol[0])
    free = sorted(Ts.free_symbols - {q}, key=str)
    assert len(free) == 1, (tag, free)
    Ts = Ts.subs(free[0], 1)
    _, TP = Y.poly_scale(Ts)
    TP = (TP / sp.gcd_list([e for e in TP if e != 0])).applyfunc(lambda e: sp.expand(sp.cancel(e)))
    for k in range(N - 1):
        assert (TP * S[k] - Ms[k] * TP).applyfunc(sp.simplify) == sp.zeros(n, n)
    dY = sp.lcm([Y.poly_scale(Mk)[0] for Mk in Ms])
    YP = [(Mk * dY).applyfunc(lambda e: sp.expand(sp.cancel(e))) for Mk in Ms]
    adj = TP.adjugate().applyfunc(sp.expand)
    g = sp.gcd_list([e for e in adj if e != 0])
    adj = (adj / g).applyfunc(lambda e: sp.expand(sp.cancel(e)))
    dT = sp.factor(sp.cancel(TP.det() / g))
    assert dT.free_symbols <= {q} and dT != 0
    K = N - 1
    Mn = f"Matrix (Fin {n}) (Fin {n})"
    title = f"({shape[0]},{shape[1]})"
    out = [f"""import QOU.MassTheory.{b['mod']}
import QOU.MassTheory.HoefsmitOrth42
import QOU.MassTheory.HeckeTransport

/-!
# The Temperley–Lieb module `{b['bond'][4:]}` is the Hecke block `{title}`

`QOU.Mass.{b['mod']}` works on a Temperley–Lieb standard module of `TL_{N}` through
`σᵢ ↦ q − Eᵢ`. This file identifies it with the `H_{N}(q)` irreducible `{title}` as the corpus
computes it (`computations/hoefsmit_mpmath.py`).

`young k q` is Hoefsmit's seminormal `σ_{{k+1}}` in Young's rational normalisation, on the corpus's
standard tableaux, written `(dY q)⁻¹ • youngP_k`. `tlIso` is a polynomial intertwiner from the TL
module (`intertwine_k`), invertible up to the scalar `dT q ≠ 0` (`tlIso_mul_adj`, `tlIso_adj_mul`).
`orth k q` is Hoefsmit's orthogonal form, with `hA`, `hA'`, `hB` from `QOU.Mass.HoefsmitOrth42`, and
`hoefsmitD` conjugates Young's form to it (`orth_intertwine_k`). The consequences are
`orth_word_trace` (every braid word has the same trace on the TL module and in `orth`) and
`orth_bondCubic`.

Generated by `computations/probes/tl_hecke_block_lean_gen.py`. Nothing numerical enters.
-/

namespace QOU.Mass.TLHecke{tag}

open QOU.Mass.{b['mod']} QOU.Mass.HeckeTransport QOU.Mass.BondRecurrence
open QOU.Mass.HoefsmitOrth42 (hA hA' hB)

/-- The common denominator of the seminormal matrices. -/
def dY {{R : Type*}} [CommRing R] (q : R) : R := {L(dY)}

/-- The scalar `tlIso · tlIsoAdj`. -/
def dT {{R : Type*}} [CommRing R] (q : R) : R := {L(dT)}

variable {{R : Type*}} [CommRing R]
"""]
    for k in range(K):
        out.append(f"set_option maxHeartbeats 8000000 in\n/-- `dY · σ_{k + 1}` in the seminormal model, "
                   f"a polynomial matrix. -/\ndef youngP_{k + 1} (q : R) : {Mn} R :=\n  {mat(YP[k], n)}\n")
    out.append(f"set_option maxHeartbeats 8000000 in\n/-- The intertwiner from the TL module to the "
               f"seminormal block. -/\ndef tlIso (q : R) : {Mn} R :=\n  {mat(TP, n)}\n")
    out.append(f"set_option maxHeartbeats 8000000 in\n/-- The adjugate of `tlIso` divided by the gcd "
               f"of its entries. -/\ndef tlIsoAdj (q : R) : {Mn} R :=\n  {mat(adj, n)}\n")
    for k in range(K):
        Sk = q * sp.eye(n) - E[k]
        Z = (TP * (Sk * dY)).applyfunc(sp.expand) - (YP[k] * TP).applyfunc(sp.expand)
        out.append(OPTS + f"theorem intertwineP_{k + 1} (q qi : R) (hq : q * qi = 1) :\n"
                   f"    tlIso q * (dY q • (q • 1 - {tlE[k]} q qi)) = youngP_{k + 1} q * tlIso q := by\n"
                   f"  simp only [tlIso, youngP_{k + 1}, {tlE[k]}, dY]\n"
                   f"  ext a b; fin_cases a <;> fin_cases b\n" + "\n".join(Y.entry_cases(Z, n)) + "\n")
    for name, lhs, Z in (("tlIso_mul_adj", "tlIso q * tlIsoAdj q", TP * adj - dT * sp.eye(n)),
                         ("tlIso_adj_mul", "tlIsoAdj q * tlIso q", adj * TP - dT * sp.eye(n))):
        assert Z.applyfunc(sp.expand) == sp.zeros(n, n)
        out.append(OPTS + f"theorem {name} (q : R) : {lhs} = dT q • (1 : {Mn} R) := by\n"
                   f"  simp only [tlIso, tlIsoAdj, dT]\n"
                   f"  ext a b; fin_cases a <;> fin_cases b <;>\n"
                   f"    simp [Matrix.mul_apply, Fin.sum_univ_succ, Matrix.one_apply] <;> ring\n")
    ylist = ", ".join(f"youngP_{k + 1} q" for k in range(K))
    out.append(f"""/-! ### Over `ℝ`, `qi = q⁻¹`, `q > 1` -/

/-- Hoefsmit's seminormal `σ_{{k+1}}` on `{title}`, Young's normalisation. -/
def young (k : Fin {K}) (q : ℝ) : {Mn} ℝ :=
  (dY q)⁻¹ • ![{ylist}] k
""")
    zY, zYn = nz_facts([dY])
    zT, zTn = nz_facts([dT])
    out.append(f"theorem dY_ne_zero (q : ℝ) (hq : 1 < q) : dY q ≠ 0 := by\n{zY}"
               f"  simp [dY, {', '.join(zYn)}]\n")
    out.append(f"theorem dT_ne_zero (q : ℝ) (hq : 1 < q) : dT q ≠ 0 := by\n{zT}"
               f"  simp [dT, {', '.join(zTn)}]\n")
    for k in range(K):
        out.append(f"""/-- **Intertwining**: `tlIso · σ_{k + 1}^{{TL}} = σ_{k + 1}^{{Young}} · tlIso`. -/
theorem intertwine_{k + 1} (q : ℝ) (hq : 1 < q) :
    tlIso q * (q • 1 - {tlE[k]} q q⁻¹) = young {k} q * tlIso q := by
  have hq0 : q ≠ 0 := by positivity
  have h := intertwineP_{k + 1} q q⁻¹ (mul_inv_cancel₀ hq0)
  rw [Matrix.mul_smul] at h
  simp only [young, Matrix.cons_val, Matrix.smul_mul, ← h, smul_smul,
    inv_mul_cancel₀ (dY_ne_zero q hq), one_smul]
""")
    out += orth_section(shape, N, K, n, pairs, YP, Mn, title)
    # ---- consequences ----
    tl_list = ", ".join(f"{e} q q⁻¹" for e in tlE)
    icases = "\n".join(f"  · exact intertwine_{k + 1} q hq" for k in range(K))
    ocases = "\n".join(f"  · exact orth_intertwine_{k + 1} q hq" for k in range(K))
    out.append(f"""/-! ### Consequences -/

/-- `σ_{{k+1}}` on the TL module, at `qi = q⁻¹`. -/
def tlSigma (k : Fin {K}) (q : ℝ) : {Mn} ℝ := q • 1 - ![{tl_list}] k

/-- `σ_{{k+1}}⁻¹` on the TL module, at `qi = q⁻¹`. -/
def tlSigmaInv (k : Fin {K}) (q : ℝ) : {Mn} ℝ := q⁻¹ • 1 - ![{tl_list}] k

/-- `σ_{{k+1}}⁻¹` in the orthogonal form: `σ − (q − q⁻¹)`. -/
noncomputable def orthInv (k : Fin {K}) (q : ℝ) : {Mn} ℝ := orth k q - (q - q⁻¹) • 1

/-- The composite intertwiner `hoefsmitD · tlIso`, from the TL module to the orthogonal form. -/
noncomputable def fullIso (q : ℝ) : {Mn} ℝ := hoefsmitD q * tlIso q

/-- Its inverse up to `dT`. -/
noncomputable def fullIsoAdj (q : ℝ) : {Mn} ℝ := tlIsoAdj q * hoefsmitDInv q

section Real

variable (q : ℝ) (hq : 1 < q)
include hq

theorem young_sigma (k : Fin {K}) : tlIso q * tlSigma k q = young k q * tlIso q := by
  fin_cases k
{icases}

theorem orth_sigma (k : Fin {K}) : hoefsmitD q * young k q = orth k q * hoefsmitD q := by
  fin_cases k
{ocases}

theorem full_sigma (k : Fin {K}) : fullIso q * tlSigma k q = orth k q * fullIso q := by
  rw [fullIso, mul_assoc, young_sigma q hq, ← mul_assoc, orth_sigma q hq, mul_assoc]

theorem full_sigmaInv (k : Fin {K}) : fullIso q * tlSigmaInv k q = orthInv k q * fullIso q := by
  have hsplit : tlSigmaInv k q = tlSigma k q - (q - q⁻¹) • 1 := by
    rw [tlSigmaInv, tlSigma, sub_smul]; abel
  rw [hsplit, mul_sub, full_sigma q hq, orthInv, sub_mul, Matrix.mul_smul, Matrix.smul_mul, mul_one,
    one_mul]

theorem fullIso_mul_adj : fullIso q * fullIsoAdj q = dT q • 1 := by
  rw [fullIso, fullIsoAdj, mul_assoc, ← mul_assoc (tlIso q), tlIso_mul_adj, Matrix.smul_mul,
    one_mul, Matrix.mul_smul, hoefsmitD_mul_inv q hq]

theorem fullIso_adj_mul : fullIsoAdj q * fullIso q = dT q • 1 := by
  rw [fullIso, fullIsoAdj, mul_assoc, ← mul_assoc (hoefsmitDInv q), hoefsmitD_inv_mul q hq, one_mul,
    tlIso_adj_mul]

/-- **Every braid word has the same trace on the TL module and in Hoefsmit's orthogonal
`{title}`.** -/
theorem orth_word_trace (w : List (Fin {K} × Bool)) :
    Matrix.trace (wordEval (orth · q) (orthInv · q) w) =
      Matrix.trace (wordEval (tlSigma · q) (tlSigmaInv · q) w) :=
  trace_word_eq_of_intertwine (dT_ne_zero q hq) (fullIso_mul_adj q hq) (fullIso_adj_mul q hq)
    (full_sigma q hq) (full_sigmaInv q hq) w

/-- **The bond cubic in Hoefsmit's orthogonal `{title}`.** -/
theorem orth_bondCubic :
    BondCubic ((q - q⁻¹) ^ 2) (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) := by
  have hq0 : q ≠ 0 := by positivity
  have h : fullIso q * {b['bond']} q q⁻¹ =
      (orth 2 q * orthInv 3 q * orth 1 q * orthInv 2 q) * fullIso q :=
    intertwine_mul (intertwine_mul (intertwine_mul (full_sigma q hq 2) (full_sigmaInv q hq 3))
      (full_sigma q hq 1)) (full_sigmaInv q hq 2)
  exact bondCubic_of_intertwine (dT_ne_zero q hq) (fullIso_mul_adj q hq) h
    ({b['bond']}_cubic q q⁻¹ (mul_inv_cancel₀ hq0))

end Real

end QOU.Mass.TLHecke{tag}
""")
    return "\n".join(out)


def main():
    tags = [a for a in sys.argv[1:] if not a.startswith("--")] or list(BLOCKS)
    bad = 0
    for tag in tags:
        out = HC.CORE / f"HeckeBlockTLHecke{tag}.lean"
        src = open_shared(HC.to_core(render(tag)))
        if "--check" in sys.argv:
            ok = out.exists() and out.read_text() == src
            print(out.name, "is current" if ok else "is STALE")
            bad += not ok
        else:
            out.write_text(src)
            print("wrote", out)
    sys.exit(1 if bad else 0)


if __name__ == "__main__":
    main()
