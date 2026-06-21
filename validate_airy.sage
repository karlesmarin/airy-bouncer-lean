# validate_airy.sage — numeric/exact validation of the Airy formalization targets.
# Run: docker run --rm -v <dir>:/work sagemath/sagemath sage /work/validate_airy.sage
from sage.all import *
import mpmath

print("=== Airy validation (Sage) ===")

# --- 1. recurrence  c_{k+3} = c_k/((k+2)(k+3)),  c2=0,  exact over QQ ---
def coeffs(c0, c1, N):
    c = [QQ(0)]*(N+1)
    c[0] = QQ(c0)
    if N >= 1: c[1] = QQ(c1)
    for k in range(0, N-2):
        c[k+3] = c[k] / ((k+2)*(k+3))
    return c

N = 16
f = coeffs(1, 0, N)   # f(0)=1, f'(0)=0
g = coeffs(0, 1, N)   # g(0)=0, g'(0)=1
print("f =", f[:13])
print("g =", g[:13])
assert f[3] == QQ(1)/6 and f[6] == QQ(1)/180 and f[9] == QQ(1)/12960, "f series mismatch"
assert g[4] == QQ(1)/12 and g[7] == QQ(1)/504, "g series mismatch"
print("[1] recurrence matches the classical Airy series (f=1+x^3/6+x^6/180+..., g=x+x^4/12+...)  OK")

# --- 2. y''=xy holds on the truncated series, exactly (the Lean theorem coeff_airy_ode) ---
R.<x> = QQ[]
def poly(c): return sum(c[k]*x**k for k in range(len(c)))
F, G = poly(f), poly(g)
def ode_ok(P):
    H = P.derivative().derivative() - x*P
    return all(H[k] == 0 for k in range(0, N-2))   # vanishes below the truncation edge
assert ode_ok(F) and ode_ok(G)
print("[2] y'' - x*y = 0 on the truncated power series (exact) for both f and g          OK")

# --- 3. Ai = Ai(0)*f + Ai'(0)*g : the entire basis decomposes the true Airy function ---
mpmath.mp.dps = 30
Ai0  = mpmath.airyai(0)        #  3^{-2/3}/Gamma(2/3)
dAi0 = mpmath.airyai(0, 1)     #  Ai'(0) = -3^{-1/3}/Gamma(1/3)
# Sage/mpmath Taylor coefficients of Ai at 0:
taylor = mpmath.taylor(lambda t: mpmath.airyai(t), 0, 12)   # [a0, a1, ...] (a_k = coeff of x^k)
maxerr = max(abs(taylor[k] - (Ai0*mpmath.mpf(f[k]) + dAi0*mpmath.mpf(g[k]))) for k in range(13))
print("    Ai(0)=%.12f  Ai'(0)=%.12f   max|coeff(Ai) - (Ai0*f+dAi0*g)| = %.2e" % (float(Ai0), float(dAi0), float(maxerr)))
assert maxerr < mpmath.mpf(10)**(-20)
print("[3] Ai = Ai(0)*f + Ai'(0)*g  (our f,g are the entire basis of the Airy ODE)        OK")

# --- 4. zeros a_n of Ai, and the DLMF asymptotic a_k ~ -[3pi(4k-1)/8]^{2/3} ---
zeros = [mpmath.airyaizero(n) for n in range(1, 7)]
def asymp(k): return -(3*mpmath.pi*(4*k-1)/8)**(mpmath.mpf(2)/3)
print("    n   a_n (exact)        asymptotic         |Ai(a_n)|")
for n in range(1, 7):
    a = zeros[n-1]
    print("   %2d  %16.10f  %16.10f   %.1e" % (n, float(a), float(asymp(n)), float(abs(mpmath.airyai(a)))))
    assert abs(mpmath.airyai(a)) < mpmath.mpf(10)**(-20)
    assert abs(a - asymp(n)) < 0.5
print("[4] Ai has simple negative zeros a_n; Ai(a_n)=0; match the DLMF asymptotic         OK")

# --- 5. quantum bouncer: bound-state energies E_n = -a_n * (scale), scale>0 ---
#     H = -(hbar^2/2m) d^2/dx^2 + m g x on [0,inf), psi(0)=0  =>  E_n proportional to -a_n.
print("[5] quantum bouncer: E_n = -a_n * (m g^2 hbar^2/2)^{1/3}  (energies = scaled |zeros of Ai|)")
print("    first five  -a_n =", [round(float(-z), 6) for z in zeros[:5]], " (increasing, as physical levels)")

print("\nALL AIRY CHECKS PASSED")
