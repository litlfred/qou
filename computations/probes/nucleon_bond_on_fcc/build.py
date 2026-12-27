"""Compile one of the C files here into a temporary folder and load it."""
import ctypes, os, subprocess, tempfile
def build(name):
    here = os.path.dirname(os.path.abspath(__file__)); out = os.path.join(tempfile.mkdtemp(), name + ".so")
    subprocess.run(["gcc", "-O3", "-march=native", "-fopenmp", "-shared", "-fPIC", os.path.join(here, name + ".c"), "-o", out, "-lm"], check=True)
    return ctypes.CDLL(out)
