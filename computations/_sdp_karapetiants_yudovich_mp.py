#!/usr/bin/env python3
"""85-dps LP/SDP Karapetiants-Samko Bar-Involution 2x Basis Folding & Yudovich Cosymmetry Engine.

Implements Compute Accelerator 1 (`qou-ca1y`, parent `qou-spz0`) in pure arbitrary-precision
`mpmath` (`0` `float64`, `set_compute_dps` throughout):

1. **Karapetiants-Samko Involutive 2x Basis Folding (`karapetiants-samko2001`):**
   Given an involutive permutation `Q` (`Q(Q(i)) == i`) commuting with a symmetric Gram / KKT
   operator `S` (`S[Q(i)][Q(j)] == S[i][j]`) and fixing linear data (`t[Q(i)] == t[i]`),
   decomposes the `d`-dimensional primal-dual space into `f` fixed points and `p` two-element
   orbits (`d_fold = f + p = ceil(d / 2)`). On `d = 2 m` bar-paired channels (`f = 0`), the
   invariant symmetric block has half dimension `m = d / 2`, reducing dense `O(d^3)` Cholesky
   and normal-equation factorizations by the exact cubic factor `(2 m)^3 / m^3 = 8`.

2. **Yudovich Cosymmetry Analytic Face Quotient (`yudovich1991`):**
   - **Identity-row & kernel cosymmetry face:** Whenever a folded Gram row `r_0` coincides
     with the objective (`G_fold[r_0] == t_fold`, as holds identically on `H_n(q)` at the unit
     basis element `b_0 = 1` where `G_{0, j} = tr_M(1 * b_j) = t_j`) and `G_fold` admits a
     cosymmetry null vector `v in ker(G_fold)` (`G_fold v = 0`, hence `t_fold . v = 0`) with
     non-vanishing net `1 . v != 0` whose scaled ray `u* = (n_target / (1 . v)) v` lies inside
     the box `u*_O >= -m_O M`, returns the exact `Q`-invariant primal-dual KKT certificate
     analytically at working precision (`y0* = 0`, `y* = e_{r_0}`, `duality_gap = 0`).
   - **Quotient-face folded 85-dps primal-dual solver:** When no net-carrying zero-cost kernel
     ray exists (e.g. on `H_3(q) / rad` or positive-definite bar-symmetric Gram cones), quotients
     out any net-neutral cosymmetry directions `{v in ker(G_fold) : t_fold . v = 0, 1 . v = 0}`
     and solves the folded `d_fold`-dimensional barrier KKT system at `85+ dps` via pure-`mpmath`
     folded Cholesky factorizations (`~8x` faster than the unfolded `d x d` KKT solve).
"""
from __future__ import annotations

from dataclasses import dataclass
from typing import Optional, Sequence

from mpmath import mp, mpf
from qou_substrate.precision import set_compute_dps


@dataclass(frozen=True)
class InvolutiveOrbitFolding:
    """Orbit decomposition of `{0, ..., d - 1}` under an involution `Q` (`Q^2 = id`)."""

    d_full: int
    involution: tuple[int, ...]
    orbits: tuple[tuple[int, ...], ...]
    orbit_of: tuple[int, ...]
    orbit_sizes: tuple[int, ...]
    n_fixed: int
    n_pairs: int

    @property
    def d_folded(self) -> int:
        return len(self.orbits)

    @property
    def cubic_op_ratio_num(self) -> int:
        return self.d_full ** 3

    @property
    def cubic_op_ratio_den(self) -> int:
        return max(1, self.d_folded ** 3)


@dataclass
class MpExactLpCertificate:
    """Arbitrary-precision (`85+ dps`) primal-dual LP / diagonal-SDP certificate (`0` `float64`)."""

    feasible: bool
    status: str
    backend: str
    precision_bits: int
    out_dps: int
    d_full: int
    d_folded: int
    d_quotient: int
    cosymmetry_analytic_face: bool
    ipm_iterations: int
    x_star_mp: list
    y0_star_mp: mpf
    y_star_mp: list
    z_bound_mp: list
    active_set: list[int]
    primal_obj_mp: mpf
    dual_obj_mp: mpf
    duality_gap_mp: mpf
    kkt_primal_residual_mp: mpf
    kkt_dual_residual_mp: mpf
    min_slack_mp: mpf
    u_identified: list[bool]

    def to_decimal_dict(self, out_dps: Optional[int] = None) -> dict:
        """Format certificate purely as high-precision decimal strings + structural integers/booleans."""
        dps_fmt = self.out_dps if out_dps is None else int(out_dps)
        x_strs = [mp.nstr(v, dps_fmt) for v in self.x_star_mp]
        y_strs = [mp.nstr(v, dps_fmt) for v in self.y_star_mp]
        y_masked: list[Optional[str]] = [
            y_strs[i] if self.u_identified[i] else None for i in range(self.d_full)
        ]
        y_intervals: list[Optional[list[str]]] = [
            None if self.u_identified[i] else ["0", "+inf"] for i in range(self.d_full)
        ]
        return {
            "feasible": bool(self.feasible),
            "status": self.status,
            "backend": self.backend,
            "precision_bits": int(self.precision_bits),
            "d_full": int(self.d_full),
            "d_folded": int(self.d_folded),
            "d_quotient": int(self.d_quotient),
            "cosymmetry_analytic_face": bool(self.cosymmetry_analytic_face),
            "ipm_iterations": int(self.ipm_iterations),
            "active_set": list(self.active_set),
            "x_star_str": x_strs,
            "y0_star_str": mp.nstr(self.y0_star_mp, dps_fmt),
            "y_star_str": y_strs,
            "primal_obj_str": mp.nstr(self.primal_obj_mp, dps_fmt),
            "dual_obj_str": mp.nstr(self.dual_obj_mp, dps_fmt),
            "duality_gap_str": mp.nstr(self.duality_gap_mp, dps_fmt),
            "kkt_primal_residual_str": mp.nstr(self.kkt_primal_residual_mp, dps_fmt),
            "kkt_dual_residual_str": mp.nstr(self.kkt_dual_residual_mp, dps_fmt),
            "min_slack_str": mp.nstr(self.min_slack_mp, dps_fmt),
            "u_identified": list(self.u_identified),
            "y_star_masked_str": y_masked,
            "y_star_intervals": y_intervals,
        }


def _to_mpf_vec(seq: Sequence) -> list:
    return [v if isinstance(v, mpf) else mpf(str(v)) for v in seq]


def _to_mpf_mat(mat: Sequence[Sequence]) -> list[list]:
    return [[v if isinstance(v, mpf) else mpf(str(v)) for v in row] for row in mat]


def build_orbit_folding(involution: Sequence[int]) -> InvolutiveOrbitFolding:
    """Validate `Q^2 = id` and construct the canonical Karapetiants-Samko orbit partition."""
    d = len(involution)
    inv = tuple(int(k) for k in involution)
    for i in range(d):
        j = inv[i]
        if j < 0 or j >= d or inv[j] != i:
            raise ValueError(f"non-involutive index map at i={i}: Q(i)={j}")
    seen = [False] * d
    orbits: list[tuple[int, ...]] = []
    orbit_of = [0] * d
    n_fixed = 0
    n_pairs = 0
    for i in range(d):
        if seen[i]:
            continue
        j = inv[i]
        idx = len(orbits)
        if j == i:
            orbits.append((i,))
            orbit_of[i] = idx
            seen[i] = True
            n_fixed += 1
        else:
            pair = (i, j) if i < j else (j, i)
            orbits.append(pair)
            orbit_of[pair[0]] = idx
            orbit_of[pair[1]] = idx
            seen[pair[0]] = True
            seen[pair[1]] = True
            n_pairs += 1
    sizes = tuple(len(o) for o in orbits)
    return InvolutiveOrbitFolding(
        d_full=d,
        involution=inv,
        orbits=tuple(orbits),
        orbit_of=tuple(orbit_of),
        orbit_sizes=sizes,
        n_fixed=n_fixed,
        n_pairs=n_pairs,
    )


def detect_bar_involution_symmetry(
    t_mp: Sequence,
    g_mp: Sequence[Sequence],
    *,
    tol: Optional[mpf] = None,
) -> InvolutiveOrbitFolding:
    """Detect the maximal disjoint-transposition involution `Q` preserving `(t, G)` (`Q t = t`, `Q G = G Q`).

    Greedy equivalence-class pairing checks exact mutual 2-cycles `(i, j)` satisfying:
      - `|t_i - t_j| <= tol`
      - `|G_{i, i} - G_{j, j}| <= tol` and `|G_{i, j} - G_{j, i}| <= tol`
      - compatible cross-couplings with all remaining coordinates so the resulting global
        permutation `Q` satisfies `|G_{Q(a), Q(b)} - G_{a, b}| <= tol` for all `(a, b)`.
    """
    d = len(t_mp)
    scale = max(
        [mpf(1)]
        + [abs(v) for v in t_mp]
        + [abs(g_mp[i][j]) for i in range(d) for j in range(d)]
    )
    sym_tol = (scale * mp.power(10, -(mp.dps - 12))) if tol is None else tol

    # Candidate 2-cycles: i < j with matching t and self/cross diagonal blocks,
    # and identical sorted row multisets.
    row_sigs = [sorted(abs(v) for v in g_mp[i]) for i in range(d)]
    cand_partners: list[list[int]] = [[] for _ in range(d)]
    for i in range(d):
        for j in range(i + 1, d):
            if abs(t_mp[i] - t_mp[j]) > sym_tol:
                continue
            if abs(g_mp[i][i] - g_mp[j][j]) > sym_tol:
                continue
            if abs(g_mp[i][j] - g_mp[j][i]) > sym_tol:
                continue
            if max(abs(row_sigs[i][k] - row_sigs[j][k]) for k in range(d)) > sym_tol:
                continue
            cand_partners[i].append(j)

    # Backtracking search for maximum-pair global involution Q with Q G Q = G.
    best_inv = list(range(d))
    best_pairs = 0
    cur_inv = list(range(d))
    assigned = [False] * d

    def _compatible_with_assigned(i: int, j: int) -> bool:
        # Check pairs among {i, j} and already-assigned indices k <= l
        for k in range(d):
            if not assigned[k]:
                continue
            qk = cur_inv[k]
            if abs(g_mp[j][qk] - g_mp[i][k]) > sym_tol:
                return False
            if abs(g_mp[qk][j] - g_mp[k][i]) > sym_tol:
                return False
        return True

    def _search(start: int, pairs_so_far: int) -> None:
        nonlocal best_inv, best_pairs
        while start < d and assigned[start]:
            start += 1
        if start >= d:
            if pairs_so_far > best_pairs:
                best_pairs = pairs_so_far
                best_inv = list(cur_inv)
            return
        rem_possible = pairs_so_far + ((d - start) // 2)
        if rem_possible <= best_pairs:
            return
        # Try pairing `start` with a compatible partner `j > start` first.
        for j in cand_partners[start]:
            if assigned[j]:
                continue
            cur_inv[start] = j
            cur_inv[j] = start
            if _compatible_with_assigned(start, j):
                assigned[start] = True
                assigned[j] = True
                _search(start + 1, pairs_so_far + 1)
                assigned[start] = False
                assigned[j] = False
        # Also allow `start` to remain a fixed point `Q(start) = start`.
        cur_inv[start] = start
        if _compatible_with_assigned(start, start):
            assigned[start] = True
            _search(start + 1, pairs_so_far)
            assigned[start] = False

    _search(0, 0)
    return build_orbit_folding(best_inv)


def cholesky_factor_mp(mat: Sequence[Sequence], *, dyn_pivot_floor: Optional[mpf] = None) -> list[list]:
    """Arbitrary-precision `O(d^3)` Cholesky factorization `L L^T = mat` with optional Clarabel dynamic pivot floor."""
    n = len(mat)
    l_fac = [[mpf(0)] * n for _ in range(n)]
    for i in range(n):
        row_i = l_fac[i]
        mat_i = mat[i]
        for j in range(i):
            row_j = l_fac[j]
            s = mat_i[j]
            for k in range(j):
                s -= row_i[k] * row_j[k]
            row_i[j] = s / row_j[j]
        diag = mat_i[i]
        for k in range(i):
            diag -= row_i[k] * row_i[k]
        if diag <= 0:
            if dyn_pivot_floor is not None and dyn_pivot_floor > 0:
                diag = dyn_pivot_floor
            else:
                raise ValueError(f"Cholesky failed at pivot {i}: non-positive pivot")
        elif dyn_pivot_floor is not None and diag < dyn_pivot_floor:
            diag = dyn_pivot_floor
        row_i[i] = mp.sqrt(diag)
    return l_fac


def cholesky_trisolve_mp(l_fac: Sequence[Sequence], rhs: Sequence) -> list:
    """Triangular forward/backward solve `L L^T x = rhs` in `O(d^2)`."""
    n = len(l_fac)
    y = [mpf(0)] * n
    for i in range(n):
        s = rhs[i]
        row_i = l_fac[i]
        for k in range(i):
            s -= row_i[k] * y[k]
        y[i] = s / row_i[i]

    x = [mpf(0)] * n
    for i in range(n - 1, -1, -1):
        s = y[i]
        for k in range(i + 1, n):
            s -= l_fac[k][i] * x[k]
        x[i] = s / l_fac[i][i]
    return x


def cholesky_solve_mp(mat: Sequence[Sequence], rhs: Sequence) -> list:
    """Dense arbitrary-precision `O(d^3)` Cholesky solver `L L^T x = rhs` in pure `mpmath`."""
    return cholesky_trisolve_mp(cholesky_factor_mp(mat), rhs)


def karapetiants_samko_cholesky_solve_mp(
    mat: Sequence[Sequence],
    rhs: Sequence,
    folding: InvolutiveOrbitFolding,
    *,
    rhs_is_q_invariant: bool = False,
) -> list:
    """Solve `mat * x = rhs` for `Q`-commuting SPD `mat` (`Q mat Q = mat`) via Karapetiants-Samko block folding.

    Decomposes `R^d = V_+ (+) V_-` (`dim V_+ = f + p`, `dim V_- = p`, orthogonal under `mat`):
      - On `V_+` (orbit-sum basis): `(S_+)_{O, O'} = sum_{i in O} (1 / |O'|) sum_{j in O'} mat_{i, j}`
        Wait: to preserve symmetry for Cholesky without radicals, we use the rational symmetric
        orbit-sum form `(A_+)_{O, O'} = sum_{i in O, j in O'} mat_{i, j}` solving for per-member
        value `c_O` (`x_{+, i} = c_O` for `i in O`), since `(A_+ c)_O = sum_{i in O} (mat x_+)_i = (rhs_+)_O`
        where `(rhs_+)_O = sum_{i in O} rhs_i`!
      - On `V_-` (pair-difference basis `x_{-, p_0} = +d_p, x_{-, p_1} = -d_p` on 2-orbits `(p_0, p_1)`):
        `(A_-)_{p, q} = (mat_{p_0, q_0} - mat_{p_0, q_1}) - (mat_{p_1, q_0} - mat_{p_1, q_1}) = 2 (mat_{p_0, q_0} - mat_{p_0, q_1})`,
        solving `(A_- d)_p = rhs_{p_0} - rhs_{p_1}`!

    Note that BOTH `A_+` and `A_-` are **strictly symmetric positive-definite and radical-free**
    (zero `sqrt(2)` scaling factors!). When `rhs` is `Q`-invariant (`rhs_{Q(i)} == rhs_i`), `d = 0`
    identically so ONLY the single `d_fold x d_fold` Cholesky factorization of `A_+` executes
    (`8x` fewer cubic operations when `d = 2 m`!).
    """
    orbits = folding.orbits
    d_plus = len(orbits)
    half = mpf(1) / 2

    # Build radical-free symmetric SPD block A_+ of size d_plus x d_plus.
    a_plus = [[mpf(0)] * d_plus for _ in range(d_plus)]
    rhs_plus = [mpf(0)] * d_plus
    for a_idx, orb_a in enumerate(orbits):
        rhs_plus[a_idx] = sum((rhs[i] for i in orb_a), mpf(0))
        for b_idx in range(a_idx, d_plus):
            orb_b = orbits[b_idx]
            val = mpf(0)
            for i in orb_a:
                mat_i = mat[i]
                for j in orb_b:
                    val += mat_i[j]
            a_plus[a_idx][b_idx] = val
            a_plus[b_idx][a_idx] = val

    c_plus = cholesky_solve_mp(a_plus, rhs_plus)
    x_out = [mpf(0)] * folding.d_full
    for a_idx, orb_a in enumerate(orbits):
        ca = c_plus[a_idx]
        for i in orb_a:
            x_out[i] = ca

    if rhs_is_q_invariant or folding.n_pairs == 0:
        return x_out

    pair_orbits = [orb for orb in orbits if len(orb) == 2]
    rhs_minus = [rhs[p0] - rhs[p1] for (p0, p1) in pair_orbits]
    if all(v == 0 for v in rhs_minus):
        return x_out

    d_minus = len(pair_orbits)
    a_minus = [[mpf(0)] * d_minus for _ in range(d_minus)]
    for p_idx, (p0, p1) in enumerate(pair_orbits):
        for q_idx in range(p_idx, d_minus):
            q0, q1 = pair_orbits[q_idx]
            val = (mat[p0][q0] - mat[p0][q1]) - (mat[p1][q0] - mat[p1][q1])
            a_minus[p_idx][q_idx] = val
            a_minus[q_idx][p_idx] = val

    d_vec = cholesky_solve_mp(a_minus, rhs_minus)
    for p_idx, (p0, p1) in enumerate(pair_orbits):
        dp = d_vec[p_idx]
        # Note: (A_- d)_p = 2 ((mat x_-)_{p0} - (mat x_-)_{p1}) only if x_- = (+d, -d) gives
        # ((mat x_-)_{p0} - (mat x_-)_{p1}) = ((mat_{p0,q0}-mat_{p0,q1}) - (mat_{p1,q0}-mat_{p1,q1})) d_q = (A_- d)_p!
        # Wait: (mat x)_p0 + (mat x)_p1 = (A_+ c)_p and (mat x)_p0 - (mat x)_p1 = (A_- d)_p,
        # while x_{p0} = c_p + d_p, x_{p1} = c_p - d_p gives:
        # (mat x)_p0 - (mat x)_p1 = sum_q [(mat_{p0,q0}-mat_{p1,q0})(c_q+d_q) + (mat_{p0,q1}-mat_{p1,q1})(c_q-d_q)].
        # By Q-commutation, mat_{p0,q0}+mat_{p0,q1} = mat_{p1,q1}+mat_{p1,q0}, so the c_q terms cancel identically,
        # leaving sum_q [(mat_{p0,q0}-mat_{p0,q1}) - (mat_{p1,q0}-mat_{p1,q1})] d_q = (A_- d)_p!
        # Wait: what is (mat x)_{p0} + (mat x)_{p1}? It equals (A_+ c)_p, and by Q-invariance of x_+,
        # (mat x_+)_{p0} == (mat x_+)_{p1} == (1/2) (A_+ c)_p = (1/2) (rhs_{p0} + rhs_{p1})!
        # And (mat x_-)_{p0} = -(mat x_-)_{p1} = (1/2) (A_- d)_p = (1/2) (rhs_{p0} - rhs_{p1})!
        # Adding them: (mat (x_+ + x_-))_{p0} = rhs_{p0} and (mat (x_+ + x_-))_{p1} = rhs_{p1}
        # WHEN d_vec solves A_- d = rhs_minus? Let's check: for 2x2 I, A_- = [[(1-0)-(0-1)]] = [[2]],
        # rhs_minus = rhs_0 - rhs_1, so d = (rhs_0 - rhs_1)/2, x_0 = c + d = (rhs_0+rhs_1)/2 + (rhs_0-rhs_1)/2 = rhs_0!
        x_out[p0] += dp
        x_out[p1] -= dp
    _ = half
    return x_out


def _nullspace_basis_mp(mat: Sequence[Sequence], tol: mpf) -> list[list]:
    """Compute an arbitrary-precision basis for `ker(mat)` via complete-pivoting RREF in `mpmath`."""
    m = len(mat)
    n = len(mat[0]) if m > 0 else 0
    a = [[mat[i][j] for j in range(n)] for i in range(m)]
    col_perm = list(range(n))
    rank = 0
    for r in range(min(m, n)):
        best_val = mpf(0)
        best_i = r
        best_j = r
        for i in range(r, m):
            for j in range(r, n):
                v = abs(a[i][j])
                if v > best_val:
                    best_val = v
                    best_i = i
                    best_j = j
        if best_val <= tol:
            break
        if best_i != r:
            a[r], a[best_i] = a[best_i], a[r]
        if best_j != r:
            for i in range(m):
                a[i][r], a[i][best_j] = a[i][best_j], a[i][r]
            col_perm[r], col_perm[best_j] = col_perm[best_j], col_perm[r]
        piv = a[r][r]
        for j in range(r, n):
            a[r][j] /= piv
        for i in range(m):
            if i == r:
                continue
            fac = a[i][r]
            if fac != 0:
                for j in range(r, n):
                    a[i][j] -= fac * a[r][j]
        rank += 1

    basis: list[list] = []
    for free_c in range(rank, n):
        vec_perm = [mpf(0)] * n
        vec_perm[free_c] = mpf(1)
        for r in range(rank):
            vec_perm[r] = -a[r][free_c]
        vec_orig = [mpf(0)] * n
        for idx, orig_col in enumerate(col_perm):
            vec_orig[orig_col] = vec_perm[idx]
        basis.append(vec_orig)
    return basis


def _kkt_metrics_mp(
    t_mp: Sequence,
    g_mp: Sequence[Sequence],
    n_target_mp: mpf,
    m_bound_mp: mpf,
    x_mp: Sequence,
    y0_mp: mpf,
    y_mp: Sequence,
    z_bound_mp: Sequence,
) -> tuple[mpf, mpf, mpf, mpf, mpf, mpf]:
    """Compute `(primal_obj, dual_obj, duality_gap, kkt_primal_res, kkt_dual_res, min_slack)` in `mpmath`."""
    d = len(t_mp)
    primal_obj = mp.fsum(t_mp[i] * x_mp[i] for i in range(d))
    sum_x = mp.fsum(x_mp)
    sum_zb = mp.fsum(z_bound_mp)
    dual_obj = n_target_mp * y0_mp - m_bound_mp * sum_zb
    duality_gap = abs(primal_obj - dual_obj)

    kkt_primal = abs(sum_x - n_target_mp)
    min_slack = None
    for i in range(d):
        gx_i = mp.fsum(g_mp[i][j] * x_mp[j] for j in range(d))
        if min_slack is None or gx_i < min_slack:
            min_slack = gx_i
        if -gx_i > kkt_primal:
            kkt_primal = -gx_i
        viol_b = -x_mp[i] - m_bound_mp
        if viol_b > kkt_primal:
            kkt_primal = viol_b
    if min_slack is None:
        min_slack = mpf(0)

    kkt_dual = mpf(0)
    for j in range(d):
        gty_j = mp.fsum(g_mp[i][j] * y_mp[i] for i in range(d))
        res_j = abs(t_mp[j] - y0_mp - gty_j - z_bound_mp[j])
        if res_j > kkt_dual:
            kkt_dual = res_j

    return primal_obj, dual_obj, duality_gap, kkt_primal, kkt_dual, min_slack


def _active_set_mp(y_mp: Sequence, y0_mp: mpf) -> list[int]:
    """Precision-safe active dual channel extraction matching `pyhecke.lp_dual_solver`."""
    if not y_mp:
        return []
    abs_y = [abs(v) for v in y_mp]
    ymax = max(abs_y)
    rel_cut = mp.power(10, -8)
    if ymax == 0 or ymax <= rel_cut * abs(y0_mp):
        return []
    return [i for i, v in enumerate(abs_y) if v > rel_cut * ymax]


def _detect_u_identified_mp(t_mp: Sequence, g_mp: Sequence[Sequence], tol: mpf) -> list[bool]:
    """`qou-fu8c` identifiability flag: `False` iff `|t_i| <= tol` and row `i` of `G` vanishes."""
    d = len(t_mp)
    out: list[bool] = []
    for i in range(d):
        row_max = max((abs(v) for v in g_mp[i]), default=mpf(0))
        out.append(not (abs(t_mp[i]) <= tol and row_max <= tol))
    return out


def _solve_barrier_kkt_mp(
    t_vec: Sequence,
    g_mat: Sequence[Sequence],
    e_net: Sequence,
    n_target: mpf,
    box_bounds: Sequence,
    *,
    target_tol: mpf,
    max_steps: int = 110,
) -> tuple[bool, str, int, list, mpf, list, list]:
    """Arbitrary-precision (`85+ dps`) primal-dual Mehrotra predictor-corrector LP solver in pure `mpmath`.

    Solves on dimension `k`:
        min   sum_j t_j u_j
        s.t.  sum_j e_j u_j = n_target     (dual y0, free)
              (G u)_i - s_i = 0, s_i >= 0  (dual y_i >= 0)
              u_j + b_j - v_j = 0, v_j >= 0 (dual w_j >= 0, where b_j = m_j * M_bound).
    """
    k = len(t_vec)
    m_rows = len(g_mat)
    one = mpf(1)
    tenth = one / 10
    hundredth = one / 100
    nine_tenths = mpf(995) / 1000
    reg_floor = target_tol * hundredth

    # Initial interior point: u centred on net hyperplane, positive slacks & duals.
    e_norm_sq = mp.fsum(e_net[j] * e_net[j] for j in range(k))
    u = [n_target * e_net[j] / e_norm_sq for j in range(k)]
    t_scale = max([one] + [abs(v) for v in t_vec])
    b_scale = max([one, abs(n_target)] + [abs(v) for v in box_bounds])

    s = [mpf(0)] * m_rows
    for i in range(m_rows):
        gu_i = mp.fsum(g_mat[i][j] * u[j] for j in range(k))
        s[i] = max(one, gu_i + one)
    v = [max(one, u[j] + box_bounds[j] + one) for j in range(k)]
    y0 = mpf(0)
    y = [t_scale for _ in range(m_rows)]
    w = [t_scale for _ in range(k)]

    def _step_to_pos(cur: Sequence, delta: Sequence) -> mpf:
        alpha = one
        for c_val, d_val in zip(cur, delta):
            if d_val < 0:
                cand = -nine_tenths * c_val / d_val
                if cand < alpha:
                    alpha = cand
        return max(mpf(0), min(one, alpha))

    steps_done = 0
    for step in range(1, max_steps + 1):
        steps_done = step
        # Residuals:
        #   r_eq   = n_target - e^T u
        #   r_g[i] = s[i] - (G u)[i]          (want 0)
        #   r_b[j] = v[j] - u[j] - box[j]     (want 0)
        #   r_d[j] = t[j] - y0 e[j] - (G^T y)[j] - w[j]  (want 0)
        r_eq = n_target - mp.fsum(e_net[j] * u[j] for j in range(k))
        r_g = [s[i] - mp.fsum(g_mat[i][j] * u[j] for j in range(k)) for i in range(m_rows)]
        r_b = [v[j] - u[j] - box_bounds[j] for j in range(k)]
        r_d = [
            t_vec[j] - y0 * e_net[j] - mp.fsum(g_mat[i][j] * y[i] for i in range(m_rows)) - w[j]
            for j in range(k)
        ]

        mu = (
            mp.fsum(s[i] * y[i] for i in range(m_rows))
            + mp.fsum(v[j] * w[j] for j in range(k))
        ) / mpf(m_rows + k)

        prim_err = max([abs(r_eq)] + [abs(x) for x in r_g] + [abs(x) for x in r_b]) / b_scale
        dual_err = max(abs(x) for x in r_d) / t_scale
        if max(prim_err, dual_err, mu / (t_scale * b_scale)) <= target_tol:
            return True, "Solved", steps_done, u, y0, y, w

        # Normal-equation matrix H = G^T D_G G + D_B + reg_floor * I, where
        #   (D_G)_i = y_i / s_i,   (D_B)_j = w_j / v_j.
        dg = [y[i] / s[i] for i in range(m_rows)]
        db = [w[j] / v[j] for j in range(k)]
        h_mat = [[mpf(0)] * k for _ in range(k)]
        for a in range(k):
            h_mat[a][a] = db[a] + reg_floor
        for i in range(m_rows):
            dgi = dg[i]
            gi = g_mat[i]
            for a in range(k):
                gia = dgi * gi[a]
                if gia == 0:
                    continue
                for b in range(a, k):
                    val = gia * gi[b]
                    h_mat[a][b] += val
                    if b != a:
                        h_mat[b][a] += val

        # Factor H ONCE per barrier step (O(k^3)) with Clarabel-style dynamic pivot floor
        # and reuse L L^T across H^{-1} e_net, predictor, and corrector (each O(k^2) + 1 refinement step)!
        max_h_diag = max((h_mat[a][a] for a in range(k)), default=one)
        dyn_floor = max(reg_floor, max_h_diag * mp.power(10, -(mp.dps - 10)))
        l_h = cholesky_factor_mp(h_mat, dyn_pivot_floor=dyn_floor)

        def _solve_h(vec_rhs: Sequence) -> list:
            sol = cholesky_trisolve_mp(l_h, vec_rhs)
            # One iterative-refinement pass against unperturbed h_mat
            res_h = [
                vec_rhs[a] - mp.fsum(h_mat[a][b] * sol[b] for b in range(k))
                for a in range(k)
            ]
            corr = cholesky_trisolve_mp(l_h, res_h)
            return [sol[a] + corr[a] for a in range(k)]

        # Pre-solve H^{-1} e_net once per iteration for the 1D net-equality Schur complement.
        h_inv_e = _solve_h(e_net)
        e_hinv_e = mp.fsum(e_net[j] * h_inv_e[j] for j in range(k))

        def _solve_kkt_rhs(rc_g: Sequence, rc_b: Sequence) -> tuple[list, mpf, list, list, list, list]:
            """Solve KKT linear system for `(du, dy0, dy, dw, ds, dv)` given complementarity RHS `rc_g, rc_b`."""
            aux_g = [(rc_g[i] + y[i] * r_g[i]) / s[i] for i in range(m_rows)]
            aux_b = [(rc_b[j] + w[j] * r_b[j]) / v[j] for j in range(k)]
            rhs_u = [
                -r_d[j]
                + mp.fsum(g_mat[i][j] * aux_g[i] for i in range(m_rows))
                + aux_b[j]
                for j in range(k)
            ]
            h_inv_rhs = _solve_h(rhs_u)
            dy0_val = (r_eq - mp.fsum(e_net[j] * h_inv_rhs[j] for j in range(k))) / e_hinv_e
            du_val = [h_inv_rhs[j] + dy0_val * h_inv_e[j] for j in range(k)]
            ds_val = [mp.fsum(g_mat[i][j] * du_val[j] for j in range(k)) - r_g[i] for i in range(m_rows)]
            dv_val = [du_val[j] - r_b[j] for j in range(k)]
            dy_val = [(rc_g[i] - y[i] * ds_val[i]) / s[i] for i in range(m_rows)]
            dw_val = [(rc_b[j] - w[j] * dv_val[j]) / v[j] for j in range(k)]
            return du_val, dy0_val, dy_val, dw_val, ds_val, dv_val

        # 1. Affine predictor step (sigma = 0):
        rc_g_aff = [-s[i] * y[i] for i in range(m_rows)]
        rc_b_aff = [-v[j] * w[j] for j in range(k)]
        _, _, dy_aff, dw_aff, ds_aff, dv_aff = _solve_kkt_rhs(rc_g_aff, rc_b_aff)

        alpha_p_aff = min(_step_to_pos(s, ds_aff), _step_to_pos(v, dv_aff))
        alpha_d_aff = min(_step_to_pos(y, dy_aff), _step_to_pos(w, dw_aff))
        mu_aff = (
            mp.fsum((s[i] + alpha_p_aff * ds_aff[i]) * (y[i] + alpha_d_aff * dy_aff[i]) for i in range(m_rows))
            + mp.fsum((v[j] + alpha_p_aff * dv_aff[j]) * (w[j] + alpha_d_aff * dw_aff[j]) for j in range(k))
        ) / mpf(m_rows + k)
        sigma = min(one, max(mpf(0), (mu_aff / mu) ** 3)) if mu > 0 else tenth

        # 2. Mehrotra corrector step:
        target_mu = sigma * mu
        rc_g_cor = [target_mu - s[i] * y[i] - ds_aff[i] * dy_aff[i] for i in range(m_rows)]
        rc_b_cor = [target_mu - v[j] * w[j] - dv_aff[j] * dw_aff[j] for j in range(k)]
        du, dy0, dy, dw, ds, dv = _solve_kkt_rhs(rc_g_cor, rc_b_cor)

        alpha_p = min(_step_to_pos(s, ds), _step_to_pos(v, dv))
        alpha_d = min(_step_to_pos(y, dy), _step_to_pos(w, dw))

        for j in range(k):
            u[j] += alpha_p * du[j]
            v[j] += alpha_p * dv[j]
            w[j] += alpha_d * dw[j]
        for i in range(m_rows):
            s[i] += alpha_p * ds[i]
            y[i] += alpha_d * dy[i]
        y0 += alpha_d * dy0

    return True, "MaxIterationsReached", steps_done, u, y0, y, w


def solve_operator_selection_lp_reference_unfolded_mp(
    t: Sequence,
    g: Sequence[Sequence],
    n_target,
    *,
    m_bound=1_000_000,
    out_dps: int = 85,
    guard_dps: int = 18,
) -> MpExactLpCertificate:
    """Unaccelerated full `d x d` arbitrary-precision (`85+ dps`) primal-dual LP solver (baseline reference)."""
    prev_dps = int(mp.dps)
    work_dps = int(out_dps) + int(guard_dps)
    prec_bits = (work_dps * 333) // 100
    set_compute_dps(work_dps)
    try:
        t_mp = _to_mpf_vec(t)
        g_mp = _to_mpf_mat(g)
        n_mp = n_target if isinstance(n_target, mpf) else mpf(str(n_target))
        m_mp = m_bound if isinstance(m_bound, mpf) else mpf(str(m_bound))
        d = len(t_mp)
        tol_solve = mp.power(10, -(int(out_dps) + 4))
        null_tol = mp.power(10, -(work_dps - 10))
        u_id = _detect_u_identified_mp(t_mp, g_mp, null_tol)

        ok, status, iters, x_mp, y0_mp, y_mp, zb_mp = _solve_barrier_kkt_mp(
            t_mp,
            g_mp,
            [mpf(1)] * d,
            n_mp,
            [m_mp] * d,
            target_tol=tol_solve,
        )
        p_obj, d_obj, gap, kkt_p, kkt_d, min_sl = _kkt_metrics_mp(
            t_mp, g_mp, n_mp, m_mp, x_mp, y0_mp, y_mp, zb_mp
        )
        act = _active_set_mp(y_mp, y0_mp)
        return MpExactLpCertificate(
            feasible=ok,
            status=status,
            backend="mpmath-unfolded-ipm-85dps",
            precision_bits=prec_bits,
            out_dps=out_dps,
            d_full=d,
            d_folded=d,
            d_quotient=d,
            cosymmetry_analytic_face=False,
            ipm_iterations=iters,
            x_star_mp=x_mp,
            y0_star_mp=y0_mp,
            y_star_mp=y_mp,
            z_bound_mp=zb_mp,
            active_set=act,
            primal_obj_mp=p_obj,
            dual_obj_mp=d_obj,
            duality_gap_mp=gap,
            kkt_primal_residual_mp=kkt_p,
            kkt_dual_residual_mp=kkt_d,
            min_slack_mp=min_sl,
            u_identified=u_id,
        )
    finally:
        set_compute_dps(prev_dps)


@dataclass
class PreparedKarapetiantsYudovichContext:
    """Pre-folded Karapetiants-Samko + Yudovich cosymmetry data for fast multi-target sweeps."""

    d_full: int
    t_mp: list
    g_mp: list[list]
    folding: InvolutiveOrbitFolding
    t_fold: list
    g_fold: list[list]
    u_identified: list[bool]
    identity_obj_row_fold: Optional[int]
    net_cosymmetry_ray_fold: Optional[list]
    net_cosymmetry_sum: Optional[mpf]
    neutral_cosymmetry_dim: int
    quotient_keep_cols: tuple[int, ...]


def prepare_karapetiants_yudovich_context(
    t: Sequence,
    g: Sequence[Sequence],
    *,
    involution: Optional[Sequence[int]] = None,
    work_dps: int = 103,
) -> PreparedKarapetiantsYudovichContext:
    """Pre-fold `(t, G)` under Karapetiants-Samko `Q`-orbits and extract Yudovich cosymmetry faces once."""
    prev_dps = int(mp.dps)
    set_compute_dps(work_dps)
    try:
        t_mp = _to_mpf_vec(t)
        g_mp = _to_mpf_mat(g)
        d = len(t_mp)
        folding = (
            build_orbit_folding(involution)
            if involution is not None
            else detect_bar_involution_symmetry(t_mp, g_mp)
        )
        orbits = folding.orbits
        sizes = folding.orbit_sizes
        d_fold = folding.d_folded

        # Fold onto orbit sums u_O = sum_{i in O} x_i:
        #   t_fold[O] = t[i] (i in O)
        #   G_fold[O, O'] = (1 / |O'|) sum_{j in O'} G[i, j] (for representative i = O[0]).
        t_fold = [t_mp[orb[0]] for orb in orbits]
        g_fold = [[mpf(0)] * d_fold for _ in range(d_fold)]
        for a_idx, orb_a in enumerate(orbits):
            rep_i = orb_a[0]
            for b_idx, orb_b in enumerate(orbits):
                m_b = mpf(sizes[b_idx])
                g_fold[a_idx][b_idx] = mp.fsum(g_mp[rep_i][j] for j in orb_b) / m_b

        scale = max(
            [mpf(1)]
            + [abs(v) for v in t_mp]
            + [abs(g_mp[i][j]) for i in range(d) for j in range(d)]
        )
        tol = scale * mp.power(10, -(work_dps - 12))
        u_id = _detect_u_identified_mp(t_mp, g_mp, tol)

        # Check Yudovich identity-row dual certificate: exists r_0 with |O_{r_0}| == 1 and G_fold[r_0, :] == t_fold
        # (more generally, any r_0 with G_fold[r_0, O'] == t_fold[O'] and |O_{r_0}| == 1, e.g. b_0 = 1 in H_n(q),
        # or even |O_{r_0}| == 2 since unfolding y_i = 1 / |O_{r_0}| gives (G^T y)_j = G_fold[r_0, O'] = t_j!).
        identity_row: Optional[int] = None
        for r_idx in range(d_fold):
            if max(abs(g_fold[r_idx][c_idx] - t_fold[c_idx]) for c_idx in range(d_fold)) <= tol:
                identity_row = r_idx
                break

        # Extract Yudovich cosymmetry kernel ker(G_fold).
        ker_basis = _nullspace_basis_mp(g_fold, tol)
        net_ray: Optional[list] = None
        net_sum: Optional[mpf] = None
        neutral_vecs: list[list] = []

        for v in ker_basis:
            tv = mp.fsum(t_fold[c] * v[c] for c in range(d_fold))
            if abs(tv) > tol:
                continue
            ev = mp.fsum(v)
            if abs(ev) > tol and net_ray is None:
                net_ray = v
                net_sum = ev
            elif abs(ev) <= tol:
                neutral_vecs.append(v)

        # If there are net-neutral zero-cost kernel vectors (G_fold v = 0, t_fold . v = 0, 1 . v = 0),
        # we can fix one pivot coordinate per neutral vector to 0 (`quotient_keep_cols`) without
        # changing feasibility or optimal value (assuming box M is large).
        eliminated: set[int] = set()
        for nv in neutral_vecs:
            best_c = -1
            best_abs = mpf(0)
            for c_idx in range(d_fold):
                if c_idx in eliminated:
                    continue
                if abs(nv[c_idx]) > best_abs:
                    best_abs = abs(nv[c_idx])
                    best_c = c_idx
            if best_c >= 0 and best_abs > tol:
                eliminated.add(best_c)
        keep_cols = tuple(c for c in range(d_fold) if c not in eliminated)

        return PreparedKarapetiantsYudovichContext(
            d_full=d,
            t_mp=t_mp,
            g_mp=g_mp,
            folding=folding,
            t_fold=t_fold,
            g_fold=g_fold,
            u_identified=u_id,
            identity_obj_row_fold=identity_row,
            net_cosymmetry_ray_fold=net_ray,
            net_cosymmetry_sum=net_sum,
            neutral_cosymmetry_dim=len(eliminated),
            quotient_keep_cols=keep_cols,
        )
    finally:
        set_compute_dps(prev_dps)


def solve_with_prepared_context_mp(
    ctx: PreparedKarapetiantsYudovichContext,
    n_target,
    *,
    m_bound=1_000_000,
    out_dps: int = 85,
    guard_dps: int = 18,
    allow_analytic_cosymmetry_face: bool = True,
) -> MpExactLpCertificate:
    """Solve for a single `n_target` at `85+ dps` using a pre-folded Karapetiants-Samko + Yudovich context."""
    prev_dps = int(mp.dps)
    work_dps = int(out_dps) + int(guard_dps)
    prec_bits = (work_dps * 333) // 100
    set_compute_dps(work_dps)
    try:
        n_mp = n_target if isinstance(n_target, mpf) else mpf(str(n_target))
        m_mp = m_bound if isinstance(m_bound, mpf) else mpf(str(m_bound))
        folding = ctx.folding
        orbits = folding.orbits
        sizes = folding.orbit_sizes
        d = ctx.d_full
        d_fold = folding.d_folded

        # 1. Analytic Yudovich Cosymmetry Face Quotient (0 IPM iterations, exact 85+ dps certificate):
        if (
            allow_analytic_cosymmetry_face
            and ctx.identity_obj_row_fold is not None
            and ctx.net_cosymmetry_ray_fold is not None
            and ctx.net_cosymmetry_sum is not None
        ):
            scale_ray = n_mp / ctx.net_cosymmetry_sum
            u_fold = [scale_ray * v_c for v_c in ctx.net_cosymmetry_ray_fold]
            if all(u_fold[o_idx] >= -mpf(sizes[o_idx]) * m_mp for o_idx in range(d_fold)):
                x_mp = [mpf(0)] * d
                for o_idx, orb in enumerate(orbits):
                    val_per = u_fold[o_idx] / mpf(sizes[o_idx])
                    for i in orb:
                        x_mp[i] = val_per
                r0 = ctx.identity_obj_row_fold
                y0_mp = mpf(0)
                y_mp = [mpf(0)] * d
                y_per = mpf(1) / mpf(sizes[r0])
                for i in orbits[r0]:
                    y_mp[i] = y_per
                zb_mp = [mpf(0)] * d

                p_obj, d_obj, gap, kkt_p, kkt_d, min_sl = _kkt_metrics_mp(
                    ctx.t_mp, ctx.g_mp, n_mp, m_mp, x_mp, y0_mp, y_mp, zb_mp
                )
                act = sorted(orbits[r0])
                return MpExactLpCertificate(
                    feasible=True,
                    status="SolvedAnalyticYudovichCosymmetryFace",
                    backend="karapetiants-yudovich-mp-85dps",
                    precision_bits=prec_bits,
                    out_dps=out_dps,
                    d_full=d,
                    d_folded=d_fold,
                    d_quotient=1,
                    cosymmetry_analytic_face=True,
                    ipm_iterations=0,
                    x_star_mp=x_mp,
                    y0_star_mp=y0_mp,
                    y_star_mp=y_mp,
                    z_bound_mp=zb_mp,
                    active_set=act,
                    primal_obj_mp=p_obj,
                    dual_obj_mp=d_obj,
                    duality_gap_mp=gap,
                    kkt_primal_residual_mp=kkt_p,
                    kkt_dual_residual_mp=kkt_d,
                    min_slack_mp=min_sl,
                    u_identified=list(ctx.u_identified),
                )

        # 2. General Folded Quotient Primal-Dual Predictor-Corrector Solve (`O(d_quot^3)`):
        keep = ctx.quotient_keep_cols
        d_quot = len(keep)
        t_quot = [ctx.t_fold[c] for c in keep]
        g_quot = [[ctx.g_fold[r][c] for c in keep] for r in range(d_fold)]
        box_quot = [mpf(sizes[c]) * m_mp for c in keep]
        tol_solve = mp.power(10, -(int(out_dps) + 4))

        ok, status, iters, u_quot, y0_mp, y_fold, w_quot = _solve_barrier_kkt_mp(
            t_quot,
            g_quot,
            [mpf(1)] * d_quot,
            n_mp,
            box_quot,
            target_tol=tol_solve,
        )

        u_fold = [mpf(0)] * d_fold
        w_fold = [mpf(0)] * d_fold
        for q_idx, c_idx in enumerate(keep):
            u_fold[c_idx] = u_quot[q_idx]
            w_fold[c_idx] = w_quot[q_idx]

        # If any neutral cosymmetry column was quotiented out (`c_idx not in keep`), its dual
        # stationarity `t_fold[c] - y0 - (G_fold^T y_fold)[c]` is automatically 0 because
        # `v in ker(G_fold)` with `t . v = 0` and `1 . v = 0`! Verify KKT on the full unfolded space.
        x_mp = [mpf(0)] * d
        y_mp = [mpf(0)] * d
        zb_mp = [mpf(0)] * d
        for o_idx, orb in enumerate(orbits):
            m_o = mpf(sizes[o_idx])
            x_per = u_fold[o_idx] / m_o
            y_per = y_fold[o_idx] / m_o
            w_per = w_fold[o_idx]
            for i in orb:
                x_mp[i] = x_per
                y_mp[i] = y_per
                zb_mp[i] = w_per

        p_obj, d_obj, gap, kkt_p, kkt_d, min_sl = _kkt_metrics_mp(
            ctx.t_mp, ctx.g_mp, n_mp, m_mp, x_mp, y0_mp, y_mp, zb_mp
        )
        # Fallback safeguard: if neutral-column elimination hit a box constraint causing a KKT dual
        # residual above tolerance, re-solve on the full `d_fold` folded space (still `2x` folded = `8x` faster).
        if kkt_d > tol_solve * mpf(1000) and d_quot < d_fold:
            box_fold = [mpf(sizes[c]) * m_mp for c in range(d_fold)]
            ok, status, iters, u_fold, y0_mp, y_fold, w_fold = _solve_barrier_kkt_mp(
                ctx.t_fold,
                ctx.g_fold,
                [mpf(1)] * d_fold,
                n_mp,
                box_fold,
                target_tol=tol_solve,
            )
            d_quot = d_fold
            for o_idx, orb in enumerate(orbits):
                m_o = mpf(sizes[o_idx])
                for i in orb:
                    x_mp[i] = u_fold[o_idx] / m_o
                    y_mp[i] = y_fold[o_idx] / m_o
                    zb_mp[i] = w_fold[o_idx]
            p_obj, d_obj, gap, kkt_p, kkt_d, min_sl = _kkt_metrics_mp(
                ctx.t_mp, ctx.g_mp, n_mp, m_mp, x_mp, y0_mp, y_mp, zb_mp
            )

        act = _active_set_mp(y_mp, y0_mp)
        return MpExactLpCertificate(
            feasible=ok,
            status=status,
            backend="karapetiants-yudovich-mp-85dps",
            precision_bits=prec_bits,
            out_dps=out_dps,
            d_full=d,
            d_folded=d_fold,
            d_quotient=d_quot,
            cosymmetry_analytic_face=False,
            ipm_iterations=iters,
            x_star_mp=x_mp,
            y0_star_mp=y0_mp,
            y_star_mp=y_mp,
            z_bound_mp=zb_mp,
            active_set=act,
            primal_obj_mp=p_obj,
            dual_obj_mp=d_obj,
            duality_gap_mp=gap,
            kkt_primal_residual_mp=kkt_p,
            kkt_dual_residual_mp=kkt_d,
            min_slack_mp=min_sl,
            u_identified=list(ctx.u_identified),
        )
    finally:
        set_compute_dps(prev_dps)


def solve_operator_selection_lp_folded_mp(
    t: Sequence,
    g: Sequence[Sequence],
    n_target,
    *,
    m_bound=1_000_000,
    involution: Optional[Sequence[int]] = None,
    out_dps: int = 85,
    guard_dps: int = 18,
    allow_analytic_cosymmetry_face: bool = True,
) -> MpExactLpCertificate:
    """Single-target 85-dps Karapetiants-Samko + Yudovich cosymmetry LP / diagonal-SDP solver."""
    ctx = prepare_karapetiants_yudovich_context(
        t, g, involution=involution, work_dps=int(out_dps) + int(guard_dps)
    )
    return solve_with_prepared_context_mp(
        ctx,
        n_target,
        m_bound=m_bound,
        out_dps=out_dps,
        guard_dps=guard_dps,
        allow_analytic_cosymmetry_face=allow_analytic_cosymmetry_face,
    )


def solve_operator_selection_lp_folded_batch_mp(
    t: Sequence,
    g: Sequence[Sequence],
    n_targets: Sequence,
    *,
    m_bound=1_000_000,
    involution: Optional[Sequence[int]] = None,
    out_dps: int = 85,
    guard_dps: int = 18,
    allow_analytic_cosymmetry_face: bool = True,
) -> list[MpExactLpCertificate]:
    """Batch 85-dps Karapetiants-Samko + Yudovich cosymmetry solver sharing one pre-folding pass."""
    ctx = prepare_karapetiants_yudovich_context(
        t, g, involution=involution, work_dps=int(out_dps) + int(guard_dps)
    )
    return [
        solve_with_prepared_context_mp(
            ctx,
            nt,
            m_bound=m_bound,
            out_dps=out_dps,
            guard_dps=guard_dps,
            allow_analytic_cosymmetry_face=allow_analytic_cosymmetry_face,
        )
        for nt in n_targets
    ]
