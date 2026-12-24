"""Layer hook of the tetrahedral fold: closures match the Lean law and placement is unchanged (bean qou-8d6i)."""
import sys
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(ROOT / "computations"))
import _path_bridge  # noqa: E402,F401
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
from fold_level_spacing import fold_L, fold_layer_index  # noqa: E402


def test_layer_hook_matches_placement_and_closures():
    layered = T.build_fcc_shell_layers(430)
    assert [p for p, _ in layered] == T.build_fcc_shell_ordering(430, layers=True)
    cnt = Counter(n for _, n in layered)
    cum, out = 0, []
    for n in range(1, 7):
        cum += cnt[n]
        out.append(cum)
    assert out == [4, 16, 40, 80, 140, 224]  # 2n(n+1)(n+2)/3


def test_continuous_index_hits_integers_at_closures():
    from mpmath import mp
    with mp.workdps(30):
        for n, c in ((1, 4), (2, 16), (3, 40), (4, 80), (5, 140)):
            assert abs(fold_L(c) - n) < 1e-20
        assert fold_layer_index(c) == n and fold_layer_index(c + 1) == n + 1
