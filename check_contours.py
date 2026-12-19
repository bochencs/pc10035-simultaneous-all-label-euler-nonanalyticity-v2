"""Checks of affine contours through projection collapse and scalar identities.
No flow enclosure is asserted here."""
import itertools
from datetime import datetime,timezone
import sympy as s
import numpy as np
from flint import arb,ctx
print(datetime.now(timezone.utc).isoformat())

a,b,c,d,t,r,x=s.symbols('a b c d t r x', nonzero=True)
det=a*d-b*c
Z=lambda z:a*z+b/z
W=lambda z:c*z+d/z
F=(Z(t)-Z(x))/(W(x)-W(t))*s.diff(W(t),t)
H=(W(t)-W(x))/(Z(x)-Z(t))*s.diff(Z(t),t)
# Inner circle encloses the origin only for F. The outer circle for H
# encloses both zero and the extra root. The two Stokes prefactors differ.
assert s.simplify(s.residue(F,t,0)+x*det/d)==0
assert s.simplify(s.residue(H.subs(t,1/r)/r**2,r,0)-det/(a*x))==0
print("exact biased-contour residues passed")
# Verify the direct source derivative, dipole cancellation and both poles.
assert s.factor((x-a)**-2-(x-b)**-2-(a-b)*(2*x-a-b)/(x-a)**2/(x-b)**2)==0
pair=(a-b)**-1
assert s.simplify(pair+(b-a)**-1)==0
assert s.simplify((s.diff(pair,a)*c+s.diff(pair,b)*d)+
                (s.diff(-pair,a)*c+s.diff(-pair,b)*d))==0
u=s.symbols("u")
f=(u-a)*s.log(1-u/a)-u
assert s.simplify(s.diff(f,u,2)-1/(u-a))==0
p=s.series(f,u,0,34).removeO().expand()
for n in range(2,34):
    assert s.simplify(p.coeff(u,n)+a**(1-n)/(n*(n-1)))==0
q=s.symbols("q",nonzero=True)
for n in range(1,72):
    L=s.Matrix([[q**(1-n),q**(n-1)],[q**(-n),q**n]])
    assert s.factor(L.det()-q+1/q)==0
print("antisymmetry, diagonal factor, orders 2..33 and 71 pair determinants passed")

# Two opposite bias choices. Both maps have determinant one. Test the far
# and near label boundaries as well as the unit circle. In each case one
# projection crosses the critical ratio while the other keeps clearance.
maxerr=0.
bad=0.
count=0
for flip in (False,True):
    for v in np.linspace(.80,1.045,50):
        p0,q0=1j*v,.74j
        if flip:p0,q0=q0,p0
        a=d=(1-p0*q0)**(-.5)
        b,c=a*p0,d*q0
        for rho in ((.9,.98,1,1.15,1.2) if not flip else (.80,.88,1.,1.1,1.13)):
            for angle in np.linspace(.076,4.84,9):
                xi=rho*np.exp(1j*angle)
                for plus in (True,False):
                    ring=((.925 if plus else 1.185) if not flip else (.821 if plus else 1.108))
                    z=lambda u:a*u+b/u
                    w=lambda u:c*u+d/u
                    def val(r):
                        v=r*np.exp(2j*np.pi*(np.arange(2048)+.333)/2048)
                        if plus:
                            I=(z(v)-z(xi))/(w(xi)-w(v))*(c-d/v**2)
                            return -np.pi*np.mean(v*I)
                        I=(w(v)-w(xi))/(z(xi)-z(v))*(a-b/v**2)
                        return np.pi*np.mean(v*I)
                    expect=np.pi*(xi/d if plus else 1/(xi*a))
                    maxerr=max(maxerr,abs(val(ring)/expect-1))
                    count+=1
                    if rho==1 and ((plus and abs(q0)>1.01) or (not plus and abs(p0)>1.01)):
                        bad=max(bad,abs(val(1)/expect-1))
print("direct contour quadratures",count,"max relative error",maxerr,
      "unit-circle negative-control error",bad)
assert maxerr<1.e-10 and bad>.5

# Uniform scaling inequalities including the leading transfer error.
alpha,delta,eta,R,L,A=s.symbols('alpha delta eta R L A', positive=True)
h=s.symbols('h',positive=True)
assert (h**8/h**2)**3==h**18
assert s.expand((a-b)*(2*x-a-b)-(x-b)**2+(x-a)**2)==0
# Illustrative scalar choices, not strain parameters.
ctx.prec=160
eta=arb(1)/200
T=arb(78)/100
alpha=eta/100
delta=alpha/100
L=arb(25)
A=arb(10)**8
assert 20*alpha < ((T+2*eta)/T).log()
assert 18*alpha < ((T+2*eta)/(T+delta)).log()
assert ((T+delta)/(T-2*delta)).log()<alpha/4
assert 4*L/A<alpha/4
print("scalar error budget example passed")
print(datetime.now(timezone.utc).isoformat())
