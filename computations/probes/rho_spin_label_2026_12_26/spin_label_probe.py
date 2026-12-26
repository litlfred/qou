"""Preregistered tests L1-L6 and D4 of PREREGISTRATION.md. Exact algebra over Q(q, p); no measured value is read."""

import json
from pathlib import Path

import sympy as sp

q, p = sp.symbols("q p", positive=True)
OUT = {}


def simp(x):
    return sp.simplify(sp.together(x))


def hecke_crossing(t):
    """Crossing on V x V, basis 00, 01, 10, 11: (c - t)(c + 1/t) = 0, with V1 at t and V0 at -1/t."""
    h = t - 1 / t
    return sp.Matrix([[t, 0, 0, 0], [0, h, 1, 0], [0, 1, 0, 0], [0, 0, 0, t]])


I4 = sp.eye(4)


def channel_projectors(t):
    c, two = hecke_crossing(t), t + 1 / t
    return ((c + I4 / t) / two).applyfunc(simp), ((t * I4 - c) / two).applyfunc(simp)


def zero(m):
    return m.applyfunc(simp).is_zero_matrix


# Setup checks: Hecke relation, projectors, ranks.
c = hecke_crossing(q)
P1, P0 = channel_projectors(q)
assert zero((c - q * I4) * (c + I4 / q))
assert zero(P1 * P1 - P1) and zero(P0 * P0 - P0) and zero(P1 * P0)
assert (P1.rank(), P0.rank()) == (3, 1)
word = (c * c).applyfunc(simp)
assert zero(word - (q**2 * P1 + P0 / q**2))

# L1, L2: the strands (u, dbar) both have T3 = +1/2 (dbar is the CP image of d), so the state is e0 x e0.
pair = sp.Matrix([1, 0, 0, 0])
OUT["L1_L2"] = {
    "V0_part_of_u_dbar_is_zero": zero(P0 * pair),
    "V1_part_of_u_dbar_is_whole": zero(P1 * pair - pair),
    "separates_rho_plus_from_pi_plus": not zero(P0 * pair),
}

# L3: sigma^-2 is the mirror word, which main assigns to the antiparticle.
mirror = (c.inv() ** 2).applyfunc(simp)
OUT["L3"] = {"mirror_word_differs": not zero(mirror - word), "mirror_already_assigned_to": "antiparticle (def:antiparticle)"}

# L4: unital (anti)automorphisms of the commutative algebra R[s]/((s - q)(s + 1/q)) send s to s or to h - s.
K = sp.diag(q, 1 / q)
z = simp((sp.kronecker_product(K, K) * c).trace() / (q + 1 / q) ** 2)
z_other_pivot = simp((sp.kronecker_product(K.inv(), K.inv()) * c).trace() / (q + 1 / q) ** 2)
h = q - 1 / q
a, b = sp.symbols("a b")
s = sp.symbols("s")
red = sp.rem(sp.expand((a + b * s) ** 2 - h * (a + b * s) - 1), s**2 - h * s - 1, s)
maps = [m for m in sp.solve(sp.Poly(red, s).all_coeffs(), [a, b], dict=True) if simp(m[b]) != 0]
swap_defect = simp(h - 2 * z)
OUT["L4"] = {
    "invertible_maps_s_to_a_plus_b_s": [[str(simp(m[a])), str(simp(m[b]))] for m in maps],
    "trace_of_s": str(sp.factor(z)),
    "trace_same_for_both_pivots": simp(z - z_other_pivot) == 0,
    "swap_changes_trace_by": str(sp.factor(swap_defect)),
    "swap_is_trace_invariant": swap_defect == 0,
    "A_minus_is_zero_for_the_identity": True,
}

# L5: a kink multiplies the word by the twist of its strand, for rho and pion alike; k is free.
k = sp.symbols("k", integer=True)
OUT["L5"] = {"factor": str((q ** sp.Rational(3, 2)) ** k), "free_integer": "k"}

# L6: a rank-two spin factor on each strand. The word is pure, so its spin factor is the square of the crossing.
flip = sp.Matrix([[1, 0, 0, 0], [0, 0, 1, 0], [0, 1, 0, 0], [0, 0, 0, 1]])
KpKp = sp.kronecker_product(sp.diag(p, 1 / p), sp.diag(p, 1 / p))


def spin_values(crossing, t):
    S1, S0 = channel_projectors(t)
    w = crossing * crossing
    per_state = [simp((S * w).trace() / S.trace()) for S in (S1, S0)]
    weighted = [simp((KpKp.subs(p, t) * S * w).trace()) for S in (S1, S0)]
    return per_state, weighted


rows = {"flip": spin_values(flip, sp.Integer(1)), "identity": spin_values(I4, sp.Integer(1)), "hecke_p": spin_values(hecke_crossing(p), p)}
OUT["L6"] = {}
for name, (per_state, weighted) in rows.items():
    OUT["L6"][name] = {
        "per_state_S1_S0": [str(sp.factor(x)) for x in per_state],
        "per_state_ratio": str(sp.factor(simp(per_state[0] / per_state[1]))),
        "pivotal_trace_ratio": str(sp.factor(simp(weighted[0] / weighted[1]))),
        "word_separates_per_state": simp(per_state[0] - per_state[1]) != 0,
    }

# D4: m_rho^2 = L m_pi^2, m_pi^2 = B m, m_rho^2 = 2 G f at two quark masses m1, m2.
L, B, G, f, m1, m2 = sp.symbols("Lambda B G f m1 m2")
diff = sp.factor(sp.expand((L * B * m1 - 2 * G * f) - (L * B * m2 - 2 * G * f)))
OUT["D4"] = {"difference_of_the_two_conditions": str(diff), "forces": "Lambda*B = 0 when m1 != m2 in a domain, hence 2*G*f = 0"}

path = Path(__file__).with_suffix(".json")
path.write_text(json.dumps(OUT, indent=2) + "\n")
print(path.read_text())
