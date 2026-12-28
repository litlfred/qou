"""Preregistered in PREREGISTRATION.md (2026-12-28). SnapPy invariants of braid closures.
Volumes are floating point (SnapPy); they enter no proof and are compared only as ratios to integers."""
import snappy
words = {'muon V^2': [1,-2,1,-2], 'proton V^3': [1,-2]*3, 'tau s0^6 s1^-1': [1]*6+[-2],
         'H1 aBaBBaaBaB': [1,-2,1,-2,-2,1,1,-2,1,-2], 'H2 aBaBaBBBaa': [1,-2,1,-2,1,-2,-2,-2,1,1]}
v41 = float(snappy.Manifold("4_1").volume())
for name, br in words.items():
    L = snappy.Link(braid_closure=br)
    M = L.exterior(); c = M.num_cusps()
    vol = float(M.volume()) if M.solution_type().startswith('all tetrahedra positively') else 0.0
    try:
        C = M.copy(); C.canonize(); ntet = C.num_tetrahedra()
    except Exception: ntet = None
    # Seifert surface from the closed braid (homogeneous words only): chi = strands - crossings
    s1 = {x > 0 for x in br if abs(x) == 1}; s2 = {x > 0 for x in br if abs(x) == 2}
    homog = len(s1) <= 1 and len(s2) <= 1  # homogeneous braid: fibred (Stallings), Seifert fibre chi = 3 - crossings
    b1fib = (1 - (3 - len(br))) if homog else None
    print(f"{name}: components {c}, R1 (c+1)/2 = {(c+1)/2}, R2 b1(fibre)/2 = {b1fib/2 if b1fib is not None else 'n/a'},"
          f" R3 vol/v41 = {vol/v41:.5f}, R4 canonical tets/2 = {ntet/2 if ntet else 'n/a'}")
# R5: bundles of the letter V
D = snappy.Manifold('Braid:[1,-2]'); T = snappy.Manifold('b++RL')
print(f"R5: three-strand bundle of V vol/v41 = {float(D.volume())/v41:.5f}; punctured-torus bundle of V vol/v41 = {float(T.volume())/v41:.5f}")
