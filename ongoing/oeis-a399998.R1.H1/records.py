"""Exact truncated recurrence. Stop at the first nested record for v=35."""
a = [0]
T = [0]
while len(T) <= 35 or len(T) <= T[35]:
    n = len(a) - 1
    y = a[max(0, n - a[a[n]]**2)] + 1
    a.append(y)
    if y == len(T):
        T.append(n + 1)
print("v,T(v),T(T(v)),gap_from_previous,accumulated_bound,v_squared,margin,ratio")
for v in range(30, 36):
    bound = T[1] + sum(1 + a[a[T[k+1]-1]]**2 for k in range(1, v))
    print(v, T[v], T[T[v]], T[v]-T[v-1], bound, v*v, T[T[v]]-v*v,
          round(T[T[v]]/(v*v), 3), sep=",")
print("max_through_508",max(a[:509]),"max_through_1024",max(a[:1025]))
