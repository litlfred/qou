"""F9c job runner: computes each R value of f9c_brunnian_probe once, in parallel, resumable.

Each job is (label, chart) with chart in {def, bar}: def -> R^ (f10m_probe.Rdef), bar -> R* (f10m_probe.Rstar), k = 1.
Results are appended to f9c_brunnian_jobs.jsonl as they finish; finished jobs are skipped on restart.
B3-Com is not run: it is the same braid as B3-Bor (Lean: f9c_brunnian.lean, bor3_eq_com3).

Run from the repository root:
    python3 computations/probes/mtower/f9c_brunnian_jobs.py
"""
import json
import sys
from multiprocessing import Pool
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f9c_brunnian_probe as B  # noqa: E402

OUT = HERE / "f9c_brunnian_jobs.jsonl"
NUCS = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "pnpn"}
CPL = {"3H": ("B3-Bor",), "3He": ("B3-Bor",), "4He": ("B4-Com", "B4-sub")}


def words():
    W = {"piece p": (B.NUC["p"], 3), "piece n": (B.NUC["n"], 3)}
    for nm, s in NUCS.items():
        n = 3 * len(s)
        W[f"split {nm}"] = (B.base(s), n)
        W[f"T2 {nm}"] = (B.base(s) + B.t2(s), n)
        for cp in CPL.get(nm, ()):
            W[f"{cp} {nm}"] = (B.base(s) + B.cable(B.COUPLERS[cp][1]), n)
            W[f"T2+{cp} {nm}"] = (B.base(s) + B.t2(s) + B.cable(B.COUPLERS[cp][1]), n)
    return W


def run(job):
    label, chart = job
    w, n = words()[label]
    R = B.P.Rdef(w, n, 1) if chart == "def" else B.P.Rstar(w, n, 1)
    return {"label": label, "chart": chart, "n": n, "R": B.mp.nstr(R, 30)}


def done():
    if not OUT.exists():
        return {}
    out = {}
    for line in OUT.read_text().splitlines():
        r = json.loads(line)
        out[(r["label"], r["chart"])] = r
    return out


def main():
    have = done()
    W = words()
    jobs = [(lb, ch) for lb in sorted(W, key=lambda x: -W[x][1]) for ch in ("def", "bar") if (lb, ch) not in have]
    print(f"{len(jobs)} jobs to run", flush=True)
    with Pool(4) as pool:
        for r in pool.imap_unordered(run, jobs):
            with OUT.open("a") as fh:
                fh.write(json.dumps(r) + "\n")
            print(r, flush=True)


if __name__ == "__main__":
    main()
