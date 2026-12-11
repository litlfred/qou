"""Preregistered: docs/audits/2026-12-05-non-hyperbolic-knots-su2-bring.md sections 8-9.
Exact Regina recognition of small Dehn fillings of the figure-eight knot and the Borromean rings."""
import warnings; warnings.filterwarnings("ignore")
import snappy, regina, json

def recog(M):
    T = regina.Triangulation3(M.filled_triangulation()) if not hasattr(M.filled_triangulation(), "_to_string") else regina.Triangulation3.fromSnapPea(M.filled_triangulation()._to_string())
    T.intelligentSimplify()
    s = regina.StandardTriangulation.recognise(T)
    name = s.manifold().name() if s is not None and s.manifold() is not None else None
    h1 = str(T.homology())
    try:
        order = M.fundamental_group().num_generators()
    except Exception:
        order = None
    return {"regina": name, "H1": h1, "closed": T.isClosed(), "valid": T.isValid(), "simplified_tets": T.size()}

out = {"F1": {}, "F2": {}}
for p in [0, 1, -1, 2, -2, 3, -3, 4, -4, 5, -5]:
    M = snappy.Manifold("4_1"); M.dehn_fill((p, 1))
    r = recog(M); r["snappy_volume"] = float(M.volume()); out["F1"][str(p)] = r; print("4_1", p, r)
for signs in [(a, b, c) for a in (1, -1) for b in (1, -1) for c in (1, -1)]:
    M = snappy.Manifold("L6a4")
    M.dehn_fill([(s, 1) for s in signs], [0, 1, 2]) if False else None
    M = snappy.Manifold("L6a4")
    for i, s in enumerate(signs): M.dehn_fill((s, 1), i)
    r = recog(M); r["snappy_volume"] = float(M.volume()); out["F2"][str(signs)] = r; print("L6a4", signs, r)
json.dump(out, open("computations/probes/hyperbolic-knot-dehn-filling.json", "w"), indent=1)
