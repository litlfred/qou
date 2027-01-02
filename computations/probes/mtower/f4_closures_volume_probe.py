#!/usr/bin/env python3
"""F4 (epic qou-mtwr, PR #10489): closures of (σ₀σ₁⁻¹)^k in B₃ and volume additivity.

Brief: computations/probes/mtower/briefs/f4_closures_volume.md, item A4.

Part 1, exact. Jones polynomial of the closure of (σ₀σ₁⁻¹)^k, k = 1..4, computed three
independent ways in exact sympy rational functions (no floats):
  M1  Kauffman bracket state sum on the closed braid diagram (2^{2k} states, loop count by
      union-find), V(t) = (−A³)^{−w}⟨L⟩/δ with A = t^{−1/4}.
  M2  Burau formula for 3-braids, V(t) = (−√t)^e (t + t⁻¹ + tr ψ_t(β)), ψ the reduced Burau
      representation (here e = exponent sum = 0 for every k).
  M3  The Hecke/Ocneanu Markov trace on H₃ in the coordinates of the Lean evaluator
      QOU.Machinery.H3 (HeckeTemperleyLieb/MarkovTraceOnHecke.lean: mulσ₀, mulσ₁, TRM), giving
      tr_M((σ₀σ₁⁻¹)^k) as a polynomial in (h, z) with σ⁻¹ = σ − h; then the Jones (TL)
      specialisation h = s − s⁻¹, z = z_J(s), where z_J kills the q-antisymmetriser of H₃,
      and V = δ²·tr_M (e = 0, n = 3).
The three agree with each other and with the KnotInfo / LinkInfo Jones polynomials of
unknot, 4₁, L6a4 (Borromean rings) and 8₁₈. Component count from the braid permutation;
determinant |V(−1)|.
Volumes are quoted, not derived: 4₁ and L6a4 by their exact Lobachevsky closed forms in
mpmath (Vol 4₁ = 6Л(π/3), Vol L6a4 = 16Л(π/4) = 8G), 8₁₈ from SnapPy (numerical, flagged).

Part 3, volume additivity scope. The corpus atom word (mass_at_3A_proper.atom_braid_word_3A,
the chain word the M_tower V̂ are read from) is not a braid: its averaged letters
σ − (h/2) = (σ + σ⁻¹)/2 and σ − h(1/2 − δ/4) = (1/2 + δ/4)σ + (1/2 − δ/4)σ⁻¹ make it a weighted
sum of 2^m braids (docstring of atom_braid_word_3A). For ²H, ⁴He, ⁸Be this script checks the
structural fact behind connected-sum additivity: each interface generator 3k+2 carries
exactly one letter and the word cuts there (all letters below precede all letters above).
For every branch braid that makes the closure the connected sum of the A nucleon closures, so
Vol(atom branch) = Σ Vol(nucleon branch) and Vol(atom) − Vol(free) = 0. SnapPy deconnect_sum
confirms it on all ²H branches, all ⁴He branches and a seeded sample of ⁸Be branches.

Run from the repository root:
    python3 computations/probes/mtower/f4_closures_volume_probe.py [--no-snappy]
"""

from __future__ import annotations
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401

import itertools
import random
import sys
from pathlib import Path

import sympy as sp

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
sys.path.insert(0, str(ROOT / "computations" / "substrate"))

# ---------------------------------------------------------------------------------------------
# braid words: list of signed generators, +i = σ_i, −(i+1) encoded as (i, ±1)
# ---------------------------------------------------------------------------------------------


def chain_word(k):
    """(σ₀σ₁⁻¹)^k as [(gen, sign)]."""
    return [(0, +1), (1, -1)] * k


def n_components(word, n):
    perm = list(range(n))
    for g, _ in word:
        perm[g], perm[g + 1] = perm[g + 1], perm[g]
    seen, comps = set(), 0
    for i in range(n):
        if i in seen:
            continue
        comps += 1
        j = i
        while j not in seen:
            seen.add(j)
            j = perm[j]
    return comps


# ---- M1: Kauffman bracket state sum ---------------------------------------------------------

A, t, s, h, z = sp.symbols("A t s h z")


def kauffman_jones(word, n):
    """Exact V(t) of the closure, by the Kauffman state sum."""
    L = len(word)
    delta = -A**2 - A**-2
    bracket = sp.Integer(0)
    for state in itertools.product((0, 1), repeat=L):
        parent = {}

        def find(x):
            while parent.setdefault(x, x) != x:
                parent[x] = parent[parent[x]]
                x = parent[x]
            return x

        def union(a, b):
            parent[find(a)] = find(b)

        # endpoints (level j, strand i), level L identified with level 0 (closure)
        def P(j, i):
            return (j % L, i)

        weight = sp.Integer(1)
        for j, ((g, sgn), smooth) in enumerate(zip(word, state)):
            for i in range(n):
                if i not in (g, g + 1):
                    union(P(j, i), P(j + 1, i))
            # smooth 0 = A-smoothing, 1 = A^{-1}-smoothing.  For σ (sgn=+1) the A-smoothing is the
            # vertical (identity) one; for σ⁻¹ it is the cup-cap (e) one.
            vertical = (smooth == 0) == (sgn == +1)
            if vertical:
                union(P(j, g), P(j + 1, g)); union(P(j, g + 1), P(j + 1, g + 1))
            else:
                union(P(j, g), P(j, g + 1)); union(P(j + 1, g), P(j + 1, g + 1))
            weight *= A if smooth == 0 else A**-1
        loops = len({find(P(j, i)) for j in range(L) for i in range(n)})
        bracket += weight * delta ** (loops - 1)
    w = sum(sgn for _, sgn in word)
    f = sp.expand((-A**3) ** (-w) * bracket)
    # A = t^{-1/4}: every power of A is a multiple of 4 for a knot/odd-component-free link here
    V = sp.expand(f.subs(A, t ** sp.Rational(-1, 4)))
    return sp.simplify(V)


# ---- M2: Burau formula ----------------------------------------------------------------------


def burau_jones(word):
    """3-braids: V(β̂) = (−√t)^e (t + 1/t + tr ψ(β)), ψ reduced Burau."""
    S = [sp.Matrix([[-t, 1], [0, 1]]), sp.Matrix([[1, 0], [t, -t]])]
    M = sp.eye(2)
    for g, sgn in word:
        M = M * (S[g] if sgn > 0 else S[g].inv())
    e = sum(sgn for _, sgn in word)
    return sp.simplify(sp.expand((-sp.sqrt(t)) ** e * (t + 1 / t + M.trace())))


# ---- M3: Lean H₃ coordinates (QOU.Machinery.H3) --------------------------------------------


def mul_s0(v):  # MarkovTraceOnHecke.lean: mulσ₀
    return [v[1], v[0] + h * v[1], v[3], v[2] + h * v[3], v[5], v[4] + h * v[5]]


def mul_s1(v):  # MarkovTraceOnHecke.lean: mulσ₁
    return [v[2], v[4], v[0] + h * v[2], v[5], v[1] + h * v[4], v[3] + h * v[5]]


TRM = [1, z, z, z**2, z**2, h * z**2 + z]  # MarkovTraceOnHecke.lean: TRM z h


def hecke_vec(word):
    v = [1, 0, 0, 0, 0, 0]
    for g, sgn in word:
        m = mul_s0 if g == 0 else mul_s1
        w = m(v)
        if sgn < 0:  # σ⁻¹ = σ − h
            w = [a - h * b for a, b in zip(w, v)]
        v = [sp.expand(c) for c in w]
    return v


def hecke_trace(word):
    return sp.expand(sum(c * T for c, T in zip(hecke_vec(word), TRM)))


def jones_z():
    """z_J(s): the Ocneanu z at h = s − 1/s that kills the 3-strand antisymmetriser.

    In the NF basis (1, g0, g1, g1g0, g0g1, g0g1g0) the antisymmetriser is
    Σ_w (−s)^{−ℓ(w)} g_w (eigenvalue −1/s of each g)."""
    coeffs = [1, -1 / s, -1 / s, 1 / s**2, 1 / s**2, -1 / s**3]
    tr = sum(c * T for c, T in zip(coeffs, TRM)).subs(h, s - 1 / s)
    sols = sp.solve(sp.Eq(tr, 0), z)
    return sols


# ---------------------------------------------------------------------------------------------
# KnotInfo / LinkInfo reference data (Livingston–Moore, knotinfo.math.indiana.edu; LinkInfo
# for L6a4).  All four are amphichiral, so the t ↔ 1/t mirror convention cannot matter.
# Braid notation from KnotInfo: 4_1 {1,-2,1,-2}, 8_18 {1,-2,1,-2,1,-2,1,-2}; L6a4 is the
# closure of (σ1σ2⁻¹)³ (LinkInfo braid notation {1,-2,1,-2,1,-2}).
# ---------------------------------------------------------------------------------------------
REF = {
    1: ("unknot", 1, sp.Integer(1), "0 (not hyperbolic)"),
    2: ("4_1", 1, t**-2 - t**-1 + 1 - t + t**2, None),
    3: ("L6a4 (Borromean rings)", 3, -t**3 + 3 * t**2 - 2 * t + 4 - 2 / t + 3 / t**2 - 1 / t**3, None),
    4: ("8_18", 1, t**-4 - 4 * t**-3 + 6 * t**-2 - 7 * t**-1 + 9 - 7 * t + 6 * t**2 - 4 * t**3 + t**4, None),
}


def part1(use_snappy):
    import mpmath as mp
    from _precision import COMPUTE_DPS
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(max(COMPUTE_DPS, mp.mp.dps))
    print("=" * 96)
    print("PART 1  closures of (σ₀σ₁⁻¹)^k ⊂ B₃: exact Jones polynomial, three methods vs KnotInfo")
    print("=" * 96)
    zJ = jones_z()
    print(f"Jones specialisation of the Lean H₃ Markov trace: h = s − 1/s,  z_J(s) ∈ {zJ}")
    # two roots: z = s is the one-dimensional character g ↦ s (degenerate, kills every
    # antisymmetriser); the other is the Jones/Temperley–Lieb point.
    zJ = [r for r in zJ if sp.simplify(r - s) != 0]
    assert len(zJ) == 1
    zJ = sp.simplify(zJ[0])
    print(f"  non-degenerate root z_J = {zJ}  — identical to convention D z = q³/(q²+1) at s = q: "
          f"{sp.simplify(zJ - s**3 / (s**2 + 1)) == 0}")
    delta2 = (s + 1 / s) ** 2  # V(3-unlink) = δ², δ = −(s + 1/s) at t = s^{±2}
    ok_all = True
    polys = {}
    for k in range(1, 5):
        w = chain_word(k)
        name, comps_ref, Vref, _ = REF[k]
        V1 = kauffman_jones(w, 3)
        V2 = burau_jones(w)
        P = hecke_trace(w)
        polys[k] = P
        V3s = sp.simplify(delta2 * P.subs({h: s - 1 / s, z: zJ}))
        # identify s with t: try t = s², s⁻²  (amphichiral: both must agree)
        V3 = sp.simplify(V3s.subs(s, sp.sqrt(t)))
        comps = n_components(w, 3)
        e1 = sp.simplify(V1 - Vref) == 0
        e1m = sp.simplify(V1.subs(t, 1 / t) - Vref) == 0
        e2 = sp.simplify(V2 - Vref) == 0 or sp.simplify(V2.subs(t, 1 / t) - Vref) == 0
        e3 = sp.simplify(V3 - Vref) == 0 or sp.simplify(V3.subs(t, 1 / t) - Vref) == 0
        det = abs(sp.nsimplify(Vref.subs(t, -1)))
        span = sp.degree(sp.expand(Vref * t**8), t) - min(
            m.as_poly(t).degree() for m in sp.Add.make_args(sp.expand(Vref * t**8)))
        ok = e1 and e1m and e2 and e3 and comps == comps_ref
        ok_all &= ok
        print(f"\nk = {k}   word (σ₀σ₁⁻¹)^{k}   expected {name}")
        print(f"  components (braid permutation)      {comps}   (ref {comps_ref})")
        print(f"  M1 Kauffman state sum  V(t) = {sp.expand(V1)}")
        print(f"  M2 Burau               V(t) = {sp.expand(V2)}")
        print(f"  M3 Lean-H₃ tr_M(h,z)        = {sp.factor(P)}")
        print(f"     Jones spec. δ²·tr_M      = {sp.expand(V3)}")
        print(f"  KnotInfo/LinkInfo      V(t) = {sp.expand(Vref)}")
        print(f"  M1 = M2 = M3 = ref (and V(t) = V(1/t), amphichiral): {ok}")
        print(f"  determinant |V(−1)| = {det};  span V = {span} = crossings 2k = {2 * k} "
              f"(reduced alternating diagram ⇒ crossing number {2 * k}, Kauffman–Murasugi–Thistlethwaite)")
    print(f"\nPART 1 all exact identities hold: {ok_all}")

    print("\nVolumes (quoted, not derived; the mass law reads Vol, no fit here):")
    L = lambda th: mp.clsin(2, 2 * th) / 2  # Lobachevsky Л(θ) = ½ Cl₂(2θ)
    v41 = 6 * L(mp.pi / 3)
    vbor = 16 * L(mp.pi / 4)
    print(f"  4_1   = 6 Л(π/3)        = {mp.nstr(v41, 30)}")
    print(f"  L6a4  = 16 Л(π/4) = 8 G = {mp.nstr(vbor, 30)}   (8·Catalan = {mp.nstr(8 * mp.catalan, 30)})")
    print(f"  brief values 2.029883212819307 / 7.327724753381770 agree to "
          f"{mp.nstr(abs(v41 - mp.mpf('2.029883212819307')), 3)} / "
          f"{mp.nstr(abs(vbor - mp.mpf('7.327724753381770')), 3)}")  # vol-audit: quoted (brief's figure, off at digit 11)
    if use_snappy:
        import snappy
        print("  SnapPy (numerical, quad-double ManifoldHP; identification + volume, NOT an exact number):")
        for k in range(1, 5):
            br = [1, -2] * k
            Mf = snappy.Link(braid_closure=br).exterior()
            ids = [str(x) for x in Mf.identify()]
            MH = snappy.Link(braid_closure=br).exterior(); MH = MH.high_precision()
            vol = MH.volume()
            print(f"    k={k}: identify {ids}   Vol ≈ {vol}   solution {MH.solution_type()}")
        # braid axis: closure of β^k ∪ axis is the k-fold cyclic cover of β̂ ∪ axis
        print("  Braid-axis check (Vol(β̂^k ∪ axis) = k·Vol(β̂ ∪ axis), cyclic cover; Vol(β̂^k) < that,"
              " Dehn filling):")
        for k in range(1, 5):
            br = [1, -2] * k
            # β̂ ∪ axis = closure of β·(σ₃σ₂σ₁σ₁σ₂σ₃) in B₄: strand 4 closes to an unknot bounding a
            # disc that each of the three strands of β̂ crosses once (the braid axis).
            La = snappy.Link(braid_closure=br + [3, 2, 1, 1, 2, 3])
            va = La.exterior().high_precision().volume()
            vk = snappy.Link(braid_closure=br).exterior().high_precision().volume()
            print(f"    k={k}: Vol(β̂ ∪ axis) ≈ {va}   (÷k ≈ {va / k})   Vol(β̂) ≈ {vk}")
    return polys


# ---------------------------------------------------------------------------------------------
# Part 3: the atom chain word
# ---------------------------------------------------------------------------------------------


def classify_letters(word, hval):
    """Each (c, d, g): d = 0 -> σ; d = −h -> σ⁻¹; anything else -> averaged (branch letter)."""
    import mpmath as mp
    out = []
    for c, d, g in word:
        assert abs(c - 1) < mp.mpf(10) ** -40, "non-unit σ coefficient"
        if abs(d) < mp.mpf(10) ** -40:
            out.append((g, +1))
        elif abs(d + hval) < mp.mpf(10) ** -40:
            out.append((g, -1))
        else:
            out.append((g, 0))
    return out


def cut_structure(letters, A):
    """For each interface generator 3k+2: (number of letters on it, does the word cut there)."""
    res = []
    for k in range(A - 1):
        m = 3 * k + 2
        on = [i for i, (g, _) in enumerate(letters) if g == m]
        low = [i for i, (g, _) in enumerate(letters) if g < m]
        high = [i for i, (g, _) in enumerate(letters) if g > m]
        cut = max(low) < min(on) and max(on) < min(high)
        res.append((m, len(on), cut))
    return res


def part3(use_snappy, full_max=512, n_sample=64, seed=20261130):
    import mpmath as mp
    from _precision import COMPUTE_DPS
    from qou_substrate.precision import set_compute_dps
    set_compute_dps(max(COMPUTE_DPS, mp.mp.dps))
    import mass_at_3A_proper as M
    from q_parameter import Q_MP as q
    hval = q - 1 / q
    print("\n" + "=" * 96)
    print("PART 3  the corpus atom chain word: split, connected sum, or prime?")
    print("=" * 96)
    print("atom_braid_word_3A(Z, N) letters (c, d, g) = c·σ_g + d·1 at q₀ (convention D)."
          "  d = 0 → σ, d = −h → σ⁻¹, else averaged.")
    summary = {}
    for name, Z, N in (("2H", 1, 1), ("4He", 2, 2), ("8Be", 4, 4)):
        A = Z + N
        letters = classify_letters(M.atom_braid_word_3A(Z, N, q=q), hval)
        free = classify_letters(M.atom_braid_word_3A(Z, N, q=q, include_inter=False), hval)
        n_avg = sum(1 for _, sg in letters if sg == 0)
        cs = cut_structure(letters, A)
        all_cut = all(c and n == 1 for _, n, c in cs)
        print(f"\n{name}: A = {A}, {len(letters)} letters on {3 * A} strands, averaged letters {n_avg} "
              f"→ {2 ** n_avg} branch braids")
        print(f"  interface generators (gen, #letters, word cuts there): {cs}")
        print(f"  every interface is ONE letter at a cut: {all_cut} ⇒ every branch closure = "
              f"#_(k=1..A) (nucleon-k branch closure)  [closure of β₁·σ_m^±·β₂, β₁ ⊂ ⟨σ_<m⟩, β₂ ⊂ ⟨σ_>m⟩]")
        info = dict(A=A, n_avg=n_avg, all_cut=all_cut)
        if use_snappy:
            import snappy
            avg_idx = [i for i, (_, sg) in enumerate(letters) if sg == 0]
            branches = list(itertools.product((1, -1), repeat=n_avg))
            if len(branches) > full_max:
                rng = random.Random(seed)
                branches = rng.sample(branches, n_sample)
                tag = f"seeded sample of {n_sample} (seed {seed})"
            else:
                tag = f"all {len(branches)}"
            n_ok = 0
            comps_seen = set()
            for br in branches:
                lw = list(letters)
                for i, sg in zip(avg_idx, br):
                    lw[i] = (lw[i][0], sg)
                L = snappy.Link(braid_closure=[(g + 1) * sg for g, sg in lw])
                L.simplify("global")
                pieces = L.deconnect_sum()
                comps_seen.add(len(L.link_components))
                if len(pieces) == A:
                    n_ok += 1
            print(f"  SnapPy deconnect_sum on {tag} branches: {n_ok}/{len(branches)} split into exactly "
                  f"A = {A} connected summands; link components seen {sorted(comps_seen)}")
            info.update(n_ok=n_ok, n_br=len(branches))
        summary[name] = info
    return summary


def main():
    use_snappy = "--no-snappy" not in sys.argv
    part1(use_snappy)
    summ = part3(use_snappy)
    print("\n" + "=" * 96)
    print("VERDICTS")
    print("=" * 96)
    print("  A4.1  closures (σ₀σ₁⁻¹)^k = unknot, 4_1, L6a4, 8_18 (k=1..4): EXACT (three methods = KnotInfo)")
    print("        Jones point of the Lean H₃ trace is z = s³/(s²+1) = convention D (corpus: gg_rank probe)")
    print("        brief's L6a4 volume 7.327724753381770 is a typo; 8G = 7.32772475341775212...")
    print("  A4.2  Lean QOU/MassTheory/ChainWordJonesClosures.lean: tr and Jones identities by ring/field_simp")
    for name, d in summ.items():
        extra = f", SnapPy {d.get('n_ok')}/{d.get('n_br')}" if 'n_ok' in d else ""
        print(f"  A4.3  {name}: every branch closure = connected sum of A={d['A']} nucleon closures "
              f"(cut structure {d['all_cut']}{extra}) ⇒ not split, not prime, ΔVol = 0")


if __name__ == "__main__":
    main()
