"""Record only: the proton-neutron reading of the sheets is withdrawn. Smallest change to today's binding code under the sheets reading: like bonds give nothing, triangles and tetrahedra still counted on the FCC sites. Not preregistered; no measured values."""
import sys,io,contextlib,os
here=os.path.dirname(os.path.abspath(__file__)); src=open(here+'/strong_part_on_surface.py').read()
with contextlib.redirect_stdout(io.StringIO()): exec(compile(src.split('for A in (4,6,8')[0],'s','exec'))
def fcc2(A):
    E,s=fcc(A);return E,s
for A in(4,16,40,56,208):
    E,s=fcc(A); w0=w; now=strong(A,E,s)[0]; w=0.0; new=strong(A,E,s)[0]; none=strong(A,E,s)[2]['bonds']; neu=strong(A,E,[0]*A)[0]; w=w0
    print(f"A={A}: strong part today {now:.1f}, unlike bonds only {new:.1f} ({100*(new/now-1):.1f} %), bonds without cells {none:.1f}; neutrons alone {neu:.1f} MeV")
