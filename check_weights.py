"""Finite diagnostics for the arbitrary-modulus argument, no PDE enclosures."""
from datetime import datetime,timezone
from fractions import Fraction as Q
from itertools import combinations_with_replacement
import numpy as np
print(datetime.now(timezone.utc).isoformat())
def back(a,K):
    b=list(a)
    T=[0]*len(a)
    T[-1]=K*a[-1]
    for i in range(len(a)-2,-1,-1):
        b[i]=min(a[i],T[i+1]/K)
        T[i]=T[i+1]+b[i]
    return b,T
cases=records=gaps=0
maxdrop=Q(0)
for arr in combinations_with_replacement([Q(1,512),Q(1,17),Q(1,5),Q(1,3),Q(1)],8):
    a=arr[::-1]
    for K in (4,128):
        best=Q(0)
        for m in range(1,len(a)+1):
            b,T=back(a[:m],K)
            cases+=1
            assert all(x>=y for x,y in zip(b,b[1:]))
            assert all(b[i]<=b[-1]+sum(b[i+1:-1],Q(0))/K for i in range(m-1))
            if m>1:maxdrop=max(maxdrop,max(x/y for x,y in zip(b,b[1:])))
            good=[k for k in range(m) if a[k]>=Q(1,(k+1)**2)]
            if not good or good[-1]!=m-1 or T[0]<=best:continue
            best=T[0];records+=1
            for i in good:
                assert T[i]>=K*a[i]
                if i:assert b[i-1]>=a[i]
            nu=Q(1,8);K0=Q(8)
            R=[v/Q(16**(k+1)) for k,v in enumerate(b)]
            F=sum(b)
            for i in range(m):
                z=sum(b[t]*R[i]/R[t] for t in range(i))
                z+=sum(b[t]*R[t]/R[i] for t in range(i+1,m))
                assert z<=Q(2,15)*b[i]
                J=K0*b[-1]+nu*sum(b[i:-1])
                assert J>=min(K0,nu*K)*b[i]
                if i:
                    diff=(J+nu*b[i-1])/sum(b[:i])-J/sum(b[:i+1])
                    assert diff==nu*b[i-1]/sum(b[:i])+J*b[i]/sum(b[:i])/sum(b[:i+1])
                gaps+=1
# A long terminal plateau can admit a genuine jump even with a large K.
block,certificate=back([Q(1)]+[Q(1,127)]*4096,128)
assert block[0]/block[1]>32 and certificate[0]>0
maxdrop=max(maxdrop,block[0]/block[1])
print("exact endpoint blocks",cases,"records",records,"gap and radius checks",gaps,
      "largest adjacent drop in these finite blocks",float(maxdrop))

# u = v on the unit circle at an arbitrary tilt. The model denominator
# is Q(u)=1/n+1-u/v+.08(1-u/v)^2, with tangent root v(1+1/n).
# Compute coefficients by Fourier sampling without locating the exact roots.
for n in (64,128,256,512,1024):
    worst=0.;smallest=1.e10
    N=32*n
    z=np.exp(2j*np.pi*np.arange(N)/N)
    for t in (1.21,1.43,1.571,1.785):
        v=np.exp(1j*t)
        pole=v*(1+1/n)
        a=1-.37j
        b=-a*(np.conj(pole)/pole)**(n-2)
        F=lambda x:1/(1/n+1-x+.08*(1-x)**2)
        vals=a*F(z/v)+b*F(z/np.conj(v))
        coeff=np.fft.fft(vals)/N
        pair=[]
        for j in (n-2,n-1):
            main=(a*pole**(-j)+b*np.conj(pole)**(-j))/(1+1/n)
            worst=max(worst,abs(coeff[j]-main));pair.append(abs(coeff[j]))
        smallest=min(smallest,max(pair))
    print("tilted cancellation test",n,"tangent error",worst,
          "minimum pair maximum",smallest)
    assert worst<2/n and smallest>.5
print(datetime.now(timezone.utc).isoformat())
