"""
Ground-state ordering cache for nuclear braids.

Stores optimized nucleon orderings keyed by (Z, N) so they don't
need to be recomputed on every call. The cache is a JSON file that
persists across runs.

Sources (in priority order):
  1. Cache file (instant lookup)
  2. `ordering_ground_state_dp` (exact global argmin of Phi_nuc, O(Z N))

Producer (2026-12-19, bean qou-jtge, owner card "Replace with a verified
search"): every entry is the exact argmin of the bare nucleon-chain Phi_nuc
at the proton q0 under convention D, from the lattice-path dynamic program in
`ordering_ground_state_dp.py`, and carries `"source": "phi-nuc-exact-dp"`.
Rebuild with `python3 ordering_ground_state_dp.py --rebuild`. The previous
entries came from a Rust ground-state search that is no longer reachable;
247 of its 270 entries (every A >= 25 and two at A = 23, 24) were not Phi_nuc
minima. That file is kept in fsh-guts.

Usage:
    from ordering_cache import get_ordering, warm_cache

    ordering = get_ordering(6, 8)  # [1,1,1,1,1,1,0,0,0,0,0,0,0,0]
    warm_cache([(1,2), (6,8), (26,30)])  # precompute batch
"""

import json
import hashlib
from pathlib import Path
from typing import Optional

CACHE_FILE = Path(__file__).parent / "ordering-cache.json"


def _load_cache() -> dict:
    if CACHE_FILE.exists():
        try:
            return json.loads(CACHE_FILE.read_text())
        except (json.JSONDecodeError, OSError):
            return {}
    return {}


def _save_cache(cache: dict):
    with open(CACHE_FILE, "w") as f:
        json.dump(cache, f, indent=2, sort_keys=True)
        f.write("\n")


def _key(Z: int, N: int) -> str:
    return f"{Z},{N}"


def get_ordering(Z: int, N: int) -> Optional[list[int]]:
    """Get ground-state ordering for N(Z,N).

    Returns list of 0/1 (0=neutron, 1=proton) or None.
    Checks the cache first, then computes the exact Phi_nuc argmin and
    stores it.
    """
    cache = _load_cache()
    k = _key(Z, N)

    if k in cache:
        return cache[k]["ordering"]

    ordering = _compute_ordering_dp(Z, N)
    cache[k] = {"ordering": ordering, "Z": Z, "N": N, "A": Z + N,
                "source": "phi-nuc-exact-dp"}
    _save_cache(cache)
    return ordering


def _compute_ordering_dp(Z: int, N: int) -> list[int]:
    """Exact Phi_nuc ground state (ordering_ground_state_dp)."""
    from ordering_ground_state_dp import ordering
    return ordering(Z, N)


def _compute_ordering_rust(Z: int, N: int) -> Optional[list[int]]:
    """Try Rust hecke-engine for ground-state ordering."""
    try:
        from hecke_rust_bridge import compute_nucleus, is_rust_available
        if not is_rust_available():
            return None
        result = compute_nucleus(Z, N, timeout=60)
        if result and "ordering_par" in result:
            return result["ordering_par"]
    except (ImportError, Exception):
        pass
    return None


def _compute_ordering_python(Z: int, N: int) -> Optional[list[int]]:
    """Fallback: pp...nn ordering (no optimization)."""
    return [1] * Z + [0] * N


def warm_cache(nuclei: list[tuple[int, int]]):
    """Precompute orderings for a batch of (Z, N) pairs."""
    cache = _load_cache()
    missing = [(Z, N) for Z, N in nuclei if _key(Z, N) not in cache]

    if not missing:
        return

    print(f"Warming ordering cache: {len(missing)} nuclei...")
    added = 0
    for Z, N in missing:
        cache[_key(Z, N)] = {"ordering": _compute_ordering_dp(Z, N), "Z": Z,
                             "N": N, "A": Z + N, "source": "phi-nuc-exact-dp"}
        added += 1

    if added:
        _save_cache(cache)
    print(f"  Cached {added} orderings → {CACHE_FILE.name}")


if __name__ == "__main__":
    import sys

    if len(sys.argv) >= 3:
        Z, N = int(sys.argv[1]), int(sys.argv[2])
        o = get_ordering(Z, N)
        print(f"N({Z},{N}): {''.join('p' if x else 'n' for x in o)}")
    else:
        # Warm cache for verification nuclei
        verification = [
            (1, 2), (2, 1), (2, 2), (6, 6), (6, 8), (7, 7), (8, 8),
            (27, 33), (38, 52), (55, 82), (83, 127),
        ]
        warm_cache(verification)
