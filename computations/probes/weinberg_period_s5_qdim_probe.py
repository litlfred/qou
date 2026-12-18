#!/usr/bin/env python3
"""Weinberg running period as the q-dimension of H^{1,0}(Bring) (beans qou-mr0u, qou-d69e).

Preregistration: computations/probes/PREREGISTRATION_weinberg_period_s5_qdim.md (written first).
Exact sympy only; no float, no measured value in the verdict. The comparison column reads the
existing witness weinberg-rg-running-and-kaon-pion-channel.witness.json and is printed AFTER the
verdict, never used by it.
"""
import itertools, json, sys
from pathlib import Path
ROOT = Path(__file__).resolve().parents[2]
sys.path[:0] = [str(ROOT / "computations" / "substrate")]
import sympy as sp
import young_qdim as Y   # symmetric q-hook dimension, corpus convention

q = Y.q
def qint(k): return Y.qint(k)

parts = [tuple(p) for p in Y.partitions(5)]
dimq = {p: sp.factor(Y.dim_q(p)) for p in parts}
dim1 = {p: int(sp.limit(Y.dim_q(p), q, 1)) for p in parts}

# every 4-dimensional S5-module: multisets of irreducibles with total classical dimension 4
mods = []
for r in range(1, 5):
    for combo in itertools.combinations_with_replacement(parts, r):
        if sum(dim1[p] for p in combo) == 4:
            mods.append((combo, sp.simplify(sum(Y.dim_q(p) for p in combo))))

cand = {"G_bring_genus": sp.Integer(4), "F_fibre_dressed": sp.expand(qint(2) ** 2),
        "Q_quantum_genus": sp.expand(qint(4))}
h10 = (2, 1, 1, 1)                      # H^{1,0}(Bring) ~ W (x) sgn = S^(2,1,1,1) (corpus, proved)
t_h10 = sp.simplify(Y.dim_q(h10))
survivors = [k for k, v in cand.items() if sp.simplify(v - t_h10) == 0]
F_is_any_dim4_module = any(sp.simplify(cand["F_fibre_dressed"] - m) == 0 for _, m in mods)
# bar normalisation: q^k * [4] is bar-even iff k = 0
k = sp.symbols("k", integer=True)
bar_even_monomials = [kk for kk in range(-6, 7)
                      if sp.simplify((q**kk * qint(4)) - (q**(-kk) * qint(4)).subs({})) == 0]
# c in t = 4 + c h^2 for the survivor
x = sp.symbols("x", positive=True)
h2 = (2 * sp.sinh(x)) ** 2
c_surv = {s: str(sp.nsimplify(sp.limit((cand[s].subs(q, sp.exp(x)) - 4) / h2, x, 0))) for s in survivors}

out = {
    "preregistration": "computations/probes/PREREGISTRATION_weinberg_period_s5_qdim.md",
    "dim_q_S5_irreps": {"".join(map(str, p)): {"dim": dim1[p], "dim_q": str(dimq[p])} for p in parts},
    "dim4_modules_qdims": sorted({str(m) for _, m in mods}),
    "H10_module": "S^(2,1,1,1) = W (x) sgn",
    "dim_q_H10": str(t_h10),
    "survivors_under_Pgen_Pdim_Pbar": survivors,
    "c_of_survivor": c_surv,
    "F_equals_qdim_of_some_dim4_S5_module": F_is_any_dim4_module,
    "bar_even_monomial_shifts_q^k[4]": bar_even_monomials,
    "sweedler_note": "t_S = 4 ln(1/(q^2-1))/(2 pi) diverges as q -> 1; not pruned here (premise not assumed)",
    "verdict": ("conditional on P-gen, P-dim, P-bar: t = [4]_q (c = 5/2); G is its q=1 shadow, F excluded "
                "(F is the q-dimension of no 4-dimensional S5-module). P-gen itself is not derived."),
}
# comparison column (after the verdict; read-only from the existing witness)
w = ROOT / "computations/probes/weinberg-rg-running-and-kaon-pion-channel.witness.json"
try:
    d = json.loads(w.read_text())["data"]["proton_anchor_evaluation"]["georgi_quinn_weinberg_1loop_trajectories_side_by_side"]
    keymap = {"G_bring_genus": "bring_bare_genus_g4_ln_8pi", "F_fibre_dressed": "bring_fibre_dressed_genus_qInt2_sq",
              "Q_quantum_genus": "bring_quantum_genus_qInt4", "S_sweedler_4hop": "sweedler_4hop_inv_q2_sub_1_pow4"}
    out["comparison_only_sin2_MZ_vs_PDG_0.23122"] = {kk: {arm: d[v][arm]["sin2_thetaW_MZ"][:12] for arm in ("mesonic_2mpi", "baryonic_mp_q0")}
                                              for kk, v in keymap.items()}
except Exception as e:  # comparison is optional
    out["comparison_only_sin2_MZ_vs_PDG_0.23122"] = f"unavailable: {e}"
out["selected"] = "none (Conditional on P-gen at most)"
print(json.dumps(out, indent=2))
Path(__file__).with_suffix(".out.json").write_text(json.dumps(out, indent=2) + "\n")
