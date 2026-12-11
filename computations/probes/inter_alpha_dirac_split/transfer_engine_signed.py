"""transfer_engine.py with sign-parameterised junction letters. Loaded by source patching so the original is untouched.
SGN[kind] = (sign of first letter, sign of second letter) for kind in 'N' (nucleon blocks), 'J' (junction blocks)."""
import sys, os
Q = os.path.abspath(os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "quartet_junction_weight"))
sys.path.insert(0, Q)
src = open(os.path.join(Q, "transfer_engine.py")).read()
old = "for sign, which in ((1, 0), (-1, 1)):"
assert src.count(old) == 1
ind = src.split(old)[0].split("\n")[-1]
assert ind.strip() == ""
src = src.replace(old, 'for sign, which in ((SGN["N" if g % 3 == 0 else "J"][0], 0), (SGN["N" if g % 3 == 0 else "J"][1], 1)):')
src = src.split('if __name__ == "__main__":')[0]
SGN = {"N": (1, -1), "J": (1, -1)}
ns = {"__name__": "transfer_engine_signed", "SGN": SGN, "__file__": os.path.join(Q, "transfer_engine.py")}
exec(compile(src, "transfer_engine_signed", "exec"), ns)
M_of = ns["M_of"]; E = ns["E"]
