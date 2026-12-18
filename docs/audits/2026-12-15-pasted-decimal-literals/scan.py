"""List mpf("<decimal>") literals with at least 8 fewer significant digits than the file's working dps (qou-q5pf).

Usage: python3 scan.py <repo-root> [out.json]
"""
import ast, re, sys, pathlib, json, warnings
warnings.filterwarnings("ignore", category=SyntaxWarning)
root = pathlib.Path(sys.argv[1])
sites = []
for p in sorted(root.glob("computations/**/*.py")):
    if "_deprecated" in p.parts: continue
    try: src = p.read_text(); tree = ast.parse(src)
    except Exception: continue
    m = re.findall(r"mp\.(?:mp\.)?dps\s*=\s*(\d+)|set_compute_dps\((\d+)\)|WORK_DPS\s*=\s*(\d+)|QOU_COMPUTE_DPS\", \"(\d+)\"", src)
    dpss = [int(x) for t in m for x in t if x]
    if not dpss: continue
    dps = max(dpss)
    for node in ast.walk(tree):
        if isinstance(node, ast.Call) and getattr(node.func, "attr", None) == "mpf" and node.args and isinstance(node.args[0], ast.Constant) and isinstance(node.args[0].value, str):
            s = node.args[0].value.strip()
            if not re.fullmatch(r"[-+]?\d*\.\d+(e[-+]?\d+)?|[-+]?\d+\.\d*(e[-+]?\d+)?", s, re.I): continue
            digits = re.sub(r"e.*", "", s.lstrip("+-"), flags=re.I).replace(".", "").lstrip("0")
            if len(digits) <= dps - 8:
                sites.append({"file": str(p.relative_to(root)), "line": node.lineno, "lit": s, "sig": len(digits), "dps": dps})
print(len({s['file'] for s in sites}), len(sites))
if len(sys.argv) > 2:
    json.dump(sites, open(sys.argv[2], "w"), indent=0)
