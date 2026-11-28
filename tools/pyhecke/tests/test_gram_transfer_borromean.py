"""Regression tests for `computations/gram_transfer_quadratic.py` on the ruled
interleaved Borromean `atom_braid_word_3A` (bean `qou-hu1f`, proton pin, zero
`float64` on the transfer path)."""
from __future__ import annotations

import os
import sys
from pathlib import Path

import mpmath as mp
import pytest

ROOT = Path(__file__).resolve().parents[3]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: F401, E402

from qou_substrate.constants import q_at  # noqa: E402
from mass_at_3A_proper import atom_braid_word_3A  # noqa: E402
from gram_transfer_quadratic import (  # noqa: E402
    _dense_gram_per_lambda,
    gram_all_lambda,
    gram_norm_zn,
)


def _exact_mp_gram_per_lambda(word, n: int, q_mp: mp.mpf) -> dict[tuple[int, ...], mp.mpf]:
    """Exact 80-dps reference via `build_seminormal_matrices_mp` for small `n`."""
    from hecke.hecke_characters import build_seminormal_matrices_mp, partitions_of

    out: dict[tuple[int, ...], mp.mpf] = {}
    for lam in partitions_of(n):
        sigmas, dim, _syts = build_seminormal_matrices_mp(tuple(lam), q_mp)
        if dim == 0:
            continue
        eye = mp.eye(dim)
        fwd = mp.eye(dim)
        for c, d, g in word:
            fwd = fwd * (mp.mpf(c) * sigmas[g] + mp.mpf(d) * eye)
        fro2 = mp.fsum(
            fwd[r, col] * fwd[r, col] for r in range(dim) for col in range(dim)
        )
        out[tuple(lam)] = fro2
    return out


@pytest.mark.parametrize("intra_order", ["borromean", "grouped"])
@pytest.mark.parametrize("include_inter", [True, False])
def test_gram_transfer_deuteron_matches_80dps_exact_seminormal(
    intra_order: str, include_inter: bool
) -> None:
    """At `2H` (`n = 6`, all 11 partitions `λ ⊢ 6`, including the `dim = 16`
    irrep `(3,2,1)` where 3-box skew shapes have 6 paths), the block-monotone
    doubled-Bratteli transfer agrees with the exact `mpmath` seminormal matrix
    product to `< 1e-70` relative error at 80 dps (zero `float64`)."""
    with mp.workdps(80):
        q0 = q_at(80)
        word = atom_braid_word_3A(
            1, 1, include_inter=include_inter, intra_order=intra_order, q=q0
        )
        transfer = gram_all_lambda(word, 6, dps=80, q=q0)
        exact_ref = _exact_mp_gram_per_lambda(word, 6, q0)
        assert set(transfer.keys()) == set(exact_ref.keys())
        assert len(transfer) == 11
        for lam, ref_val in exact_ref.items():
            got_val = transfer[lam]
            assert isinstance(got_val, mp.mpf)
            rel = abs(got_val - ref_val) / (mp.mpf(1) + abs(ref_val))
            assert rel < mp.mpf("1e-70"), (
                f"mismatch at lam={lam}, intra_order={intra_order}, "
                f"include_inter={include_inter}: rel={mp.nstr(rel, 6)}"
            )


@pytest.mark.parametrize("Z,N", [(1, 2), (2, 1)])
def test_gram_transfer_a3_borromean_matches_dense_across_all_30_partitions(
    Z: int, N: int
) -> None:
    """At `3H` and `3He` (`n = 9`, all 30 partitions `λ ⊢ 9`), default
    `gram_norm_zn` runs on the ruled interleaved Borromean word on the proton
    pin without raising `ValueError: non-monotone word: gen 0 after 1` and
    matches `_dense_gram_per_lambda` across every partition to float64 floor."""
    with mp.workdps(60):
        q0 = q_at(60)
        Ga, per_lam, norms = gram_norm_zn(Z, N, include_inter=True, dps=60)
        assert isinstance(Ga, mp.mpf) and Ga > 0
        assert len(norms) == 30
        assert len(per_lam) == 30
        word = atom_braid_word_3A(Z, N, include_inter=True, q=q0)
        dense_ref = _dense_gram_per_lambda(word, 9, q=q0)
        assert set(norms.keys()) == set(dense_ref.keys())
        for lam, dval in dense_ref.items():
            rel = abs(norms[lam] - mp.mpf(dval)) / (mp.mpf(1) + abs(mp.mpf(dval)))
            assert rel < mp.mpf("1e-12"), f"Z={Z}, N={N}, lam={lam}: rel={mp.nstr(rel, 6)}"


def test_proton_pin_unconditional_under_muon_env_override(monkeypatch: pytest.MonkeyPatch) -> None:
    """Per 2026-11-28 owner ruling (proton pin only; muon pin on hold),
    `gram_norm_zn(..., q=None)` uses `qou_substrate.constants.q_at` regardless
    of `QOU_Q0_ANCHOR` environment variables."""
    with mp.workdps(60):
        q_proton = q_at(60)
        g_expected, _, _ = gram_norm_zn(1, 1, include_inter=True, q=q_proton, dps=60)
        monkeypatch.setenv("QOU_Q0_ANCHOR", "muon")
        assert os.environ.get("QOU_Q0_ANCHOR") == "muon"
        g_default, _, _ = gram_norm_zn(1, 1, include_inter=True, q=None, dps=60)
        assert abs(g_default - g_expected) <= mp.mpf("1e-55")


@pytest.mark.parametrize(
    "bad_word,n",
    [
        ([(1, 0, 2), (1, 0, 0)], 4),
        ([(1, 0, 0), (1, 0, 1), (1, 0, 0), (1, 0, 2), (1, 0, 1)], 4),
        ([(1, 0, 3)], 4),
    ],
)
def test_genuinely_non_block_monotone_words_raise(bad_word: list, n: int) -> None:
    """Words jumping back across blocks or out-of-range generators still fail loudly."""
    with pytest.raises(ValueError):
        gram_all_lambda(bad_word, n, dps=50)
