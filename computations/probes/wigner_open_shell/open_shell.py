"""Open-shell Wigner premise (PREREGISTRATION.md). Exact rational arithmetic throughout.
The one irrational number, the square root in the Spearman coefficient, is an `arb` ball."""
import csv
import json
from fractions import Fraction
from pathlib import Path

from flint import arb, ctx

ctx.dps = 50
HERE = Path(__file__).resolve().parent
PROBES = HERE.parent
MAGIC = (2, 8, 20, 28, 50, 82, 126, 184)


def ball(x):
    """An exact rational as a ball; a ball is returned as it is."""
    return x if isinstance(x, arb) else arb(x.numerator) / x.denominator


def digits(n):
    """JSON encoder for `n` significant digits, refused unless the ball proves them."""
    def enc(x):
        b = ball(x)
        if b.rad() != 0 and not b.rad() * arb(10) ** n < abs(b):
            raise ArithmeticError(f"ball too wide for {n} digits: {b}")
        return b.str(n, radius=False)
    return enc


def count(Z, N):
    A = Z + N
    m = Fraction(A) / 4
    M = max(x for x in MAGIC if x <= Fraction(A) / 2) if A >= 4 else 0
    lo = Fraction(M) / 2
    return min(max(Fraction(min(Z, N)) / 2 - lo, 0), max(m - lo, 0))


def ranks(xs):
    order = sorted(range(len(xs)), key=lambda i: xs[i])
    r = [Fraction(0)] * len(xs)
    i = 0
    while i < len(order):
        j = i
        while j + 1 < len(order) and xs[order[j + 1]] == xs[order[i]]:
            j += 1
        for k in range(i, j + 1):
            r[order[k]] = Fraction(i + j) / 2
        i = j + 1
    return r


def pearson(x, y):
    n = len(x)
    mx, my = sum(x) / n, sum(y) / n
    sxy = sum((a - mx) * (b - my) for a, b in zip(x, y))
    return ball(sxy) / ball(sum((a - mx) ** 2 for a in x) * sum((b - my) ** 2 for b in y)).sqrt()


def median(xs):
    s = sorted(xs)
    n = len(s)
    return s[n // 2] if n % 2 else (s[n // 2 - 1] + s[n // 2]) / 2


def main():
    rows = list(csv.DictReader(open(PROBES / "heavy_overbinding_macroscopic" / "binding-mass-residuals.csv")))
    D = json.loads((PROBES / "bulk_coefficients_derived" / "derive.json").read_text(), parse_float=str)["weights_MeV"]
    v0 = Fraction(D["b_pair"]) - Fraction(D["b_like"])
    nuc = []
    for r in rows:
        Z, N = int(r["Z"]), int(r["N"])
        nuc.append((Z, N, Z + N, Fraction(r["B_AME_MeV"]), Fraction(r["B_pred_MeV"]), count(Z, N)))
    heavy = [x for x in nuc if x[2] > 150]
    S = {"n_A_gt_150": len(heavy), "n_with_c_gt_0": sum(1 for x in heavy if x[5] > 0)}
    S["fraction"] = Fraction(S["n_with_c_gt_0"]) / S["n_A_gt_150"]
    mid = [x for x in nuc if 57 <= x[2] <= 150]
    rho = pearson(ranks([x[5] for x in mid]), ranks([x[4] - x[3] for x in mid]))
    bands = {"A<=56": lambda A: A <= 56, "A57-150": lambda A: 57 <= A <= 150,
             "A151-208": lambda A: 151 <= A <= 208, "A>208": lambda A: A > 208}

    def score(v):
        out = {"all_median_abs_pct": median([abs(x[4] + 4 * v * x[5] - x[3]) / x[3] * 100 for x in nuc])}
        for k, f in bands.items():
            out[k + "_signed_median_dB"] = median([x[4] + 4 * v * x[5] - x[3] for x in nuc if f(x[2])])
        return out

    base, armV = score(Fraction(0)), score(v0)
    P = {"P1": bool(S["fraction"] < Fraction("0.1")), "P2": bool(rho < arb("-0.1")),
         "P3": bool(abs(armV["A151-208_signed_median_dB"] - base["A151-208_signed_median_dB"]) < Fraction("0.5")
                    and abs(armV["A>208_signed_median_dB"] - base["A>208_signed_median_dB"]) < Fraction("0.5")),
         "P4": bool(base["all_median_abs_pct"] - armV["all_median_abs_pct"] <= Fraction("0.02"))}
    out = {"v0_MeV": v0, "S": S, "spearman_c_vs_dB_A57_150": rho, "n_A57_150": len(mid),
           "n_A57_150_c_gt_0": sum(1 for x in mid if x[5] > 0), "base": base, "armV": armV, "predictions": P}
    print(json.dumps(out, indent=1, default=digits(8)))
    (HERE / "open-shell.json").write_text(json.dumps(out, indent=1, default=digits(20)) + "\n")


if __name__ == "__main__":
    main()
