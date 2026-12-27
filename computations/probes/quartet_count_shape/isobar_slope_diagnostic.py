import json,os,sys
sys.path[:0]=["/home/claude/qou/computations","/home/claude/qou/tools/qou-substrate/python","/home/claude/qou/computations/qbeta"]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()  # before q0 and the module-scope mpf constants (module-const precision gate)
from qou_substrate.constants import q_at
q0=q_at(30)
exec(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"ladder_isobar_shape.py")).read().split("for A in")[0])
qs=q0**2; two=(q0**2+1)/q0; ub=2/two**2; Dl=2/two-ub
cf=mp.cbrt(mp.mpf(3)/(4*mp.pi*mp.sqrt(2)))*mp.mpf(3)/2
cL=lambda A: cf+(qs-cf)*mp.mpf(A)**(-mp.mpf(1)/3)
b=mp.mpf("2.278280186514665636950444346915904955056346196806966917169850786521025")
wl=mp.mpf("0.7880974388970851141435566642891033409380116101672681809783713303708207")
c=json.load(open("probes/binding_error_budget/rows_cache.json"))
from nuclear_shell_term import ShellTerm
from mass_table_comprehensive import borromean_mass_prediction
ST=ShellTerm(borromean_mass_prediction(q0,1,0)["m_p_pred_MeV"],q0)
byA={}
for r in c["rows"]:
  Z,N=r["Z"],r["N"];A=Z+N;nq=min(Z//2,N//2)
  e,f,t,h,C,sh,Ba=(mp.mpf(r[x]) for x in ("edge_unc","face","tet","hinge","Cc","shell","Bame"))
  B0=e*ub+f+t+h-C*qs/cL(A)+sh+nq*Dl*(4+2*wl)*b
  byA.setdefault(A,[]).append((abs(N-Z),float(B0-Ba),E(Z,N)-bal(A)))
import statistics as st
w4q=float(Dl*(4+2*wl)*b)
print("quartet slope per |D| (w4/4 eff):",w4q/2/2 if False else w4q/4)
for lo,hi in ((10,20),(21,40),(41,100),(101,150),(151,300)):
  sl=[];ll=[]
  for A in range(lo,hi+1):
    v=byA.get(A,[])
    if len(v)<3: continue
    xs=[x for x,_,_ in v]; ys=[y for _,y,_ in v]; ls=[l for *_,l in v]
    mx=st.mean(xs); 
    vx=sum((x-mx)**2 for x in xs)
    if vx==0: continue
    sl.append(sum((x-mx)*(y-st.mean(ys)) for x,y in zip(xs,ys))/vx)
    hw=ST.hbar_omega(A); ll.append(hw*sum((x-mx)*(l-st.mean(ls)) for x,l in zip(xs,ls))/vx)
  print(lo,hi,"median dResidual/d|D| (MeV, +=overbind):",round(st.median(sl),3)," ladder slope:",round(st.median(ll),3))
