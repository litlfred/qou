"""F3c: the q-6j ladder angles are hyperbolic right-triangle angles (lead from the owner's paste).

Lead 2026-11-30 (not a ruling): tau_oo = 2 gd(ln q); Gudermannian = complement of Lobachevsky's
angle of parallelism; tanh(ln q) = h/[2]. Pre-registered (timeboxed 1 h; exact):
H1  Equally spaced horocycles y = q^k: every rung subtends the same configuration (the horocycle
    group acts transitively), so the angle is k-independent and can only give the LIMIT;
    the exact tau_k varies -> refuted for the exact sequence.
H2  beta_k := pi - 2 al_k satisfies cos beta_k = 1 - 2[k]/([2][k+1]) = tanh(lam)/tanh((k+1) lam),
    lam = ln q: the right-triangle law cos A = tanh(adjacent)/tanh(hypotenuse). Construction: P, a
    geodesic g at distance lam from P (foot F), points X_k on g with d(P, X_k) = (k+1) lam; the angle
    F-P-X_k is beta_k. Hence al_k = (pi - beta_k)/2 with NO chosen rule, beta_0 = 0 (al_0 = pi/2 is the
    k = 0 case), tau_k = pi - beta_{k-1} - beta_k, beta_oo = Pi(lam) (angle of parallelism,
    cos Pi(lam) = tanh lam = h/[2]). Check numerically; Lean: the Q = q^2 ring identity.
    Also check the construction directly in the hyperboloid model (law of cosines in the triangle).
H3  Kron-reduction fix via a hyperbolic / massive Kenyon-BdTR network: OPEN (not attempted).

Run from the repository root:
    python3 computations/probes/mtower/f3c_hyperbolic_angles_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X = F3.mp, F3.X
q0, h0 = X.q, X.h
lam = mp.log(q0)
qn = lambda n: (q0 ** n - q0 ** -n) / h0


def main():
    print(f"q0 = {mp.nstr(q0, 25)}  lam = ln q0 = {mp.nstr(lam, 20)}  dps = {mp.mp.dps}")
    w1 = w2 = w3 = mp.mpf(0)
    rows = []
    for k in range(0, 13):
        al = mp.pi / 2 if k == 0 else mp.acos(mp.sqrt(qn(k) / (qn(2) * qn(k + 1))))
        beta = mp.pi - 2 * al
        cb = mp.tanh(lam) / mp.tanh((k + 1) * lam)
        w1 = max(w1, abs(mp.cos(beta) - cb))
        if k >= 1:
            w2 = max(w2, abs(mp.cos(beta) - (1 - 2 * qn(k) / (qn(2) * qn(k + 1)))))
        # direct hyperbolic construction (hyperboloid model): P at origin, F at distance lam along
        # x-axis, g = geodesic through F perpendicular to PF; X on g at distance s from F with
        # cosh d(P, X) = cosh(lam) cosh(s) (Pythagoras); choose s with d = (k+1) lam; the angle at P:
        # cos(angle) = tanh(lam)/tanh(d) (right-triangle law), cross-checked via the law of cosines.
        d = (k + 1) * lam
        s = mp.acosh(mp.cosh(d) / mp.cosh(lam))
        # law of cosines at P: cosh s = cosh lam cosh d - sinh lam sinh d cos(angle)
        ang = mp.acos((mp.cosh(lam) * mp.cosh(d) - mp.cosh(s)) / (mp.sinh(lam) * mp.sinh(d)))
        w3 = max(w3, abs(ang - beta))
        rows.append((k, al, beta, s))
    print(f"H2: max |cos beta_k - tanh(lam)/tanh((k+1)lam)| = {mp.nstr(w1, 3)};  "
          f"max |cos beta_k - (1 - 2[k]/([2][k+1]))| = {mp.nstr(w2, 3)};  hyperboloid construction max |angle - beta_k| = {mp.nstr(w3, 3)}")
    print("  k, al_k/pi, beta_k/pi, s_k = arc on g from the foot F:")
    for k, al, beta, s in rows[:7]:
        print(f"    {k}: {mp.nstr(al / mp.pi, 12)}  {mp.nstr(beta / mp.pi, 12)}  {mp.nstr(s, 12)}")
    Pi = 2 * mp.atan(mp.exp(-lam))
    print(f"  beta_oo = Pi(lam) = {mp.nstr(Pi / mp.pi, 15)} pi; cos Pi(lam) = {mp.nstr(mp.cos(Pi), 15)} = tanh lam = "
          f"{mp.nstr(mp.tanh(lam), 15)} = h/[2] = {mp.nstr(h0 / qn(2), 15)}")
    taus = [mp.pi - rows[k - 1][2] - rows[k][2] for k in range(1, 7)]
    print("  tau_k = pi - beta_(k-1) - beta_k, k = 1..6 (/pi): " + ", ".join(mp.nstr(t / mp.pi, 10) for t in taus))
    print("H1: horocycles y = q^k are permuted by the dilation z -> q z (an isometry), so every rung's"
          " configuration is congruent: a k-independent angle. Exact tau_k varies (above) -> H1 refuted for the"
          " exact sequence; it gives the k -> oo limit, the horocycle being the d -> oo limit of the circle.")


if __name__ == "__main__":
    main()
