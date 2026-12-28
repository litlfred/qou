"""Volumes of the photon-letter family, from SnapPy: V^n closed up, divided by n, against the
closure of V with its braid axis filled at cone angle 360/n. A numerical check, not a proof."""
import snappy

V = [1, -2]


def with_axis(w, n=3):
    """The closure of w on n strands together with the braid axis."""
    return list(w) + list(range(n, 0, -1)) + list(range(1, n + 1))


M = snappy.Link(braid_closure=with_axis(V)).exterior()
print("V with its axis:", M.volume(), M.identify())
print("four regular ideal tetrahedra:", 2 * snappy.Manifold("4_1").volume())
for n in range(2, 8):
    N = M.copy()
    N.dehn_fill((n, 0), 0)
    print(n, "filled axis", N.volume(), " V^n over n", snappy.Link(braid_closure=V * n).exterior().volume() / n)
