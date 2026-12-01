"""F8o: the (3,1) block of H4 at q = 2: GT idempotents e_TT and root vectors X_ST (exact rationals).

Owner ruling (via lead, 2026-12-01): gluon octet = eigenvectors of the Gelfand–Tsetlin Cartan
(Jucys–Murphy elements) in the (3,1) block of H4: 6 root vectors + 2 Cartan elements.
Tableaux of shape (3,1): a = 123/4, b = 124/3, c = 134/2 (contents of boxes 1..4).
Exact sympy rationals; no float64. Emits Lean data and proofs for QOU/MassTheory/MTower/H4Octet.lean.
"""
from __future__ import annotations
import sys
from pathlib import Path
import sympy as sp

sys.path.insert(0, str(Path(__file__).parent))
import f8n_gen_h4_blocks as B  # noqa: E402
import f8m_gen_h4_results as M  # noqa: E402
from f8m_gen_h4 import WORD, ORDER, left_rows  # noqa: E402

Q = sp.Integer(2)
H = Q - 1 / Q
SUB = {B.q: Q, B.qi: 1 / Q}
LW = {2: [0, 0], 3: [1, 0, 0, 1], 4: [2, 1, 0, 0, 1, 2]}
CONT = {"a": (0, 1, 2, -1), "b": (0, 1, -1, 2), "c": (0, -1, 1, 2)}
ROOTW = {("a", "b"): [2], ("a", "c"): [2, 1], ("b", "a"): [2], ("b", "c"): [1],
         ("c", "a"): [1, 2], ("c", "b"): [1]}
WORDS = [WORD[ORDER[j]] for j in range(24)]


def R(v, w):
    v = list(v)
    for i in w:
        v = [v[j] + (H * v[k] if d else 0) for k, (j, d) in enumerate(M.ROWS[i])]
    return v


def Lft(v, w):
    v = list(v)
    for i in reversed(w):
        rows = left_rows(i)
        v = [v[j] + (H * v[k] if d else 0) for k, (j, d) in enumerate(rows)]
    return v


def mul(u, v):
    out = [sp.Integer(0)] * 24
    for j in range(24):
        if v[j] == 0:
            continue
        a = R(u, WORDS[j])
        out = [o + v[j] * x for o, x in zip(out, a)]
    return [sp.nsimplify(x) for x in out]


def ck(t, k):
    return Q ** (2 * CONT[t][k - 1])


E31 = [sp.nsimplify(sp.sympify(x).subs(SUB)) for x in B.vecs("31")[-1][1]]
lam = next(sp.Rational(a, b) for a, b in zip(mul(E31, E31), E31) if b != 0)
E31 = [sp.nsimplify(x / lam) for x in E31]


def eTT(t):
    v = E31
    for s in CONT:
        if s != t:
            lv = R(v, LW[3])
            v = [(a - ck(s, 3) * b) / (ck(t, 3) - ck(s, 3)) for a, b in zip(lv, v)]
    return [sp.nsimplify(x) for x in v]


E = {t: eTT(t) for t in CONT}
X = {st: mul(R(E[st[0]], w), E[st[1]]) for st, w in ROOTW.items()}


def lean(v):
    return "![" + ", ".join(f"({sp.sstr(x)} : ℚ)" for x in v) + "]"


HEADER = """import QOU.MassTheory.MTower.H4Blocks

/-!
# The gluon octet in the `(3,1)` block of `H₄`: Gelfand–Tsetlin Cartan and root vectors

Front F8o. Owner ruling via the lead, 2026-12-01: the gluon octet is the set of eigenvectors of the
Gelfand–Tsetlin Cartan (the Jucys–Murphy elements, chain `H₁ ⊂ H₂ ⊂ H₃ ⊂ H₄`) in the `(3,1)` block of
`H₄`: 6 root vectors and 2 Cartan elements.

**Exactness.** The block idempotent is proved for symbolic `q` in `H4Blocks` (`E31_idem`,
`E31_eigen`). This file proves (b) and (c) exactly at `q = 2` over `ℚ`, with `h = 3/2`. The data come
from `computations/probes/mtower/f8o_gen_h4_octet.py`; its exact sanity checks are re-proved here.
The ad-eigenvalue statement holds for every `q` by the ring lemma `ad_eigen_ring`.

**Tableaux of shape `(3,1)`**, with the Jucys–Murphy eigenvalues `L_k ↦ q^{2·content(k)}` at `q = 2`:

| | tableau | `(L₂, L₃, L₄)` |
|---|---|---|
| `a` | `123/4` | `(4, 16, 1/4)` |
| `b` | `124/3` | `(4, 1/4, 16)` |
| `c` | `134/2` | `(1/4, 4, 16)` |

`L₃` alone separates the three tableaux (`16, 1/4, 4`).

* **(a)** `E31q2_idem`: `E₃₁² = E₃₁` (`E31q2` is `E₃₁` at `q = 2`). `E31_split`: `E₃₁ = e_a + e_b + e_c`.
* **(b)** `e_s_e_t`: the GT idempotents are idempotent and pairwise orthogonal.
  `e_t_Rk`, `e_t_Lk`: `L_k` acts on `e_t` on both sides by the eigenvalue in the table. So the JM
  elements are diagonal in the GT basis of the block, with distinct eigenvalues.
* **(c)** Root vectors `X_ST = e_S · w · e_T` (`X_ST_def`; `w = σ₂, σ₁` or `σ₂σ₁`, `σ₁σ₂` for the
  non-adjacent pair `a, c`). They are nonzero (`X_ST_ne`) and satisfy
  **`ad(L_k) X_ST = (c_k(S) − c_k(T)) X_ST`** (`X_ST_adk`), where `ad(L) v = L·v − v·L`. Left
  multiplication is `mlc`, the model product by `H4Blocks.mulNF_act_e0`. The Cartan elements
  `e_a − e_b` and `e_b − e_c` have `ad = 0` (`Hab_adk`, `Hbc_adk`).

No `sorry`, no `Coev`.
-/

set_option autoImplicit false
set_option linter.unusedSimpArgs false
set_option linter.unusedTactic false
set_option linter.unnecessarySeqFocus false
set_option linter.unreachableTactic false

namespace QOU.MTower.H4Octet

open QOU.Machinery.H4 QOU.MTower.H4Blocks

/-- **In any ring:** if `L e = c_S e` and `f L = c_T f`, then `ad(L)(e y f) = (c_S − c_T)(e y f)`. -/
theorem ad_eigen_ring {K A : Type*} [CommRing K] [Ring A] [Algebra K A] (L e f y : A) (cS cT : K)
    (hS : L * e = cS • e) (hT : f * L = cT • f) :
    L * (e * y * f) - e * y * f * L = (cS - cT) • (e * y * f) := by
  rw [show L * (e * y * f) = L * e * y * f by noncomm_ring, hS, mul_assoc (e * y) f L, hT]
  simp only [smul_mul_assoc, mul_smul_comm, sub_smul]

theorem ml_sub' {R : Type*} [CommRing R] (h : R) (i : Fin 3) (u v : Fin 24 → R) :
    ml h i (u - v) = ml h i u - ml h i v := by
  fin_cases i <;> funext k <;> fin_cases k <;> simp [ml, ml0, ml1, ml2] <;> ring

theorem mlc_sub {R : Type*} [CommRing R] (h : R) (l : List (Fin 3)) :
    ∀ u v : Fin 24 → R, mlc h l (u - v) = mlc h l u - mlc h l v := by
  induction l with
  | nil => intro u v; rfl
  | cons i l ih => intro u v; simp only [mlc]; rw [ih, ml_sub']

theorem mulNF_add_left {R : Type*} [CommRing R] (h : R) (u u' v : Fin 24 → R) :
    mulNF h (u + u') v = mulNF h u v + mulNF h u' v := by
  unfold mulNF
  simp only [act_add, smul_add, Finset.sum_add_distrib]

theorem mulNF_add_right {R : Type*} [CommRing R] (h : R) (u v v' : Fin 24 → R) :
    mulNF h u (v + v') = mulNF h u v + mulNF h u v' := by
  unfold mulNF
  simp only [Pi.add_apply, add_smul, Finset.sum_add_distrib]

theorem mlc_act {R : Type*} [CommRing R] (h : R) (l w : List (Fin 3)) :
    ∀ v : Fin 24 → R, mlc h l (act h v w) = act h (mlc h l v) w := by
  induction l with
  | nil => intro v; rfl
  | cons i l ih => intro v; simp only [mlc]; rw [ih, act_ml]

theorem mlc_mulNF {R : Type*} [CommRing R] (h : R) (l : List (Fin 3)) (u v : Fin 24 → R) :
    mlc h l (mulNF h u v) = mulNF h (mlc h l u) v := by
  induction l generalizing u with
  | nil => rfl
  | cons i l ih => simp only [mlc]; rw [ih, mulNF_ml]

theorem mlc_root {R : Type*} [CommRing R] (h c : R) (l w : List (Fin 3)) (eS eT X : Fin 24 → R)
    (hX : mulNF h (act h eS w) eT = X) (heS : mlc h l eS = c • eS) :
    mlc h l X = c • X := by
  rw [← hX, mlc_mulNF, mlc_act, heS, act_smul, mulNF_smul_left]

/-- `h = q − q⁻¹` at `q = 2`. -/
abbrev hq : ℚ := 3 / 2

/-- `ad(L_k) v = L_k · v − v · L_k`. -/
def adL (k : ℕ) (v : Fin 24 → ℚ) : Fin 24 → ℚ :=
  match k with
  | 2 => mlc hq LZ2 v - act hq v LZ2
  | 3 => mlc hq LZ3 v - act hq v LZ3
  | _ => mlc hq LZ4 v - act hq v LZ4

/-- `mlc` is left multiplication in the model. -/
theorem mlc_is_mul (l : List (Fin 3)) (v : Fin 24 → ℚ) : mlc hq l v = mulNF hq (act hq e0 l) v :=
  (mulNF_act_e0 hq l v).symm
"""


def emit_right_eigen(o: list[str], name: str, vec: list, c2, c3, c4):
    # R2: LZ2 = [0, 0] (length 2)
    o.append(f"theorem {name}_R2 : act hq {name} LZ2 = ({sp.sstr(c2)} : ℚ) • {name} := by\n"
             f"  funext k; fin_cases k <;> simp [LZ2, act, ms, ms0, {name}] <;> norm_num\n")
    # R3: LZ3 = [1, 0, 0, 1] -> [1, 0] + [0, 1]
    m3 = R(vec, [1, 0])
    o.append(f"private def {name}_r3m : Fin 24 → ℚ := {lean(m3)}")
    o.append(f"private theorem {name}_r3m_eq : act hq {name} [1, 0] = {name}_r3m := by\n"
             f"  funext k; fin_cases k <;> simp [act, ms, ms0, ms1, {name}, {name}_r3m] <;> norm_num")
    o.append(f"theorem {name}_R3 : act hq {name} LZ3 = ({sp.sstr(c3)} : ℚ) • {name} := by\n"
             f"  change act hq (act hq {name} [1, 0]) [0, 1] = ({sp.sstr(c3)} : ℚ) • {name}\n"
             f"  rw [{name}_r3m_eq]; funext k; fin_cases k <;> simp [act, ms, ms0, ms1, {name}_r3m, {name}] <;> norm_num\n")
    # R4: LZ4 = [2, 1, 0, 0, 1, 2] -> [2, 1] + [0, 0] + [1, 2]
    m4a = R(vec, [2, 1])
    m4b = R(m4a, [0, 0])
    o.append(f"private def {name}_r4a : Fin 24 → ℚ := {lean(m4a)}")
    o.append(f"private def {name}_r4b : Fin 24 → ℚ := {lean(m4b)}")
    o.append(f"private theorem {name}_r4a_eq : act hq {name} [2, 1] = {name}_r4a := by\n"
             f"  funext k; fin_cases k <;> simp [act, ms, ms1, ms2, {name}, {name}_r4a] <;> norm_num")
    o.append(f"private theorem {name}_r4b_eq : act hq {name}_r4a [0, 0] = {name}_r4b := by\n"
             f"  funext k; fin_cases k <;> simp [act, ms, ms0, {name}_r4a, {name}_r4b] <;> norm_num")
    o.append(f"theorem {name}_R4 : act hq {name} LZ4 = ({sp.sstr(c4)} : ℚ) • {name} := by\n"
             f"  change act hq (act hq (act hq {name} [2, 1]) [0, 0]) [1, 2] = ({sp.sstr(c4)} : ℚ) • {name}\n"
             f"  rw [{name}_r4a_eq, {name}_r4b_eq]\n"
             f"  funext k; fin_cases k <;> simp [act, ms, ms1, ms2, {name}_r4b, {name}] <;> norm_num\n")


def emit_full() -> str:
    o = [HEADER.rstrip(), "", "-- generated by computations/probes/mtower/f8o_gen_h4_octet.py (q = 2, exact)"]
    o.append(f"def E31q2 : Fin 24 → ℚ := {lean(E31)}\n")
    for t in ("a", "b", "c"):
        o.append(f"def e{t} : Fin 24 → ℚ := {lean(E[t])}\n")
    for (s, t), x in X.items():
        o.append(f"def X{s}{t} : Fin 24 → ℚ := {lean(x)}\n")

    o.append("/-! ## Bruhat-tree left-multiplication tables on `ea`, `eb`, `ec` -/\n")
    for t in ("a", "b", "c"):
        rows_t = [Lft(E[t], w) for w in WORDS]
        for j in range(24):
            o.append(f"private def Le{t}_{j} : Fin 24 → ℚ := {lean(rows_t[j])}")
        for j, w in enumerate(WORDS):
            if j == 0:
                o.append(f"private theorem Le{t}_0_eq : mlc hq (word 0) e{t} = Le{t}_0 := by rfl")
            else:
                i = w[0]
                p = WORDS.index(w[1:])
                o.append(f"private theorem Le{t}_{j}_eq : mlc hq (word {j}) e{t} = Le{t}_{j} := by\n"
                         f"  change ml hq {i} (mlc hq (word {p}) e{t}) = Le{t}_{j}\n"
                         f"  rw [Le{t}_{p}_eq]; funext k; fin_cases k <;> simp [ml, ml{i}, Le{t}_{p}, Le{t}_{j}] <;> norm_num")
        arr = ", ".join(f"Le{t}_{j}" for j in range(24))
        cases = "; ".join(f"exact Le{t}_{j}_eq" for j in range(24))
        o.append(f"private def Le{t} : Fin 24 → Fin 24 → ℚ := ![{arr}]")
        o.append(f"private theorem hLe{t} : ∀ j, mlc hq (word j) e{t} = Le{t} j := by\n"
                 f"  intro j; fin_cases j; {cases}\n")

    o.append("/-! ## (a) & (b) the GT idempotents and `(3,1)` block idempotent at `q = 2` -/\n")
    o.append("theorem E31_split : ea + eb + ec = E31q2 := by\n"
             "  funext k; fin_cases k <;> simp [ea, eb, ec, E31q2] <;> norm_num\n")

    for s in ("a", "b", "c"):
        for t in ("a", "b", "c"):
            rhs = f"e{s}" if s == t else "0"
            defs_t = ", ".join(f"Le{t}_{j}" for j in range(24))
            o.append("set_option maxRecDepth 2048 in\n"
                     "set_option maxHeartbeats 2000000 in\n"
                     f"theorem e{s}_e{t} : mulNF hq e{s} e{t} = {rhs} := by\n"
                     f"  rw [mulNF_left_form]; simp_rw [hLe{t}]\n"
                     f"  funext k; fin_cases k <;> simp [Fin.sum_univ_succ, e{s}, Le{t}, {defs_t}] <;> norm_num\n")

    o.append("theorem E31q2_idem : mulNF hq E31q2 E31q2 = E31q2 := by\n"
             "  rw [← E31_split, mulNF_add_left, mulNF_add_left]\n"
             "  simp only [mulNF_add_right, ea_ea, ea_eb, ea_ec, eb_ea, eb_eb, eb_ec, ec_ea, ec_eb, ec_ec,\n"
             "    add_zero, zero_add]\n")

    for t in ("a", "b", "c"):
        c2, c3, c4 = ck(t, 2), ck(t, 3), ck(t, 4)
        emit_right_eigen(o, f"e{t}", E[t], c2, c3, c4)
        # L2: [0, 0] = 0 :: word 1
        o.append(f"theorem e{t}_L2 : mlc hq LZ2 e{t} = ({sp.sstr(c2)} : ℚ) • e{t} := by\n"
                 f"  change ml hq 0 (mlc hq (word 1) e{t}) = ({sp.sstr(c2)} : ℚ) • e{t}\n"
                 f"  rw [Le{t}_1_eq]; funext k; fin_cases k <;> simp [ml, ml0, Le{t}_1, e{t}] <;> norm_num\n")
        # L3: [1, 0, 0, 1] = 1 :: 0 :: word 4
        o.append(f"theorem e{t}_L3 : mlc hq LZ3 e{t} = ({sp.sstr(c3)} : ℚ) • e{t} := by\n"
                 f"  change ml hq 1 (ml hq 0 (mlc hq (word 4) e{t})) = ({sp.sstr(c3)} : ℚ) • e{t}\n"
                 f"  rw [Le{t}_4_eq]; funext k; fin_cases k <;> simp [ml, ml0, ml1, Le{t}_4, e{t}] <;> norm_num\n")
        # L4: [2, 1, 0, 0, 1, 2] = 2 :: 1 :: 0 :: word 10
        m_l4 = Lft(Lft(E[t], WORDS[10]), [0])
        o.append(f"private def e{t}_l4m : Fin 24 → ℚ := {lean(m_l4)}")
        o.append(f"private theorem e{t}_l4m_eq : ml hq 0 (mlc hq (word 10) e{t}) = e{t}_l4m := by\n"
                 f"  rw [Le{t}_10_eq]; funext k; fin_cases k <;> simp [ml, ml0, Le{t}_10, e{t}_l4m] <;> norm_num")
        o.append(f"theorem e{t}_L4 : mlc hq LZ4 e{t} = ({sp.sstr(c4)} : ℚ) • e{t} := by\n"
                 f"  change ml hq 2 (ml hq 1 (ml hq 0 (mlc hq (word 10) e{t}))) = ({sp.sstr(c4)} : ℚ) • e{t}\n"
                 f"  rw [e{t}_l4m_eq]; funext k; fin_cases k <;> simp [ml, ml1, ml2, e{t}_l4m, e{t}] <;> norm_num\n")

    o.append("/-! ## (c) the six root vectors `X_ST = e_S · w · e_T` -/\n")
    for (s, t), w in ROOTW.items():
        wl = "[" + ", ".join(str(i) for i in w) + "]"
        rw_vec = R(E[s], w)
        ms_used = ", ".join(sorted({f"ms{i}" for i in w}))
        defs_t = ", ".join(f"Le{t}_{j}" for j in range(24))
        o.append(f"private def Re_{s}{t}_w : Fin 24 → ℚ := {lean(rw_vec)}")
        o.append(f"private theorem Re_{s}{t}_w_eq : act hq e{s} {wl} = Re_{s}{t}_w := by\n"
                 f"  funext k; fin_cases k <;> simp [act, ms, {ms_used}, e{s}, Re_{s}{t}_w] <;> norm_num")
        o.append("set_option maxRecDepth 2048 in\n"
                 "set_option maxHeartbeats 2000000 in\n"
                 f"theorem X{s}{t}_def : mulNF hq (act hq e{s} {wl}) e{t} = X{s}{t} := by\n"
                 f"  rw [Re_{s}{t}_w_eq, mulNF_left_form]; simp_rw [hLe{t}]\n"
                 f"  funext k; fin_cases k <;> simp [Fin.sum_univ_succ, Re_{s}{t}_w, Le{t}, {defs_t}, X{s}{t}] <;> norm_num\n")
        nz = next(i for i in range(24) if X[(s, t)][i] != 0)
        fin_idx = f"(0 : Fin {24 - nz})"
        for _ in range(nz):
            fin_idx = f"Fin.succ ({fin_idx})"
        o.append(f"theorem X{s}{t}_ne : X{s}{t} ≠ 0 := by\n"
                 f"  intro h0\n"
                 f"  have := congrFun h0 ({fin_idx})\n"
                 f"  simp [X{s}{t}] at this\n")
        emit_right_eigen(o, f"X{s}{t}", X[(s, t)], ck(t, 2), ck(t, 3), ck(t, 4))
        for k in (2, 3, 4):
            cs_k = ck(s, k)
            ct_k = ck(t, k)
            o.append(f"theorem X{s}{t}_L{k} : mlc hq LZ{k} X{s}{t} = ({sp.sstr(cs_k)} : ℚ) • X{s}{t} := by\n"
                     f"  exact mlc_root hq _ LZ{k} {wl} e{s} e{t} X{s}{t} X{s}{t}_def e{s}_L{k}\n")
            o.append(f"/-- `ad(L{k}) X{s}{t} = (c{k}({s}) − c{k}({t})) X{s}{t}`. -/\n"
                     f"theorem X{s}{t}_ad{k} : adL {k} X{s}{t} = (({sp.sstr(cs_k)} : ℚ) - {sp.sstr(ct_k)}) • X{s}{t} := by\n"
                     f"  simp only [adL]\n"
                     f"  rw [X{s}{t}_L{k}, X{s}{t}_R{k}, sub_smul]\n")

    for (u, v) in [("a", "b"), ("b", "c")]:
        for k in (2, 3, 4):
            o.append(f"/-- The Cartan element `e{u} − e{v}` commutes with `L{k}`. -/\n"
                     f"theorem H{u}{v}_ad{k} : adL {k} (e{u} - e{v}) = 0 := by\n"
                     f"  simp only [adL]\n"
                     f"  rw [mlc_sub, act_sub, e{u}_L{k}, e{v}_L{k}, e{u}_R{k}, e{v}_R{k}, sub_self]\n")

    o.append("end QOU.MTower.H4Octet")
    return "\n".join(o) + "\n"


if __name__ == "__main__":
    assert mul(E31, E31) == E31
    for t in CONT:
        assert mul(E[t], E[t]) == E[t]
        for k in (2, 3, 4):
            assert R(E[t], LW[k]) == [ck(t, k) * x for x in E[t]]
    assert [sum(E[t][i] for t in CONT) for i in range(24)] == E31
    for (s, t), x in X.items():
        assert any(y != 0 for y in x)
        for k in (2, 3, 4):
            assert R(x, LW[k]) == [ck(t, k) * y for y in x]
            assert Lft(x, LW[k]) == [ck(s, k) * y for y in x]
    print(emit_full(), end="")
