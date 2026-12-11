#!/usr/bin/env python3
"""Draw knot operators (closed braids) with their Tait graphs, and the trefoil on a torus.

Schematic figure for docs/audits/2026-12-03-knot-operators-tait-graph-tower.md. Coordinates are
drawing coordinates only; every number quoted in the audit comes from
computations/knots/tait_graph_hecke_tower_probe.py (integer arithmetic).

Writes tait_tower.svg next to this file. Standard library only.
"""
from __future__ import annotations

import math
from pathlib import Path

INK = "#222"
POS = "#c0392b"  # Goeritz sign +1
NEG = "#2457a6"  # Goeritz sign -1
SHADE = "#efe6c8"
NEW = "#1e8449"


def strand_paths(word, n, R0, dr, cx, cy):
    """Return drawing primitives for the closed braid of `word` in B_n, drawn in an annulus.

    Strand at radial position p sits at radius R0 + p*dr. Letter t occupies angle slot t.
    """
    T = len(word)
    rad = lambda p: R0 + p * dr  # noqa: E731
    pieces = []  # (layer, points)
    crossings = []
    for t, (i, e) in enumerate(word):
        a0 = 2 * math.pi * t / T
        a1 = 2 * math.pi * (t + 1) / T
        am = (a0 + a1) / 2
        for p in range(n):
            if p in (i, i + 1):
                continue
            pts = [(cx + rad(p) * math.cos(a0 + (a1 - a0) * s / 20),
                    cy + rad(p) * math.sin(a0 + (a1 - a0) * s / 20)) for s in range(21)]
            pieces.append((0, pts))
        # crossing between positions i and i+1
        for start, end in ((i, i + 1), (i + 1, i)):
            pts = []
            for s in range(41):
                u = s / 40
                w = 0.5 - 0.5 * math.cos(math.pi * u)
                r = rad(start) + (rad(end) - rad(start)) * w
                a = a0 + (a1 - a0) * u
                pts.append((cx + r * math.cos(a), cy + r * math.sin(a)))
            outward = end > start
            over = outward if e == 1 else not outward
            pieces.append((2 if over else 1, pts))
        rm = (rad(i) + rad(i + 1)) / 2
        crossings.append((cx + rm * math.cos(am), cy + rm * math.sin(am), am, i + 1, e))
    return pieces, crossings


def tait_drawing(word, n, R0, dr, cx, cy, Rout):
    """Vertex positions and edge polylines of the signed Tait graph (odd slots shaded)."""
    T = len(word)
    rad = lambda p: R0 + p * dr  # noqa: E731
    slot_r = {j: (rad(j - 1) + rad(j)) / 2 for j in range(1, n)}
    slot_r[n] = Rout
    slot_r[0] = R0 * 0.45
    times = {j: [t for t, (i, _e) in enumerate(word) if i + 1 == j] for j in range(n + 1)}
    ang = lambda t: 2 * math.pi * (t + 0.5) / T  # noqa: E731

    def vpos(j, a):
        ts = times[j]
        if not ts:
            return None  # a whole ring (outside/centre): drawn as a dashed circle
        m = len(ts)
        lo = ang(ts[a - 1]) if a > 0 else ang(ts[-1]) - 2 * math.pi
        hi = ang(ts[a]) if a < m else ang(ts[0]) + 2 * math.pi
        if m == 1:
            lo, hi = ang(ts[0]) + 0.7, ang(ts[0]) + 0.7
        am = (lo + hi) / 2
        return (cx + slot_r[j] * math.cos(am), cy + slot_r[j] * math.sin(am))

    def region(j, t):
        m = len(times[j])
        if m == 0:
            return (j, 0)
        return (j, sum(1 for s in times[j] if s < t) % m)

    verts = {}
    for j in range(1, n + 1, 2):
        for a in range(max(len(times[j]), 1)):
            verts[(j, a)] = vpos(j, a)
    edges = []
    for t, (i, e) in enumerate(word):
        j = i + 1
        cxr = (rad(i) + rad(i + 1)) / 2
        cp = (cx + cxr * math.cos(ang(t)), cy + cxr * math.sin(ang(t)))
        if j % 2 == 1:
            u, v = region(j, t), region(j, t + 1)
            pu, pv = verts[u], verts[v]
            if u == v:  # loop: small circle through the crossing
                pts = []
                r0 = slot_r[j]
                for s in range(41):
                    a = ang(t) + 2 * math.pi * s / 40
                    rr = r0 + 0.35 * dr * (1 - math.cos(2 * math.pi * s / 40)) / 2
                    pts.append((cx + rr * math.cos(ang(t) + 0.25 * math.sin(2 * math.pi * s / 40)),
                                cy + rr * math.sin(ang(t) + 0.25 * math.sin(2 * math.pi * s / 40))))
                edges.append((pts, e, t))
            else:
                # follow the slot arc from u through the crossing to v
                def arc(p_from, a_to):
                    a_from = math.atan2(p_from[1] - cy, p_from[0] - cx)
                    while a_to - a_from > math.pi:
                        a_from += 2 * math.pi
                    while a_from - a_to > math.pi:
                        a_from -= 2 * math.pi
                    return [(cx + slot_r[j] * math.cos(a_from + (a_to - a_from) * s / 15),
                             cy + slot_r[j] * math.sin(a_from + (a_to - a_from) * s / 15))
                            for s in range(16)]
                pts = arc(pu, ang(t)) + arc(pv, ang(t))[::-1]
                edges.append((pts, e, t))
        else:
            inner = verts.get(region(j - 1, t)) if j - 1 >= 1 else None
            outer_key = region(j + 1, t)
            outer = verts.get(outer_key)
            if outer is None:  # ring vertex: go radially out to it
                outer = (cx + slot_r[j + 1] * math.cos(ang(t)), cy + slot_r[j + 1] * math.sin(ang(t)))
            if inner is None:
                inner = (cx + slot_r.get(j - 1, R0 * 0.45) * math.cos(ang(t)),
                         cy + slot_r.get(j - 1, R0 * 0.45) * math.sin(ang(t)))
            edges.append(([inner, cp, outer], -e, t))
    rings = [j for j in range(1, n + 1, 2) if not times[j]]
    return verts, edges, rings, slot_r


def poly(pts, stroke, width, dash=None, extra=""):
    d = " ".join(f"{x:.1f},{y:.1f}" for x, y in pts)
    da = f' stroke-dasharray="{dash}"' if dash else ""
    return (f'<polyline points="{d}" fill="none" stroke="{stroke}" stroke-width="{width}" '
            f'stroke-linecap="round" stroke-linejoin="round"{da} {extra}/>')


def panel(word, n, cx, cy, title, subtitle, new_letter=None):
    R0, dr = 46, 30
    Rout = R0 + (n - 1) * dr + 34
    out = []
    # shading of odd slots (schematic annuli)
    for j in range(1, n + 1, 2):
        r_in = R0 + (j - 1) * dr
        r_out = R0 + j * dr if j < n else Rout + 14
        out.append(f'<circle cx="{cx}" cy="{cy}" r="{(r_in + r_out) / 2:.1f}" fill="none" '
                   f'stroke="{SHADE}" stroke-width="{r_out - r_in:.1f}"/>')
    pieces, _cr = strand_paths(word, n, R0, dr, cx, cy)
    for layer in (0, 1, 2):
        for lay, pts in pieces:
            if lay != layer:
                continue
            if layer == 2:
                out.append(poly(pts, "white", 7))
            out.append(poly(pts, INK, 2.4))
    verts, edges, rings, slot_r = tait_drawing(word, n, R0, dr, cx, cy, Rout)
    for j in rings:
        out.append(f'<circle cx="{cx}" cy="{cy}" r="{slot_r[j]:.1f}" fill="none" stroke="#777" '
                   f'stroke-width="1.2" stroke-dasharray="3,4"/>')
    for pts, s, t in edges:
        col = POS if s == 1 else NEG
        is_new = new_letter is not None and t == new_letter
        out.append(poly(pts, NEW if is_new else col, 4.2 if is_new else 2.6,
                        dash=None if not is_new else "7,4", extra='opacity="0.9"'))
    for p in verts.values():
        if p is not None:
            out.append(f'<circle cx="{p[0]:.1f}" cy="{p[1]:.1f}" r="6" fill="white" '
                       f'stroke="#111" stroke-width="2"/>')
    out.append(f'<text x="{cx}" y="{cy - Rout - 34}" text-anchor="middle" font-size="17" '
               f'font-weight="600">{title}</text>')
    out.append(f'<text x="{cx}" y="{cy - Rout - 14}" text-anchor="middle" font-size="13" '
               f'fill="#444">{subtitle}</text>')
    out.append(f'<text x="{cx}" y="{cy}" text-anchor="middle" font-size="16" fill="#999">×</text>')
    return out


def torus_panel(cx, cy):
    """Trefoil T(2,3) on a torus, braid axis vertical, with its Tait cycle C_3 over the core."""
    R, r, tilt = 115, 48, math.radians(38)
    out = []

    def proj(x, y, z):
        y2 = y * math.cos(tilt) - z * math.sin(tilt)
        depth = y * math.sin(tilt) + z * math.cos(tilt)
        return cx + x, cy + y2, depth

    # torus silhouette: a few meridians/longitudes, light
    for k in range(24):
        a = 2 * math.pi * k / 24
        pts = [proj((R + r * math.cos(b)) * math.cos(a), (R + r * math.cos(b)) * math.sin(a),
                    r * math.sin(b))[:2] for b in [2 * math.pi * s / 40 for s in range(41)]]
        out.append(poly(pts, "#ddd", 1))
    for b in (0, math.pi / 2, math.pi, 3 * math.pi / 2):
        pts = [proj((R + r * math.cos(b)) * math.cos(a), (R + r * math.cos(b)) * math.sin(a),
                    r * math.sin(b))[:2] for a in [2 * math.pi * s / 80 for s in range(81)]]
        out.append(poly(pts, "#ccc", 1))
    # braid axis
    a1, a2 = proj(0, 0, -95)[:2], proj(0, 0, 95)[:2]
    out.append(poly([a1, a2], "#888", 1.5, dash="5,4"))
    out.append(f'<text x="{a2[0] + 6:.0f}" y="{a2[1] + 4:.0f}" font-size="12" fill="#666">braid axis</text>')
    # knot: 2 longitudinal turns, 3 meridional turns; contiguous runs split at depth sign
    N = 720
    pts3 = []
    for s_ in range(N + 1):
        t = 4 * math.pi * s_ / N
        al, be = t, 1.5 * t
        pts3.append(proj((R + r * math.cos(be)) * math.cos(al), (R + r * math.cos(be)) * math.sin(al),
                         r * math.sin(be)))
    runs, cur, side = [], [pts3[0]], pts3[0][2] > 0
    for q in pts3[1:]:
        cur.append(q)
        if (q[2] > 0) != side:
            runs.append((side, cur))
            cur, side = [q], q[2] > 0
    runs.append((side, cur))
    for back, run in runs:  # depth > 0 is behind
        if back:
            out.append(poly([x[:2] for x in run], "#999", 2))
    core = [proj(R * math.cos(a), R * math.sin(a), 0)[:2] for a in [2 * math.pi * s_ / 90 for s_ in range(91)]]
    out.append(poly(core, POS, 3, dash="6,4"))
    for back, run in runs:
        if not back:
            out.append(poly([x[:2] for x in run], "white", 7))
            out.append(poly([x[:2] for x in run], INK, 2.8))
    for k in range(3):
        a = 2 * math.pi * k / 3
        x, y, _ = proj(R * math.cos(a), R * math.sin(a), 0)
        out.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="6" fill="white" stroke="#111" stroke-width="2"/>')
    out.append(f'<text x="{cx}" y="{cy - 185}" text-anchor="middle" font-size="17" font-weight="600">'
               f'(e) trefoil T(2,3) on a torus</text>')
    out.append(f'<text x="{cx}" y="{cy - 165}" text-anchor="middle" font-size="13" fill="#444">'
               f'Tait cycle C₃ (dashed) runs over the core: a longitude</text>')
    return out


def main():
    W, H = 1560, 1010
    body = []
    body += panel([(0, 1)] * 3, 2, 260, 270, "(a) σ₀³ in B₂: trefoil",
                  "Tait graph = 3-cycle C₃, det 3")
    body += panel([(0, 1)] * 3 + [(1, 1)], 3, 780, 270, "(b) unfold: σ₀³σ₁ in B₃",
                  "same C₃ + one pendant edge (green)", new_letter=3)
    body += panel([(0, 1)] * 3 + [(1, 1), (2, 1)], 4, 1300, 270, "(c) unfold again: ·σ₂ in B₄",
                  "same core + one loop (green), det 3", new_letter=4)
    body += panel([(0, 1), (1, 1), (0, 1)], 3, 260, 760, "(d) electron σ₀σ₁σ₀ in B₃",
                  "digon (Hopf link) + pendant, det 2")
    body += panel([(0, 1), (1, 1)] * 4, 3, 780, 760, "(f) T(3,4) = (σ₀σ₁)⁴",
                  "signed wheel W₄: rim + , spokes −, det 3")
    body += torus_panel(1300, 770)
    legend = (f'<g font-size="13"><rect x="20" y="975" width="16" height="4" fill="{POS}"/>'
              f'<text x="42" y="981">Goeritz sign +</text>'
              f'<rect x="160" y="975" width="16" height="4" fill="{NEG}"/>'
              f'<text x="182" y="981">Goeritz sign −</text>'
              f'<rect x="300" y="975" width="16" height="4" fill="{NEW}"/>'
              f'<text x="322" y="981">edge added by one unfolding step</text>'
              f'<rect x="560" y="970" width="16" height="12" fill="{SHADE}"/>'
              f'<text x="582" y="981">shaded regions (schematic)</text>'
              f'<text x="800" y="981" fill="#555">dashed grey circle = the outside region, one vertex</text></g>')
    svg = (f'<svg xmlns="http://www.w3.org/2000/svg" width="{W}" height="{H}" viewBox="0 0 {W} {H}" '
           f'font-family="Helvetica, Arial, sans-serif"><rect width="100%" height="100%" fill="white"/>'
           + "".join(body) + legend + "</svg>\n")
    Path(__file__).with_name("tait_tower.svg").write_text(svg)


if __name__ == "__main__":
    main()
