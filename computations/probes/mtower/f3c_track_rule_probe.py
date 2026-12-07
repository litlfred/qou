"""F3c: a q-6j rule fixing the Kenyon-Schlenker train-track directions? (timeboxed, 1 h)

Lead 2026-11-30, optional follow-up to C1. Kenyon-Schlenker (library arxiv-math-ph-0305057v1,
sec-007, Lemma 4.5): a rhombic embedding is a choice of track directions theta(t) with
theta(-t) = theta(t) + pi and theta(t') in (theta(t), theta(t) + pi) whenever t' crosses t
positively; rhombus angle = difference of the two crossing directions. Pre-registered:
R1  Cumulative rule: rung-track directions phi_k = phi_{k-1} + al_k (phi_0 = 0), long track L at
    direction 0. Admissible iff phi_k in (0, pi) for every k. Prediction: fails after a few rungs.
R2  Direct rule: two antiparallel straight rails L (0) and R (pi), rung tracks at phi_k = 2 al_k.
    Admissible iff 0 < phi_k < pi and 0 < pi - phi_k < pi for all k. Then L-row rhombi have angle
    2 al_k (Kenyon half-angle al_k, c = tan al_k) and R-row rhombi angle pi - 2 al_k (half-angle
    pi/2 - al_k, c = cot al_k = the pivot-normalised ladder coupling, T3). The Kron reduction of the
    strip to the ladder is NOT tested here (open).

Run from the repository root:
    python3 computations/probes/mtower/f3c_track_rule_probe.py
"""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import f3_presentation_invariance_probe as F3  # noqa: E402

mp, X = F3.mp, F3.X
q0, h0 = X.q, X.h
qn = lambda n: (q0 ** n - q0 ** -n) / h0


def main():
    al = [mp.acos(mp.sqrt(qn(k) / (qn(2) * qn(k + 1)))) for k in range(1, 201)]
    print(f"q0 = {mp.nstr(q0, 25)}  dps = {mp.mp.dps}")
    phi = mp.mpf(0); fail = None
    for k, a in enumerate(al, start=1):
        phi += a
        if not (0 < phi < mp.pi):
            fail = (k, phi)
            break
    print(f"R1: cumulative phi_k leaves (0, pi) at k = {fail[0]} (phi/pi = {mp.nstr(fail[1] / mp.pi, 12)}): REFUTED")
    ok = all(0 < 2 * a < mp.pi for a in al)
    print(f"R2: phi_k = 2 al_k in (0, pi) for k = 1..200: {ok}; range phi/pi = "
          f"[{mp.nstr(min(2 * a for a in al) / mp.pi, 10)}, {mp.nstr(max(2 * a for a in al) / mp.pi, 10)}]"
          f" -> limit 2 atan(q)/pi = {mp.nstr(2 * mp.atan(q0) / mp.pi, 12)}")
    print("    L-row conductances tan al_k (k = 1..4): " + ", ".join(mp.nstr(mp.tan(a), 12) for a in al[:4]))
    print("    R-row conductances cot al_k (k = 1..4): " + ", ".join(mp.nstr(1 / mp.tan(a), 12) for a in al[:4]))
    r = [qn(k + 1) / qn(k) for k in range(1, 6)]
    print("    pivot-normalised couplings 1/sqrt(r_k r_k+1): " + ", ".join(mp.nstr(1 / mp.sqrt(r[i] * r[i + 1]), 12) for i in range(4)))
    print("    -> R2 is KS-admissible and puts the ladder couplings on the R-row as Kenyon dual weights;"
          " whether the strip Kron-reduces to the ladder is OPEN (not attempted in the timebox).")


if __name__ == "__main__":
    main()
