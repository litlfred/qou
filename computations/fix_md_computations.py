import os as _os_rr  # repo-relative paths, not one machine's checkout (qou-pa02)
_REPO = _os_rr.path.abspath(_os_rr.path.join(_os_rr.path.dirname(_os_rr.path.abspath(__file__)), *['..'] * 1))
import os

content_dir = _os_rr.path.join(_REPO, "folio/quantum-observable-universe/molecular-construction")

missing_computations = {
    "ilp-covalent-bond.ts": [
        "computations/molecular-experimental-refs.witness.json"
    ],
    "co-triple-bond-energy.ts": [
        "computations/co-bond-order-active-set.witness.json"
    ],
    "co2-molecular-braid.ts": [
        "computations/molecular-experimental-refs.witness.json"
    ],
    "co2-lp-dual-binding.ts": [
        "computations/co-bond-order-active-set.witness.json",
        "computations/molecular-experimental-refs.witness.json"
    ],
    "benzene-threading-emergence.ts": [
        "computations/molecular-experimental-refs.witness.json"
    ],
    "benzene-bond-equalization.ts": [
        "computations/molecular-experimental-refs.witness.json"
    ]
}

for root, dirs, files in os.walk(content_dir):
    for filename in files:
        if filename in missing_computations:
            filepath = os.path.join(root, filename)
            with open(filepath, 'r') as f:
                content = f.read()
            
            if "computation:" not in content:
                print(f"Fixing {filepath}")
                
                witnesses_str = ",\n      ".join(f'"{w}"' for w in missing_computations[filename])
                comp_block = f"""  computation: {{
    engine: "python",
    witness: [
      {witnesses_str}
    ],
    status: "experimental",
  }},"""
                
                # Insert before the last closing brace
                new_content = content.replace("\n});", f",\n{comp_block}\n}});")
                with open(filepath, 'w') as f:
                    f.write(new_content)
            else:
                print(f"Skipping {filepath} (computation field already exists)")
