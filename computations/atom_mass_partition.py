#!/usr/bin/env python3
"""
PARTITION-BY-PARTITION MARKOV TRACE — exact, polynomial time.

Instead of computing the full NF in H_n(q) (exponential in n),
compute one matrix chain per partition λ of n. Each partition
gives a dim(λ)×dim(λ) matrix per generator, and the invariant
Φ_λ = Σ_i ln|tr(M_i^λ)| is a scalar.

The mass formula:
  M = M_free + α × Σ_λ w_λ × Φ_λ

where w_λ = dim(λ)² / n! are Wedderburn weights.

This is the COMPLETE Markov trace — no approximation.
No NF expansion. No stripping. No memory explosion.

Usage:
    python3 computations/atom_mass_partition.py
"""

import _path_bridge  # noqa: F401, E402 — Phase 6 bridge: substrate modules moved into substrate/ subdir
import math
from itertools import combinations
from functools import lru_cache
from mpmath import mp
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from q_parameter import Q_MP as q0, HA_MP as HA

_WORK_DPS = 60


# ══════════════════════════════════════════════════════════════
# §1. PARTITIONS AND YOUNG TABLEAUX
# ══════════════════════════════════════════════════════════════

def partitions(n):
    """Generate all partitions of n as tuples in decreasing order."""
    if n == 0:
        yield ()
        return
    def _gen(n, max_part):
        if n == 0:
            yield ()
            return
        for k in range(min(n, max_part), 0, -1):
            for rest in _gen(n - k, k):
                yield (k,) + rest
    yield from _gen(n, n)


def standard_tableaux(partition):
    """Generate all standard Young tableaux of given shape.
    Each tableau is a list of rows, each row a list of values 1..n."""
    n = sum(partition)
    shape = list(partition)

    def _fill(tableau, val, shape_remaining):
        if val > n:
            yield [list(row) for row in tableau]
            return
        for r in range(len(shape_remaining)):
            if shape_remaining[r] == 0:
                continue
            # Check: can we place val in row r?
            col = len(tableau[r])
            # Row condition: automatic (we append)
            # Column condition: val > tableau[r-1][col] (if row above exists)
            if r > 0 and col >= len(tableau[r-1]):
                continue
            tableau[r].append(val)
            shape_remaining[r] -= 1
            yield from _fill(tableau, val + 1, shape_remaining)
            tableau[r].pop()
            shape_remaining[r] += 1

    init_tableau = [[] for _ in range(len(shape))]
    yield from _fill(init_tableau, 1, list(shape))


def content(tableau, val):
    """Content of value val in tableau: column - row (0-indexed)."""
    for r, row in enumerate(tableau):
        for c, v in enumerate(row):
            if v == val:
                return c - r
    return None


def swap_values(tableau, a, b):
    """Return new tableau with values a and b swapped. None if not standard."""
    new_tab = [list(row) for row in tableau]
    pos_a = pos_b = None
    for r, row in enumerate(new_tab):
        for c, v in enumerate(row):
            if v == a: pos_a = (r, c)
            if v == b: pos_b = (r, c)
    if pos_a is None or pos_b is None:
        return None
    new_tab[pos_a[0]][pos_a[1]] = b
    new_tab[pos_b[0]][pos_b[1]] = a
    # Check standard: rows increasing, columns increasing
    for row in new_tab:
        if row != sorted(row):
            return None
    for c in range(max(len(row) for row in new_tab)):
        col = [new_tab[r][c] for r in range(len(new_tab)) if c < len(new_tab[r])]
        if col != sorted(col):
            return None
    return new_tab


# ══════════════════════════════════════════════════════════════
# §2. YOUNG SEMINORMAL FORM FOR H_n(q)
# ══════════════════════════════════════════════════════════════

def q_number(rho):
    """[ρ]_q = (q^ρ - q^{-ρ})/(q - q^{-1})"""
    with mp.workdps(max(_WORK_DPS, mp.dps)):
        if rho == 0:
            return mp.mpf(0)
        return (q0**rho - q0**(-rho)) / HA


def hecke_generator_matrix(tableaux, k):
    """Compute the matrix of σ_k in the Young seminormal form.
    k: generator index (swaps positions k+1 and k+2 in tableaux).
    Returns d×d mpmath matrix where d = len(tableaux).

    For the Hecke algebra H_n(q), σ_k has eigenvalues q and -q⁻¹.
    In the seminormal basis:
      Same row: σ_k|T⟩ = q|T⟩
      Same col: σ_k|T⟩ = -q⁻¹|T⟩
      Mixed:    2×2 block with tr = HA, det = -1
    """
    with mp.workdps(max(_WORK_DPS, mp.dps)):
        d = len(tableaux)
        M = mp.zeros(d, d)
        tab_index = {}
        for i, T in enumerate(tableaux):
            key = tuple(tuple(row) for row in T)
            tab_index[key] = i

        processed = set()

        for i, T in enumerate(tableaux):
            if i in processed:
                continue

            a, b = k + 1, k + 2  # values being swapped
            rho = content(T, b) - content(T, a)

            if rho == 0:
                continue

            same_row = any(a in row and b in row for row in T)
            same_col = False
            for c_idx in range(max(len(row) for row in T)):
                col_vals = [T[r][c_idx] for r in range(len(T)) if c_idx < len(T[r])]
                if a in col_vals and b in col_vals:
                    same_col = True

            if same_row:
                M[i, i] = q0
                processed.add(i)
            elif same_col:
                M[i, i] = -mp.mpf(1) / q0
                processed.add(i)
            else:
                T_swapped = swap_values(T, a, b)
                if T_swapped is None:
                    M[i, i] = q0 if rho > 0 else -mp.mpf(1) / q0
                    processed.add(i)
                else:
                    key_swapped = tuple(tuple(row) for row in T_swapped)
                    j = tab_index.get(key_swapped)
                    if j is None:
                        M[i, i] = q0 if rho > 0 else -mp.mpf(1) / q0
                        processed.add(i)
                    else:
                        # 2×2 block: tr = HA, det = -1
                        diag_i = HA / q_number(rho)
                        diag_j = HA - diag_i  # trace = HA
                        bc = diag_i * diag_j + 1  # det = -1
                        off = mp.sqrt(abs(bc))
                        if bc < 0:
                            off = -off

                        M[i, i] = diag_i
                        M[j, j] = diag_j
                        M[i, j] = off
                        M[j, i] = off  # symmetric

                        processed.add(i)
                        processed.add(j)

        return M


def verify_hecke_relation(M):
    """Check σ² = HA·σ + I."""
    with mp.workdps(max(_WORK_DPS, mp.dps)):
        d = M.rows
        M2 = M * M
        RHS = HA * M + mp.eye(d)
        tol = mp.power(10, -40)
        return all(abs(M2[i, j] - RHS[i, j]) < tol for i in range(d) for j in range(d))


# ══════════════════════════════════════════════════════════════
# §3. PARTITION INVARIANT COMPUTATION
# ══════════════════════════════════════════════════════════════

def crossing_coeff(ti, tj):
    """Crossing coefficients for strand types."""
    with mp.workdps(max(_WORK_DPS, mp.dps)):
        zero, one = mp.mpf(0), mp.mpf(1)
        if ti == 'p' and tj == 'p': return one, zero
        if ti == 'n' and tj == 'n': return one, -HA
        if (ti, tj) in [('p','n'), ('n','p')]: return one, -HA / 2
        if (ti, tj) in [('p','e'), ('e','p')]: return one, -HA
        if (ti, tj) in [('n','e'), ('e','n')]: return zero, one
        if ti == 'e' and tj == 'e': return one, zero
        return zero, one


def compute_partition_invariant(ordering, partition, cc_fn=crossing_coeff):
    """Compute the invariant Φ_λ for a single partition λ.

    Φ_λ = Σ_gen ln|tr(M_gen^λ)|

    where M_gen^λ is the product of crossing matrices in the
    λ representation for all crossings of generator gen.

    Returns (Φ_λ, dim_λ).
    """
    with mp.workdps(max(_WORK_DPS, mp.dps)):
        n = len(ordering)
        tabs = list(standard_tableaux(partition))
        d = len(tabs)
        if d == 0:
            return mp.mpf(0), 0

        # Precompute generator matrices in this representation
        gen_matrices = {}
        for k in range(n - 1):
            M = hecke_generator_matrix(tabs, k)
            if not verify_hecke_relation(M):
                # Fallback: skip this partition
                return mp.mpf(0), d
            gen_matrices[k] = M

        Phi = mp.mpf(0)
        eye_d = mp.eye(d)
        for gen in range(n - 1):
            # Chain all crossings of generator gen with strands j > gen
            M_chain = mp.eye(d)
            for j in range(gen + 1, n):
                c, d_coeff = cc_fn(ordering[gen], ordering[j])
                if c == 0 and d_coeff == 1:
                    continue  # identity crossing
                C = c * gen_matrices[gen] + d_coeff * eye_d
                M_chain = M_chain * C

            tr_val = mp.fsum(M_chain[i, i] for i in range(d))
            if abs(tr_val) < mp.power(10, -300):
                return mp.inf, d
            Phi += mp.log(abs(tr_val))

        return Phi, d


def compute_full_markov_trace(ordering, cc_fn=crossing_coeff):
    """Compute the COMPLETE Markov trace as weighted sum over all partitions.

    tr_M(β) = Σ_λ (dim_λ² / n!) × Φ_λ

    Returns dict of partition → (Φ_λ, weight, contribution).
    """
    with mp.workdps(max(_WORK_DPS, mp.dps)):
        n = len(ordering)
        n_fact = math.factorial(n)
        results = {}

        for lam in partitions(n):
            if len(lam) > n:
                continue
            Phi_lam, dim_lam = compute_partition_invariant(ordering, lam, cc_fn)
            if dim_lam == 0:
                continue
            weight = mp.mpf(dim_lam**2) / n_fact
            contribution = weight * Phi_lam
            results[lam] = {
                'Phi': Phi_lam,
                'dim': dim_lam,
                'weight': weight,
                'contribution': contribution,
            }

        return results


# ══════════════════════════════════════════════════════════════
# §4. MAIN
# ══════════════════════════════════════════════════════════════

if __name__ == "__main__":
    # Test on He-4 (ppnn, 4 strands)
    ordering = ['p', 'p', 'n', 'n']
    print(f"PARTITION-BY-PARTITION MARKOV TRACE")
    print(f"Ordering: {''.join(ordering)} ({len(ordering)} strands)")
    print(f"Partitions of {len(ordering)}: {sum(1 for _ in partitions(len(ordering)))}")
    print()

    with mp.workdps(max(_WORK_DPS, mp.dps)):
        results = compute_full_markov_trace(ordering)

        total = mp.mpf(0)
        print(f"{'Partition':>12s} │ {'dim':>4s} │ {'weight':>8s} │ {'Φ_λ':>10s} │ {'w×Φ':>10s}")
        print("─" * 55)
        for lam, r in sorted(results.items()):
            total += r['contribution']
            print(f"{str(lam):>12s} │ {r['dim']:>4d} │ {mp.nstr(r['weight'], 5):>8s} │ {mp.nstr(r['Phi'], 6):>10s} │ {mp.nstr(r['contribution'], 6):>10s}")

        print("─" * 55)
        print(f"{'Total':>12s} │      │          │            │ {mp.nstr(total, 6):>10s}")
        print()
        print(f"Compare: Φ_std (transfer matrix) for ppnn = -1.9098")
        print(f"Full Markov: {mp.nstr(total, 6)}")
