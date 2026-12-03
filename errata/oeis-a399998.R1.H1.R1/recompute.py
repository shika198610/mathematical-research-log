"""Generate the recurrence exactly, then independently scan the finished prefix for first hits."""
from array import array
k = 1474
stop = 6783693
values = array("I", [0])
for n in range(stop):
    x = values[values[n]]
    values.append(1 + values[max(0, n - x*x)])
first = {}
for i, value in enumerate(values):
    first.setdefault(value, i)
xs = [values[first[j+1]-1] for j in range(k, 2*k)]
assert all(values[first[j]] == j for j in range(2*k+1))
print("k, terms, T(k), T(2k), sum_x, 2T(k), diff, sum_a(x)^2")
print(k, len(xs), first[k], first[2*k], sum(xs), 2*first[k], sum(xs)-2*first[k], sum(values[x]**2 for x in xs))
